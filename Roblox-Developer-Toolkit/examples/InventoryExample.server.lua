local InventoryManager = require(game.ServerScriptService.Toolkit.Server.InventoryManager)

game.Players.PlayerAdded:Connect(function(player)
    local ok, newCount = InventoryManager.Add(player.UserId, "Wood", 5, 100)
    print("Inventory initialized:", ok, newCount)
end)
