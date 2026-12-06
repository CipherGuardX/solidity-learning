
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MultiSigWallet {

    // Stores the details of each proposed transaction.
    struct Transaction {
        address to;
        uint256 value;
        bool executed;
        uint256 numConfirmations;
    }

    // Wallet owners and their authorization status.
    address[] public owners;
    mapping(address => bool) public isOwner;

    // Minimum number of confirmations required to execute a transaction.
    uint256 public required;

    Transaction[] public transactions;

    // Tracks whether an owner has confirmed a specific transaction.
    mapping(uint256 => mapping(address => bool)) public isConfirmed;

    // Events
    event SubmitTransaction(
        uint256 indexed txIndex,
        address indexed to,
        uint256 value
    );

    event ConfirmTransaction(
        uint256 indexed txIndex,
        address indexed owner
    );

    event ExecuteTransaction(uint256 indexed txIndex);

    // Initializes wallet owners and the required confirmation threshold.
    constructor(address[] memory _owners, uint256 _required) {

        require(_owners.length > 0, "Owners required");

        require(
            _required > 0 && _required <= _owners.length,
            "Invalid requirement"
        );

        // Register each owner, rejecting zero and duplicate addresses.
        for (uint256 i = 0; i < _owners.length; i++) {

            address owner = _owners[i];

            require(owner != address(0), "Invalid owner");
            require(!isOwner[owner], "Duplicate owner");

            owners.push(owner);
            isOwner[owner] = true;
        }

        required = _required;
    }

    // Allows the wallet to receive ETH.
    receive() external payable {}

    // Allows an owner to propose a transaction.
    function submitTransaction(
        address to,
        uint256 value
    ) public {
        require(isOwner[msg.sender], "Not an owner");

        uint256 txIndex = transactions.length;

        transactions.push(
            Transaction({
                to: to,
                value: value,
                executed: false,
                numConfirmations: 0
            })
        );

        emit SubmitTransaction(txIndex, to, value);
    }

    // Allows an owner to approve a proposed transaction.
    function confirmTransaction(uint256 _txIndex) public {

        require(isOwner[msg.sender], "Not an owner");

        require(
            _txIndex < transactions.length,
            "Transaction does not exist"
        );

        Transaction storage transaction = transactions[_txIndex];

        require(!transaction.executed, "Already executed");

        require(
            !isConfirmed[_txIndex][msg.sender],
            "Already confirmed"
        );

        isConfirmed[_txIndex][msg.sender] = true;

        transaction.numConfirmations++;

        emit ConfirmTransaction(_txIndex, msg.sender);
    }

    // Executes a transaction once it has enough owner confirmations.
    function executeTransaction(uint256 _txIndex) public {

        require(isOwner[msg.sender], "Not an owner");

        require(
            _txIndex < transactions.length,
            "Transaction does not exist"
        );

        Transaction storage transaction = transactions[_txIndex];

        require(!transaction.executed, "Already executed");

        require(
            transaction.numConfirmations >= required,
            "Not enough confirmations"
        );

        // EFFECTS: Mark as executed before interacting with the recipient.
        transaction.executed = true;

        // INTERACTIONS: Transfer ETH to the recipient.
        (bool success, ) = transaction.to.call{
            value: transaction.value
        }("");

        require(success, "Transaction failed");

        emit ExecuteTransaction(_txIndex);
    }
}
