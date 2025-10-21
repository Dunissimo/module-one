pragma solidity ^0.8.0;

contract Pool {
    address public owner;
    uint256 public firstToken;
    uint256 public secondToken;

    constructor(uint256 _firstToken, uint256 _secondToken) {
        owner = msg.sender;
        firstToken = _firstToken;
        secondToken = _secondToken;
    }
}