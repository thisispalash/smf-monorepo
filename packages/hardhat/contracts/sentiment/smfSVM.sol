// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

import {smfVersion} from "../smfVersion.sol";

contract smfSVM is smfVersion {

  bytes32 public NAME;

  constructor() smfVersion("1.0.0") {

    // added to create unique bytecode for this contract
    // so that it can be properly verified as its own contract.
    NAME = keccak256("Semicolon Fingers :: Support Vector Machine");
  }
}