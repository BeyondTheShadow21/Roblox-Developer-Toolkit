--!strict
-- Validates and returns reward payloads; application is intentionally delegated to server services.

local RewardManager = {}

function RewardManager.Build(rewards: {any}): {any}
    assert(type(rewards) == "table", "rewards must be a table")
    local result = {}
    for index, reward in ipairs(rewards) do
        assert(type(reward) == "table", "reward " .. index .. " must be a table")
        assert(type(reward.type) == "string" and reward.type ~= "", "reward type is required")
        assert(type(reward.amount) == "number" and reward.amount > 0 and reward.amount < math.huge,
            "reward amount must be positive and finite")
        table.insert(result, { type = reward.type, amount = reward.amount, id = reward.id })
    end
    return result
end

return RewardManager
