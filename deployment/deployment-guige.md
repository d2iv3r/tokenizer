# FTT42, FTT42MultiSig Deployment Guide

## Deployment Method: Remix IDE + MetaMask + Sepolia Testnet

This guide walks you through deploying the FTT42MultiSig wallet using Remix IDE to the Sepolia Ethereum testnet.

---

## Prerequisites

### 1. MetaMask Wallet Setup

**Install MetaMask:**
- Visit [metamask.io](https://metamask.io)
- Install browser extension
- Create new wallet or import existing

**Add Sepolia Testnet:**
1. Open MetaMask
2. Click network dropdown (top center)
3. Enable "Show test networks" in Settings
4. Select "Sepolia test network"

**Sepolia Network Details:**
- Network Name: Sepolia test network
- Chain ID: 11155111
- Currency Symbol: SepoliaETH
- Block Explorer: https://sepolia.etherscan.io

### 2. Get Sepolia Test ETH

**Faucets:**
[Google Cloud Faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)

**Steps:**
1. Copy your MetaMask wallet address
2. Visit faucet
3. Request testnet ETH
4. Wait for confirmation
5. Verify you have ~0.05 SepoliaETH

### 3. Prepare Owner Addresses (FTT42MultiSig)

For MultiSig, we need multiple wallet addresses as owners.

**Use Multiple MetaMask Accounts**
1. In MetaMask, click account icon
2. Click "Create Account"
3. Repeat 2-3 times to create multiple accounts
4. Copy each address

**For Testing (2-of-3 MultiSig):**
- Owner 1: Your main MetaMask account
- Owner 2: Your second MetaMask account
- Owner 3: Your third MetaMask account
- Approvals Required: 2

---

## Deployment Steps

### Step 1: Open Remix IDE

1. Visit [remix.ethereum.org](https://remix.ethereum.org)
2. File Explorer should be visible on left

### Step 2: Create Contract File

1. Click "+" icon to create new file
2. Name it: `FTT42.sol` or `FTT42MultiSig.sol`
3. Copy 'code/FTT42.sol' or 'code/FTT42MultiSig.sol' contract code and Paste it
4. Save the file (Ctrl+S)

### Step 3: Compile Contract

1. Click "Solidity Compiler" icon (left sidebar)
2. Wait for green checkmark ✅

### Step 4: Connect MetaMask

1. Environment dropdown: Select **"Browser Extension"** ->  **"Injected Provider - MetaMask"**
2. MetaMask popup appears → Click "Connect"
3. Click "Deploy & Run Transactions" icon
4. Verify connection:
   - Shows "Injected Provider - MetaMask"
   - Shows your address
   - Shows "Sepolia (11155111)"

### Step 5: Prepare Constructor Arguments (for FTT42MultiSig)

MultiSig requires constructor parameters:

**Format:**
```
["0xOwner1","0xOwner2","0xOwner3"], 2
```

**Example (2-of-3 MultiSig):**
```
["0x1234...","0x5678...","0x9abc..."], 2
```

**Important:**
- Use actual addresses (0x followed by 40 hex characters)
- Must have at least 1 owner
- Maximum 20 owners
- Approvals must be ≤ number of owners
- Each address must be unique
- No zero addresses allowed

### Step 6: Deploy Contract

1. In "Contract" dropdown, select **"FTT42MultiSig"**
2. Expand the deployment section by clicking the ▼ arrow
3. You'll see input fields for constructor parameters

**Enter Constructor Arguments:**

**_OWNERS (address[] memory):**
```
["0x193ba1f6deb2f2f6e83f3cace7d15eca6f64ef4a","0xdd62f6b552f3900f68b370e3e3f9d6ffa938c3ef","0xbc3221d4d198a4222e570c27ffd30b0fa5a848a8"]
```

**_APPROVALSREQUIRED (uint256):**
```
2
```

## Result

### FTT42:
- Contract deployed on **Sepolia testnet**
- Contract address: ```0x77B2479b7776740018366Fd07d7a8Cd25483D7bf```
- Transaction hash: ```0xf845ea676993d6932ae780269f6ef82642a4f798500a64e3bac1bfa08a92f3cc```
- View on Sepolia Etherscan: [https://sepolia.etherscan.io/token/0x77b2479b7776740018366fd07d7a8cd25483d7bf](https://sepolia.etherscan.io)

### FTT42MultiSig:
- Contract deployed on **Sepolia testnet**
- Contract address: ```0xb8D00E75dF890c09c54cf43e5De00185f8a2d7e8```
- Transaction hash: ```0xa0882c626ccfc9e7c823c2d5bae2de3d441d4e38cf73d1704712e179be2705a0```
- View on Sepolia Etherscan: [https://sepolia.etherscan.io/token/0xb8d00e75df890c09c54cf43e5de00185f8a2d7e8](https://sepolia.etherscan.io)

## Useful Links

### Tools Used

- **MetaMask Wallet**: [https://metamask.io](https://metamask.io)
- **Remix IDE**: [https://remix.ethereum.org](https://remix.ethereum.org)
- **Google Cloud Faucet**: [https://cloud.google.com/application/web3/faucet/ethereum/sepolia](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)

### Block Explorers

- **Sepolia Etherscan**: [https://sepolia.etherscan.io](https://sepolia.etherscan.io)

### Documentation

- **MetaMask Guide**: [https://docs.metamask.io](https://docs.metamask.io)
- **Remix Documentation**: [https://remix-ide.readthedocs.io](https://remix-ide.readthedocs.io)
- **Sepolia Network Info**: [https://ethereum.org/en/developers/docs/networks/#sepolia](https://ethereum.org/en/developers/docs/networks/#sepolia)

## Notes

- Used testnet for safe testing
- No real ETH required - only test ETH
- Deployment successful with MetaMask + Remix + Sepolia
- Always test on testnet before mainnet deployment
<!--
**Example Screenshot Location:**
```
Deploy section:
_OWNERS: ["0x123...","0x456...","0x789..."]
_APPROVALSREQUIRED: 2
```

4. Click orange **"transact"** button
5. MetaMask popup appears
6. Review:
   - Gas estimate: ~2,500,000
   - Cost: ~$1-3 worth of SepoliaETH
7. Click **"Confirm"**
8. Wait 10-30 seconds for deployment

### Step 7: Verify Deployment Success

**In Remix Console:**
1. Look for green checkmark
2. Expand transaction details
3. Find "contract address"
4. **COPY AND SAVE THIS ADDRESS!**

**In MetaMask:**
1. Click recent transaction
2. Should show "Contract Deployment"
3. Status: Confirmed ✅

**On Sepolia Etherscan:**
1. Go to https://sepolia.etherscan.io
2. Paste contract address
3. Verify contract creation succeeded

### Step 8: Test Deployment in Remix

In "Deployed Contracts" section (expand your contract):

**Read Functions (blue buttons, free):**

1. Click `getOwners`
   - Should return array of owner addresses
   - Verify all owners are correct

2. Click `approvalsRequired`
   - Should return your threshold (e.g., 2)

3. Click `totalSupply`
   - Should return 1337000000000000000000

4. Click `balanceOf` → Enter contract address
   - Should return 1337000000000000000000
   - All tokens are in the contract

5. Click `name` → Returns "FTT42"

6. Click `symbol` → Returns "FTT"

7. Click `isOwner` → Enter an owner address
   - Should return true
   - Try non-owner address → returns false

---

## Testing MultiSig Workflow

### Test 1: Propose Transaction

**Must be called by an owner!**

1. Ensure correct owner account connected in MetaMask
2. In Remix, find `proposeTransaction` (orange button)
3. Enter:
   - `_to`: Recipient address (can be another owner or any address)
   - `_amount`: 100000000000000000000 (= 100 FTT)
4. Click "transact"
5. Confirm in MetaMask
6. Wait for confirmation
7. Check console for transaction ID (txId = 0 for first transaction)

**Verify:**
- Click `getTransactionsCount` → Should return 1
- Click `getTransaction` with index 0 → See transaction details

### Test 2: Approve Transaction

**Switch to second owner account:**

1. In MetaMask, switch to Owner 2 account
2. Remix should auto-detect the switch
3. Verify correct account shown in Remix

**Approve:**
1. Find `approveTransaction` function
2. Enter `_txId`: 0
3. Click "transact"
4. Confirm in MetaMask
5. Wait for confirmation

**Verify:**
- Click `getApprovalCount` with txId 0 → Should return 1
- Click `isApproved` with txId 0 → Still false (need 2 approvals)

### Test 3: Second Approval

**Switch to third owner OR stay with second:**

1. Switch to another owner account in MetaMask
2. Call `approveTransaction` with txId 0
3. Confirm transaction

**Verify:**
- `getApprovalCount` with 0 → Should return 2
- `isApproved` with 0 → Should return true ✅

### Test 4: Execute Transaction

**Any owner can execute once approved:**

1. With any owner account
2. Find `executeTransaction`
3. Enter `_txId`: 0
4. Click "transact"
5. Confirm in MetaMask
6. Wait for confirmation

**Verify:**
- Click `balanceOf` with recipient address → Should show 100 FTT
- Click `balanceOf` with contract address → Should show 1237 FTT
- Click `getTransaction` with 0 → `executed` should be true

**Congratulations! You've completed the full MultiSig workflow!** 🎉

---

## Contract Verification on Etherscan

### Method 1: Flatten and Verify Manually

1. **Flatten Contract:**
   - In Remix, right-click `FTT42MultiSig.sol`
   - Select "Flatten"
   - Copy all flattened code

2. **Go to Etherscan:**
   - Visit https://sepolia.etherscan.io/verifyContract
   - Enter your contract address

3. **Fill Form:**
   - Compiler Type: Solidity (Single file)
   - Compiler Version: v0.8.20 (match your version exactly)
   - Open Source License Type: MIT

4. **Paste Code:**
   - Paste flattened contract code

5. **Constructor Arguments:**
   - This is the tricky part for MultiSig
   - You need ABI-encoded constructor arguments

**Get Constructor Arguments ABI:**

Use this tool: https://abi.hashex.org/

**Steps:**
1. Go to ABI encoding tool
2. Select "Constructor"
3. Add parameters:
   - Type: `address[]`, Value: `["0xAddr1","0xAddr2","0xAddr3"]`
   - Type: `uint256`, Value: `2`
4. Click "Encode"
5. Copy the result (long hex string)
6. Paste in Etherscan "Constructor Arguments" field

6. **Submit:**
   - Complete CAPTCHA
   - Click "Verify and Publish"
   - Wait for success message

### Method 2: Using Remix Plugin

1. In Remix Plugin Manager, search "Etherscan"
2. Activate plugin
3. Get Etherscan API key from etherscan.io
4. Enter API key in plugin
5. Select deployed contract
6. Click "Verify"
7. Enter constructor arguments when prompted
8. Wait for confirmation

---

## Post-Deployment Tasks

### 1. Add Token to MetaMask

**For Each Owner:**
1. Switch to owner account in MetaMask
2. Ensure on Sepolia network
3. Click "Import tokens"
4. Enter contract address
5. Token symbol: FTT (auto-fills)
6. Decimals: 18 (auto-fills)
7. Click "Import"

**Note:** Token balance will show in contract, not owner wallets initially.

### 2. Document Deployment

```
FTT42 MultiSig Deployment Record
================================
Contract Address: 0xYourContractAddress
Network: Sepolia Testnet
Deployer: 0xYourDeployerAddress
Transaction Hash: 0xYourTxHash
Block Number: #BlockNumber
Timestamp: YYYY-MM-DD HH:MM:SS

MultiSig Configuration:
- Total Owners: 3
- Owner 1: 0xOwner1Address
- Owner 2: 0xOwner2Address
- Owner 3: 0xOwner3Address
- Approvals Required: 2
- Ratio: 2-of-3

Token Details:
- Name: FTT42
- Symbol: FTT
- Decimals: 18
- Total Supply: 1,337 FTT
- Initial Holder: Contract itself

Links:
- Etherscan: https://sepolia.etherscan.io/address/0xYour...
- Verified: Yes/No
```

### 3. Update Project Files

**README.md:**
```markdown
## MultiSig Deployment

- **Network:** Sepolia Testnet
- **Contract Address:** `0xYourContractAddress`
- **Owners:** 3
- **Threshold:** 2-of-3
- **Etherscan:** [View Contract](https://sepolia.etherscan.io/address/0xYour...)
```

---

## Using MultiSig via Etherscan

After verification, you can interact via Etherscan:

### Read Contract

1. Go to contract page on Etherscan
2. Click "Contract" tab
3. Click "Read Contract"
4. View all data without gas fees:
   - getOwners
   - approvalsRequired
   - balanceOf
   - getTransaction
   - etc.

### Write Contract

1. Click "Write Contract"
2. Click "Connect to Web3"
3. Connect MetaMask
4. **Ensure you're connected as an owner!**
5. Use functions:
   - proposeTransaction
   - approveTransaction
   - executeTransaction
   - revokeApprovedTransaction
   - cancelTransaction

---

## Troubleshooting

### "Not owner" Error

**Problem:** Function reverts with "Not owner"
**Solution:**
- Check MetaMask is connected with owner account
- Verify address is in owner list (call `getOwners`)
- Switch to correct owner account

### "Transaction already approved"

**Problem:** Can't approve twice with same account
**Solution:**
- This is correct behavior
- Switch to different owner account
- Each owner can only approve once

### "Not enough approvals"

**Problem:** Can't execute transaction
**Solution:**
- Check current approvals: `getApprovalCount(txId)`
- Need at least `approvalsRequired` approvals
- Get more owners to approve first

### "Transaction already executed"

**Problem:** Can't execute or modify executed transaction
**Solution:**
- This is correct behavior
- Transaction can only execute once
- Create new transaction if needed

### "Invalid owner address"

**Problem:** Deployment fails
**Solution:**
- Check all addresses are valid (0x + 40 hex chars)
- No zero addresses
- No duplicate addresses
- Format: `["0xAddr1","0xAddr2"]`

### Constructor Arguments Encoding

**Problem:** Verification fails
**Solution:**
- Use ABI encoding tool: https://abi.hashex.org/
- Double-check owner addresses
- Verify approval number is correct
- Ensure no spaces in addresses

---

## Security Best Practices

### Owner Management
- ✅ Choose trustworthy co-owners
- ✅ Use separate accounts for each owner
- ✅ Test with small amounts first
- ✅ Establish communication channel
- ✅ Document who owns what address

### Transaction Safety
- ✅ Verify recipient address before proposing
- ✅ Double-check amounts (remember 18 decimals!)
- ✅ Coordinate with other owners before executing
- ✅ Cancel malicious or incorrect proposals
- ✅ Keep track of transaction IDs

### Account Security
- ❌ Never share private keys
- ❌ Never share seed phrases
- ❌ Don't reuse personal wallet as owner
- ❌ Don't approve transactions blindly
- ❌ Don't lose access to owner accounts

---

## MultiSig Workflow Summary

```
1. PROPOSE
   └─ Owner A: proposeTransaction(to, amount)
      └─ Creates txId 0

2. APPROVE
   ├─ Owner B: approveTransaction(0)
   │  └─ Approvals: 1/2
   └─ Owner C: approveTransaction(0)
      └─ Approvals: 2/2 ✅

3. EXECUTE
   └─ Any Owner: executeTransaction(0)
      └─ Tokens sent! 🎉

Optional:
├─ REVOKE: revokeApprovedTransaction(0)
└─ CANCEL: cancelTransaction(0)
```

---

## Quick Reference

### Network Details
```
Network: Sepolia Testnet
Chain ID: 11155111
Currency: SepoliaETH
Explorer: https://sepolia.etherscan.io
```

### Contract Functions

**Propose:** `proposeTransaction(address to, uint256 amount)`
**Approve:** `approveTransaction(uint256 txId)`
**Execute:** `executeTransaction(uint256 txId)`
**Revoke:** `revokeApprovedTransaction(uint256 txId)`
**Cancel:** `cancelTransaction(uint256 txId)`

**View Owners:** `getOwners()`
**View Threshold:** `approvalsRequired()`
**View Transaction:** `getTransaction(uint256 index)`
**Check Approvals:** `getApprovalCount(uint256 txId)`
**Check if Ready:** `isApproved(uint256 txId)`

---
