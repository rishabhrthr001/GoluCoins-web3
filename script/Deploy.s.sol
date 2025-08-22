// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Script.sol";
import "../CreateToken.sol";

contract DeployGoluToken is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

        GoluToken token = new GoluToken();

        console.log("Deployed GoluToken at:", address(token));

        vm.stopBroadcast();
    }
}
