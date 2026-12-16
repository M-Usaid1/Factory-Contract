// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

interface ICustomNFT {
    function mintNFT(address to) external returns (uint256);
}

contract TokenToNFT is ReentrancyGuard, Ownable {

    using SafeERC20 for IERC20;

    IERC20 public immutable paymentToken;
    ICustomNFT public immutable nft;

    uint256 public price;       // raw units (already scaled by decimals)
    address public treasury;    // receives the tokens

    event NFTPurchased(address indexed buyer, uint256 indexed tokenId, uint256 amountPaid);

    constructor(
        address tokenAddress,
        address nftAddress,
        uint256 price_,
        address owner_
    )
        Ownable(owner_)
    {
        paymentToken = IERC20(tokenAddress);
        nft = ICustomNFT(nftAddress);
        price = price_;
        treasury = owner_;
    }

    // User must approve this contract on the ERC20 first
    function buyNFT() external nonReentrant {
        paymentToken.safeTransferFrom(msg.sender, treasury, price);
        uint256 tokenId = nft.mintNFT(msg.sender);
        emit NFTPurchased(msg.sender, tokenId, price);
    }

    function setPrice(uint256 price_) external onlyOwner {
        price = price_;
    }

    function setTreasury(address treasury_) external onlyOwner {
        require(treasury_ != address(0), "Zero address");
        treasury = treasury_;
    }
}