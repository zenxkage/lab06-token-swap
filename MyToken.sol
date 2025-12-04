// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title MyToken (MTK)
 * @dev Minimal, safe and verifiable ERC20 token with Ownable, mint and burn.
 * Single-file implementation (no external imports) to simplify verification.
 *
 * Features:
 * - ERC20 standard
 * - Ownable (owner can mint)
 * - mint() onlyOwner
 * - burn() for token holders
 * - approve/transferFrom/allowance
 *
 * NOTE: This is a simple token for teaching / testnet use. Do NOT use
 * this exact contract in production without a security audit.
 */

contract MyToken {
    // ERC20 basic data
    string public name;
    string public symbol;
    uint8 public immutable decimals;
    uint256 public totalSupply;

    // owner
    address public owner;

    // balances and allowances
    mapping(address => uint256) private _balances;
    mapping(address => mapping(address => uint256)) private _allowances;

    // events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    // modifiers
    modifier onlyOwner() {
        require(msg.sender == owner, "MyToken: caller is not the owner");
        _;
    }

    /**
     * @dev Constructor mints initial supply to deployer.
     * @param _name Token name
     * @param _symbol Token symbol
     * @param _initialSupply Initial supply in whole tokens (will be multiplied by 10**decimals)
     */
    constructor(string memory _name, string memory _symbol, uint256 _initialSupply) {
        name = _name;
        symbol = _symbol;
        decimals = 18;
        owner = msg.sender;

        uint256 initial = _initialSupply * (10 ** uint256(decimals));
        _mint(msg.sender, initial);
        emit OwnershipTransferred(address(0), owner);
    }

    /**
     * @dev Transfer ownership to new address. Only owner.
     */
    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "MyToken: new owner is the zero address");
        emit OwnershipTransferred(owner, newOwner);
        owner = newOwner;
    }

    // ---------------------
    // ERC20 standard API
    // ---------------------

    function balanceOf(address account) external view returns (uint256) {
        return _balances[account];
    }

    function allowance(address tokenOwner, address spender) external view returns (uint256) {
        return _allowances[tokenOwner][spender];
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        _approve(msg.sender, spender, amount);
        return true;
    }

    function increaseAllowance(address spender, uint256 addedValue) external returns (bool) {
        _approve(msg.sender, spender, _allowances[msg.sender][spender] + addedValue);
        return true;
    }

    function decreaseAllowance(address spender, uint256 subtractedValue) external returns (bool) {
        uint256 current = _allowances[msg.sender][spender];
        require(current >= subtractedValue, "MyToken: decreased allowance below zero");
        _approve(msg.sender, spender, current - subtractedValue);
        return true;
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        _transfer(msg.sender, to, amount);
        return true;
    }

    function transferFrom(address from, address to, uint256 amount) external returns (bool) {
        uint256 currentAllowance = _allowances[from][msg.sender];
        require(currentAllowance >= amount, "MyToken: transfer amount exceeds allowance");
        _transfer(from, to, amount);
        _approve(from, msg.sender, currentAllowance - amount);
        return true;
    }

    // ---------------------
    // Mint / Burn (Owner)
    // ---------------------

    /**
     * @dev Mint new tokens to `to`. Only owner.
     */
    function mint(address to, uint256 amount) external onlyOwner returns (bool) {
        _mint(to, amount);
        return true;
    }

    /**
     * @dev Burn tokens from caller.
     */
    function burn(uint256 amount) external returns (bool) {
        _burn(msg.sender, amount);
        return true;
    }

    // ---------------------
    // Internal helpers
    // ---------------------

    function _transfer(address from, address to, uint256 amount) internal {
        require(from != address(0), "MyToken: transfer from zero address");
        require(to != address(0), "MyToken: transfer to zero address");
        uint256 fromBalance = _balances[from];
        require(fromBalance >= amount, "MyToken: transfer amount exceeds balance");

        unchecked {
            _balances[from] = fromBalance - amount;
        }
        _balances[to] += amount;

        emit Transfer(from, to, amount);
    }

    function _mint(address to, uint256 amount) internal {
        require(to != address(0), "MyToken: mint to zero address");
        totalSupply += amount;
        _balances[to] += amount;
        emit Transfer(address(0), to, amount);
    }

    function _burn(address from, uint256 amount) internal {
        require(from != address(0), "MyToken: burn from zero address");
        uint256 bal = _balances[from];
        require(bal >= amount, "MyToken: burn amount exceeds balance");
        unchecked {
            _balances[from] = bal - amount;
        }
        totalSupply -= amount;
        emit Transfer(from, address(0), amount);
    }

    function _approve(address tokenOwner, address spender, uint256 amount) internal {
        require(tokenOwner != address(0), "MyToken: approve from zero address");
        require(spender != address(0), "MyToken: approve to zero address");
        _allowances[tokenOwner][spender] = amount;
        emit Approval(tokenOwner, spender, amount);
    }
}
