pragma solidity ^0.8.0;

import "./Pool.sol";

contract Factory {
    event PoolCreated(uint256 firstToken, uint256 secondToken, address owner);

    address[] pools = [];

    function createPool(uint256 firstToken, uint256 secondToken) {

        emit PoolCreated(firstToken, secondToken, msg.sender);
    }
}