```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../interfaces/IERC20.sol";

contract LendingContract {
    IERC20 public collateralToken;

    constructor(address _collateralToken) {
        collateralToken = IERC20(_collateralToken);
    }

    function depositCollateral(uint256 amount) public {
        collateralToken.transferFrom(msg.sender, address(this), amount);
    }

    function withdrawCollateral(uint256 amount) public {
        collateralToken.transfer(msg.sender, amount);
    }
}
```