// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

import {smfCommitFactoryImpl} from "./impl/smfCommitFactoryImpl.sol";

contract smfCommitFactory is smfCommitFactoryImpl {

  string public immutable NAME;

  constructor() {
    NAME = "Semicolon Fingers Reader Commit Factory";
  }
}