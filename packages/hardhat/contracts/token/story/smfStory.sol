// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

import {BeaconProxy} from "@openzeppelin/contracts/proxy/beacon/BeaconProxy.sol";


contract smfStory is BeaconProxy {
  constructor(address beacon_, bytes memory data_) BeaconProxy(beacon_, data_) {}
}