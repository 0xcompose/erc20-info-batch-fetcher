// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "forge-std/Script.sol";
import {EphemeralERC20Info} from "../src/EphemeralERC20Info.sol";

contract EphemeralERC20InfoScript is Script {
    EphemeralERC20Info public ephemeralERC20Info;

    address[] public tokens = [0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2];

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        ephemeralERC20Info = new EphemeralERC20Info(tokens);

        vm.stopBroadcast();
    }
}
