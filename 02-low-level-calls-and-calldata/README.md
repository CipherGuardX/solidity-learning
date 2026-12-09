# 02 - Low-Level Calls & Calldata

In this section, I explored how smart contracts communicate with each other at a lower level, particularly how function calls are encoded into bytes and how contracts interpret the data they receive.

Before this, I mostly interacted with smart contracts through their exposed functions. This chapter helped me understand what actually happens behind those function calls.

I used Remix IDE to experiment with ABI encoding, function selectors, calldata, low-level calls, and Solidity's fallback and receive functions.

## What I Learned

### 1. ABI Encoding

I learned how Solidity converts function calls and their arguments into encoded bytes.

Some of the things I explored include:

- `abi.encode()`
- `abi.encodeWithSignature()`
- `abi.encodeWithSelector()`
- `abi.encodeCall()`
- Function selectors and how they are derived using Keccak-256.

I also experimented with encoding an ERC-20 `transfer(address,uint256)` function call and compared the generated function selector with `IERC20.transfer.selector`.

### 2. Calldata Decoding

I explored how encoded data can be decoded back into its original Solidity values using `abi.decode()`.

One important thing I learned was that the function selector and the encoded arguments are separate parts of calldata.

Before decoding the arguments, the four-byte function selector must be excluded from the data being passed to `abi.decode()`.

### 3. Inspecting Calldata

This was one of the most interesting parts of my experiments.

I learned how to inspect raw transaction data using `msg.data` and understand how function selectors and arguments are represented in hexadecimal.

I also explored:

- The relationship between hexadecimal characters and bytes.
- How calldata is structured.
- How to extract and inspect individual portions of calldata.
- Why the calldata received by a contract depends on how the contract is called.

### 4. Fallback & Receive Functions

I explored how Solidity handles incoming calls that don't match any declared function and how contracts receive ETH.

I experimented with:

- `fallback()`
- `receive()`
- Calls with empty calldata.
- Calls with non-empty calldata.
- Sending ETH to a contract.
- Receiving ETH through low-level calls.

I also tested how to determine whether a low-level call succeeded and how to inspect its returned data.

## Security Lessons

Understanding low-level interactions is important when developing and auditing smart contracts.

Some security considerations I identified include:

- Checking the success status of low-level calls.
- Understanding how external calls can introduce reentrancy risks.
- Being aware of function selector collisions.
- Correctly interpreting and validating calldata.
- Understanding the difference between `call()` and `delegatecall()`.

## Development Environment

- Solidity 0.8.34
- Remix IDE
- Remix VM

## Folder Contents

| File | Description |
|---|---|
| `01-ABIEncoding.sol` | Experiments with ABI encoding and function selectors. |
| `02-CalldataDecoding.sol` | Exploring how encoded arguments are decoded. |
| `03-CalldataInspector.sol` | Inspecting and understanding raw calldata. |
| `04-FallbackAndReceive.sol` | Experimenting with fallback, receive and ETH transfers. |

---

This chapter represents my practical exploration of low-level smart contract interactions. I wanted to understand how the data is constructed, transmitted, received and interpreted.



**AUTHOR**: **CipherGuardX**
