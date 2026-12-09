// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ArraysAndMappings {

    // Fixed-size array
    uint256[3] public fixedArray = [uint256(10), 20, 30];

    // Dynamic array
    uint256[] public dynamicArray;

    // Add an element
    function addNumber(uint256 _number) external {
        dynamicArray.push(_number);
    }

    // Remove the last element
    function removeLastNumber() external {
        dynamicArray.pop();
    }

    // Update an element
    function updateNumber(uint256 index, uint256 _number) external {
        dynamicArray[index] = _number;
    }

    // Read an element
    function getNumber(uint256 index) external view returns (uint256) {
        return dynamicArray[index];
    }

    // Get array length
    function getArrayLength() external view returns (uint256) {
        return dynamicArray.length;
    }

    // Mapping
    mapping(address => uint256) public balances;

    function updateBalance(uint256 _amount) external {
        balances[msg.sender] = _amount;
    }

    // Nested mapping
    mapping(address => mapping(address => uint256)) public allowances;

    function approve(address spender, uint256 amount) external {
        allowances[msg.sender][spender] = amount;
    }
}
