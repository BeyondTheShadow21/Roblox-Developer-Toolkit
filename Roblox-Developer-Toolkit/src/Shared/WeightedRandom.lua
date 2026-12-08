--!strict
-- Weighted selection. Entries are { value = any, weight = number }.

local WeightedRandom = {}

function WeightedRandom.choose<T>(entries: {{value: T, weight: number}}, random: Random?): T
    assert(type(entries) == "table" and #entries > 0, "entries must be a non-empty array")
    local total = 0

    for index, entry in ipairs(entries) do
        assert(type(entry) == "table", "entry " .. index .. " must be a table")
        assert(type(entry.weight) == "number" and entry.weight == entry.weight
            and entry.weight >= 0 and entry.weight < math.huge,
            "entry " .. index .. " has an invalid weight")
        total += entry.weight
    end

    assert(total > 0 and total < math.huge, "total weight must be positive and finite")

    local rng = random or Random.new()
    local roll = rng:NextNumber(0, total)
    local cumulative = 0

    for _, entry in ipairs(entries) do
        cumulative += entry.weight
        if roll < cumulative then
            return entry.value
        end
    end

    -- Floating-point edge case: return the last positive-weight entry.
    for index = #entries, 1, -1 do
        if entries[index].weight > 0 then
            return entries[index].value
        end
    end

    error("No selectable entry")
end

return WeightedRandom
