// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DataTypes {
    uint8 public level = 3;
    int256 public temperature = -5;
    address public owner;
    bytes32 public fixedData = "CipherGuard";
    bytes public dynamicData = hex"1234";

    constructor() {
        owner = msg.sender;
    }
}
