// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;  // Đảm bảo version khớp với file gốc

import "hardhat/console.sol";
import "./ExampleExternalContract.sol";

contract Staker {

  ExampleExternalContract public exampleExternalContract;
  mapping ( address => uint256 ) public balances; // Theo dõi số dư từng người
  uint256 public constant threshold = 1 ether;    // Ngưỡng mục tiêu (1 ETH)
  uint256 public deadline = block.timestamp + 72 hours; // Thời hạn mặc định (sẽ set lại ở constructor)
  bool public openForWithdraw = false;            // Cờ cho phép rút tiền

  // Events 
  event Stake(address indexed sender, uint256 amount);

  // Constructor
  constructor(address exampleExternalContractAddress) {
      exampleExternalContract = ExampleExternalContract(exampleExternalContractAddress);
      deadline = block.timestamp + 72 hours; // Set thời hạn
  }

  // Hàm Stake
  function stake() public payable {
      // Hết deadline nên chặn Stake
      require(block.timestamp < deadline, "Deadline has passed"); 
      
      balances[msg.sender] += msg.value;
      emit Stake(msg.sender, msg.value);
  }

  // Hàm Execute: Kiểm tra kết quả sau khi hết hạn
  function execute() public {
      // Chỉ chạy khi đã qua deadline và chưa completed
      require(block.timestamp >= deadline, "Deadline not reached yet");
      require(!exampleExternalContract.completed(), "Staking already completed");

      // Nếu tiền vượt ngưỡng threshold thì gửi đi
      if (address(this).balance >= threshold) {
          exampleExternalContract.complete{value: address(this).balance}();
      } else {
          // Nếu tiền không vượt ngưỡng threshold thì cho phép rút tiền
          openForWithdraw = true;
      }
  }

  // Hàm rút tiền (Withdraw)
  function withdraw() public {
      // Chỉ cho rút khi cờ openForWithdraw được bật (do execute() bật khi thiếu tiền)
      require(openForWithdraw, "Not open for withdraw");
      
      uint256 amount = balances[msg.sender];
      require(amount > 0, "No balance to withdraw");

      balances[msg.sender] = 0; // Reset số dư trước khi chuyển để tránh lỗi Re-entrancy
      
      (bool sent, ) = msg.sender.call{value: amount}("");
      require(sent, "Failed to send Ether");
  }

  // Hàm xem thời gian còn lại
  function timeLeft() public view returns (uint256) {
      if (block.timestamp >= deadline) {
          return 0;
      }
      return deadline - block.timestamp;
  }

  receive() external payable {
      stake();
  }
}