# MyNFT

A custom educational implementation of the ERC-721 non-fungible token standard, built while studying how NFT ownership, approvals, transfers, safe transfers, and metadata work internally.

## Features

- ERC-165 and ERC-721 interface detection.
- NFT ownership and balance tracking.
- Individual token approvals.
- Operator approvals.
- Authorized NFT transfers.
- Safe transfers with `IERC721Receiver` checks.
- Minter-restricted NFT creation.
- Token metadata URI generation using OpenZeppelin's `Strings` utility.

## Key Concepts

- ERC-721 interfaces and events.
- Mappings for ownership, balances, and approvals.
- Function modifiers and access control.
- Internal transfer and minting functions.
- Low-level contract interaction through receiver callbacks.
- Safe NFT transfers and minting.
- Token IDs and metadata URIs.

## Deployment and Testing

1. Compile with Solidity `0.8.20` or a compatible newer compiler.
2. Deploy `MyNFT`. The deployer becomes the minter.
3. Mint an NFT by calling `mint(to, tokenId)`.
4. Check `ownerOf(tokenId)` and `balanceOf(owner)`.
5. Test individual and operator approvals.
6. Test authorized and unauthorized transfers.
7. Test safe transfers to a wallet, a receiver contract, and a contract that does not implement `IERC721Receiver`.
8. Test `supportsInterface()` for ERC-165 and ERC-721.

## Metadata

The `tokenURI` function returns a URL in this format:

`https://example.com/metadata/{tokenId}.json`

The example URL is hardcoded and should be replaced with a real metadata location for an actual NFT collection.

## Status

Completed educational project. Not audited or intended for production use.

This is a learning implementation and is not a complete substitute for a battle-tested ERC-721 implementation such as OpenZeppelin Contracts.
