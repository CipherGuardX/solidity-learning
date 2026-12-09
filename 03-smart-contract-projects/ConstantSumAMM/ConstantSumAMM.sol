// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Minimal ERC20 interface used by the AMM
interface IERC20 {
    function totalSupply() external view returns (uint);

    function balanceOf(address account)
        external view returns (uint);

    function transfer(address recipient, uint amount)
        external returns (bool);

    function approve(address spender, uint amount)
        external returns (bool);

    function transferFrom(
        address sender,
        address recipient,
        uint amount
    ) external returns (bool);
}

// Constant Sum AMM: swaps tokens at a fixed 1:1 rate
contract ConstantSumAMM {

    // Tokens supported by this AMM
    IERC20 public token0;
    IERC20 public token1;

    // Recorded token reserves
    uint public reserve0;
    uint public reserve1;

    // Liquidity provider shares and total share supply
    mapping(address => uint) public shares;
    uint public totalShares;

    // Set the two supported tokens
    constructor(address _token0, address _token1) {
        require(_token0 != _token1, "Same token");

        token0 = IERC20(_token0);
        token1 = IERC20(_token1);
    }

    // Synchronize recorded reserves
    function update(uint _reserve0, uint _reserve1)
        private
    {
        reserve0 = _reserve0;
        reserve1 = _reserve1;
    }

    // Swap one supported token for the other at a 1:1 rate
    function swap(address _tokenIn, uint _amountIn)
        external
    {
        // Identify the input token
        bool isToken0 = _tokenIn == address(token0);

        require(
            isToken0 || _tokenIn == address(token1),
            "Invalid token"
        );

        IERC20 tokenIn;
        IERC20 tokenOut;

        uint reserveIn;
        uint reserveOut;

        // Select input/output tokens and their reserves
        if (isToken0) {
            tokenIn = token0;
            tokenOut = token1;
            reserveIn = reserve0;
            reserveOut = reserve1;
        } else {
            tokenIn = token1;
            tokenOut = token0;
            reserveIn = reserve1;
            reserveOut = reserve0;
        }

        // Transfer input tokens into the AMM
        require(
            tokenIn.transferFrom(
                msg.sender,
                address(this),
                _amountIn
            ),
            "Transfer failed"
        );

        // Calculate the actual amount received
        uint amountIn =
            tokenIn.balanceOf(address(this)) - reserveIn;

        // Constant sum pricing: input amount equals output amount
        uint amountOut = amountIn;

        require(
            amountOut <= reserveOut,
            "Insufficient liquidity"
        );

        // Update reserves based on the swap direction
        if (isToken0) {
            update(
                reserve0 + amountIn,
                reserve1 - amountOut
            );
        } else {
            update(
                reserve0 - amountOut,
                reserve1 + amountIn
            );
        }

        // Send output tokens to the trader
        require(
            tokenOut.transfer(msg.sender, amountOut),
            "Transfer failed"
        );
    }

    // Deposit both tokens and receive liquidity shares
    function addLiquidity(uint _amount0, uint _amount1)
        external
    {
        require(_amount0 > 0 && _amount1 > 0, "Invalid amount");

        // Transfer both tokens into the AMM
        require(
            token0.transferFrom(
                msg.sender,
                address(this),
                _amount0
            ),
            "Token0 transfer failed"
        );

        require(
            token1.transferFrom(
                msg.sender,
                address(this),
                _amount1
            ),
            "Token1 transfer failed"
        );

        // Calculate actual amounts received
        uint amount0 =
            token0.balanceOf(address(this)) - reserve0;

        uint amount1 =
            token1.balanceOf(address(this)) - reserve1;

        uint liquidity;

        // Initial shares are based on the total deposited amounts
        if (totalShares == 0) {
            liquidity = amount0 + amount1;
        } else {
            // Later shares are proportional to existing reserves
            liquidity =
                (amount0 + amount1) * totalShares /
                (reserve0 + reserve1);
        }

        require(liquidity > 0, "Insufficient liquidity");

        // Credit shares to the liquidity provider
        shares[msg.sender] += liquidity;
        totalShares += liquidity;

        // Record the updated reserves
        update(
            reserve0 + amount0,
            reserve1 + amount1
        );
    }

    // Burn liquidity shares and withdraw proportional reserves
    function removeLiquidity(uint _shares)
        external
    {
        require(_shares > 0, "Invalid shares");
        require(
            shares[msg.sender] >= _shares,
            "Insufficient shares"
        );

        // Calculate the provider's proportional withdrawal
        uint amount0 =
            reserve0 * _shares / totalShares;

        uint amount1 =
            reserve1 * _shares / totalShares;

        // Burn the provider's shares
        shares[msg.sender] -= _shares;
        totalShares -= _shares;

        // Update reserves before transferring tokens
        update(
            reserve0 - amount0,
            reserve1 - amount1
        );

        // Return both tokens to the provider
        require(
            token0.transfer(msg.sender, amount0),
            "Token0 transfer failed"
        );

        require(
            token1.transfer(msg.sender, amount1),
            "Token1 transfer failed"
        );
    }

    // Return a user's liquidity shares
    function getShares(address _user)
        external
        view
        returns (uint)
    {
        return shares[_user];
    }

    // Return the current token reserves
    function getReserves()
        external
        view
        returns (uint, uint)
    {
        return (reserve0, reserve1);
    }
}