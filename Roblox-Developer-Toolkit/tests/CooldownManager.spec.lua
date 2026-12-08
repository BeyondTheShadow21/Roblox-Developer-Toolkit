return function()
    local CooldownManager = require(game.ServerScriptService.Toolkit.Server.CooldownManager)
    local userId = 900003
    assert(CooldownManager.Start(userId, "Test", 0.05))
    assert(CooldownManager.IsActive(userId, "Test"))
    task.wait(0.06)
    assert(not CooldownManager.IsActive(userId, "Test"))
    CooldownManager.ClearUser(userId)
end
