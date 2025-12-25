// SPDX-License-Identifier: MIT
pragma solidity 0.8.31;

contract VotingContract {
    
    struct Candidate {
        string name;
        uint voteCount;
    }
    
    Candidate[] public candidates;
    mapping(address => bool) public hasVoted;
    
    constructor(string[] memory candidateNames) {
        for (uint i = 0; i < candidateNames.length; i++) {
            candidates.push(Candidate(candidateNames[i], 0));
        }
    }
    
    function vote(uint candidateIndex) public {
        require(candidateIndex < candidates.length, "Invalid");
        require(!hasVoted[msg.sender], "Already voted");
        
        hasVoted[msg.sender] = true;
        candidates[candidateIndex].voteCount++;
    }
    
    function getCandidateCount() public view returns (uint) {
        return candidates.length;
    }
    
    function getCandidate(uint index) public view returns (string memory, uint) {
        return (candidates[index].name, candidates[index].voteCount);
    }
    
    function getWinner() public view returns (string memory) {
        uint maxVotes = 0;
        uint winnerIndex = 0;
        
        for (uint i = 0; i < candidates.length; i++) {
            if (candidates[i].voteCount > maxVotes) {
                maxVotes = candidates[i].voteCount;
                winnerIndex = i;
            }
        }
        
        return candidates[winnerIndex].name;
    }
}