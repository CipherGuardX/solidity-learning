
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FallbackAndReceive {

    event ReceivedCalldata(bytes data);
    event ReceivedEther(address indexed sender, uint256 amount);

    // Handles ETH sent with empty calldata
    receive() external payable {
        emit ReceivedEther(msg.sender, msg.value);
    }

    // Handles calls with unknown function selectors
    fallback() external payable {
        emit ReceivedCalldata(msg.data);
    }
}
