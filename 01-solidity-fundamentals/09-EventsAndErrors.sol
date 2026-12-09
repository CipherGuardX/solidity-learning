// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EventsAndErrors {

    mapping(address => uint256) public balances;

    // Custom errors
    error ZeroAmount();
    error InsufficientBalance(uint256 requested, uint256 available);
    error TransferFailed();

    // Events
    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    // Deposit ETH
    function deposit() external payable {
        require(msg.value > 0, "No ETH sent");

        balances[msg.sender] += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    // Withdraw ETH
    function withdraw(uint256 amount) external {
        if (amount == 0) {
            revert ZeroAmount();
        }

        uint256 available = balances[msg.sender];

        if (amount > available) {
            revert InsufficientBalance(amount, available);
        }

        balances[msg.sender] -= amount;

        (bool success, ) = payable(msg.sender).call{value: amount}("");

        if (!success) {
            revert TransferFailed();
        }

        emit Withdrawn(msg.sender, amount);
    }
}
