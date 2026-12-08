return function()
    local WeightedRandom = require(game.ReplicatedStorage.Toolkit.Shared.WeightedRandom)
    local rng = Random.new(12345)
    local selected = WeightedRandom.choose({
        { value = "Common", weight = 90 },
        { value = "Rare", weight = 10 },
    }, rng)
    assert(selected == "Common" or selected == "Rare")
end
