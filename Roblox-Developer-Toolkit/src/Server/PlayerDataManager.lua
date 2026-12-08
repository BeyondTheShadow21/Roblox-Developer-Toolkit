--!strict
-- Simple profile lifecycle example. For production economies, consider a mature profile/session-locking library.

local DataStoreManager = require(script.Parent.DataStoreManager)
local PlayerDataManager = {}
PlayerDataManager.__index = PlayerDataManager

local DEFAULT_DATA = {
    Coins = 0,
    Level = 1,
    Inventory = {},
}

local function clone(value)
    if type(value) ~= "table" then return value end
    local result = {}
    for key, child in pairs(value) do result[key] = clone(child) end
    return result
end

function PlayerDataManager.new(storeName: string?)
    local self = setmetatable({
        _store = DataStoreManager.GetStore(storeName or "PlayerData_v1"),
        _profiles = {},
    }, PlayerDataManager)
    return self
end

function PlayerDataManager:Load(player: Player): (boolean, any)
    local key = "Player_" .. player.UserId
    local ok, data = DataStoreManager.Load(self._store, key)
    if not ok then return false, "DataStore load failed" end
    if type(data) ~= "table" then data = clone(DEFAULT_DATA) end

    -- Fill newly introduced defaults without discarding existing saved fields.
    for field, defaultValue in pairs(DEFAULT_DATA) do
        if data[field] == nil then data[field] = clone(defaultValue) end
    end
    self._profiles[player.UserId] = data
    return true, data
end

function PlayerDataManager:Get(player: Player)
    return self._profiles[player.UserId]
end

function PlayerDataManager:Save(player: Player): boolean
    local data = self._profiles[player.UserId]
    if not data then return false end
    local ok = DataStoreManager.Save(self._store, "Player_" .. player.UserId, data)
    return ok
end

function PlayerDataManager:Release(player: Player)
    self._profiles[player.UserId] = nil
end

function PlayerDataManager:SaveAndRelease(player: Player): boolean
    local ok = self:Save(player)
    if ok then self:Release(player) end
    return ok
end

return PlayerDataManager
