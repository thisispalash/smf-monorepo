// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

import {ERC721Upgradeable} from "@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol";

import {smfVersion} from "../../smfVersion.sol";

contract smfStoryImpl is 
  ERC721Upgradeable, 
  smfVersion ("1.0.0")
{

  /// @custom:storage-location erc7201:smf.storage.Story
  struct Storage {
    bytes32 story_hash;
    bytes32 root;
    address writer;
    mapping(bytes32 => uint256) partial_root_to_depth;
    mapping(address => bytes32) last_read;
    bytes4[] ngrams;
  }


  // keccak256(abi.encode(uint256(keccak256("smf.storage.Story")) - 1)) & ~bytes32(uint256(0xff));
  bytes32 private constant STORAGE_SLOT = keccak256("smf.storage.Story");

}