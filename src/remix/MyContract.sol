// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract MyContract {
    string private message;

    // Fungsi untuk menyimpan teks ke blockchain
    function setMessage(string memory _newMessage) public {
        message = _newMessage;
    }

    // Fungsi untuk membaca teks dari blockchain
    function getMessage() public view returns (string memory) {
        return message;
    }
}
