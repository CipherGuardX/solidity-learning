
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {

    function transfer(
        address to,
        uint256 amount
    ) external returns (bool);

    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) external returns (bool);
}

contract CrowdFund {

    // Stores the details of each crowdfunding campaign.
    struct Campaign {
        address creator;
        uint256 goal;
        uint256 pledged;
        uint256 startAt;
        uint256 endAt;
        bool claimed;
    }

    IERC20 public immutable token;

    uint256 public count;

    // Maps campaign IDs to their campaign details.
    mapping(uint256 => Campaign) public campaigns;

    // Tracks how much each user has pledged to each campaign.
    mapping(uint256 => mapping(address => uint256))
        public pledgedAmount;

    // Campaign and contribution events.
    event Launch(
        uint256 id,
        address creator,
        uint256 goal,
        uint256 startAt,
        uint256 endAt
    );

    event Cancel(uint256 id);

    event Pledge(
        uint256 indexed id,
        address indexed caller,
        uint256 amount
    );

    event Unpledge(
        uint256 indexed id,
        address indexed caller,
        uint256 amount
    );

    event Claim(uint256 id);

    event Refund(
        uint256 indexed id,
        address indexed caller,
        uint256 amount
    );

    constructor(address _token) {
        require(_token != address(0), "Invalid token address");

        token = IERC20(_token);
    }

    // Creates a campaign with a specified goal and duration.
    function launch(
        uint256 goal,
        uint256 startAt,
        uint256 endAt
    ) external {

        require(goal > 0, "Goal must be positive");

        require(startAt > block.timestamp, "Start must be in future");

        require(endAt > startAt, "Invalid end time");

        require(
            endAt <= startAt + 90 days,
            "Campaign cannot exceed 90 days"
        );

        count++;

        campaigns[count] = Campaign({
            creator: msg.sender,
            goal: goal,
            pledged: 0,
            startAt: startAt,
            endAt: endAt,
            claimed: false
        });

        emit Launch(
            count,
            msg.sender,
            goal,
            startAt,
            endAt
        );
    }

    // Allows the creator to cancel a campaign before it starts.
    function cancel(uint256 id) external {

        Campaign memory campaign = campaigns[id];

        require(
            campaign.creator == msg.sender,
            "Not campaign creator"
        );

        require(
            block.timestamp < campaign.startAt,
            "Campaign already started"
        );

        delete campaigns[id];

        emit Cancel(id);
    }

    // Accepts token contributions during an active campaign.
    function pledge(
        uint256 id,
        uint256 amount
    ) external {

        Campaign storage campaign = campaigns[id];

        require(
            block.timestamp >= campaign.startAt,
            "Campaign has not started"
        );

        require(
            block.timestamp <= campaign.endAt,
            "Campaign has ended"
        );

        require(amount > 0, "Amount must be positive");

        campaign.pledged += amount;

        pledgedAmount[id][msg.sender] += amount;

        require(
            token.transferFrom(
                msg.sender,
                address(this),
                amount
            ),
            "Token transfer failed"
        );

        emit Pledge(id, msg.sender, amount);
    }

    // Allows contributors to withdraw their pledges before the campaign ends.
    function unpledge(
        uint256 id,
        uint256 amount
    ) external {

        Campaign storage campaign = campaigns[id];

        require(
            block.timestamp >= campaign.startAt &&
            block.timestamp <= campaign.endAt,
            "Campaign not active"
        );

        require(
            pledgedAmount[id][msg.sender] >= amount,
            "Insufficient pledged amount"
        );

        campaign.pledged -= amount;

        pledgedAmount[id][msg.sender] -= amount;

        require(
            token.transfer(msg.sender, amount),
            "Token transfer failed"
        );

        emit Unpledge(id, msg.sender, amount);
    }

    // Allows the creator to claim funds if the campaign reaches its goal.
    function claim(uint256 id) external {

        Campaign storage campaign = campaigns[id];

        require(
            campaign.creator == msg.sender,
            "Not campaign creator"
        );

        require(
            block.timestamp > campaign.endAt,
            "Campaign has not ended"
        );

        require(
            campaign.pledged >= campaign.goal,
            "Campaign did not reach goal"
        );

        require(!campaign.claimed, "Already claimed");

        campaign.claimed = true;

        require(
            token.transfer(
                campaign.creator,
                campaign.pledged
            ),
            "Token transfer failed"
        );

        emit Claim(id);
    }

    // Allows contributors to recover their pledges if the goal is not reached.
    function refund(uint256 id) external {

        Campaign storage campaign = campaigns[id];

        require(
            block.timestamp > campaign.endAt,
            "Campaign has not ended"
        );

        require(
            campaign.pledged < campaign.goal,
            "Campaign reached its goal"
        );

        uint256 bal = pledgedAmount[id][msg.sender];

        require(bal > 0, "Nothing to refund");

        pledgedAmount[id][msg.sender] = 0;

        require(
            token.transfer(msg.sender, bal),
            "Token transfer failed"
        );

        emit Refund(id, msg.sender, bal);
    }
}
