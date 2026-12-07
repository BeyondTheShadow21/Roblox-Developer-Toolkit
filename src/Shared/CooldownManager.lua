
--[[
    Roblox Developer Toolkit
    Module: CooldownManager
    Description: Reusable cooldown management.
    Version: 1.0.0
]]

local CooldownManager = {}

local activeCooldowns = {}

function CooldownManager.start(userId, action, duration)
    assert(type(userId) == "number", "userId must be a number")
    assert(type(action) == "string", "action must be a string")
    assert(type(duration) == "number" and duration >= 0,
        "duration must be a non-negative number")

    local key = tostring(userId) .. "_" .. action

    if CooldownManager.isActive(userId, action) then
        return false
    end

    activeCooldowns[key] = os.clock() + duration

    return true
end

function CooldownManager.isActive(userId, action)
    local key = tostring(userId) .. "_" .. action
    local expiration = activeCooldowns[key]

    if not expiration then
        return false
    end

    if os.clock() >= expiration then
        activeCooldowns[key] = nil
        return false
    end

    return true
end

function CooldownManager.getRemaining(userId, action)
    local key = tostring(userId) .. "_" .. action
    local expiration = activeCooldowns[key]

    if not expiration then
        return 0
    end

    local remaining = expiration - os.clock()

    if remaining <= 0 then
        activeCooldowns[key] = nil
        return 0
    end

    return remaining
end

function CooldownManager.cancel(userId, action)
    local key = tostring(userId) .. "_" .. action
    activeCooldowns[key] = nil
end

function CooldownManager.clearUser(userId)
    local prefix = tostring(userId) .. "_"

    for key in pairs(activeCooldowns) do
        if string.sub(key, 1, #prefix) == prefix then
            activeCooldowns[key] = nil
        end
    end
end

return CooldownManager
