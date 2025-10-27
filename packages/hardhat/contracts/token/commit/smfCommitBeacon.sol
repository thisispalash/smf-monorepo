// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

import {UpgradeableBeacon} from "@openzeppelin/contracts/proxy/beacon/UpgradeableBeacon.sol";

contract smfCommitBeacon is UpgradeableBeacon {

  bytes32 internal immutable NAME;

  constructor(address implementation_, address owner_) 
    UpgradeableBeacon(implementation_, owner_) 
  {

    // added to create unique bytecode for this contract
    // so that it can be properly verified as its own contract.
    NAME = keccak256("Semicolon Fingers Reader Commit");
  }
}