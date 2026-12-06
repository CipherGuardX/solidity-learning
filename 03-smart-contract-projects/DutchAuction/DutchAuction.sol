
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DutchAuction {
    address public immutable seller;

    uint256 public immutable startingPrice;
    uint256 public immutable discountRate;

    uint256 public constant DURATION = 7 days;

    uint256 public immutable startAt;
    uint256 public immutable expiresAt;

    bool public sold;

    // Initializes the auction parameters and time limits.
    constructor(
        uint256 _startingPrice,
        uint256 _discountRate
    ) {
        require(
            _startingPrice >= _discountRate * DURATION,
            "Starting price too low"
        );

        seller = msg.sender;
        startingPrice = _startingPrice;
        discountRate = _discountRate;

        startAt = block.timestamp;
        expiresAt = block.timestamp + DURATION;
    }

    // Calculates the current auction price based on elapsed time.
    function getPrice() public view returns (uint256) {
        if (block.timestamp >= expiresAt) {
            return 0;
        }

        uint256 elapsed = block.timestamp - startAt;

        uint256 discount = discountRate * elapsed;

        return startingPrice - discount;
    }

    // Allows a buyer to purchase the item at the current price.
    function buy() external payable {
        require(!sold, "Item already sold");
        require(block.timestamp < expiresAt, "Auction expired");

        uint256 price = getPrice();

        require(msg.value >= price, "Not enough ETH");

        // EFFECTS: Mark the item as sold before external calls.
        sold = true;

        // INTERACTIONS: Transfer the purchase price to the seller.
        (bool success, ) = payable(seller).call{value: price}("");
        require(success, "Payment failed");

        // Refund any ETH sent above the current auction price.
        uint256 refund = msg.value - price;

        if (refund > 0) {
            (bool refundSuccess, ) = payable(msg.sender).call{
                value: refund
            }("");
            require(refundSuccess, "Refund failed");
        }
    }
}
