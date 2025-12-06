// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MyToken {
    // -----------------------------------------
    // Token Metadata
    // -----------------------------------------
    string public name = "MyToken";
    string public symbol = "MTK";
    uint8 public decimals = 18;
    uint256 public totalSupply;

    // -----------------------------------------
    // Balance Tracking
    // -----------------------------------------
    mapping(address => uint256) public balanceOf;

    // -----------------------------------------
    // Allowance Mapping
    // -----------------------------------------
    mapping(address => mapping(address => uint256)) public allowance;

    // -----------------------------------------
    // Events
    // -----------------------------------------
    function getTokenInfo()
        public
        view
        returns (string memory, string memory, uint8, uint256)
    {
        return (name, symbol, decimals, totalSupply);
    }
}



AI copilot

0
Listen on all transactions
Filter with transaction hash or address
 Welcome to Remix 1.3.0 

Your files are stored in indexedDB, 2.63 KB / 84.01 GB used

You can use this terminal to: 
Check transactions details and start debugging.
Execute JavaScript scripts:
 - Input a script directly in the command line interface 
 - Select a Javascript file in the file explorer and then run `remix.execute()` or `remix.exeCurrent()`  in the command line interface 
 - Right-click on a JavaScript file in the file explorer and then click `Run` 
The following libraries are accessible:
ethers.js 
Type the library name to see available commands.
creation of MyToken errored: Error encoding arguments: TypeError: invalid BigNumberish string: empty string (argument="value", value="", code=INVALID_ARGUMENT, version=6.14.0)
Error encoding arguments: TypeError: invalid BigNumberish string: empty string (argumen
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    // -----------------------------------------
    // Constructor
    function getTokenInfo()
        public
        view
        returns (string memory, string memory, uint8, uint256)
    {
        return (name, symbol, decimals, totalSupply);
    }
}


    // -----------------------------------------
    constructor(uint256 _totalSupply) {
        totalSupply = _totalSupply;
        balanceOf[msg.sender] = _totalSupply;
    }

    // -----------------------------------------
    // Transfer
    // -----------------------------------------
    function transfer(address _to, uint256 _value) public returns (bool success) {
        require(_to != address(0), "Cannot transfer to zero address");
        require(balanceOf[msg.sender] >= _value, "Insufficient balance");

        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;

        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    // -----------------------------------------
    // Approve
    // -----------------------------------------
    function approve(address _spender, uint256 _value) public returns (bool success) {
        require(_spender != address(0), "Cannot approve zero address");

        allowance[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    // -----------------------------------------
    // transferFrom
    // -----------------------------------------
    function transferFrom(address _from, address _to, uint256 _value) public returns (bool success) {
        require(_to != address(0), "Cannot transfer to zero address");
        require(_from != address(0), "Cannot transfer from zero address");

        require(balanceOf[_from] >= _value, "Insufficient balance");
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");

        allowance[_from][msg.sender] -= _value;
        balanceOf[_from] -= _value;
        balanceOf[_to] += _value;

        emit Transfer(_from, _to, _value);
        emit Approval(_from, msg.sender, allowance[_from][msg.sender]);
        return true;
    }

    // -----------------------------------------
    // Step 7: Helper Functions (Optional)
    // -----------------------------------------

    // Returns total supply explicitly
    function getTotalSupply() public view returns (uint256) {
        return totalSupply;
    }

    // Returns metadata in one call
    function getTokenInfo()
        public
        view
        returns (string memory, string memory, uint8, uint256)
    {
        return (name, symbol, decimals, totalSupply);
    }
}
