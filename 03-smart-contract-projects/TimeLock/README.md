
# SimpleTimelock

A smart contract that delays the execution of queued operations, giving users time to review or cancel sensitive actions before they are carried out.

## Features

- **Operation Queuing:** Owner queues operations with a minimum execution delay.
- **Operation Hashing:** Generates unique operation IDs using the target, ETH value, call data, and salt.
- **Delayed Execution:** Operations can only execute after the required delay.
- **Cancellation:** Owner can cancel queued operations.
- **ETH Support:** Contract can receive and send ETH during execution.
- **Events:** Emits events when operations are queued, executed, or cancelled.

## How It Works

1. Owner deploys the contract with a minimum delay.
2. Owner queues an operation specifying its target, value, call data, and salt.
3. The operation receives a unique ID and becomes executable after the delay.
4. Anyone can execute the operation once it is ready.
5. The owner can cancel an operation before execution.

## Security

- Restricts queuing and cancellation to the owner.
- Prevents duplicate operations from being queued simultaneously.
- Enforces the minimum execution delay.
- Deletes queued operations before external calls to reduce reentrancy risks.
- Reverts if the target contract call fails.

## Learning Outcomes

- Timelock mechanisms and delayed execution.
- `keccak256` and operation hashing.
- `abi.encode` and low-level calls.
- Custom errors and events.
- ETH transfers and external contract interactions.
- Checks-Effects-Interactions pattern.

## Status

Completed educational project. Not audited or intended for production use.

## Author:  CipherGuardX


