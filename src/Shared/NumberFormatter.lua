
--[[
    Roblox Developer Toolkit
    Module: NumberFormatter
    Description: Formats large numbers for Roblox games.
    Version: 1.0.0
]]

local NumberFormatter = {}

local SUFFIXES = {
    "K",
    "M",
    "B",
    "T",
    "Qa",
    "Qi"
}

function NumberFormatter.format(number, decimals)
    assert(
        type(number) == "number",
        "NumberFormatter.format expects a number"
    )

    decimals = decimals or 1
    decimals = math.clamp(math.floor(decimals), 0, 3)

    local absolute = math.abs(number)

    if absolute < 1000 then
        return tostring(number)
    end

    local suffixIndex = 0
    local formattedNumber = absolute

    while formattedNumber >= 1000
        and suffixIndex < #SUFFIXES do

        formattedNumber = formattedNumber / 1000
        suffixIndex += 1
    end

    local result = string.format(
        "%." .. decimals .. "f",
        formattedNumber
    )

    result = result:gsub("(%..-)0+$", "%1")
    result = result:gsub("%.$", "")

    if number < 0 then
        result = "-" .. result
    end

    return result .. SUFFIXES[suffixIndex]
end

return NumberFormatter
