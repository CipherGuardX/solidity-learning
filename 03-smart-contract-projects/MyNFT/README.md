# MyNFT

I built this contract to get a better understanding of what happens behind an NFT. Instead of relying on an existing ERC-721 implementation, I wrote the main pieces myself so I could work through ownership, approvals, transfers, and safe transfers in Solidity.

The contract follows the core ERC-721 interface and uses OpenZeppelin's `Strings` library to build token metadata URLs.

## What the contract can do

- Keep track of who owns each NFT and how many NFTs an address holds.
- Let an owner approve another address to transfer a specific token.
- Let an owner approve an operator to manage all of their NFTs.
- Transfer NFTs between addresses.
- Safely transfer or mint an NFT to a contract by checking its `onERC721Received` response.
- Restrict minting to the address that deployed the contract.
- Build a metadata URL from a token ID.

## Trying it in Remix

Compile with Solidity `0.8.20` or a compatible newer version. The contract imports OpenZeppelin's `Strings.sol`, so make sure that dependency is available in Remix.

1. Deploy `MyNFT`. The account that deploys it becomes the minter.
2. Mint token ID `1` to an address you control.
3. Call `ownerOf(1)` and `balanceOf(address)` to check ownership and balances.
4. Try `approve` and `setApprovalForAll` from different accounts.
5. Transfer the NFT as its owner, approved address, and approved operator.
6. Try a safe transfer to a contract that implements `IERC721Receiver`, then to one that does not.
7. Check `supportsInterface()` for the ERC-165 and ERC-721 interface IDs.
8. Call `tokenURI(1)` to see the metadata URL generated for the token.

## Metadata

For now, `tokenURI` uses a hardcoded example base URL:

`https://example.com/metadata/{tokenId}.json`

That means token ID `1` produces `https://example.com/metadata/1.json`. The URL is only a placeholder; a real collection would need its own metadata hosted at a working location.

## What I took away

Building this helped me connect the ERC-721 standard to the Solidity code behind it: mappings store ownership and approvals, events announce changes, and the receiver callback helps prevent NFTs from being sent to contracts that cannot handle them.

This is a learning project, not an audited or production-ready NFT contract. For real deployments, I would use a well-tested implementation such as OpenZeppelin Contracts.
