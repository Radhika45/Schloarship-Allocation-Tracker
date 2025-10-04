// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ScholarshipTracker {
    
    address public admin;

    struct Student {
        string name;
        uint score;
        uint income;
        bool isEligible;
        bool hasReceivedScholarship;
    }

    mapping(address => Student) public students;

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin can perform this action");
        _;
    }

    function registerStudent(address _studentAddress, string memory _name, uint _score, uint _income) public onlyAdmin {
        students[_studentAddress] = Student(_name, _score, _income, false, false);
    }
}
