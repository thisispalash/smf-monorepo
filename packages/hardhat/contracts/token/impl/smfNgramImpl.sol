// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

import {ERC721Upgradeable} from "@openzeppelin/contracts-upgradeable/token/ERC721/ERC721Upgradeable.sol";

contract smfNgramImpl is ERC721Upgradeable {

  uint256 public constant TOTAL_SUPPLY = 2 ** 32 - 1; // n-grams hashed to bytes4
  mapping(bytes32 => bytes4[]) public story_to_ngrams; // story hash => n-grams

  function newStory(address writer_, bytes32 storyHash_, bytes4[] memory ngrams_) public {

    // check for supportsInterface

    for (uint256 i = 0; i < ngrams_.length; i++) {
      uint256 tokenId = uint256(uint32(ngrams_[i])) % TOTAL_SUPPLY;
      if (_ownerOf(tokenId) == address(0)) {
        _mint(writer_, tokenId);
      } 
    }

    story_to_ngrams[storyHash_] = ngrams_;
  }

  function markSpam(bytes32 storyHash_) public {

    bytes4[] memory ngrams = story_to_ngrams[storyHash_];
    
  }




}