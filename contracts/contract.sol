// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract GasGuzzler {
    // Biến lưu trữ để chúng ta có thể ghi vào (SSTORE)
    uint256 public data;

    // Hàm này tốn rất nhiều gas vì vòng lặp ghi vào storage
    // Mỗi lần ghi đè giá trị vào storage (SSTORE) là một thao tác cực kỳ tốn kém
    function wasteGas(uint256 iterations) public {
        for (uint256 i = 0; i < iterations; i++) {
            // Ghi vào storage tốn nhiều gas nhất
            data = i;
        }
    }
}
