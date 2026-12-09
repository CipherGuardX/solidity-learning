## What I Learned

This folder documents my early experiments with Solidity. I started by writing a basic contract and storing data, then explored Solidity's data types and how functions interact with contract state.

## Concepts Covered

### 1. My First Contract

I learned how to declare a contract, specify the Solidity compiler version, and store a text message using a public string variable.

File: `01-FirstContract.sol`

### 2. State Variables

I created a simple profile contract using `string`, `uint256`, and `bool` state variables.

File: `02-PersonalProfile.sol`

### 3. Data Types

I explored additional Solidity types, including:

- `uint8` and `int256`
- `address`
- `bytes32` and dynamic `bytes`
- Initializing an address using `msg.sender` in a constructor.

File: `03-DataTypes.sol`

### 4. Functions

I explored how functions accept parameters, return values, and interact with contract state. I also compared state-changing functions with read-only `view` functions and calculation-only `pure` functions.

File: `04-Functions.sol`

### 5. Visibility and Mutability

I explored Solidity's four function and state-variable visibility specifiers: `public`, `private`, `internal`, and `external`. I also practiced the `view`, `pure`, and `payable` function mutability specifiers.

File: `05-VisibilityAndMutability.sol`

### 6. Arrays and Mappings

I practiced fixed-size and dynamic arrays, array operations, mappings, and nested mappings.

File: `06-ArraysAndMappings.sol`

### 7. Structs and Enums

I explored custom data structures using structs and enums, including creating and updating structured records.

File: `07-StructsAndEnums.sol`

### 8. Data Locations

I explored `storage`, `memory`, and `calldata`, and how they affect data access, copying, and modification.

File: `08-DataLocations.sol`

### 9. Events and Errors

I practiced emitting events, using `require`, defining custom errors, and reverting transactions.

File: `09-EventsAndErrors.sol`

### 10. Inheritance

I explored contract inheritance, `virtual`, `override`, and `super`.

File: `10-Inheritance.sol`

## Development Environment

- Solidity 0.8.x
- Remix IDE
- Remix VM

---

These examples document my early hands-on work with Solidity fundamentals as I build towards developing more complex smart contracts.

*CipherGuardX | Solidity Learning Journey*
