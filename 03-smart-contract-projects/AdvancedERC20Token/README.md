
# AdvancedToken

A custom ERC20-style token contract implementing token transfers, minting, burning, spending approvals, ownership management, and emergency pause controls.

## Features

- **Token Transfers:** Supports direct and allowance-based transfers.
- **Minting:** Owner can create additional tokens.
- **Burning:** Users can destroy their own tokens or approved tokens.
- **Allowance Management:** Supports approvals and allowance adjustments.
- **Emergency Controls:** Owner can pause and unpause token operations.
- **Ownership Management:** Supports ownership transfer and renunciation.

## How It Works

1. Deploy the contract with an initial token supply.
2. The deployer becomes the owner and receives the initial supply.
3. Users can transfer tokens and approve other addresses to spend on their behalf.
4. The owner can mint additional tokens and control emergency pause functionality.
5. Token holders can burn their tokens or authorize another address to burn them.

## Security

- Restricts minting and administrative controls to the owner.
- Prevents transfers to and from the zero address.
- Uses checked arithmetic for balances, supply, and allowances.
- Enforces allowance limits on delegated transfers and burns.
- Includes emergency pause functionality.

## Learning Outcomes

- ERC20 token mechanics.
- Mappings and nested mappings.
- Allowances and delegated transfers.
- Minting and burning.
- Custom access control.
- Emergency pause mechanisms.
- Ownership management and token supply accounting.

## Status

Completed educational project. Not audited or intended for production use.

## Author: **CipherGuardX**


