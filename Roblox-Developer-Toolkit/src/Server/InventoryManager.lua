--!strict
-- In-memory inventory service. Call only from trusted server scripts.

local InventoryManager = {}
local inventories: {[number]: {[string]: number}} = {}

local function validate(userId: number, itemId: string)
    assert(type(userId) == "number" and userId > 0 and userId % 1 == 0, "invalid userId")
    assert(type(itemId) == "string" and itemId ~= "", "invalid itemId")
end

function InventoryManager.Add(userId: number, itemId: string, amount: number?, maxStack: number?): (boolean, any)
    validate(userId, itemId)
    local count = amount or 1
    local cap = maxStack or 999
    assert(count > 0 and count % 1 == 0 and cap > 0 and cap % 1 == 0, "amount and maxStack must be positive integers")
    inventories[userId] = inventories[userId] or {}
    local current = inventories[userId][itemId] or 0
    if current + count > cap then return false, "Stack limit exceeded" end
    inventories[userId][itemId] = current + count
    return true, current + count
end

function InventoryManager.Remove(userId: number, itemId: string, amount: number?): (boolean, any)
    validate(userId, itemId)
    local count = amount or 1
    assert(count > 0 and count % 1 == 0, "amount must be a positive integer")
    local inventory = inventories[userId] or {}
    local current = inventory[itemId] or 0
    if current < count then return false, "Not enough items" end
    local remaining = current - count
    if remaining == 0 then inventory[itemId] = nil else inventory[itemId] = remaining end
    return true, remaining
end

function InventoryManager.GetCount(userId: number, itemId: string): number
    validate(userId, itemId)
    return (inventories[userId] and inventories[userId][itemId]) or 0
end

function InventoryManager.GetAll(userId: number): {[string]: number}
    assert(type(userId) == "number" and userId > 0, "invalid userId")
    local copy = {}
    for itemId, count in pairs(inventories[userId] or {}) do copy[itemId] = count end
    return copy
end

function InventoryManager.Clear(userId: number)
    inventories[userId] = nil
end

return InventoryManager
