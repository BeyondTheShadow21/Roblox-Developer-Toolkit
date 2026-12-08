--!strict
-- Server-side cooldown service. Use userId + action as a unique key.

local CooldownManager = {}
local expirations: {[string]: number} = {}

local function makeKey(userId: number, action: string): string
    assert(type(userId) == "number" and userId > 0 and userId % 1 == 0, "userId must be a positive integer")
    assert(type(action) == "string" and action ~= "", "action must be a non-empty string")
    return tostring(userId) .. ":" .. action
end

function CooldownManager.Start(userId: number, action: string, duration: number): boolean
    assert(type(duration) == "number" and duration >= 0 and duration < math.huge, "duration must be finite and non-negative")
    local key = makeKey(userId, action)
    if CooldownManager.IsActive(userId, action) then
        return false
    end
    expirations[key] = os.clock() + duration
    return true
end

function CooldownManager.IsActive(userId: number, action: string): boolean
    local key = makeKey(userId, action)
    local expiresAt = expirations[key]
    if not expiresAt then return false end
    if os.clock() >= expiresAt then
        expirations[key] = nil
        return false
    end
    return true
end

function CooldownManager.GetRemaining(userId: number, action: string): number
    local key = makeKey(userId, action)
    local expiresAt = expirations[key]
    if not expiresAt then return 0 end
    local remaining = expiresAt - os.clock()
    if remaining <= 0 then
        expirations[key] = nil
        return 0
    end
    return remaining
end

function CooldownManager.Cancel(userId: number, action: string)
    expirations[makeKey(userId, action)] = nil
end

function CooldownManager.ClearUser(userId: number)
    assert(type(userId) == "number" and userId > 0 and userId % 1 == 0, "userId must be a positive integer")
    local prefix = tostring(userId) .. ":"
    for key in pairs(expirations) do
        if string.sub(key, 1, #prefix) == prefix then
            expirations[key] = nil
        end
    end
end

return CooldownManager
