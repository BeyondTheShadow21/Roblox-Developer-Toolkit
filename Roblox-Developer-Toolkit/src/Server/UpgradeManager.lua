--!strict
-- Upgrade progression helper with configurable cost curve.

local UpgradeManager = {}

function UpgradeManager.GetCost(baseCost: number, level: number, multiplier: number, maxLevel: number?): number
    assert(baseCost >= 0 and baseCost < math.huge, "baseCost must be finite and non-negative")
    assert(level >= 0 and level % 1 == 0, "level must be a non-negative integer")
    assert(multiplier >= 1 and multiplier < math.huge, "multiplier must be >= 1")
    if maxLevel and level >= maxLevel then return math.huge end
    return math.floor(baseCost * (multiplier ^ level))
end

function UpgradeManager.TryPurchase(balance: number, level: number, baseCost: number, multiplier: number, maxLevel: number?): (boolean, number, number)
    local cost = UpgradeManager.GetCost(baseCost, level, multiplier, maxLevel)
    if cost == math.huge then return false, balance, level end
    if balance < cost then return false, balance, level end
    return true, balance - cost, level + 1
end

return UpgradeManager
