# CrowdFund

A Solidity-based crowdfunding smart contract that allows users to create campaigns, contribute ERC20 tokens, and withdraw funds depending on whether the campaign reaches its funding goal.

## **Features**
- Create campaigns with funding goals and deadlines.
- Cancel campaigns before they start.
- Pledge and withdraw contributions during active campaigns.
- Allow creators to claim funds from successful campaigns.
- Allow contributors to receive refunds from unsuccessful campaigns.

## **How It Works**
Campaign creators set a funding goal and campaign duration. Contributors pledge ERC20 tokens during the active period. Once the campaign ends, the creator can claim the funds if the goal is reached; otherwise, contributors can reclaim their pledges.

## **Security**
- Validates campaign goals, dates, and token addresses.
- Restricts campaign cancellation and fund claims to the creator.
- Updates accounting before outgoing token transfers.
- Uses token transfer checks to handle failed transactions.

## **Learning Outcomes**
- ERC20 token interactions and allowances.
- Nested mappings and structs.
- Time-based campaign conditions.
- Token accounting and refund mechanisms.
- Checks-Effects-Interactions pattern.

## **Status**
Completed educational project. Not audited or intended for production use.

## **Author**: **CipherGuardX**
