// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BaseContract {

    // Virtual function
    function contractType() public pure virtual returns (string memory) {
        return "Base";
    }

    // Internal virtual function
    function version() internal pure virtual returns (string memory) {
        return "Version 1";
    }
}

contract DerivedContract is BaseContract {

    // Override base function
    function contractType() public pure override returns (string memory) {
        return string.concat(super.contractType(), " + Derived");
    }

    // Override internal function
    function version() internal pure override returns (string memory) {
        return "Version 2";
    }

    // Access inherited function
    function getVersion() external pure returns (string memory) {
        return version();
    }
}
