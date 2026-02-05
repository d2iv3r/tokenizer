# FTT42 Deployment Guide

Deploy FTT42 tokens to Sepolia testnet using Remix IDE and MetaMask.

## Prerequisites

### 1. Setup MetaMask

- Install [MetaMask extension](https://metamask.io)
- Enable "Show test networks" in Settings
- Select "Sepolia test network" (Chain ID: 11155111)

### 2. Get Test ETH

Request free testnet ETH from [Google Cloud Faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)

### 3. Prepare Addresses (MultiSig Only)

For FTT42MultiSig, create 2-3 owner addresses:
1. In MetaMask, click account icon
2. Click "Create Account" for each additional owner
3. Copy each address for constructor parameters

---

## Deployment Steps

### 1. Open Remix IDE

Visit [remix.ethereum.org](https://remix.ethereum.org)

### 2. Create and Compile Contract

1. Click "+" to create new file
2. Name: `FTT42.sol` or `FTT42MultiSig.sol`
3. Copy code from `/code` folder and paste
4. Click "Solidity Compiler" tab, verify green checkmark

### 3. Connect MetaMask

1. Click "Deploy & Run Transactions" tab
2. Select Environment: **"Injected Provider - MetaMask"**
3. Confirm connection in MetaMask popup
4. Verify "Sepolia (11155111)" shows in Environment

### 4. Deploy

**For FTT42:**
- Select contract dropdown: `FTT42`
- Click "Deploy"

**For FTT42MultiSig:**
- Select contract dropdown: `FTT42MultiSig`
- Enter constructor arguments:
  - **_owners:** `["0x193BA1f6DeB2F2f6E83F3Cace7D15ECa6F64Ef4a","0xDd62F6b552F3900F68B370e3E3f9d6ffa938C3EF","0xBC3221d4d198A4222e570C27Ffd30B0Fa5A848a8"]`
  - **_approvalsRequired:** `2`
- Click "Deploy"


### 5. Confirm Transaction

- Confirm in MetaMask popup
- Wait for confirmation
- Copy contract address from deployment output

---

## Deployed Contracts (Sepolia Testnet)

✅ **Verified on Etherscan**

| Contract | Address | Status |
|----------|---------|--------|
| [FTT42](https://sepolia.etherscan.io/token/0x77b2479b7776740018366fd07d7a8cd25483d7bf) | `0x77B2479b7776740018366Fd07d7a8Cd25483D7bf` | Verified ✓ |
| [FTT42MultiSig](https://sepolia.etherscan.io/token/0xb8d00e75df890c09c54cf43e5de00185f8a2d7e8) | `0xb8D00E75dF890c09c54cf43e5De00185f8a2d7e8` | Verified ✓ |

---
0xb8d00e75df890c09c54cf43e5de00185f8a2d7e8

## Resources

- [MetaMask](https://metamask.io)
- [Remix IDE](https://remix.ethereum.org)
- [Sepolia Etherscan](https://sepolia.etherscan.io)
- [Sepolia Network Info](https://ethereum.org/en/developers/docs/networks/#sepolia)
