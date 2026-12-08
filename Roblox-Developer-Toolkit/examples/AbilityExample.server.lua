-- Example server-side ability handler. Create a RemoteEvent named UseDash in ReplicatedStorage.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CooldownManager = require(game.ServerScriptService.Toolkit.Server.CooldownManager)
local RateLimiter = require(game.ServerScriptService.Toolkit.Server.RateLimiter)

local remote = ReplicatedStorage:WaitForChild("UseDash")

remote.OnServerEvent:Connect(function(player)
    local key = tostring(player.UserId) .. ":dash"
    if not RateLimiter.Allow(key, 3, 1) then return end
    if not CooldownManager.Start(player.UserId, "Dash", 3) then return end

    -- Validate gameplay conditions and apply the dash on the server here.
    print(player.Name .. " used Dash")
end)

game.Players.PlayerRemoving:Connect(function(player)
    CooldownManager.ClearUser(player.UserId)
    RateLimiter.Forget(tostring(player.UserId) .. ":dash")
end)
