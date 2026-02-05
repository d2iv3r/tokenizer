# FTT42 User Guide

## Introduction

FTT42 is an educational ERC-20 token with two versions:
- **FTT42:** Simple token for transfers
- **FTT42MultiSig:** Advanced version with multisignature wallet

**Note:** For educational purposes only. Has NO real monetary value.

---

## Getting Started with Remix

### What You Need

- Web browser
- [Remix IDE](https://remix.ethereum.org) (no installation required)

### Quick Setup

1. Open [remix.ethereum.org](https://remix.ethereum.org)
2. Create new file: `FTT42.sol` or `FTT42MultiSig.sol`
3. Copy contract code from `/code` folder
4. Click "Compile" tab
5. Select compiler version 0.8.0 or higher
6. Click "Compile"

---

## Deploying the Contract

For detailed deployment instructions, see the **[Deployment Guide](../deployment/deployment-guide.md)**

---

## Using FTT42 on Etherscan

### Accessing Contract on Etherscan

**Verified Contracts:**
- [FTT42](https://sepolia.etherscan.io/token/0x77b2479b7776740018366fd07d7a8cd25483d7bf)
- [FTT42MultiSig](https://sepolia.etherscan.io/token/0xb8d00e75df890c09c54cf43e5de00185f8a2d7e8)

1. Visit one of the verified contract links above
2. Click **"Contract"** tab
3. Click **"Write Contract"** (for sending transactions) or **"Read Contract"** (for viewing data)
4. Connect your MetaMask wallet (click "Connect to Web3")

### Read Functions (No Gas Required)

**Check Token Balance:**
1. Click **"Read Contract"** tab
2. Find `balanceOf` function
3. Enter wallet address
4. Click "Query"
5. Result shows balance in wei (divide by 10^18 for FTT amount)

**Check Total Supply:**
1. Find `totalSupply` function
2. Click "Query"
3. Shows 1337000000000000000000 (= 1,337 FTT)

**Check Owner Status (MultiSig):**
1. Find `isOwner` function
2. Enter address to check
3. Click "Query"
4. Returns `true` or `false`

### Write Functions (Requires Gas)

**Transfer Tokens:**
1. Click **"Write Contract"** tab
2. Connect MetaMask (click "Connect to Web3")
3. Find `transfer` function
4. Enter:
   - `to (address)`: Recipient address
   - `amount (uint256)`: Amount in wei (e.g., `1000000000000000000` = 1 FTT)
5. Click "Write"
6. Confirm transaction in MetaMask
7. Wait for confirmation

**Approve Spending:**
1. Find `approve` function
2. Enter:
   - `spender (address)`: Address allowed to spend
   - `amount (uint256)`: Maximum amount in wei
3. Click "Write"
4. Confirm in MetaMask

### Using MultiSig on Etherscan

**Propose Transaction:**
1. Connect wallet (must be an owner)
2. Find `proposeTransaction` function
3. Enter:
   - `_to (address)`: Recipient address
   - `_amount (uint256)`: Amount in wei
4. Click "Write"
5. Confirm in MetaMask
6. After confirmation, check logs for transaction ID

**Approve Transaction:**
1. Switch MetaMask to another owner account
2. Find `approveTransaction` function
3. Enter `_txId (uint256)`: Transaction ID from proposal
4. Click "Write"
5. Confirm in MetaMask

**Execute Transaction:**
1. Find `executeTransaction` function
2. Enter `_txId (uint256)`: Transaction ID
3. Click "Write"
4. Confirm in MetaMask
5. Tokens will be transferred if threshold is met

**Check Transaction Status:**
1. Click **"Read Contract"** tab
2. Find `getTransaction` function
3. Enter transaction ID
4. Click "Query"
5. View: recipient, amount, approvals, executed status, cancelled status

**Check Approval Count:**
1. Find `getApprovalCount` function
2. Enter transaction ID
3. Click "Query"
4. Shows current number of approvals

---

## Using FTT42 Token in Remix

### Check Balance

1. Expand deployed contract
2. Find `balanceOf` function
3. Enter an address
4. Click "call"

### Send Tokens

1. Find `transfer` function
2. Enter:
   - `to`: Recipient address
   - `amount`: Amount in wei (e.g., `1000000000000000000` = 1 FTT)
3. Click "transact"

### Approve Spending

1. Find `approve` function
2. Enter spender address and amount
3. Click "transact"

---

## Using FTT42 MultiSig in Remix

### Understanding MultiSig

**MultiSig** requires multiple approvals before sending tokens.

**Example:** 2-of-3 MultiSig = 3 owners, 2 must approve each transaction

### Workflow

```
1. Owner A proposes → Gets txId #0
2. Owner B approves txId #0
3. Owner C approves txId #0 → Threshold met
4. Any owner executes → Tokens sent
```

### Step 1: Propose Transaction

1. Find `proposeTransaction` function
2. Enter:
   - `_to`: Recipient address
   - `_amount`: Amount in wei (e.g., `100000000000000000000` = 100 FTT)
3. Click "transact"
4. Check logs for transaction ID

### Step 2: Approve Transaction

1. **Switch account** in Remix (top-right dropdown)
2. Find `approveTransaction` function
3. Enter `_txId` (e.g., 0)
4. Click "transact"
5. Repeat with other owners until threshold met

### Step 3: Execute Transaction

1. Check if approved: use `isApproved(txId)`
2. Find `executeTransaction` function
3. Enter `_txId`
4. Click "transact"
5. Tokens are sent!

### Additional Operations

**Revoke Approval:**
- Use `revokeApprovedTransaction` with txId

**Cancel Transaction:**
- Use `cancelTransaction` with txId

**View Details:**
- `getTransaction(txId)` - Transaction details
- `getApprovalCount(txId)` - Current approvals
- `approvalsRequired()` - Needed approvals

---

## Token Amounts Reference

FTT42 uses 18 decimals:

| Human-Readable | Wei (for Remix) |
|----------------|-----------------|
| 1 FTT | 1000000000000000000 |
| 10 FTT | 10000000000000000000 |
| 100 FTT | 100000000000000000000 |
| 1337 FTT | 1337000000000000000000 |

**Formula:** Amount × 10^18

---

## Resources

- **Remix IDE:** [remix.ethereum.org](https://remix.ethereum.org)
- **Solidity Docs:** [docs.soliditylang.org](https://docs.soliditylang.org)
- **OpenZeppelin:** [docs.openzeppelin.com](https://docs.openzeppelin.com)

---

## Quick Reference

**FTT42 Token:**
- Symbol: FTT
- Decimals: 18
- Total Supply: 1,337 FTT
- Standard: ERC-20

**Key Functions:**
- `balanceOf(address)` - Check balance
- `transfer(to, amount)` - Send tokens
- `approve(spender, amount)` - Approve spending
- `transferFrom(from, to, amount)` - Transfer on behalf

**MultiSig Functions:**
- `proposeTransaction(to, amount)` - Create proposal
- `approveTransaction(txId)` - Approve proposal
- `revokeApprovedTransaction(txId)` - Revoke approval
- `executeTransaction(txId)` - Execute when approved
- `cancelTransaction(txId)` - Cancel pending transaction
- `getTransaction(txId)` - View transaction details
- `getTransactions(startIndex, count)` - View multiple transactions
- `getTransactionsCount()` - Total number of transactions
- `getApprovalCount(txId)` - Current approval count
- `isApproved(txId)` - Check if transaction has enough approvals
- `getOwners()` - List all owners
- `approvalsRequired()` - Minimum approvals needed
- `isOwner(address)` - Check if address is owner

---

**Educational token for learning Solidity and ERC-20 development!**