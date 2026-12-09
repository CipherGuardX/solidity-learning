# Constant Sum AMM

I built this project to understand how a simple automated market maker manages two ERC20 tokens, handles swaps, and accounts for liquidity providers.

The contract uses a **constant-sum model**: one token is exchanged for the other at a fixed 1:1 rate.

## What I learned

- Working with an ERC20 interface and token transfers.
- Tracking the reserves held by a liquidity pool.
- Swapping between two supported tokens.
- Adding and removing liquidity.
- Calculating and tracking liquidity provider shares.
- Updating pool reserves after swaps and withdrawals.
- Understanding how constant-sum AMMs differ from constant-product AMMs.

## How it works

The pool accepts two ERC20 tokens. Liquidity providers deposit both tokens and receive shares that represent their portion of the pool. They can later return those shares to withdraw their proportional amounts of both tokens.

Swaps use a fixed 1:1 exchange rate: the amount of output tokens is equal to the amount of input tokens received by the pool. The swap is only possible when the pool has enough of the output token.

This is a simplified model. It does not include trading fees or price impact.

## Main functions

- `addLiquidity()` — deposits both tokens and issues liquidity shares.
- `removeLiquidity()` — burns shares and returns proportional reserves.
- `swap()` — exchanges one supported token for the other.
- `getShares()` — returns a user's liquidity shares.
- `getReserves()` — returns the pool's recorded reserves.

## Important limitations

This is an educational implementation, not a production-ready AMM. It does not include reentrancy protection, fee handling, slippage controls, or protections for unusual ERC20 token behaviours. Constant-sum pricing can also leave the pool without one of its tokens when demand is one-sided.

## Project status

Completed educational project. Not audited or intended for production use.
