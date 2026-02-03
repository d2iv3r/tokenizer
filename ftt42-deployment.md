# FTT42 Token Deployment Guide

## Deployment Method: Remix IDE + MetaMask + Sepolia Testnet

This guide walks you through deploying the FTT42 simple token using Remix IDE to the Sepolia Ethereum testnet.

---

## Prerequisites

### 1. MetaMask Wallet Setup

**Install MetaMask:**
- Visit [metamask.io](https://metamask.io)
- Install browser extension
- Create new wallet or import existing
- **SAVE YOUR SEED PHRASE SECURELY!**

**Add Sepolia Testnet:**
1. Open MetaMask
2. Click network dropdown (top center)
3. Click "Add Network" or "Show test networks"
4. Enable "Show test networks" in Settings
5. Select "Sepolia test network"

**Sepolia Network Details:**
- Network Name: Sepolia test network
- RPC URL: https://sepolia.infura.io/v3/YOUR-API-KEY
- Chain ID: 11155111
- Currency Symbol: SepoliaETH
- Block Explorer: https://sepolia.etherscan.io

### 2. Get Sepolia Test ETH

You need SepoliaETH for gas fees (it's free testnet ETH):

**Faucets (choose one):**
- https://sepoliafaucet.com/
- https://www.infura.io/faucet/sepolia
- https://sepolia-faucet.pk910.de/

**Steps:**
1. Copy your MetaMask wallet address
2. Visit a faucet
3. Paste your address
4. Request testnet ETH
5. Wait for confirmation (1-5 minutes)
6. Verify balance in MetaMask (should see ~0.5 SepoliaETH)

### 3. Get Etherscan API Key (for verification)

1. Visit [etherscan.io](https://etherscan.io/register)
2. Create free account
3. Go to API Keys section
4. Create new API key
5. Save it for contract verification

---

## Deployment Steps

### Step 1: Open Remix IDE

1. Visit [remix.ethereum.org](https://remix.ethereum.org)
2. Close welcome popup
3. You'll see the File Explorer on the left

### Step 2: Create Contract File

1. In File Explorer, click the "+" icon to create new file
2. Name it: `FTT42.sol`
3. Paste your FTT42 contract code:

4. Save the file (Ctrl+S or Cmd+S)

### Step 3: Compile Contract

1. Click "Solidity Compiler" icon (left sidebar, 3rd icon)
2. Select compiler version: `0.8.20` or higher
3. Click "Compile FTT42.sol" button
4. Wait for compilation
5. Look for green checkmark ✅ (means success)
6. If errors appear, check your code syntax

**Compilation Settings:**
- Compiler: 0.8.20+
- Language: Solidity
- EVM Version: default
- Enable optimization: 200 runs (optional but recommended)

### Step 4: Connect MetaMask

1. Click "Deploy & Run Transactions" icon (left sidebar, 4th icon)
2. In "Environment" dropdown, select **"Injected Provider - MetaMask"**
3. MetaMask popup will appear
4. Click "Connect"
5. Select your account
6. Approve connection
7. Verify in Remix:
   - Environment shows "Injected Provider - MetaMask"
   - Account shows your address
   - Network shows "Sepolia (11155111)"

### Step 5: Deploy Contract

1. In "Contract" dropdown, select **"FTT42 - FTT42.sol"**
2. Click orange **"Deploy"** button
3. MetaMask popup appears showing gas estimate
4. Review transaction details:
   - Gas limit: ~1,000,000 (auto-calculated)
   - Gas price: Current network rate
   - Total cost: ~$0.50-2.00 worth of SepoliaETH
5. Click **"Confirm"** in MetaMask
6. Wait for deployment (10-30 seconds)
7. Check Remix console for confirmation

### Step 6: Verify Deployment Success

**In Remix:**
1. Look at console (bottom of screen)
2. Find transaction with green checkmark
3. Click to expand details
4. Copy "contract address"

**In MetaMask:**
1. Click on recent transaction
2. Should show "Contract Deployment"
3. Status: Confirmed ✅

**On Sepolia Etherscan:**
1. Go to [sepolia.etherscan.io](https://sepolia.etherscan.io)
2. Paste your contract address in search
3. You should see:
   - Contract creation transaction
   - Balance: 0 ETH
   - Type: Contract

### Step 7: Test Contract in Remix

1. In "Deployed Contracts" section (bottom left)
2. Expand your FTT42 contract
3. Test these functions (orange = write, blue = read):

**Read Functions (free, no gas):**
- Click `name` → should return "FTT42"
- Click `symbol` → should return "FTT"
- Click `decimals` → should return 18
- Click `totalSupply` → should return 1337000000000000000000
- Click `balanceOf` → paste your address → should return 1337000000000000000000

**Write Functions (costs gas):**
- `transfer`:
  - to: paste recipient address
  - amount: 1000000000000000000 (= 1 FTT)
  - Click "transact"
  - Confirm in MetaMask
  - Wait for confirmation

---

## Contract Verification on Etherscan

Verification allows anyone to read your source code on Etherscan.

### Method 1: Using Remix (Easiest)

1. In Remix, right-click your contract file
2. Select "Flatten" to create single-file version
3. Copy flattened code
4. Go to Etherscan contract page
5. Click "Contract" tab
6. Click "Verify and Publish"
7. Fill form:
   - Compiler Type: Solidity (Single file)
   - Compiler Version: v0.8.20+commit...
   - License: MIT
8. Paste flattened code
9. Click "Verify and Publish"

### Method 2: Using Remix Etherscan Plugin

1. In Remix, click Plugin Manager (left sidebar)
2. Search "Etherscan"
3. Activate plugin
4. Click Etherscan icon
5. Enter your API key
6. Select your deployed contract
7. Click "Verify"
8. Wait for confirmation

### Method 3: Manual Verification

1. Visit: https://sepolia.etherscan.io/verifyContract
2. Enter contract address
3. Select:
   - Compiler Type: Solidity (Single file)
   - Compiler Version: Match your Remix version
   - License Type: MIT License
4. Paste contract code (with imports flattened)
5. If using optimization: Yes, 200 runs
6. Click "Verify and Publish"
7. Wait for success message

**Verification Success:**
- Green checkmark on contract page
- "Contract Source Code Verified" label
- Source code visible in "Contract" tab
- Users can interact via "Write Contract" and "Read Contract"

---

## Post-Deployment Tasks

### 1. Add Token to MetaMask

1. Open MetaMask
2. Ensure you're on Sepolia network
3. Click "Assets" tab
4. Scroll down, click "Import tokens"
5. Click "Custom token"
6. Enter:
   - Token Contract Address: `[YOUR_CONTRACT_ADDRESS]`
   - Token Symbol: FTT (auto-fills)
   - Token Decimal: 18 (auto-fills)
7. Click "Add Custom Token"
8. Click "Import Tokens"
9. You should see 1,337 FTT in your wallet

### 2. Test Token Transfer

**Send to another address:**
1. In MetaMask, select FTT token
2. Click "Send"
3. Enter recipient address (can be your second wallet)
4. Enter amount (try 10 FTT)
5. Click "Next"
6. Review gas fee
7. Click "Confirm"
8. Wait for confirmation
9. Check balance decreased
10. Check recipient balance on Etherscan

### 3. Document Deployment

Create a deployment record with these details:

```
Deployment Information
=====================
Contract Name: FTT42
Network: Sepolia Testnet
Contract Address: [YOUR_ADDRESS]
Deployer Address: [YOUR_WALLET]
Transaction Hash: [TX_HASH]
Block Number: [BLOCK_NUMBER]
Timestamp: [DATE_TIME]
Gas Used: [GAS_AMOUNT]
Token Details:
  - Name: FTT42
  - Symbol: FTT
  - Decimals: 18
  - Total Supply: 1,337 FTT
Etherscan: https://sepolia.etherscan.io/address/[YOUR_ADDRESS]
Verified: Yes/No
```

### 4. Update Project Documentation

Update these files with your deployment info:

**README.md:**
```markdown
## Deployment Details

- **Network:** Sepolia Testnet
- **Contract Address:** `0xYourContractAddress`
- **Etherscan:** [View on Etherscan](https://sepolia.etherscan.io/address/0xYourContractAddress)
- **Transaction Hash:** `0xYourTxHash`
```

---

## Interacting with Deployed Contract

### Using Remix

1. Keep contract deployed in Remix
2. Use function buttons to interact
3. Read functions are free
4. Write functions require gas

### Using Etherscan

1. Go to your contract on Etherscan
2. Click "Contract" tab
3. Click "Read Contract" to view data
4. Click "Write Contract" to send transactions
5. Click "Connect to Web3" to connect MetaMask
6. Execute functions directly

### Using MetaMask

1. Add token to MetaMask (see above)
2. View balance
3. Send tokens like any other token
4. View transaction history

---

## Troubleshooting

### "Insufficient funds for gas"

**Problem:** Not enough SepoliaETH for transaction
**Solution:**
- Get more from faucet
- Wait 24 hours between requests
- Try different faucets

### "Transaction failed"

**Problem:** Transaction reverted
**Solution:**
- Check you have enough balance
- Check recipient address is valid
- Try increasing gas limit
- Check contract code for errors

### "Contract not verified"

**Problem:** Verification failed on Etherscan
**Solution:**
- Check compiler version matches exactly
- Use flattened code (single file)
- Check optimization settings match
- Try again after a few minutes

### "Cannot see token in MetaMask"

**Problem:** Token not appearing
**Solution:**
- Ensure you're on Sepolia network
- Re-import using contract address
- Refresh MetaMask
- Check balance on Etherscan first

### "Wrong network"

**Problem:** Remix shows different network
**Solution:**
- Switch MetaMask to Sepolia
- Disconnect and reconnect in Remix
- Refresh page
- Clear browser cache

---

## Gas Costs Estimate

**Sepolia Testnet (Free):**
- Deployment: ~1,000,000 gas (~0.001-0.003 SepoliaETH)
- Transfer: ~50,000 gas (~0.00005-0.0001 SepoliaETH)
- Approve: ~45,000 gas (~0.00005-0.0001 SepoliaETH)

**Ethereum Mainnet (if deploying later):**
- Deployment: $10-50 (depending on gas prices)
- Transfers: $1-5 per transaction
- **Not recommended for learning/testing**

---

## Security Reminders

### Before Deployment
- ✅ Test on Sepolia first (never mainnet for learning)
- ✅ Verify code compiles without errors
- ✅ Check contract has no obvious bugs
- ✅ Use testnet only for this project

### During Deployment
- ✅ Double-check you're on Sepolia network
- ✅ Verify MetaMask shows correct network
- ✅ Review gas fees before confirming
- ✅ Save contract address immediately

### After Deployment
- ✅ Verify contract on Etherscan
- ✅ Test with small amounts first
- ✅ Document all addresses and hashes
- ✅ Never share private keys or seed phrases

### General Security
- ❌ Never deploy to mainnet for learning projects
- ❌ Never share your private key
- ❌ Never share your seed phrase
- ❌ Never store keys in code or screenshots
- ❌ Never use real money for testing

---

## Quick Reference

### Network Information
```
Network: Sepolia Testnet
Chain ID: 11155111
Currency: SepoliaETH
Explorer: https://sepolia.etherscan.io
RPC: https://sepolia.infura.io/v3/YOUR-API-KEY
```

### Contract Details
```
Name: FTT42
Symbol: FTT
Decimals: 18
Total Supply: 1,337 FTT
Standard: ERC-20
Solidity: ^0.8.20
```

### Useful Links
- Remix IDE: https://remix.ethereum.org
- MetaMask: https://metamask.io
- Sepolia Faucet: https://sepoliafaucet.com
- Sepolia Etherscan: https://sepolia.etherscan.io
- OpenZeppelin Docs: https://docs.openzeppelin.com

---

## Next Steps

After successful deployment:

1. ✅ Verify contract on Etherscan
2. ✅ Test token transfers
3. ✅ Add to MetaMask
4. ✅ Update documentation
5. ✅ Take screenshots for portfolio
6. ✅ Prepare for evaluation/demo

**Congratulations!** You've deployed your first token! 🎉

---

**Last Updated:** [Current Date]
**Deployment Method:** Remix IDE + MetaMask
**Network:** Sepolia Testnet