// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract Dungeon is ERC20, Ownable {
    constructor() ERC20("Dungeon", "DGN") Ownable(msg.sender) {}

    function mintToken(address to, uint256 score) external onlyOwner {
        _mint(to, score * 10 ** decimals());
    }

    function getBalance(address account) external view returns (uint256) {
        return balanceOf(account);
    }
}
