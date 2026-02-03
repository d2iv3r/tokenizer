// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/**
 * @title FTT42MultiSig
 * @notice A multisignature wallet contract for ERC20 token transfers
 * @dev Implements multi-owner approval mechanism for token transfers
 */
contract FTT42MultiSig is ERC20 {
    // STATE VARIABLES
    uint256 public constant MAX_OWNERS = 20;
    address[] private owners;
    uint256 public immutable approvalsRequired;
    mapping(address => bool) public isOwner;
    struct Transaction {
        address to;
        uint256 amount;
        uint256 approvals;
        bool executed;
        bool cancelled;
    }
    Transaction[] private transactions;
    mapping(uint256 => mapping(address => bool)) public approvedTxs;

    // MODIFIERS
    modifier onlyOwner() {
        require(isOwner[msg.sender], "Not owner");
        _;
    }
    modifier txExists(uint256 _txId) {
        require(_txId < transactions.length, "Transaction not exist");
        _;
    }
    modifier notApproved(uint256 _txId) {
        require(!approvedTxs[_txId][msg.sender], "Transaction already approved");
        _;
    }
    modifier notExecuted(uint256 _txId) {
        require(!transactions[_txId].executed, "Transaction already executed");
        _;
    }
    modifier notCancelled(uint256 _txId) {
        require(!transactions[_txId].cancelled, "Transaction already cancelled");
        _;
    }

    // EVENTS
    event TransactionProposed(uint256 indexed txId, address indexed proposer, address to, uint256 amount);
    event TransactionApproved(uint256 indexed txId, address indexed approver);
    event TransactionRevoked(uint256 indexed txId, address indexed revoker);
    event TransactionExecuted(uint256 indexed txId, address indexed executer);
    event TransactionCancelled(uint256 indexed txId, address indexed canceller);

    // CONSTRUCTOR
    /**
    * @notice Initializes the multisig wallet
    * @param _owners Array of owner addresses
    * @param _approvalsRequired Number of approvals needed for execution
    */
    constructor(address[] memory _owners, uint256 _approvalsRequired) ERC20("FTT42", "FTT"){
        require(_owners.length > 0, "Owners required");
        require(_owners.length <= MAX_OWNERS, "Too many owners");
        require(_approvalsRequired > 0 && _approvalsRequired <= _owners.length, "Invalid Approval Required number");
        for (uint i=0; i < _owners.length;i++) {
            address owner = _owners[i];
            require(owner != address(0), "Invalid owner adress");
            require(!isOwner[owner], "Owner not unique");
            isOwner[owner] = true;
            owners.push(owner);
        }
        _msgSender();
        approvalsRequired = _approvalsRequired;
        _mint(address(this), 1337 * 10 ** decimals());
    }

    // VIEW FUNCTIONS
    function getTransactions(uint256 startIndex, uint256 count) external view returns(Transaction[] memory) {
        require(startIndex < transactions.length, "Invalid start index");
        uint256 endIndex = startIndex + count;
        if (endIndex > transactions.length)
            endIndex = transactions.length;

        uint256 resultCount = endIndex - startIndex;
        Transaction[] memory result = new Transaction[](resultCount);
        for (uint256 i = 0; i < resultCount; i++) {
            result[i] = transactions[startIndex + i];
        }
        return result;
    }

    function getTransaction(uint256 index) external view returns (Transaction memory) {
        require(index < transactions.length, "Index out of bounds");
        return transactions[index];
    }

    function getOwners() external view returns (address[] memory) {
        return owners;
    }

    function getTransactionsCount() external view returns (uint256) {
        return transactions.length;
    }

    function getApprovalCount(uint256 _txId) external view notCancelled(_txId) txExists(_txId) returns (uint256) {
        return transactions[_txId].approvals;
    }

    function isApproved(uint256 _txId) external view notCancelled(_txId) txExists(_txId) returns (bool) {
        return transactions[_txId].approvals >= approvalsRequired;
    }

    // TRANSACTION FUNCTIONS
    /**
     * @notice Proposes a new transaction
     * @param _to Recipient address
     * @param _amount Amount of tokens to transfer
     */
    function proposeTransaction(address _to, uint256 _amount) external onlyOwner {
        require(_to != address(0), "Invalid destination address");
        require(_amount > 0, "Amount must be greater than 0");
        transactions.push(Transaction({
            to: _to,
            amount: _amount,
            approvals: 0,
            executed: false,
            cancelled: false
        }));
        emit TransactionProposed(transactions.length - 1, msg.sender, _to, _amount);
    }

    /**
     * @notice Approves a pending transaction
     * @param _txId Transaction ID to approve
     */
    function approveTransaction(uint256 _txId) external notApproved(_txId) notExecuted(_txId) notCancelled(_txId) txExists(_txId) onlyOwner {
        approvedTxs[_txId][msg.sender] = true;
        transactions[_txId].approvals++;
        emit TransactionApproved(_txId, msg.sender);
    }

    /**
     * @notice Revokes approval for a transaction
     * @param _txId Transaction ID to revoke
     */
    function revokeApprovedTransaction(uint256 _txId) external notExecuted(_txId) notCancelled(_txId) txExists(_txId) onlyOwner {
        require(approvedTxs[_txId][msg.sender], "Transaction not approved");
        transactions[_txId].approvals--;
        delete approvedTxs[_txId][msg.sender];
        emit TransactionRevoked(_txId, msg.sender);
    }

    /**
     * @notice Executes an approved transaction
     * @param _txId Transaction ID to execute
     */
    function executeTransaction(uint256 _txId) external notExecuted(_txId) notCancelled(_txId) txExists(_txId) onlyOwner {
        require(transactions[_txId].approvals >= approvalsRequired, "Not enough approvals");
        require(balanceOf(address(this)) >= transactions[_txId].amount, "Not enough balance");
        Transaction storage transaction = transactions[_txId];
        transaction.executed = true;
        _transfer(address(this), transaction.to, transaction.amount);
        emit TransactionExecuted(_txId, msg.sender);
    }

    /**
     * @notice Cancels a pending transaction
     * @param _txId Transaction ID to cancel
     */
    function cancelTransaction(uint256 _txId) external notCancelled(_txId) notExecuted(_txId) txExists(_txId) onlyOwner {
        transactions[_txId].cancelled = true;
        emit TransactionCancelled(_txId, msg.sender);
    }
}
