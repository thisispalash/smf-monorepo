// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

import {smfVersion} from "../../smfVersion.sol";

contract smfCommitImpl is Initializable, OwnableUpgradeable, smfVersion {

  /// @custom:storage-location erc7201:smf.storage.Commit
  struct CommitStorage {
    address user;
  }

  // keccak256(abi.encode(uint256(keccak256("smf.storage.Commit")) - 1)) & ~bytes32(uint256(0xff))
  bytes32 private constant STORAGE_SLOT = 0xdeadbeef00000000000000000000000000000000000000000000000000000000;
  
  bytes32 public NAME;

  function _getCommitStorage() internal pure returns (CommitStorage storage $) {
    assembly {
      $.slot := STORAGE_SLOT
    }
  }

  function initialize(address user_) public initializer {
    __Ownable_init(msg.sender);
    _getCommitStorage().user = user_;
  }

  constructor() smfVersion("1.0.0") {

    // added to create unique bytecode for this contract
    // so that it can be properly verified as its own contract.
    NAME = keccak256("Semicolon Fingers Reader Commit");
  }
}