
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {NFTFactory} from "../src/NFTFactory.sol";

contract DeployNFTFactory is Script {

    function run() external {
        vm.startBroadcast();

        NFTFactory factory = new NFTFactory(
            "",                 // Token name: default My Token
            "",                 // Token symbol: default MTK
            18,                 // Token decimals
            0,                  // Initial mint: default 1,000,000
            "",                 // NFT name: default My NFT
            "",                 // NFT symbol: default MNFT
            "",                 // NFT metadata URI: default ipfs://default
            5,                  // NFT price: 5 tokens
            1000                // NFT max supply
        );

        vm.stopBroadcast();
    }
}
