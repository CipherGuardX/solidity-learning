# MiniBank

A simple Ethereum banking smart contract developed using Solidity. MiniBank allows users to deposit ETH, maintain individual account balances, check the contract's ETH holdings, and withdraw their deposited funds.

## Features
- ETH deposits with a minimum deposit requirement of 0.1 ETH.
- Individual user balance tracking using mappings.
- Direct ETH transfers supported through the receive() function.
- Contract balance inspection.
- User withdrawals with balance validation.
- Deposit and withdrawal events.
- Checks-Effects-Interactions (CEI) pattern in withdrawal logic.

## Security
- Implements the Checks-Effects-Interactions (CEI) pattern during withdrawals.
- Updates the user's balance before making an external ETH transfer.
- Checks whether the ETH transfer succeeds and reverts if it fails.

## Learning Outcomes
- Solidity mappings and state variables
- Payable functions and receiving ETH
- Events and blockchain transaction logs
- ETH transfers using call()
- Checks-Effects-Interactions (CEI) pattern


## Status
Completed educational project. Not audited or intended for production use.

## Author: CipherGuardX
