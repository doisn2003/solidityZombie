// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./zombieFactory.sol";

// Định nghĩa 1 interface để tương tác với smart contract CryptoKitties
interface KittyInterface {
    function getKitty(
        uint256 _id
    )
        external
        view
        returns (
            bool isGestating,
            bool isReady,
            uint256 cooldownIndex,
            uint256 nextActionAt,
            uint256 siringWithId,
            uint256 birthTime,
            uint256 matronId,
            uint256 sireId,
            uint256 generation,
            uint256 genes
        );
}

contract ZombieFeeding is ZombieFactory {
    // Tạo biến state để lưu địa chỉ của contract CryptoKitties
    address ckAddress = 0x06012c8cf97BEaD5deAe237070F9587f8E7A266d;
    // Tạo con trỏ để tương tác với contract CryptoKitties
    KittyInterface kittyContract = KittyInterface(ckAddress);

    function feedAndMultiply(
        uint _zombieId,
        uint _targetDna,
        string memory _species
    ) public {
        // kiểm tra xem người gọi hàm có phải là chủ sở hữu của zombie cần cho ăn không
        require(
            zombieToOwner[_zombieId] == msg.sender,
            "You are not owner of this zombie"
        );

        // Tạo con trỏ trở trực tiếp đến con zombies đang được lưu trên blockchain
        Zombie storage myZombie = zombies[_zombieId];

        _targetDna = _targetDna % dnaModules;
        uint newDna = (myZombie.dna + _targetDna) / 2;

        if (
            keccak256(abi.encodePacked(_species)) ==
            keccak256(abi.encodePacked("kitty"))
        ) {
            newDna = newDna - (newDna % 100) + 99;
        }

        _createZombie("NewZombie", newDna);
    }

    function feedOnKitty(uint _zombieId, uint _kittyId) public {
        uint kittyDna;
        (, , , , , , , , , kittyDna) = kittyContract.getKitty(_kittyId);
        feedAndMultiply(_zombieId, kittyDna, "kitty");
    }
}
