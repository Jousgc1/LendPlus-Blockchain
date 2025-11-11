// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

interface IPool {
    function supply(address asset, uint256 amount, address onBehalfOf, uint16 referralCode) external;
    function borrow(address asset, uint256 amount, uint256 interestRateMode, uint16 referralCode, address onBehalfOf) external;
}

contract LendPlusAaveAdapter is Ownable {
    IPool public lendingPool;

    constructor(address _lendingPool, address initialOwner) Ownable(initialOwner) {
        lendingPool = IPool(_lendingPool);
    }

    function depositCollateral(address asset, uint256 amount) external {
        IERC20(asset).transferFrom(msg.sender, address(this), amount);
        IERC20(asset).approve(address(lendingPool), amount);
        lendingPool.supply(asset, amount, msg.sender, 0);
    }

    function borrowAsset(address asset, uint256 amount, uint256 rateMode) external {
        lendingPool.borrow(asset, amount, rateMode, 0, msg.sender);
    }
}
