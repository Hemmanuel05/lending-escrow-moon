// LendingContract.sol

contract LendingContract {
    address public lender;
    uint public amount;

    event LoanRequested(address borrower, uint amount);
    event LoanAccepted(address borrower, uint amount);
    event LoanRejected(address borrower, uint amount);

    function requestLoan(address borrower, uint _amount) public {
        require(lender == address(0), 'Loan already requested');
        lender = borrower;
        amount = _amount;
        emit LoanRequested(borrower, amount);
    }

    function acceptLoan() public {
        require(lender != address(0), 'No loan requested');
        require(msg.sender == lender, 'Only lender can accept loan');
        emit LoanAccepted(lender, amount);
    }

    function rejectLoan() public {
        require(lender != address(0), 'No loan requested');
        require(msg.sender == lender, 'Only lender can reject loan');
        emit LoanRejected(lender, amount);
        lender = address(0);
        amount = 0;
    }
}