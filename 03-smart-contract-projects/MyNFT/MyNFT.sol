// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/Strings.sol";

// ERC165 interface detection.
interface IERC165 {
    function supportsInterface(bytes4 interfaceId)
        external
        view
        returns (bool);
}

// Core ERC721 functions and events.
interface IERC721 is IERC165 {
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 indexed tokenId
    );

    event Approval(
        address indexed owner,
        address indexed approved,
        uint256 indexed tokenId
    );

    event ApprovalForAll(
        address indexed owner,
        address indexed operator,
        bool approved
    );

    function balanceOf(address owner)
        external
        view
        returns (uint256);

    function ownerOf(uint256 tokenId)
        external
        view
        returns (address);

    function approve(address to, uint256 tokenId) external;

    function getApproved(uint256 tokenId)
        external
        view
        returns (address);

    function setApprovalForAll(address operator, bool approved)
        external;

    function isApprovedForAll(address owner, address operator)
        external
        view
        returns (bool);

    function transferFrom(address from, address to, uint256 tokenId)
        external;

    function safeTransferFrom(
        address from,
        address to,
        uint256 tokenId
    ) external;

    function safeTransferFrom(
        address from,
        address to,
        uint256 tokenId,
        bytes calldata data
    ) external;
}

// Contracts receiving safe NFT transfers must implement this interface.
interface IERC721Receiver {
    function onERC721Received(
        address operator,
        address from,
        uint256 tokenId,
        bytes calldata data
    ) external returns (bytes4);
}

contract MyNFT is IERC721 {
    using Strings for uint256;

    address public immutable minter;

    // NFT ownership and approval records.
    mapping(uint256 => address) private _owners;
    mapping(address => uint256) private _balances;
    mapping(uint256 => address) private _tokenApprovals;
    mapping(address => mapping(address => bool))
        private _operatorApprovals;

    constructor() {
        minter = msg.sender;
    }

    modifier onlyMinter() {
        require(msg.sender == minter, "Not the minter");
        _;
    }

    // Reports the interfaces supported by this contract.
    function supportsInterface(bytes4 interfaceId)
        public
        pure
        override
        returns (bool)
    {
        return
            interfaceId == type(IERC165).interfaceId ||
            interfaceId == type(IERC721).interfaceId;
    }

    // Returns the number of NFTs owned by an address.
    function balanceOf(address owner)
        public
        view
        override
        returns (uint256)
    {
        require(owner != address(0), "Zero address");
        return _balances[owner];
    }

    // Returns the owner of an existing token ID.
    function ownerOf(uint256 tokenId)
        public
        view
        override
        returns (address)
    {
        address owner = _owners[tokenId];
        require(owner != address(0), "NFT does not exist");
        return owner;
    }

    // Grants one address permission to transfer a specific NFT.
    function approve(address to, uint256 tokenId)
        external
        override
    {
        address owner = ownerOf(tokenId);

        require(to != owner, "Approval to owner");
        require(
            msg.sender == owner ||
            isApprovedForAll(owner, msg.sender),
            "Not authorized"
        );

        _tokenApprovals[tokenId] = to;

        emit Approval(owner, to, tokenId);
    }

    // Returns the address approved for a specific NFT.
    function getApproved(uint256 tokenId)
        public
        view
        override
        returns (address)
    {
        ownerOf(tokenId);
        return _tokenApprovals[tokenId];
    }

    // Grants or revokes operator permission for all caller-owned NFTs.
    function setApprovalForAll(address operator, bool approved)
        external
        override
    {
        require(operator != msg.sender, "Approve yourself");

        _operatorApprovals[msg.sender][operator] = approved;

        emit ApprovalForAll(msg.sender, operator, approved);
    }

    // Checks whether an operator can manage all NFTs of an owner.
    function isApprovedForAll(address owner, address operator)
        public
        view
        override
        returns (bool)
    {
        return _operatorApprovals[owner][operator];
    }

    // Checks ownership, token approval, or operator approval.
    function _isApprovedOrOwner(address spender, uint256 tokenId)
        internal
        view
        returns (bool)
    {
        address owner = ownerOf(tokenId);

        return (
            spender == owner ||
            getApproved(tokenId) == spender ||
            isApprovedForAll(owner, spender)
        );
    }

    // Transfers an NFT without checking whether a contract recipient can receive it.
    function transferFrom(
        address from,
        address to,
        uint256 tokenId
    ) external override {
        require(
            _isApprovedOrOwner(msg.sender, tokenId),
            "Not authorized"
        );

        _transfer(from, to, tokenId);
    }

    // Safe transfer overload with no additional data.
    function safeTransferFrom(
        address from,
        address to,
        uint256 tokenId
    ) external override {
        safeTransferFrom(from, to, tokenId, "");
    }

    // Safe transfer overload that forwards optional data to the receiver.
    function safeTransferFrom(
        address from,
        address to,
        uint256 tokenId,
        bytes memory data
    ) public override {
        require(
            _isApprovedOrOwner(msg.sender, tokenId),
            "Not authorized"
        );

        _safeTransfer(from, to, tokenId, data);
    }

    // Updates ownership, then verifies contract recipients.
    function _safeTransfer(
        address from,
        address to,
        uint256 tokenId,
        bytes memory data
    ) internal {
        _transfer(from, to, tokenId);

        require(
            _checkOnERC721Received(from, to, tokenId, data),
            "Unsafe recipient"
        );
    }

    // Updates balances and ownership, and clears the previous token approval.
    function _transfer(
        address from,
        address to,
        uint256 tokenId
    ) internal {
        address owner = ownerOf(tokenId);

        require(owner == from, "Incorrect owner");
        require(to != address(0), "Transfer to zero address");

        delete _tokenApprovals[tokenId];

        _balances[from] -= 1;
        _balances[to] += 1;
        _owners[tokenId] = to;

        emit Transfer(from, to, tokenId);
    }

    // Calls the receiver hook when the recipient is a contract.
    function _checkOnERC721Received(
        address from,
        address to,
        uint256 tokenId,
        bytes memory data
    ) private returns (bool) {
        if (to.code.length == 0) {
            return true;
        }

        try IERC721Receiver(to).onERC721Received(
            msg.sender,
            from,
            tokenId,
            data
        ) returns (bytes4 response) {
            return response == IERC721Receiver.onERC721Received.selector;
        } catch {
            return false;
        }
    }

    // Only the original deployer can mint new NFTs.
    function mint(address to, uint256 tokenId)
        external
        onlyMinter
    {
        _safeMint(to, tokenId, "");
    }

    // Mints an NFT and checks contract recipients.
    function _safeMint(
        address to,
        uint256 tokenId,
        bytes memory data
    ) internal {
        _mint(to, tokenId);

        require(
            _checkOnERC721Received(address(0), to, tokenId, data),
            "Unsafe recipient"
        );
    }

    // Creates a token and records its initial ownership.
    function _mint(address to, uint256 tokenId) internal {
        require(to != address(0), "Mint to zero address");
        require(_owners[tokenId] == address(0), "Already minted");

        _balances[to] += 1;
        _owners[tokenId] = to;

        emit Transfer(address(0), to, tokenId);
    }

    // Builds the metadata URL for an existing token ID.
    function tokenURI(uint256 tokenId)
        public
        view
        returns (string memory)
    {
        ownerOf(tokenId);

        return string(
            abi.encodePacked(
                "https://example.com/metadata/",
                tokenId.toString(),
                ".json"
            )
        );
    }
}