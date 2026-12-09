
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IERC20 {
    function transfer(
        address to,
        uint256 amount
    ) external returns (bool);
}

// A simple token contract for testing our encoded calls
contract MyToken {

    event Transfer(
        address indexed from,
        address indexed to,
        uint256 amount
    );

    function transfer(
        address to,
        uint256 amount
    ) external returns (bool) {

        emit Transfer(msg.sender, to, amount);

        return true;
    }
}

// ABI encoding and low-level calls
contract ABIEncoding {

    // Encode using function signature
    function encodeWithSignature(
        address to,
        uint256 amount
    ) external pure returns (bytes memory) {

        return abi.encodeWithSignature(
            "transfer(address,uint256)",
            to,
            amount
        );
    }

    // Encode using function selector
    function encodeWithSelector(
        address to,
        uint256 amount
    ) external pure returns (bytes memory) {

        return abi.encodeWithSelector(
            IERC20.transfer.selector,
            to,
            amount
        );
    }

    // Encode using function reference
    function encodeCall(
        address to,
        uint256 amount
    ) external pure returns (bytes memory) {

        return abi.encodeCall(
            IERC20.transfer,
            (to, amount)
        );
    }

    // Execute encoded transfer through low-level call
    function executeTransfer(
        address token,
        address to,
        uint256 amount
    ) external returns (bool success, bytes memory result) {

        bytes memory data = abi.encodeCall(
            IERC20.transfer,
            (to, amount)
        );

        (success, result) = token.call(data);
    }

    // Calculate selector using Keccak-256
    function getTransferSelector()
        external
        pure
        returns (bytes4)
    {
        return bytes4(
            keccak256(
                "transfer(address,uint256)"
            )
        );
    }

    // Retrieve selector from interface
    function getInterfaceSelector()
        external
        pure
        returns (bytes4)
    {
        return IERC20.transfer.selector;
    }
}
