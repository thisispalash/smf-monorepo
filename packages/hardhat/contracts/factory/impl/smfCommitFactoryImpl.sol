// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;


import {smfFactory} from "./smfFactory.sol";
import {smfCommit} from "../../token/commit/smfCommit.sol";
import {smfVersion} from "../../smfVersion.sol";

contract smfCommitFactoryImpl is smfFactory, smfVersion {

  event CommitCreated(uint256 chainId, address user, address commit);

  function initializeCommitFactory(address owner_, address beacon_) public initializer {
    __smfVersion_init("1.0.0");
    initialize(owner_, beacon_);
  }

  function createCommit(address user_) external returns (address commit) {
    // TODO: process and create data here
    bytes memory initData = abi.encodeWithSignature("initialize(address)", user_);
    commit = _create(user_, initData);
  }

  function _create(address user_, bytes memory data_) internal override returns (address proxy) {
    proxy = address(new smfCommit(beacon, data_));
    emit CommitCreated(block.chainid, user_, proxy);
  }
}