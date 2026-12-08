return function()
    local NumberFormatter = require(game.ReplicatedStorage.Toolkit.Shared.NumberFormatter)

    assert(NumberFormatter.format(1000) == "1K")
    assert(NumberFormatter.format(1500) == "1.5K")
    assert(NumberFormatter.format(1000000) == "1M")
    assert(NumberFormatter.format(-1500) == "-1.5K")
end
