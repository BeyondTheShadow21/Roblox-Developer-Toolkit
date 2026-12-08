--!strict
-- In-memory transaction helper. Persist an audit log separately if required.

local TransactionManager = {}
local CurrencyManager = require(script.Parent.CurrencyManager)
local history = {}
local nextId = 0

function TransactionManager.Transfer(fromUserId: number, toUserId: number, amount: number, currency: string?): (boolean, any)
    local ok, result = CurrencyManager.Transfer(fromUserId, toUserId, amount, currency)
    if not ok then return false, result end

    nextId += 1
    local record = {
        id = nextId,
        fromUserId = fromUserId,
        toUserId = toUserId,
        amount = amount,
        currency = currency or "Coins",
        createdAt = os.time(),
    }
    table.insert(history, record)
    return true, record
end

function TransactionManager.GetHistory(limit: number?): {any}
    local maxItems = math.clamp(math.floor(limit or 50), 1, 500)
    local result = {}
    for index = math.max(1, #history - maxItems + 1), #history do
        table.insert(result, history[index])
    end
    return result
end

return TransactionManager
