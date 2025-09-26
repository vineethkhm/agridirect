// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AgriSupplyChain {
    // Possible states of a crop batch
    enum BatchState { Created, Harvested, Packed, Dispatched, Received, Verified, Sold }

    // Structure to hold batch info
    struct Batch {
        uint256 id;
        address farmer;
        string cropName;
        BatchState state;
    }

    uint256 public nextBatchId; // Counter for batch IDs
    mapping(uint256 => Batch) public batches;

    // Events to track actions
    event BatchCreated(uint256 batchId, address farmer, string cropName);
    event BatchStateUpdated(uint256 batchId, BatchState newState);

    // 👨‍🌾 Farmer creates a new batch
    function createBatch(string memory _cropName) external {
        uint256 batchId = nextBatchId++;
        batches[batchId] = Batch(batchId, msg.sender, _cropName, BatchState.Created);

        emit BatchCreated(batchId, msg.sender, _cropName);
    }

    // 🚚 Update batch state as it moves through supply chain
    function updateBatchState(uint256 _batchId, BatchState _newState) external {
        require(_batchId < nextBatchId, "Batch does not exist");
        batches[_batchId].state = _newState;

        emit BatchStateUpdated(_batchId, _newState);
    }
}

