// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Script.sol";
import "../CreateToken.sol";

contract DeployGoluToken is Script {
    function run() external {
        // Load private key from environment
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        // Start broadcasting transactions
        vm.startBroadcast(deployerPrivateKey);

        // Deploy the token
        GoluToken token = new GoluToken();

        console.log("Deployed GoluToken at:", address(token));

        vm.stopBroadcast();
    }
}
