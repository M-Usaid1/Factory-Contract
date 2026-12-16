# NFT Factory – ERC20 & ERC721 Smart Contract System

A Solidity-based NFT Factory built with **Foundry** and **OpenZeppelin**. The project deploys three interconnected smart contracts: a customizable ERC20 token, an ERC721 NFT collection, and a token-to-NFT conversion contract.

The system allows users to purchase NFTs by paying with the project's ERC20 token.

## Features

- **ERC20 Token Creation**
  - Custom token name, symbol, and decimals.
  - Configurable initial token supply.
  - Owner-controlled additional minting.

- **ERC721 NFT Collection**
  - Custom NFT name and symbol.
  - Configurable maximum NFT supply.
  - Metadata URI management.
  - Owner-controlled minting permissions.
  - NFT burning by the token owner.
  - Pause and unpause NFT transfers.

- **Token-to-NFT Conversion**
  - Users can purchase NFTs using ERC20 tokens.
  - Configurable NFT purchase price.
  - Configurable treasury address.
  - Safe ERC20 transfers using OpenZeppelin's `SafeERC20`.
  - Reentrancy protection.

- **Factory Contract**
  - Deploys all three contracts together.
  - Configurable deployment parameters.
  - Default values for omitted or zero-valued parameters.
  - Emits a deployment event containing all contract addresses.

## Architecture

```text
                 NFTFactory
                     |
          Deploys three contracts
                     |
          +----------+----------+
          |          |          |
          v          v          v
       CustomERC20 CustomNFT  TokenToNFT
          |          ^          |
          |          |          |
          +----------+----------+
              ERC20 Payment
                for NFT
```

### Contract Overview

| Contract | Responsibility |
|---|---|
| `NFTFactory.sol` | Deploys and connects all contracts |
| `ERC20Token.sol` | Creates and manages the ERC20 token |
| `ERC721Token.sol` | Creates and manages the NFT collection |
| `ERC20ToERC721Convert.sol` | Handles ERC20 payments and NFT purchases |

## Technology Stack

- Solidity
- Foundry
- OpenZeppelin Contracts
- Ethereum Virtual Machine (EVM)
- Anvil (local blockchain)

## Project Structure

```text
NFTFactory/
├── src/
│   ├── NFTFactory.sol
│   ├── ERC20Token.sol
│   ├── ERC721Token.sol
│   └── ERC20ToERC721Convert.sol
├── script/
│   └── DeployNFTFactory.s.sol
├── test/
│   └── NFTFactory.t.sol
├── foundry.toml
├── foundry.lock
├── .gitignore
└── README.md
```

## Installation

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/NFTFactory.git
cd NFTFactory
```

### 2. Install Dependencies

```bash
forge install foundry-rs/forge-std
forge install OpenZeppelin/openzeppelin-contracts
```

### 3. Build the Project

```bash
forge build
```

## Running Tests

Execute the test suite using:

```bash
forge test -vv
```

The project includes tests for:

- Factory deployment.
- Initial ERC20 token supply.
- NFT minter configuration.
- NFT ownership transfer.
- NFT purchasing through ERC20 payments.
- Maximum NFT supply configuration.

**Latest test result:** 6 tests passed, 0 failed.

## Local Deployment

### 1. Start Anvil

Open a terminal and run:

```bash
anvil
```

### 2. Deploy the Factory

Open another terminal and execute:

```bash
forge script script/DeployNFTFactory.s.sol:DeployNFTFactory \
--rpc-url http://127.0.0.1:8545 \
--broadcast \
--private-key YOUR_ANVIL_PRIVATE_KEY
```

Use an Anvil development account's private key for local testing only. Never use a real wallet's private key.

### 3. Retrieve Deployed Contract Addresses

After deployment, use the factory address to retrieve the addresses of the three deployed contracts:

```bash
cast call FACTORY_ADDRESS "erc20()(address)" --rpc-url http://127.0.0.1:8545

cast call FACTORY_ADDRESS "nft()(address)" --rpc-url http://127.0.0.1:8545

cast call FACTORY_ADDRESS "converter()(address)" --rpc-url http://127.0.0.1:8545
```

## How to Purchase an NFT

1. Obtain ERC20 tokens from the token owner.
2. Approve the `TokenToNFT` contract to spend the required ERC20 amount.
3. Call `buyNFT()` on the conversion contract.
4. The conversion contract transfers the payment to the treasury.
5. A new NFT is minted and transferred to the buyer.

The buyer must approve the converter before purchasing an NFT.

## Configuration Parameters

The factory constructor accepts the following parameters:

| Parameter | Description |
|---|---|
| `tokenName` | ERC20 token name |
| `tokenSymbol` | ERC20 token symbol |
| `tokenDecimals` | ERC20 decimal precision |
| `initialMint` | Initial ERC20 supply in whole tokens |
| `nftName` | NFT collection name |
| `nftSymbol` | NFT collection symbol |
| `nftMetadataURI` | NFT metadata URI |
| `nftPrice` | NFT price in whole ERC20 tokens |
| `nftMaxSupply` | Maximum NFT supply |

If certain parameters are left empty or set to zero, the factory applies predefined default values.

## Security Considerations

- OpenZeppelin implementations are used for ERC20 and ERC721 standards.
- `SafeERC20` handles ERC20 transfers safely.
- `ReentrancyGuard` protects the NFT purchase function against reentrancy.
- Owner-only access controls protect administrative functions.
- NFT supply limits prevent minting beyond the configured maximum.
- Local Anvil accounts should only be used for development and testing.

## Future Improvements

- Support multiple NFT collections from a single factory.
- Integrate IPFS-based NFT metadata.
- Add deployment to public testnets.
- Implement additional role-based access control.
- Add frontend integration for token and NFT management.

## License

This project is licensed under the MIT License.

---

**Built with Solidity, Foundry, and OpenZeppelin.**
