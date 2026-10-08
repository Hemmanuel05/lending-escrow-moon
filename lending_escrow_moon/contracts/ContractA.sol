pragma solidity ^0.8.0;

import "openzeppelin-contracts/token/ERC20/IERC20.sol";

contract ContractA {
    IERC20 public token;

    constructor(address _token) public {
        token = IERC20(_token);
    }

    function transferToken(address to, uint256 amount) public {
        token.transfer(to, amount);
    }
}