--!strict
-- In-memory checkpoint registry. Persist checkpoint IDs in player data when needed.

local CheckpointManager = {}
local checkpoints: {[number]: string} = {}

function CheckpointManager.Set(userId: number, checkpointId: string)
    assert(type(userId) == "number" and userId > 0 and userId % 1 == 0, "invalid userId")
    assert(type(checkpointId) == "string" and checkpointId ~= "", "checkpointId is required")
    checkpoints[userId] = checkpointId
end

function CheckpointManager.Get(userId: number): string?
    return checkpoints[userId]
end

function CheckpointManager.Clear(userId: number)
    checkpoints[userId] = nil
end

return CheckpointManager
