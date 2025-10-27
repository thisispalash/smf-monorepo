// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.20;

abstract contract smfVersion {

  /** SEMICOLON FINGERS : addressing the global loneliness epidemic.. **/
  
  /** 
   * 
   *                       ##                         ##
   *                     ##                             ##
   *                   ##                                 ##
   *                 ##                                     ##
   *               ##           ##                ##          ##
   *             ##           ##                    ##         ##
   *           ##           ##                        ##         ##
   *           #          ##                            ##         ##
   *           #        ##                                ##         #
   *           #        #                                  ##        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *           #        #                                   #        #
   *         ##        ##                                  #         #
   *       ##            ##                              ##          ##
   *     ##                ##                          ##             ##
   *   ##                   ##                       ##                 ##
   * ##                       ##                   ###                    #
   * #                           ##               ##                       ##
   * #                             ##           ##                           #
   * #                               ##       ##                             #
   * #     #     #     #     ###     ##    ##      ###     #     #     #     #
   * #     #     #     #     #  ##  ##      ##   ##  #     #     #     # ### #
   * #     #     #     #     #    ##          ##     #     #     #     # ### #
   * #     #     #     #     #                       #     #     #     # ### #
   * #     #     #     #     #                       #     #     #     #   # #
   * #     #     #     #     #                       #     #     #     # #   #
   * #########################                       #########################
   * 
   * ASCII ART VERSION: 1.0.0
   * 
   */

  string public VERSION;

  constructor(string memory version_) {
    require(bytes(VERSION).length == 0, "Version already set");
    require(bytes(version_).length > 0, "Version cannot be empty");

    VERSION = version_;
  }

  function getVersion() external view returns (string memory) {
    return VERSION;
  }
}