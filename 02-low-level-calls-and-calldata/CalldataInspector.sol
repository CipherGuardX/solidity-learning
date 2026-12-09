
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CalldataInspector {

    function transfer(address, uint256)
        external
        pure
        returns (bytes memory)
    {
        // Return the complete calldata
        return msg.data;
    }
}
