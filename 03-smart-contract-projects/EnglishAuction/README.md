# EnglishAuction

An Ethereum English auction smart contract built with Solidity. Participants compete by placing increasingly higher ETH bids, and the highest bidder wins when the auction ends.

## **Features**
- **Auction Management:** Seller starts a 7-day auction.
- **Bidding:** Participants compete with increasingly higher ETH bids.
- **Refunds:** Previous highest bidders can withdraw their funds.
- **Winner Payment:** Transfers the winning bid to the seller after the auction ends.
- **Events:** Records important auction activities.

## **How It Works**
1. The seller starts the auction.
2. Participants place ETH bids.
3. Previous highest bidders can withdraw their funds.
4. After 7 days, the auction can be ended and the winning bid is transferred to the seller.

## **Security**
- Restricts auction creation to the seller.
- Prevents the seller from bidding.
- Validates incoming bids.
- Uses a withdrawal mechanism for refunds.
- Updates withdrawal balances before external calls.
- Prevents the auction from being ended more than once.

## **Learning Outcomes**
- Payable functions
- Solidity mappings and state variables
- Events and transaction logs
- Time-based conditions
- ETH transfers using `call()`
- Refund mechanisms
- Checks-Effects-Interactions pattern

## **Status**
Completed educational project. Not audited or intended for production use.

**Author:** **CipherGuardX**
