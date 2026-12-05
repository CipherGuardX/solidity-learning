// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MiniBank {
    mapping(address => uint256) public balances;

    event Withdrawal(address indexed recipient, uint256 amount);
    event Deposit(address indexed depositor, uint256 amount);


    function deposit() public payable {
        require(msg.value >= 0.1 ether, "Minimum deposit is 0.1 ETH");
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    receive() external payable {
        require(msg.value >= 0.1 ether, "Minimum deposit is 0.1 ETH");
        balances[msg.sender] += msg.value;
    }

    function getContractBalance() public view returns (uint256) {
    return address(this).balance;
    }
    
    function withdraw(uint256 amount) public {
        // Checks
        require(amount > 0, "Amount must be greater than zero");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        // Effects
        balances[msg.sender] -= amount;

        // Interactions
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "ETH transfer failed");

        emit Withdrawal(msg.sender, amount);
    }
}