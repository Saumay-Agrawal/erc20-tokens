// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.27;

import {Script} from "forge-std/Script.sol";
import {ERC20Basic} from "../src/ERC20Basic.sol";

contract ERC20BasicScript is Script {
    ERC20Basic public erc20Basic;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        erc20Basic = new ERC20Basic("Test Token", "TTK", 1000);

        vm.stopBroadcast();
    }
}
