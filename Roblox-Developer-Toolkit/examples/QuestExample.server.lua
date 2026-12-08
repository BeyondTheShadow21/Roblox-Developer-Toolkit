local QuestManager = require(game.ServerScriptService.Toolkit.Server.QuestManager)

local quest = QuestManager.Create("CollectWood", {
    Trees = 5,
    Deliveries = 1,
})

QuestManager.AddProgress(quest, "Trees", 2)
local ok, completed = QuestManager.AddProgress(quest, "Deliveries", 1)
print("Quest update:", ok, "completed:", completed)
