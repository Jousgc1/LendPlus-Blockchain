// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";

contract LendPlusToken is ERC20, ERC20Burnable, Ownable, Pausable {
    constructor(address initialOwner)
        ERC20("LendPlus Token", "LPX")
        Ownable(initialOwner)
    {
        _mint(msg.sender, 200000 * 10 ** decimals());
    }

    // 🔐 Solo el dueño puede pausar transferencias
    function pause() public onlyOwner {
        _pause();
    }

    // 🔓 Solo el dueño puede reanudar transferencias
    function unpause() public onlyOwner {
        _unpause();
    }

    // 🪙 Permite crear nuevos tokens si el dueño lo requiere
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    // 🧩 Hook actualizado para manejar transferencias con pausa
    function _update(address from, address to, uint256 value)
        internal
        override
        whenNotPaused
    {
        super._update(from, to, value);
    }
}
