// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {ERC20Basic} from "../src/ERC20Basic.sol";

contract ERC20BasicTest is Test {
    ERC20Basic public erc20Basic;

    string public constant NAME = "Test Token";
    string public constant SYMBOL = "TTK";
    uint256 public constant INITIAL_SUPPLY = 1000;

    function setUp() public {
        erc20Basic = new ERC20Basic(NAME, SYMBOL, INITIAL_SUPPLY);
    }

    // Test the name and symbol of the token
    function test_NameAndSymbol() public view {
        assertEq(erc20Basic.name(), NAME);
        assertEq(erc20Basic.symbol(), SYMBOL);
    }

    // Test the initial total supply is as defined
    function test_InitialTotalSupply() public view {
        assertEq(erc20Basic.totalSupply(), INITIAL_SUPPLY * 1e18);
    }

    // Test that the initial balance of the deployer is equal to the total supply
    function test_InitialBalance() public view {
        assertEq(erc20Basic.balanceOf(address(this)), INITIAL_SUPPLY * 1e18);
    }

    // Test transferring tokens from the deployer to another address
    function test_Transfer() public {
        address recipient = address(0x123);
        uint256 amount = 100 * 1e18;

        uint256 initialSenderBalance = erc20Basic.balanceOf(address(this));
        uint256 initialRecipientBalance = erc20Basic.balanceOf(recipient);
        uint256 expectedSenderBalance = initialSenderBalance - amount;
        uint256 expectedRecipientBalance = initialRecipientBalance + amount;
        uint256 initialTotalSupply = erc20Basic.totalSupply();

        bool success = erc20Basic.transfer(recipient, amount);

        assertTrue(success);
        assertEq(erc20Basic.balanceOf(address(this)), expectedSenderBalance);
        assertEq(erc20Basic.balanceOf(recipient), expectedRecipientBalance);
        assertEq(erc20Basic.totalSupply(), initialTotalSupply);
    }
}
