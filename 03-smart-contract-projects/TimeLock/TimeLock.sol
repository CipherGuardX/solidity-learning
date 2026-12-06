
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleTimelock {
    address public owner;
    uint256 public immutable minDelay;

    // Stores each queued operation's execution timestamp.
    mapping(bytes32 => uint256) public queued;

    // Custom errors
    error NotOwner();
    error InvalidDelay();
    error OperationAlreadyQueued(bytes32 operationId);
    error OperationNotQueued(bytes32 operationId);
    error OperationNotReady(uint256 readyAt);
    error ExecutionFailed();

    // Operation lifecycle events
    event Queued(
        bytes32 indexed operationId,
        address indexed target,
        uint256 value,
        uint256 readyAt
    );

    event Executed(bytes32 indexed operationId);
    event Cancelled(bytes32 indexed operationId);

    // Restricts certain functions to the owner.
    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    constructor(uint256 _minDelay) {
        if (_minDelay == 0) revert InvalidDelay();

        owner = msg.sender;
        minDelay = _minDelay;
    }

    // Allows the contract to receive ETH.
    receive() external payable {}

    // Creates a unique ID for an operation.
    function hashOperation(
        address target,
        uint256 value,
        bytes memory data,
        bytes32 salt
    ) public pure returns (bytes32) {
        return keccak256(
            abi.encode(target, value, data, salt)
        );
    }

    // Queues an operation for execution after the minimum delay.
    function queue(
        address target,
        uint256 value,
        bytes calldata data,
        bytes32 salt
    ) external onlyOwner returns (bytes32 operationId) {
        operationId = hashOperation(target, value, data, salt);

        if (queued[operationId] != 0) {
            revert OperationAlreadyQueued(operationId);
        }

        uint256 readyAt = block.timestamp + minDelay;

        queued[operationId] = readyAt;

        emit Queued(operationId, target, value, readyAt);
    }

    // Executes an operation once its delay has passed.
    function execute(
        address target,
        uint256 value,
        bytes calldata data,
        bytes32 salt
    ) external returns (bytes memory result) {
        bytes32 operationId =
            hashOperation(target, value, data, salt);

        uint256 readyAt = queued[operationId];

        if (readyAt == 0) {
            revert OperationNotQueued(operationId);
        }

        if (block.timestamp < readyAt) {
            revert OperationNotReady(readyAt);
        }

        // Remove the operation before the external call.
        delete queued[operationId];

        // Calls the target contract with the specified ETH and calldata.
        (bool success, bytes memory returnData) =
            target.call{value: value}(data);

        if (!success) revert ExecutionFailed();

        emit Executed(operationId);

        return returnData;
    }

    // Allows the owner to cancel a queued operation.
    function cancel(bytes32 operationId) external onlyOwner {
        if (queued[operationId] == 0) {
            revert OperationNotQueued(operationId);
        }

        delete queued[operationId];

        emit Cancelled(operationId);
    }
}
