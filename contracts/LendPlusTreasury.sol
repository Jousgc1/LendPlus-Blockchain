// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract LendPlusTreasury is Ownable {
    IERC20 public lpx;

    constructor(address _lpx, address initialOwner) Ownable(initialOwner) {
        lpx = IERC20(_lpx);
    }

    function fund(uint256 amount) external {
        require(lpx.transferFrom(msg.sender, address(this), amount), "Fund failed");
    }

    function payReward(address to, uint256 amount) external onlyOwner {
        require(lpx.balanceOf(address(this)) >= amount, "Insufficient funds");
        require(lpx.transfer(to, amount), "Transfer failed");
    }

    function emergencyWithdraw(address to, uint256 amount) external onlyOwner {
        require(lpx.transfer(to, amount), "Withdraw failed");
    }
}
