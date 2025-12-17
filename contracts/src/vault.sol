// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IVault {
    function deposit(uint256 amount) external returns (uint256);
    function withdraw(uint256 shares) external returns (uint256);
    function balanceOf(address account) external view returns (uint256);
}

interface IStrategy {
    function invest(uint256 amount) external;
    function divest(uint256 amount) external;
}

// Base contract for Vault functionality
abstract contract VaultBase {
    uint256 public totalAssets;
    address public owner;

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }
}

contract Vault is VaultBase, IVault {
    IERC20 public asset;
    IStrategy public strategy;

    mapping(address => uint256) public shares;
    uint256 public totalShares;

    constructor(address _asset, address _strategy) {
        asset = IERC20(_asset);
        strategy = IStrategy(_strategy);
        owner = msg.sender;
    }

    function deposit(uint256 amount) external override returns (uint256) {
        // Implementation
        return 0;
    }

    function withdraw(uint256 sharesAmount) external override returns (uint256) {
        // Implementation
        return 0;
    }

    function balanceOf(address account) external view override returns (uint256) {
        return shares[account];
    }
}

interface IERC20 {
    function transferFrom(address from, address to, uint256 amount) external returns (bool);
    function transfer(address to, uint256 amount) external returns (bool);
}