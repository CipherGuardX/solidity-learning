# MultiSigWallet

A multi-signature Ethereum wallet built with Solidity. It requires approval from multiple authorized owners before executing transactions.

## **Features**

- **Multiple Owners**: Supports multiple authorized wallet owners.
- **Submit Transactions**: Owners can propose ETH transfers.
- **Confirm Transactions**: Owners approve proposed transactions.
- **Confirmation Threshold**: Requires a predefined number of confirmations.
- **Execute Transactions**: Executes approved transactions.
- **Confirmation Tracking**: Prevents an owner from confirming the same transaction twice.

## **How It Works**

1. An owner submits a transaction.
2. Other owners review and confirm it.
3. Once the required number of confirmations is reached, an owner can execute it.

## **Security**

- Validates owner addresses during deployment.
- Prevents duplicate owners.
- Restricts wallet operations to authorized owners.
- Prevents duplicate confirmations.
- Checks the confirmation threshold before execution.
- Marks transactions as executed before making external calls

## **Learning Outcomes**

- Solidity mappings and arrays
- Structs and transaction tracking
- Access control and modifiers
- Multi-signature authorization
- Low-level calls and ETH transfers
- Transaction execution and confirmation logic
- Checks-Effects-Interactions pattern

## **Status**

Completed educational project. Not audited or intended for production use.

**Author:** **CipherGuardX**
