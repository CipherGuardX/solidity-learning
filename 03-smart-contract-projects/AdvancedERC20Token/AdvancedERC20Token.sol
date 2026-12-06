
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AdvancedToken {

    // Token metadata and supply.
    string public name = "Advanced Test Token";
    string public symbol = "ATT";
    uint8 public constant decimals = 18;

    uint256 public totalSupply;

    // Access control and emergency state.
    address public owner;
    bool public paused;

    // Tracks token balances and approved spending limits.
    mapping(address => uint256) public balanceOf;

    mapping(address => mapping(address => uint256))
        public allowance;

    // ERC20 and administrative events.
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );

    event Approval(
        address indexed owner,
        address indexed spender,
        uint256 value
    );

    event OwnershipTransferred(
        address indexed previousOwner,
        address indexed newOwner
    );

    event Paused(address account);
    event Unpaused(address account);

    // Restricts functions to the contract owner.
    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    // Blocks token operations while the contract is paused.
    modifier whenNotPaused() {
        require(!paused, "Token is paused");
        _;
    }

    constructor(uint256 initialSupply) {
        owner = msg.sender;

        // Convert whole tokens into their smallest units.
        _mint(msg.sender, initialSupply * 10 ** uint256(decimals));
    }

    // Handles balance updates and emits the transfer event.
    function _transfer(
        address from,
        address to,
        uint256 amount
    ) internal {
        require(from != address(0), "Invalid sender");
        require(to != address(0), "Invalid recipient");

        balanceOf[from] -= amount;
        balanceOf[to] += amount;

        emit Transfer(from, to, amount);
    }

    // Transfers tokens from the caller to another address.
    function transfer(
        address to,
        uint256 amount
    ) public whenNotPaused returns (bool) {
        _transfer(msg.sender, to, amount);
        return true;
    }

    // Approves another address to spend the caller's tokens.
    function approve(
        address spender,
        uint256 amount
    ) public whenNotPaused returns (bool) {
        require(spender != address(0), "Invalid spender");

        allowance[msg.sender][spender] = amount;

        emit Approval(msg.sender, spender, amount);
        return true;
    }

    // Transfers tokens using an existing allowance.
    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) public whenNotPaused returns (bool) {
        uint256 allowed = allowance[from][msg.sender];

        require(allowed >= amount, "Allowance exceeded");

        allowance[from][msg.sender] = allowed - amount;

        _transfer(from, to, amount);

        emit Approval(
            from,
            msg.sender,
            allowance[from][msg.sender]
        );

        return true;
    }

    // Creates new tokens and adds them to the recipient's balance.
    function _mint(address to, uint256 amount) internal {
        require(to != address(0), "Invalid recipient");

        totalSupply += amount;
        balanceOf[to] += amount;

        emit Transfer(address(0), to, amount);
    }

    // Allows the owner to create additional tokens.
    function mint(
        address to,
        uint256 amount
    ) public onlyOwner whenNotPaused {
        _mint(to, amount);
    }

    // Destroys tokens and reduces the total supply.
    function _burn(address from, uint256 amount) internal {
        require(from != address(0), "Invalid sender");
        require(balanceOf[from] >= amount, "Insufficient balance");

        balanceOf[from] -= amount;
        totalSupply -= amount;

        emit Transfer(from, address(0), amount);
    }

    // Allows users to burn their own tokens.
    function burn(uint256 amount) public whenNotPaused {
        _burn(msg.sender, amount);
    }

    // Burns tokens using an existing allowance.
    function burnFrom(
        address account,
        uint256 amount
    ) public whenNotPaused {
        uint256 allowed = allowance[account][msg.sender];

        require(allowed >= amount, "Allowance exceeded");

        allowance[account][msg.sender] = allowed - amount;

        _burn(account, amount);
    }

    // Allows users to adjust an existing allowance.
    function increaseAllowance(
        address spender,
        uint256 addedValue
    ) public whenNotPaused returns (bool) {
        allowance[msg.sender][spender] += addedValue;

        emit Approval(
            msg.sender,
            spender,
            allowance[msg.sender][spender]
        );

        return true;
    }

    function decreaseAllowance(
        address spender,
        uint256 subtractedValue
    ) public whenNotPaused returns (bool) {
        uint256 current = allowance[msg.sender][spender];

        require(current >= subtractedValue, "Below zero");

        allowance[msg.sender][spender] = current - subtractedValue;

        emit Approval(
            msg.sender,
            spender,
            allowance[msg.sender][spender]
        );

        return true;
    }

    // Emergency controls for stopping and restoring token operations.
    function pause() public onlyOwner {
        require(!paused, "Already paused");

        paused = true;
        emit Paused(msg.sender);
    }

    function unpause() public onlyOwner {
        require(paused, "Not paused");

        paused = false;
        emit Unpaused(msg.sender);
    }

    // Transfers or permanently renounces administrative ownership.
    function transferOwnership(
        address newOwner
    ) public onlyOwner {
        require(newOwner != address(0), "Invalid owner");

        address previousOwner = owner;
        owner = newOwner;

        emit OwnershipTransferred(previousOwner, newOwner);
    }

    function renounceOwnership() public onlyOwner {
        address previousOwner = owner;
        owner = address(0);

        emit OwnershipTransferred(previousOwner, address(0));
    }
}
