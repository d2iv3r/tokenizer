// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract FTT42 is ERC20 {
    constructor() ERC20("FTT42", "FTT") {
        _mint(msg.sender, 1337 * 10 ** decimals());
    }
}
