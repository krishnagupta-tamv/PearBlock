// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title PeerBlock - A basic peer reputation and access control contract
contract Project {
    struct Peer {
        bool exists;
        uint reputation;
        bool blacklisted;
    }

    mapping(address => Peer) public peers;
    address public admin;

    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin can perform this action.");
        _;
    }

    modifier onlyRegistered() {
        require(peers[msg.sender].exists, "Peer not registered.");
        _;
    }

    constructor() {
        admin = msg.sender;
    }

    /// @notice Register a new peer
    function registerPeer() external {
        require(!peers[msg.sender].exists, "Already registered.");
        peers[msg.sender] = Peer(true, 0, false);
    }

    /// @notice Increase reputation for a peer
    /// @param _peer The address of the peer
    function increaseReputation(address _peer) external onlyRegistered {
        require(peers[_peer].exists, "Peer not found.");
        require(!peers[_peer].blacklisted, "Blacklisted peer.");
        peers[_peer].reputation += 1;
    }

    /// @notice Admin can blacklist malicious peers
    /// @param _peer The address of the peer
    function blacklistPeer(address _peer) external onlyAdmin {
        require(peers[_peer].exists, "Peer not found.");
        peers[_peer].blacklisted = true;
    }
}
