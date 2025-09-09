// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;



contract Counter {
int256 private _value; 


event ValueChanged(int256 newValue, address indexed caller);


constructor(int256 initial) {
_value = initial;
emit ValueChanged(_value, msg.sender);
}


function current() external view returns (int256) {
return _value;
}


function increment() external {
_value += 1;
emit ValueChanged(_value, msg.sender);
}


function decrement() external {
_value -= 1;
emit ValueChanged(_value, msg.sender);
}


function set(int256 newValue) external {
_value = newValue;
emit ValueChanged(_value, msg.sender);
}
}