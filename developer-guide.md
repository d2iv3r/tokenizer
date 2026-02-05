# FTT42 Developer Guide

Guide for developers wanting to extend, modify, or customize FTT42 contracts.

---

## Development Environment Setup

### Requirements

- Web browser (Chrome, Firefox, Edge, Safari)
- MetaMask wallet (optional, for testnet deployment)
- Text editor or IDE (VS Code recommended)
- Git (optional, for version control)

### Remix IDE Setup

1. Visit [remix.ethereum.org](https://remix.ethereum.org)
2. No installation required - works entirely in browser
3. File Explorer opens on left sidebar
4. Code editor in center
5. Compiler and deployment tools on right sidebar

### Local Development (Optional)

If you prefer local development:

```bash
# Install Node.js and npm
npm install -g truffle  # or hardhat

# Clone the project
git clone <repo-url>
cd tokenizer

# Install dependencies
npm install

# Compile contracts
npx hardhat compile

# Run tests
npx hardhat test

# Deploy to testnet
npx hardhat run scripts/deploy.js --network sepolia
```

---

## Understanding the Code Structure

### FTT42.sol (Simple Token)

```solidity
// Import OpenZeppelin ERC20
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

// Inherit from ERC20
contract FTT42 is ERC20 {
    constructor() ERC20("FTT42", "FTT") {
        // Mint 1,337 tokens to deployer
        _mint(msg.sender, 1337 * 10 ** 18);
    }
}
```

**Key Components:**
- `ERC20` - Base token implementation
- `constructor()` - Runs once at deployment
- `_mint()` - Creates tokens (internal function)
- `msg.sender` - Address deploying contract

**Total Supply:** 1,337 FTT (fixed)

### FTT42MultiSig.sol (Advanced)

```solidity
// Access control
modifier onlyOwner() {
    require(isOwner(msg.sender), "Only owner");
    _;
}

// Transaction structure
struct Transaction {
    address to;
    uint amount;
    uint approvals;
    bool executed;
    bool cancelled;
}

// Propose transaction
function proposeTransaction(address _to, uint _amount) external onlyOwner {
    // Create proposal
}

// Approve transaction
function approveTransaction(uint _txId) external onlyOwner {
    // Track approvals
}

// Execute after threshold met
function executeTransaction(uint _txId) external onlyOwner {
    // Transfer tokens
}
```

**Key Components:**
- `onlyOwner` - Access control modifier
- `Transaction` - Data structure for proposals
- `mapping` - Track owners and approvals
- `require()` - Input validation

---

## Customization Guide

### Modify Token Supply

**Change from 1,337 to your amount:**

```solidity
// FTT42.sol - Change this line:
_mint(msg.sender, 1337 * 10 ** 18);  // Old

// To:
_mint(msg.sender, 10000 * 10 ** 18); // 10,000 tokens
```

### Modify Token Name/Symbol

```solidity
// FTT42.sol - Constructor
constructor() ERC20("FTT42", "FTT") {  // Name, Symbol
    _mint(msg.sender, 1337 * 10 ** 18);
}

// Change to:
constructor() ERC20("MyToken", "MTK") {
    _mint(msg.sender, 1337 * 10 ** 18);
}
```

### Modify MultiSig Threshold

```solidity
// FTT42MultiSig.sol - In constructor
uint256 public approvalsRequired = 2;  // Require 2 approvals

// Change to:
uint256 public approvalsRequired = 3;  // Require 3 approvals
```

### Modify Owner Count

```solidity
// FTT42MultiSig.sol - In constructor
require(_owners.length <= 20, "Max 20 owners");  // Current limit

// Change to:
require(_owners.length <= 50, "Max 50 owners");  // New limit
```

---

## Adding New Features

### Add Minting Function

```solidity
// FTT42.sol - Add to contract
import "@openzeppelin/contracts/access/Ownable.sol";

contract FTT42 is ERC20, Ownable {
    function mint(address to, uint amount) external onlyOwner {
        _mint(to, amount);
    }
}
```

### Add Burning Function

```solidity
// FTT42.sol - Add to contract
function burn(uint amount) external {
    _burn(msg.sender, amount);
}
```

### Add Pause Function

```solidity
// FTT42.sol - Add to contract
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol";

contract FTT42 is ERC20, ERC20Pausable, Ownable {
    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }
}
```

### Add Transaction Limits (MultiSig)

```solidity
// FTT42MultiSig.sol - Add to contract
uint public maxTransactionAmount = 1000 * 10 ** 18;

function proposeTransaction(address _to, uint _amount) external onlyOwner {
    require(_amount <= maxTransactionAmount, "Amount exceeds limit");
    // ... rest of function
}

function setMaxTransactionAmount(uint _amount) external onlyOwner {
    maxTransactionAmount = _amount;
}
```

---

## Testing Guide

### Test in Remix VM (Easy)

1. Open Remix IDE
2. Load contract
3. Click "Deploy & Run Transactions"
4. Select "Remix VM" environment
5. Click "Deploy"
6. Test functions interactively

### Test Scenarios

**FTT42 Token:**
```
1. Deploy contract
2. Check initial balance of deployer
3. Transfer tokens to another address
4. Check new balances
5. Test approve/transferFrom
```

**FTT42 MultiSig:**
```
1. Deploy with 3 owners, 2 approvals required
2. Owner A: Propose transaction (get txId)
3. Owner B: Approve transaction (count = 1)
4. Owner C: Approve transaction (count = 2)
5. Any owner: Execute transaction
6. Verify tokens transferred
```

### Local Testing (Hardhat)

```bash
# Create test file: test/FTT42.test.js
const { expect } = require("chai");

describe("FTT42", function () {
    it("Should have initial supply", async function () {
        const FTT42 = await ethers.getContractFactory("FTT42");
        const token = await FTT42.deploy();
        const balance = await token.balanceOf(await ethers.getSigners()[0].getAddress());
        expect(balance).to.equal(ethers.parseEther("1337"));
    });
});

# Run tests
npx hardhat test
```

---

## Best Practices

### Code Style

- Use clear variable names: `approvalsRequired` not `ar`
- Add comments for complex logic
- Follow Solidity naming conventions: `camelCase` for functions
- Use `require()` for validations with clear messages

### Security Checks

- Validate all inputs: `require(_address != address(0))`
- Check state before state changes
- Use `address(0)` check for zero addresses
- Emit events for important actions

### Gas Optimization

```solidity
// ❌ Inefficient
for (uint i = 0; i < owners.length; i++) {
    if (owners[i] == msg.sender) return true;
}

// ✅ Better - Use mapping
mapping(address => bool) public isOwner;

// Then just:
return isOwner[msg.sender];
```

### Documentation

```solidity
/// @notice Check if address is owner
/// @param _address Address to check
/// @return bool True if owner, false otherwise
function checkOwner(address _address) external view returns (bool) {
    return isOwner[_address];
}
```

---

## Deployment Checklist

Before deploying to testnet or mainnet:

- [ ] Test all functions in Remix VM
- [ ] Verify contract logic is correct
- [ ] Check constructor parameters are correct
- [ ] Ensure you have testnet ETH for gas fees
- [ ] Double-check recipient addresses
- [ ] Test on Sepolia before mainnet
- [ ] Verify contracts on Etherscan
- [ ] Document deployed contract addresses

---

## Common Issues & Solutions

### Issue: "Compiler version not compatible"

**Solution:** Ensure pragma matches:
```solidity
pragma solidity ^0.8.20;  // Must match contract
```

### Issue: "Constructor arguments don't match"

**Solution:** For MultiSig, format must be exact:
```
["0xAddress1","0xAddress2","0xAddress3"], 2
```

### Issue: "Insufficient gas"

**Solution:**
- Increase gas limit
- Simplify contract logic
- Use Remix VM for testing (free gas)

### Issue: "Transaction failed - unknown reason"

**Solution:**
- Check `require()` statements
- Verify sender has permissions
- Check token balance
- Look at transaction logs

---

## OpenZeppelin Integration

### Import Pattern

```solidity
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
```

### Available Extensions

- `ERC20Burnable` - Add burn functionality
- `ERC20Pausable` - Add pause/unpause
- `Ownable` - Owner-based access control
- `AccessControl` - Role-based access

### Using in Remix

1. Click "File Explorer" icon (left sidebar)
2. Click "+" to create file
3. Or directly import from npm:
   ```solidity
   import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
   ```

---

## Version Management

### Solidity Versions

- `0.8.0+` - Overflow protection (recommended)
- `0.8.20` - Used in this project
- Latest - Check for new features

### OpenZeppelin Versions

- `v5.0+` - Latest (requires Solidity 0.8.0+)
- `v4.x` - Previous stable version

**Switch version in Remix:**
Settings → Compiler → Select version

---

## Resources

### Learning
- [Solidity Docs](https://docs.soliditylang.org/)
- [OpenZeppelin Docs](https://docs.openzeppelin.com/)
- [Remix Documentation](https://remix-ide.readthedocs.io/)

### Tools
- [Remix IDE](https://remix.ethereum.org/) - Browser-based
- [Hardhat](https://hardhat.org/) - Local development
- [Truffle](https://trufflesuite.com/) - Testing framework

### Standards
- [ERC-20 Standard](https://eips.ethereum.org/EIPS/eip-20)
- [Solidity Best Practices](https://docs.soliditylang.org/en/latest/security-considerations.html)

---

## Troubleshooting

### Getting Help

1. Check error message carefully
2. Look at transaction logs in Remix
3. Review Solidity documentation
4. Search GitHub issues
5. Ask in Solidity forums

### Debugging Tips

```solidity
// Add event for debugging
event Debug(string message, uint value);

// Use in function
emit Debug("Approval count", approvalCount);

// View in Remix transaction logs
```

---

## Contributing

### Making Changes

1. Create a new branch: `git checkout -b feature/your-feature`
2. Make changes to `.sol` files
3. Test thoroughly in Remix VM
4. Update documentation
5. Create pull request

### Pull Request Guidelines

- Clear description of changes
- Link related issues
- Include testing results
- Update documentation

---

**Happy developing! Start with Remix VM, test thoroughly, and deploy safely.** 🚀
