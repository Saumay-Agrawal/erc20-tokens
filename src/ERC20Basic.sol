// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.5.0
pragma solidity ^0.8.27;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/**
 * @title ERC20Basic
 * @dev A simple implementation of the ERC20 token standard.
 *      - Setup ERC20 token with a name, symbol, and initial supply
 *      - The initial supply is minted to the deployer's address
 */

contract ERC20Basic is ERC20 {
    constructor(string memory name_, string memory symbol_, uint256 initialSupply) ERC20(name_, symbol_) {
        _mint(msg.sender, initialSupply * 1e18);
    }
}
