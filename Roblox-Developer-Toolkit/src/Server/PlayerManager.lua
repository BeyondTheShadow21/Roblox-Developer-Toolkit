--!strict
-- Player lifecycle helper. Create one instance from a server Script.

local Players = game:GetService("Players")
local PlayerManager = {}
PlayerManager.__index = PlayerManager

function PlayerManager.new(onAdded: ((Player) -> ())?, onRemoving: ((Player) -> ())?)
    local self = setmetatable({
        _added = onAdded,
        _removing = onRemoving,
        _connections = {},
    }, PlayerManager)

    table.insert(self._connections, Players.PlayerAdded:Connect(function(player)
        if self._added then self._added(player) end
    end))
    table.insert(self._connections, Players.PlayerRemoving:Connect(function(player)
        if self._removing then self._removing(player) end
    end))
    for _, player in ipairs(Players:GetPlayers()) do
        if self._added then task.spawn(self._added, player) end
    end
    return self
end

function PlayerManager:Destroy()
    for _, connection in ipairs(self._connections) do connection:Disconnect() end
    table.clear(self._connections)
end

return PlayerManager
