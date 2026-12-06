# MultiSigWallet

A multi-signature wallet smart contract built with Solidity. It requires multiple owner confirmations before executing transactions.

## **Features**

- **Multiple Owners:** Supports multiple wallet owners.
- **Submit Transactions:** Owners can propose transactions.
- **Confirm Transactions:** Owners approve proposed transactions.
- **Execute Transactions:** Transactions execute after reaching the required confirmation threshold.
- **Confirmation Tracking:** Tracks which owners have confirmed each transaction.

## **How It Works**

1. An owner submits a transaction.
2. Other owners review and confirm it.
3. Once the required number of confirmations is reached, an owner can execute it.

## **Security**

- Restricts wallet operations to authorized owners.
- Prevents owners from confirming the same transaction more than once.
- Requires the confirmation threshold before execution.
- Checks whether external calls succeed.

## **Learning Outcomes**

- Solidity mappings and arrays
- Structs and transaction tracking
- Access control and modifiers
- Multi-signature authorization
- Low-level calls and ETH transfers
- Transaction execution and confirmation logic

## **Status**

Completed educational project. Not audited or intended for production use.

**Author:** CipherGuardX
