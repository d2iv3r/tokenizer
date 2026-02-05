# FTT42 Token Project

Educational ERC-20 token with simple and multisig implementations.

## Overview

FTT42 demonstrates secure token development using Solidity and OpenZeppelin libraries.

**Two Versions:**
- **FTT42:** Simple ERC-20 token
- **FTT42MultiSig:** Token with built-in multisignature wallet

**Purpose:** Educational only | **Value:** None

---

## Quick Start

### Requirements
- Web browser
- [Remix IDE](https://remix.ethereum.org) (no installation)

### Setup

1. Open [remix.ethereum.org](https://remix.ethereum.org)
2. Create file: `FTT42.sol` or `FTT42MultiSig.sol`
3. Copy code from `/code` folder
4. Compile (Solidity 0.8.20+)
5. Deploy to Remix VM

---

## Documentation

- **[User Guide](documentation/user-guide.md)** - How to use FTT42
- **[Developer Guide](developer-guide.md)** - Development and customization
- **[Whitepaper](documentation/whitepaper.md)** - Technical details
- **[Deployment Guide](deployment/deployment-guide.md)** - Deployment instructions

## Verified Contracts

✅ **Sepolia Testnet:**
- [FTT42](https://sepolia.etherscan.io/token/0x77b2479b7776740018366fd07d7a8cd25483d7bf) - `0x77B2479b7776740018366Fd07d7a8Cd25483D7bf`
- [FTT42MultiSig](https://sepolia.etherscan.io/token/0xb8d00e75df890c09c54cf43e5de00185f8a2d7e8) - `0xb8D00E75dF890c09c54cf43e5De00185f8a2d7e8`

---

## Features

### FTT42 Token
- Fixed supply: 1,337 FTT
- No admin functions
- Full ERC-20 compliance
- Decentralized

### FTT42 MultiSig
- Multi-owner approval system
- Configurable threshold (1-20 owners)
- Transaction proposals & approvals
- Enhanced security

---

## Contract Details

**Token Information:**
- Symbol: FTT
- Decimals: 18
- Total Supply: 1,337 FTT
- Standard: ERC-20

**Technology:**
- Solidity: 0.8.20
- Libraries: OpenZeppelin
- Testing: Remix VM

---

## Use Cases

**Learning:**
- Study ERC-20 standard
- Understand multisig patterns
- Practice smart contract deployment

**Organizations:**
- Shared treasury management
- Multi-approval spending
- Transparent budgeting

---

## Security

- Solidity 0.8.20 (overflow protection)
- OpenZeppelin audited libraries
- No upgradeable patterns
- Comprehensive input validation
- Event logging

---

## Key Functions

### ERC-20 Functions
- `balanceOf(address)` - Check balance
- `transfer(to, amount)` - Send tokens
- `approve(spender, amount)` - Approve spending
- `transferFrom(from, to, amount)` - Transfer on behalf

### MultiSig Functions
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

## Project Structure

```
tokenizer/
├── code/
│   ├── ftt42.sol           # Simple token
│   └── ftt42MultiSig.sol   # MultiSig token
├── documentation/
│   ├── user-guide.md       # Usage instructions
│   ├── whitepaper.md       # Technical details
│   └── README.md           # Documentation index
└── deployment/
    └── deployment-guige.md # Deployment guide
```

---

## Learning Resources

- **Solidity:** [docs.soliditylang.org](https://docs.soliditylang.org/)
- **OpenZeppelin:** [openzeppelin.com/contracts](https://www.openzeppelin.com/contracts)
- **Remix:** [remix.ethereum.org](https://remix.ethereum.org/)
- **ERC-20:** [eips.ethereum.org/EIPS/eip-20](https://eips.ethereum.org/EIPS/eip-20)

---

## Disclaimer

**EDUCATIONAL PROJECT - NO MONETARY VALUE**

FTT42:
- Is for **educational purposes only**
- Has **NO real monetary value**
- Is **NOT an investment**
- Should be tested in **Remix VM or testnets only**
- Is provided **AS-IS without warranties**

Blockchain transactions are irreversible. Use at your own risk.

---

## License

MIT License - Educational purposes

---

**Built for learning Solidity and smart contract development**