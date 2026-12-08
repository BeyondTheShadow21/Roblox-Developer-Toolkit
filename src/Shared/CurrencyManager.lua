
--[[
    Roblox Developer Toolkit
    Module: CurrencyManager
    Description: Server-side player currency management.
    Version: 1.0.0
]]

local CurrencyManager = {}

local balances = {}

-- Validate player IDs
local function isValidUserId(userId)
    return type(userId) == "number"
        and userId > 0
        and userId % 1 == 0
end

-- Validate currency amounts
local function isValidAmount(amount)
    return type(amount) == "number"
        and amount > 0
        and amount < math.huge
        and amount == amount
        and amount % 1 == 0
end

-- Create an account
function CurrencyManager.createAccount(userId, initialBalance)
    if not isValidUserId(userId) then
        return false, "Invalid user ID"
    end

    if balances[userId] ~= nil then
        return false, "Account already exists"
    end

    initialBalance = initialBalance or 0

    if type(initialBalance) ~= "number"
        or initialBalance < 0
        or initialBalance >= math.huge
        or initialBalance ~= initialBalance
        or initialBalance % 1 ~= 0 then

        return false, "Invalid initial balance"
    end

    balances[userId] = initialBalance

    return true, initialBalance
end

-- Get player balance
function CurrencyManager.getBalance(userId)
    if not isValidUserId(userId) then
        return nil, "Invalid user ID"
    end

    return balances[userId] or 0
end

-- Add currency
function CurrencyManager.add(userId, amount)
    if not isValidUserId(userId) then
        return false, "Invalid user ID"
    end

    if not isValidAmount(amount) then
        return false, "Invalid amount"
    end

    local current = balances[userId] or 0
    local newBalance = current + amount

    if newBalance >= math.huge then
        return false, "Balance limit reached"
    end

    balances[userId] = newBalance

    return true, newBalance
end

-- Remove currency
function CurrencyManager.remove(userId, amount)
    if not isValidUserId(userId) then
        return false, "Invalid user ID"
    end

    if not isValidAmount(amount) then
        return false, "Invalid amount"
    end

    local current = balances[userId] or 0

    if current < amount then
        return false, "Insufficient funds"
    end

    local newBalance = current - amount
    balances[userId] = newBalance

    return true, newBalance
end

-- Transfer currency between players
function CurrencyManager.transfer(fromUserId, toUserId, amount)
    if not isValidUserId(fromUserId)
        or not isValidUserId(toUserId) then

        return false, "Invalid user ID"
    end

    if fromUserId == toUserId then
        return false, "Cannot transfer to yourself"
    end

    if not isValidAmount(amount) then
        return false, "Invalid amount"
    end

    local senderBalance = balances[fromUserId] or 0

    if senderBalance < amount then
        return false, "Insufficient funds"
    end

    local receiverBalance = balances[toUserId] or 0

    if receiverBalance + amount >= math.huge then
        return false, "Receiver balance limit reached"
    end

    balances[fromUserId] = senderBalance - amount
    balances[toUserId] = receiverBalance + amount

    return true, "Transfer successful"
end

-- Reset player balance
function CurrencyManager.reset(userId)
    if not isValidUserId(userId) then
        return false, "Invalid user ID"
    end

    balances[userId] = 0

    return true
end

-- Delete player account from memory
function CurrencyManager.deleteAccount(userId)
    if not isValidUserId(userId) then
        return false, "Invalid user ID"
    end

    balances[userId] = nil

    return true
end

return CurrencyManager
