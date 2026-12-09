
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CalldataDecoding {

    function decodeTransferData(
        bytes calldata data
    )
        external
        pure
        returns (address recipient, uint256 amount)
    {
        require(data.length >= 4, "Invalid calldata");

        // Skip the first 4 bytes (function selector)
        bytes memory arguments = new bytes(data.length - 4);

        for (uint256 i = 0; i < arguments.length; i++) {
            arguments[i] = data[i + 4];
        }

        // Decode the function arguments
        (recipient, amount) = abi.decode(
            arguments,
            (address, uint256)
        );
    }
}
