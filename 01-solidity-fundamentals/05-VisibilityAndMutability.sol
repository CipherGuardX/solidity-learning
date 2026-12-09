// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VisibilityAndMutability {

    uint256 public publicNumber = 10;
    uint256 private privateNumber = 20;
    uint256 internal internalNumber = 30;

    // Public: accessible internally and externally
    function publicFunction() public pure returns (string memory) {
        return "Public function";
    }

    // External: designed for external calls
    function externalFunction() external pure returns (string memory) {
        return "External function";
    }

    // Internal: accessible within this contract and derived contracts
    function internalFunction() internal pure returns (string memory) {
        return "Internal function";
    }

    // Private: accessible only within this contract
    function privateFunction() private pure returns (string memory) {
        return "Private function";
    }

    // View: reads state without modifying it
    function getPrivateNumber() external view returns (uint256) {
        return privateNumber;
    }

    // Pure: performs calculations without reading or modifying state
    function add(uint256 a, uint256 b) external pure returns (uint256) {
        return a + b;
    }

    // Payable: accepts ETH
    function deposit() external payable {}

    // Internal calls to other visibility levels
    function testInternalCalls() external pure returns (string memory) {
        return internalFunction();
    }
}
