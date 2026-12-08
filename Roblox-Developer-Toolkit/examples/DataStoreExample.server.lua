-- Enable Studio Access to API Services in Game Settings > Security for testing.
local Players = game:GetService("Players")
local PlayerDataManager = require(game.ServerScriptService.Toolkit.Server.PlayerDataManager)

local profiles = PlayerDataManager.new("ToolkitExample_v1")

Players.PlayerAdded:Connect(function(player)
    local ok, result = profiles:Load(player)
    if not ok then
        player:Kick("Your data could not be loaded. Please rejoin.")
        return
    end
    print("Loaded profile for", player.Name, result.Coins)
end)

Players.PlayerRemoving:Connect(function(player)
    local saved = profiles:SaveAndRelease(player)
    if not saved then
        warn("Could not save profile for", player.Name)
    end
end)

game:BindToClose(function()
    for _, player in ipairs(Players:GetPlayers()) do
        profiles:Save(player)
    end
end)
