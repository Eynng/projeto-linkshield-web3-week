    //SPDX-License-Identifier: MIT

pragma solidity ^0.8.30;

contract LinkShield {

    //https://www.esdraslira.com.br/git
    //git

    struct Link {
        string url;
        address owner;
        uint256 fee;
    }

    uint256 public commission = 1;
    mapping(string => Link) private links;
    mapping(string => mapping(address => bool)) public hasAccess;


    // abd => luiz => true
    //      joão => false
    // qwertty =>luiz => false
    //      joão => true

    function addLink(string calldata url, string calldata linkId, uint256 fee) public {
        Link memory link = links[linkId];
        require(link.owner == address(0)  || link.owner == msg.sender, "This linkId alread has an owner");
        require(fee == 0 || fee > commission, "Fee to low");
        link.url = url;
        link.fee = fee;
        link.owner = msg.sender;

        links[linkId] = link;
        hasAccess[linkId][msg.sender] = true;
    }

    function payLink(string calldata linkId) public payable{
        Link memory link = links[linkId];
        require(link.owner != address(0), "Link not found");
        require(hasAccess[linkId][msg.sender] == false, "You already have access");
        require(msg.value >= link.fee, "Insufficient payment");


        hasAccess[linkId][msg.sender] = true;
        payable(link.owner).transfer(msg.value - commission);


    }

    function gettLink(string calldata linkId) public view returns (Link memory){
        Link memory link = links[linkId];
        if(link.fee == 0) return link;
        if(hasAccess[linkId][msg.sender] == false)
        link.url = "";

        return link;
    }

    // url
    // owner
    // fee
    // id

}