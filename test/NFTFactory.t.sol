
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {NFTFactory} from "../src/NFTFactory.sol";
import {CustomERC20} from "../src/ERC20Token.sol";
import {CustomNFT} from "../src/ERC721Token.sol";
import {TokenToNFT} from "../src/ERC20ToERC721Convert.sol";

contract NFTFactoryTest is Test {

    NFTFactory factory;
    CustomERC20 token;
    CustomNFT nft;
    TokenToNFT converter;

    address creator = address(this);
    address buyer = makeAddr("buyer");

    function setUp() public {
        factory = new NFTFactory(
            "", "", 18, 0,
            "", "", "",
            5, 1000
        );

        token = CustomERC20(factory.erc20());
        nft = CustomNFT(factory.nft());
        converter = TokenToNFT(factory.converter());
    }

    function test_FactoryDeploysAllContracts() public {
        assertTrue(factory.erc20() != address(0));
        assertTrue(factory.nft() != address(0));
        assertTrue(factory.converter() != address(0));
    }

    function test_InitialTokenSupplyMintedToCreator() public {
        assertEq(token.balanceOf(creator), 1_000_000 * 10 ** 18);
    }

    function test_NFTMinterIsConverter() public {
        assertEq(nft.minter(), address(converter));
    }

    function test_NFTOwnershipTransferredToCreator() public {
        assertEq(nft.owner(), creator);
    }

    function test_BuyerCanPurchaseNFT() public {
        uint256 price = converter.price();

        token.transfer(buyer, price);

        vm.startPrank(buyer);
        token.approve(address(converter), price);
        converter.buyNFT();
        vm.stopPrank();

        assertEq(nft.ownerOf(0), buyer);
        assertEq(token.balanceOf(creator), 1_000_000 * 10 ** 18 );
    }

    function test_NFTMaxSupplyIsConfigured() public {
        assertEq(nft.maxSupply(), 1000);
    }
}
