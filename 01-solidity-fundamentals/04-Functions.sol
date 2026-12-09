// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Functions {

    uint256 private storedNumber;

    // Update contract state
    function setNumber(uint256 _number) external {
        storedNumber = _number;
    }

    // Read contract state
    function getNumber() external view returns (uint256) {
        return storedNumber;
    }

    // Perform a calculation without modifying state
    function add(uint256 a, uint256 b) external pure returns (uint256) {
        return a + b;
    }
}
