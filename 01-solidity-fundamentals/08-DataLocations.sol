// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DataLocations {

    struct Profile {
        string name;
        uint256 age;
    }

    mapping(address => Profile) public profiles;

    // Calldata input and storage update
    function createProfile(
        string calldata _name,
        uint256 _age
    ) external {
        Profile storage profile = profiles[msg.sender];

        profile.name = _name;
        profile.age = _age;
    }

    // Storage reference
    function updateAge(uint256 _age) external {
        Profile storage profile = profiles[msg.sender];
        profile.age = _age;
    }

    // Memory copy
    function getProfile(address user)
        external
        view
        returns (Profile memory)
    {
        Profile memory profile = profiles[user];
        return profile;
    }

    // Memory array
    function createArray(uint256 size)
        external
        pure
        returns (uint256[] memory numbers)
    {
        numbers = new uint256[](size);

        for (uint256 i = 0; i < size; i++) {
            numbers[i] = i + 1;
        }
    }

    // Calldata array
    function sumValues(uint256[] calldata values)
        external
        pure
        returns (uint256 total)
    {
        for (uint256 i = 0; i < values.length; i++) {
            total += values[i];
        }
    }
}
