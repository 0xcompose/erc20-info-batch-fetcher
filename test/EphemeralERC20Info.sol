// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {EphemeralERC20Info, ERC20InfoFetcher, TokenData} from "../src/EphemeralERC20Info.sol";

contract EphemeralERC20InfoTest is Test {
    string public chainAlias = "mainnet";
    uint256 public forkBlockNumber = 24491295;

    address public WETH = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;

    address public ZERO_ADDRESS = address(0);

    address[] public tokens = [WETH];

    ERC20InfoFetcher public erc20InfoFetcher;

    function setUp() public {
        vm.createSelectFork(chainAlias, forkBlockNumber);
        erc20InfoFetcher = new ERC20InfoFetcher();
    }

    function test_Fetch() public view {
        TokenData memory tokenData = erc20InfoFetcher.fetch(WETH);

        assertEq(tokenData.name, "Wrapped Ether");
        assertEq(tokenData.symbol, "WETH");
        assertEq(tokenData.decimals, 18);
        assertGt(tokenData.totalSupply, 1 ether);
        assertEq(tokenData.isERC20, true);
    }

    function test_Fetch_ZeroAddress() public view {
        TokenData memory tokenData = erc20InfoFetcher.fetch(ZERO_ADDRESS);

        assertEq(tokenData.name, "");
        assertEq(tokenData.symbol, "");
        assertEq(tokenData.decimals, 0);
        assertEq(tokenData.totalSupply, 0);
        assertEq(tokenData.isERC20, false);
    }

    function test_Fetch_NonToken() public view {
        TokenData memory tokenData = erc20InfoFetcher.fetch(address(1));

        assertEq(tokenData.name, "");
        assertEq(tokenData.symbol, "");
        assertEq(tokenData.decimals, 0);
        assertEq(tokenData.totalSupply, 0);
        assertEq(tokenData.isERC20, false);
    }
}
