-- Place in ServerScriptService after mapping the modules into ServerScriptService/Toolkit.
local CurrencyManager = require(game.ServerScriptService.Toolkit.Server.CurrencyManager)

game.Players.PlayerAdded:Connect(function(player)
    CurrencyManager.CreateAccount(player.UserId, 100)
    print(player.Name .. " has " .. CurrencyManager.GetBalance(player.UserId) .. " Coins")
end)

game.Players.PlayerRemoving:Connect(function(player)
    CurrencyManager.RemoveAccount(player.UserId)
end)
