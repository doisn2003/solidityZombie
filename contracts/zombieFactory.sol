// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ZombieFactory {
    // khai báo các biến state lưu trữ vĩnh viễn trên blockchain
    uint dnaDigits = 16;
    uint dnaModules = 10 ** dnaDigits;

    // Khai báo struct định nghĩa 1 con zombie
    struct Zombie {
        string name;
        uint dna;
    }

    event NewZombie(uint ZombieId, string name, uint dna);

    // Khai báo 1 mảng, dùng để chứa các con zombie
    Zombie[] public zombies;

    // Mapped dùng để lưu trữ thông tin sở hữu của từng con zombie
    mapping(uint => address) public zombieToOwner;
    // Mapped dùng để lưu trữ số lượng zombie của từng chủ sở hữu
    mapping(address => uint) public ownerToZombieCount;

    // Hàm nội bộ dùng để tạo ra 1 con zombie và thêm vào mảng zombies
    function _createZombie(string memory _name, uint _dna) internal {
        zombies.push(Zombie(_name, _dna));
        uint zombieId = zombies.length - 1;
        zombieToOwner[zombieId] = msg.sender;
        ownerToZombieCount[msg.sender]++;
        emit NewZombie(zombieId, _name, _dna);
    }

    // Hàm nội bộ và view (hàm view là hàm không thay đổi dữ liệu state)
    // Hàm này dùng để tạo ra 1 con zombie dựa vào tên và trả về số dna random
    function _generateRandomDna(
        string memory _str
    ) private view returns (uint) {
        uint randomDna = uint(keccak256(abi.encodePacked(_str)));
        return randomDna % dnaModules;
    }

    // Khai báo 1 hàm public dùng để tạo ra con zombie
    // Hàm này sẽ gọi đến các hàm nội bộ (_generateRandomDna, _creatZombie)
    // public có nghĩa là ai cũng có thể gọi hàm này
    function createRandomZombie(string memory _name) public {
        require(
            ownerToZombieCount[msg.sender] == 0,
            "You already have a zombie"
        );
        uint randomDna = _generateRandomDna(_name);
        _createZombie(_name, randomDna);
    }
}
