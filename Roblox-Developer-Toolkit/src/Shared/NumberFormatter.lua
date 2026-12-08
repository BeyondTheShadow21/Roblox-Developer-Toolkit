--!strict
-- Formats numbers using configurable compact suffixes.

local NumberFormatter = {}

local DEFAULT_SUFFIXES = { "K", "M", "B", "T", "Qa", "Qi" }

export type Options = {
    decimals: number?,
    suffixes: {string}?,
    trimZeros: boolean?,
}

function NumberFormatter.format(value: number, options: Options?): string
    assert(type(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge,
        "NumberFormatter.format expects a finite number")

    local config = options or {}
    local decimals = math.clamp(math.floor(config.decimals or 1), 0, 6)
    local suffixes = config.suffixes or DEFAULT_SUFFIXES
    local absolute = math.abs(value)

    if absolute < 1000 then
        if value % 1 == 0 then
            return tostring(value)
        end
        return string.format("%." .. tostring(decimals) .. "f", value)
    end

    local scaled = absolute
    local suffixIndex = 0
    while scaled >= 1000 and suffixIndex < #suffixes do
        scaled /= 1000
        suffixIndex += 1
    end

    local result = string.format("%." .. tostring(decimals) .. "f", scaled)
    if config.trimZeros ~= false then
        result = result:gsub("(%..-)0+$", "%1"):gsub("%.$", "")
    end

    if value < 0 then
        result = "-" .. result
    end

    local suffix = suffixes[suffixIndex]
    if suffix then
        return result .. suffix
    end
    return result
end

return NumberFormatter
