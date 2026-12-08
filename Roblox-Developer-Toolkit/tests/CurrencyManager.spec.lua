return function()
    local CurrencyManager = require(game.ServerScriptService.Toolkit.Server.CurrencyManager)
    local userA, userB = 900001, 900002
    CurrencyManager.CreateAccount(userA, 100)
    CurrencyManager.CreateAccount(userB, 0)
    local ok = CurrencyManager.Transfer(userA, userB, 25)
    assert(ok)
    assert(CurrencyManager.GetBalance(userA) == 75)
    assert(CurrencyManager.GetBalance(userB) == 25)
    CurrencyManager.RemoveAccount(userA)
    CurrencyManager.RemoveAccount(userB)
end
