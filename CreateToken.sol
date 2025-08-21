// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract GoluToken is ERC20 {
    address public owner;

    constructor() ERC20("GoluToken", "GOLU") {
        owner = msg.sender;
        _mint(msg.sender, 1000 * 10 ** decimals());
    }

    modifier onlyOwner() {
        require(owner == msg.sender, "Not the owner");
        _;
    }

    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }
}
