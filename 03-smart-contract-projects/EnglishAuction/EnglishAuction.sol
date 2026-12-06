
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EnglishAuction {

    // Address that receives the winning bid
    address payable public immutable seller;

    uint256 public constant DURATION = 7 days;

    uint256 public endAt;

    bool public started;
    bool public ended;

    address public highestBidder;
    uint256 public highestBid;

    // Stores refundable bids for previous highest bidders
    mapping(address => uint256) public bids;

    event AuctionStarted(uint256 endAt);

    event BidPlaced(
        address indexed bidder,
        uint256 amount
    );

    event Withdrawal(
        address indexed bidder,
        uint256 amount
    );

    event AuctionEnded(
        address indexed winner,
        uint256 amount
    );

    constructor() {
        seller = payable(msg.sender);
    }

    // Starts the auction and sets its end time
    function start() external {
        require(msg.sender == seller, "Not the seller");
        require(!started, "Auction already started");

        started = true;
        endAt = block.timestamp + DURATION;

        emit AuctionStarted(endAt);
    }

    // Places a bid and moves the previous highest bid into the refund balance
    function bid() external payable {
        require(started, "Auction not started");
        require(!ended, "Auction already ended");
        require(block.timestamp < endAt, "Auction expired");
        require(msg.sender != seller, "Seller cannot bid");
        require(msg.value > highestBid, "Bid too low");

        if (highestBidder != address(0)) {
            bids[highestBidder] += highestBid;
        }

        highestBidder = msg.sender;
        highestBid = msg.value;

        emit BidPlaced(msg.sender, msg.value);
    }

    // Withdraws a previous highest bidder's refundable balance
    function withdraw() external {
        uint256 amount = bids[msg.sender];

        require(amount > 0, "Nothing to withdraw");

        bids[msg.sender] = 0;

        (bool success, ) = payable(msg.sender).call{value: amount}("");

        require(success, "Withdrawal failed");

        emit Withdrawal(msg.sender, amount);
    }

    // Ends the auction and transfers the winning bid to the seller
    function end() external {
        require(started, "Auction not started");
        require(block.timestamp >= endAt, "Auction still active");
        require(!ended, "Auction already ended");

        ended = true;

        if (highestBid > 0) {
            (bool success, ) = seller.call{value: highestBid}("");

            require(success, "Payment to seller failed");
        }

        emit AuctionEnded(highestBidder, highestBid);
    }
}
