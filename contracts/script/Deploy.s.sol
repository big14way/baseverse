// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/Dungeon.sol";
import "../src/DarkestDungeon.sol";

contract DeployScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerPrivateKey);

        console.log("Deploying contracts with account:", deployer);
        console.log("Account balance:", deployer.balance);

        vm.startBroadcast(deployerPrivateKey);

        // Deploy Dungeon Token (ERC-20)
        Dungeon dungeonToken = new Dungeon();
        console.log("Dungeon Token deployed at:", address(dungeonToken));

        // Deploy DarkestDungeon Game Contract (ERC-721)
        // Note: Using address(0) for gasback since Base doesn't have gasback
        DarkestDungeon gameContract = new DarkestDungeon(
            deployer,
            address(0),
            address(dungeonToken)
        );
        console.log("DarkestDungeon Game Contract deployed at:", address(gameContract));

        // Transfer ownership of Dungeon token to game contract
        dungeonToken.transferOwnership(address(gameContract));
        console.log("Dungeon Token ownership transferred to Game Contract");

        vm.stopBroadcast();

        console.log("\n=== Deployment Summary ===");
        console.log("Network: Base Sepolia");
        console.log("Dungeon Token (DGN):", address(dungeonToken));
        console.log("Game Contract (DDNG):", address(gameContract));
        console.log("\nUpdate these addresses in: apps/web/src/lib/alchemy/config.ts");
    }
}
