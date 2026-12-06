

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// A simple ETH banking contract that allows users to deposit and withdraw ETH.
contract MiniBank {

    // Tracks how much ETH each user has deposited.
    mapping(address => uint256) public balances;

    // Events for recording deposits and withdrawals.
    event Withdrawal(address indexed recipient, uint256 amount);
    event Deposit(address indexed depositor, uint256 amount);

    // Allows users to deposit ETH, requiring a minimum of 0.1 ETH.
    function deposit() public payable {
        require(msg.value >= 0.1 ether, "Minimum deposit is 0.1 ETH");

        // Updates the sender's recorded balance.
        balances[msg.sender] += msg.value;

        // Emits an event to record the deposit.
        emit Deposit(msg.sender, msg.value);
    }

    // Allows the contract to receive ETH through direct transfers.
    receive() external payable {
        require(msg.value >= 0.1 ether, "Minimum deposit is 0.1 ETH");

        // Credits the ETH received to the sender's balance.
        balances[msg.sender] += msg.value;
        
        //Emits an event to record the deposit
        emit Deposit(msg.sender, msg.value);
    }

    // Returns the total ETH currently held by the contract.
    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Allows users to withdraw ETH from their recorded balances.
    function withdraw(uint256 amount) public {

        // CHECKS: Validate the withdrawal amount and available balance.
        require(amount > 0, "Amount must be greater than zero");
        require(balances[msg.sender] >= amount, "Insufficient balance");

        // EFFECTS: Update the user's balance before transferring ETH.
        balances[msg.sender] -= amount;

        // INTERACTIONS: Send ETH to the user's address.
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "ETH transfer failed");

        // Emits an event confirming the withdrawal.
        emit Withdrawal(msg.sender, amount);
    }
}
