# DutchAuction

A Dutch auction smart contract built with Solidity. The auction starts at a predetermined price that gradually decreases over time until a buyer purchases the item or the auction expires.

## **Features**

- **Descending Price:** Automatically reduces the price over time.
- **Auction Duration:** Runs for a fixed period of 7 days.
- **Purchase:** Allows buyers to purchase at the current price.
- **Seller Payment:** Transfers the purchase price to the seller.
- **Refunds:** Returns excess ETH to the buyer.
- **Sale Tracking:** Prevents multiple purchases.

## **How It Works**

1. The seller deploys the contract with a starting price and discount rate.
2. The auction starts immediately upon deployment.
3. The price decreases over time.
4. A buyer purchases the item by sending sufficient ETH.
5. The seller receives the current price, and any excess ETH is refunded.

## **Security**

- Validates auction parameters during deployment.
- Prevents purchases after expiration.
- Prevents multiple purchases.
- Marks the item as sold before external calls.
- Checks the success of seller payments and buyer refunds.

## **Learning Outcomes**

- Immutable and constant variables
- Time-based price calculations
- `block.timestamp`
- Payable functions
- ETH transfers using `call()`
- Refund mechanisms
- Checks-Effects-Interactions pattern

## **Status**

Completed educational project. Not audited or intended for production use.

**Author:** **CipherGuardX**
