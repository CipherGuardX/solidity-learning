// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract StructsAndEnums {

    enum Priority {
        Low,
        Medium,
        High
    }

    struct Task {
        string description;
        bool completed;
        Priority priority;
    }

    mapping(uint256 => Task) public tasks;

    uint256 public nextTaskId;

    // Create a task
    function createTask(
        string calldata _description,
        Priority _priority
    ) external {
        tasks[nextTaskId] = Task({
            description: _description,
            completed: false,
            priority: _priority
        });

        nextTaskId++;
    }

    // Mark a task as completed
    function completeTask(uint256 taskId) external {
        tasks[taskId].completed = true;
    }

    // Update task priority
    function updatePriority(
        uint256 taskId,
        Priority _priority
    ) external {
        tasks[taskId].priority = _priority;
    }

    // Read a complete task
    function getTask(uint256 taskId)
        external
        view
        returns (Task memory)
    {
        return tasks[taskId];
    }
}
