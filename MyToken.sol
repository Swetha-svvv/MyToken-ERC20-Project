// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MyToken {
    // -----------------------------
    // Token Metadata
    // -----------------------------
    string public name = "MyToken";        // Token name
    string public symbol = "MTK";          // Token symbol
    uint8 public decimals = 18;            // Standard ERC-20 decimals
    uint256 public totalSupply;            // Total token supply

    // -----------------------------
    // Balances & Allowances
    // -----------------------------

    // Mapping to track balances: address => balance
    mapping(address => uint256) public balanceOf;

    // Nested mapping for allowances: owner => (spender => amount)
    mapping(address => mapping(address => uint256)) public allowance;

    // -----------------------------
    // Events
    // -----------------------------

    // Event emitted when tokens are transferred
    event Transfer(address indexed from, address indexed to, uint256 value);

    // Event emitted when allowance is set/updated
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // -----------------------------
    // Constructor
    // -----------------------------

    constructor(uint256 _totalSupply) {
        // Set totalSupply from parameter
        totalSupply = _totalSupply;

        // Assign entire supply to msg.sender (contract creator)
        balanceOf[msg.sender] = _totalSupply;

        // Log minting as a Transfer from address(0)
        emit Transfer(address(0), msg.sender, _totalSupply);
    }

    // -----------------------------
    // Core ERC-20 Functions
    // -----------------------------

    // Transfer tokens from caller to another address
    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");

        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;

        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    // Approve another address to spend tokens on your behalf
    function approve(address _spender, uint256 _value) public returns (bool success) {
        require(_spender != address(0), "Cannot approve zero address");

        allowance[msg.sender][_spender] = _value;

        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    // Transfer tokens from one address to another using allowance
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[_from] >= _value, "Insufficient balance");
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");

        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;
        allowance[_from][msg.sender] -= _value;

        emit Transfer(_from, _to, _value);
        return true;
    }

    // -----------------------------
    // Helper / Info Functions
    // -----------------------------

    function getTotalSupply() public view returns (uint256) {
        return totalSupply;
    }

    function getTokenInfo()
        public
        view
        returns (string memory, string memory, uint8, uint256)
    {
        return (name, symbol, decimals, totalSupply);
    }
}
