// SPDX-License-Identifier : MIT

pragma solidity ^0.8.18;



import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../../src/FundMe.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/Interactions.s.sol";

contract InteractionsTest is Test {

     FundMe public fundMe;
    
    address USER = makeAddr("user");
    uint256 public constant SEND_VALUE = 0.1 ether; // just a value to make sure we are sending enough!
    uint256 public constant STARTING_BALANCE = 10 ether;
    uint256 public constant GAS_PRICE = 1;

     function setUp() external {
        
            DeployFundMe deployFundMe = new DeployFundMe();
            fundMe = deployFundMe.run();
        
        vm.deal(USER, STARTING_BALANCE);
    }

    function testUserCanFundInteractions() public {
    FundFundMe fundFundMe = new FundFundMe();
    WithdrawFundMe withdrawFundMe = new WithdrawFundMe();

    vm.deal(address(fundFundMe), 1 ether);
    vm.deal(address(withdrawFundMe), 1 ether);

    fundFundMe.fundFundMe(address(fundMe));
    withdrawFundMe.withdrawFundMe(address(fundMe));

    assertEq(address(fundMe).balance, 0);
}

    
}
