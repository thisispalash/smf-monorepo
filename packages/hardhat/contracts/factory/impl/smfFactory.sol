// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

import {Initializable} from "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import {UUPSUpgradeable} from "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import {OwnableUpgradeable} from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

abstract contract smfFactory is Initializable, UUPSUpgradeable, OwnableUpgradeable {

  address public beacon;

  event BeaconSet(address newBeacon, address oldBeacon);

  /// @custom:oz-upgrades-unsafe-allow constructor
  constructor() {
    _disableInitializers();
  }

  function initialize(address owner_, address beacon_) public initializer {
    require(beacon_ != address(0), "Beacon address cannot be 0");
    beacon = beacon_;
    emit BeaconSet(beacon_, address(0));
    __Ownable_init(owner_);
    __UUPSUpgradeable_init();
  }

  /**
   * Creates a new beacon proxy with the given data
   * 
   * @param user_ the user creating the beacon proxy
   * @param data_ initialization data for the beacon proxy
   */
  function _create(address user_, bytes memory data_) internal virtual returns (address);

  function setBeacon(address beacon_) external onlyOwner {
    require(beacon_ != address(0), "Beacon address cannot be 0");

    /// @dev moving emit before assignment might be better computationally, 
    ///  but should there be an emit before assignment?
    address oldBeacon = beacon;
    beacon = beacon_;
    emit BeaconSet(beacon_, oldBeacon); 
  }
  
  function _authorizeUpgrade(address newImplementation) 
    internal 
    override 
    onlyOwner 
  {}

}