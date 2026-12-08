--!strict
-- In-memory server-side currency ledger. Persistence is handled by DataStoreManager/Profile service.

local CurrencyManager = {}
local balances: {[number]: {[string]: number}} = {}

local function validUserId(userId: number): boolean
    return type(userId) == "number" and userId > 0 and userId % 1 == 0
end

local function validCurrency(currency: string): boolean
    return type(currency) == "string" and currency:match("^[%w_%-]+$") ~= nil
end

local function validAmount(amount: number): boolean
    return type(amount) == "number" and amount == amount and amount > 0
        and amount < math.huge and amount % 1 == 0
end

function CurrencyManager.CreateAccount(userId: number, initialBalance: number?, currency: string?): (boolean, any)
    assert(validUserId(userId), "invalid userId")
    local currencyName = currency or "Coins"
    assert(validCurrency(currencyName), "invalid currency name")
    local initial = initialBalance or 0
    assert(type(initial) == "number" and initial >= 0 and initial < math.huge
        and initial == initial and initial % 1 == 0, "initial balance must be a non-negative integer")
    balances[userId] = balances[userId] or {}
    if balances[userId][currencyName] ~= nil then
        return false, "Account already exists"
    end
    balances[userId][currencyName] = initial
    return true, initial
end

function CurrencyManager.GetBalance(userId: number, currency: string?): number
    assert(validUserId(userId), "invalid userId")
    local currencyName = currency or "Coins"
    assert(validCurrency(currencyName), "invalid currency name")
    return (balances[userId] and balances[userId][currencyName]) or 0
end

function CurrencyManager.Add(userId: number, amount: number, currency: string?): (boolean, any)
    assert(validUserId(userId) and validAmount(amount), "invalid userId or amount")
    local currencyName = currency or "Coins"
    assert(validCurrency(currencyName), "invalid currency name")
    balances[userId] = balances[userId] or {}
    local current = CurrencyManager.GetBalance(userId, currencyName)
    local updated = current + amount
    if updated >= math.huge then return false, "Balance limit reached" end
    balances[userId][currencyName] = updated
    return true, updated
end

function CurrencyManager.Remove(userId: number, amount: number, currency: string?): (boolean, any)
    assert(validUserId(userId) and validAmount(amount), "invalid userId or amount")
    local currencyName = currency or "Coins"
    assert(validCurrency(currencyName), "invalid currency name")
    local current = CurrencyManager.GetBalance(userId, currencyName)
    if current < amount then return false, "Insufficient funds" end
    balances[userId] = balances[userId] or {}
    balances[userId][currencyName] = current - amount
    return true, current - amount
end

function CurrencyManager.Transfer(fromUserId: number, toUserId: number, amount: number, currency: string?): (boolean, any)
    assert(validUserId(fromUserId) and validUserId(toUserId) and validAmount(amount), "invalid transfer arguments")
    assert(fromUserId ~= toUserId, "cannot transfer to the same user")
    local currencyName = currency or "Coins"
    assert(validCurrency(currencyName), "invalid currency name")
    local senderBalance = CurrencyManager.GetBalance(fromUserId, currencyName)
    local receiverBalance = CurrencyManager.GetBalance(toUserId, currencyName)
    if senderBalance < amount then return false, "Insufficient funds" end
    if receiverBalance + amount >= math.huge then return false, "Receiver balance limit reached" end
    balances[fromUserId][currencyName] = senderBalance - amount
    balances[toUserId] = balances[toUserId] or {}
    balances[toUserId][currencyName] = receiverBalance + amount
    return true, "Transfer successful"
end

function CurrencyManager.SetBalance(userId: number, amount: number, currency: string?)
    assert(validUserId(userId) and type(amount) == "number" and amount >= 0
        and amount < math.huge and amount == amount and amount % 1 == 0, "invalid balance")
    local currencyName = currency or "Coins"
    assert(validCurrency(currencyName), "invalid currency name")
    balances[userId] = balances[userId] or {}
    balances[userId][currencyName] = amount
end

function CurrencyManager.RemoveAccount(userId: number)
    assert(validUserId(userId), "invalid userId")
    balances[userId] = nil
end

return CurrencyManager
