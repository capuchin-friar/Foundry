// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;


 contract Encoding{
    function combineStrings() public pure returns(string memory){
        return string(abi.encodePacked("Hi Mom! ", "Miss you!"));
    }

    function encodeNumber() public pure returns(bytes memory){
        bytes memory number = abi.encode(1);
        return number;
    }

    function encodeString() public pure returns(bytes memory){
        bytes memory str = abi.encode("Hi Mom! Miss you");
        return str;
    }

    function encodeStringPacked() public pure returns(bytes memory){
        bytes memory packedStr = abi.encodePacked("Hi Mom! Miss you");
        return packedStr;
    }

    function encodeStringBytes() public pure returns(bytes memory){
        bytes memory str = bytes("Hi Mom! Miss you");
        return str;
    }

    function decodeString() public pure returns(string memory){
        string memory str = abi.decode(encodeString(), (string));
        return str;
    }

    function multiEncode() public pure returns(bytes memory){
        bytes memory str = abi.encode("Some string", "It's Excellent");
        return str;
    }

    function multiDecode() public pure returns(string memory, string memory){
        (string memory someStr, string memory someOtherStr) = abi.decode(multiEncode(), (string, string));
        return (someStr, someOtherStr);
    }

    function multiEncodePacked() public pure returns(bytes memory){
        bytes memory str = abi.encodePacked("Hi world!", "Hello world");
        return str;
    }

    // Not going to work
    function multiDecodepacked() public pure returns(string memory){
        string memory str = abi.decode(multiEncodePacked(), (string));
        return str;
    }

    function multiStringCastPacked() public pure returns(string memory){
        string memory str = string(multiEncodePacked());
        return str;
    }

    function withdraw(address recentWinner) public {
        (bool success, ) = recentWinner.call{value: address(this).balance("")}
    }


 }