pragma solidity ^0.8.0;

import "openzeppelin-contracts/token/ERC20/IERC20.sol";

contract LendingContract {
    IERC20 public token;

    constructor(address _token) public {
        token = IERC20(_token);
    }

    function deposit(uint256 amount) public {
        require(token.transferFrom(msg.sender, address(this), amount), 'Transfer failed');
        // Lending logic goes here
    }

    function withdraw(uint256 amount) public {
        require(token.transfer(msg.sender, amount), 'Transfer failed');
        // Withdrawal logic goes here
    }
}