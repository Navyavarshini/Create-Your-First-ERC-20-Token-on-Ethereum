// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title MyToken - Simple ERC-20 token for learning
contract MyToken {
    // --- Token metadata ---
    string public name = "MyToken";
    string public symbol = "MTK";
    uint8 public decimals = 18;
    uint256 public totalSupply;

    // --- Balances and allowances ---
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    // --- Events ---
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // --- Constructor: mint entire supply to deployer ---
    /// @param _initialSupply initial supply given in whole tokens (not scaled by decimals)
    constructor(uint256 _initialSupply) {
        // scale supply by decimals so the constructor accepts "whole tokens"
        uint256 scaled = _initialSupply * (10 ** uint256(decimals));
        totalSupply = scaled;
        balanceOf[msg.sender] = scaled;
        emit Transfer(address(0), msg.sender, scaled);
    }

    // --- Internal transfer logic ---
    function _transfer(address _from, address _to, uint256 _value) internal {
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[_from] >= _value, "Insufficient balance");

        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;

        emit Transfer(_from, _to, _value);
    }

    // --- ERC-20: transfer ---
    function transfer(address _to, uint256 _value) public returns (bool) {
        _transfer(msg.sender, _to, _value);
        return true;
    }

    // --- ERC-20: approve ---
    function approve(address _spender, uint256 _value) public returns (bool) {
        require(_spender != address(0), "Cannot approve zero address");
        allowance[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    // --- ERC-20: transferFrom ---
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool) {
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");
        // decrease allowance first (best practice)
        allowance[_from][msg.sender] -= _value;
        _transfer(_from, _to, _value);
        return true;
    }

    // --- Helper functions (optional) ---
    function getTotalSupply() public view returns (uint256) {
        return totalSupply;
    }

    function getTokenInfo() public view returns (string memory, string memory, uint8, uint256) {
        return (name, symbol, decimals, totalSupply);
    }
}