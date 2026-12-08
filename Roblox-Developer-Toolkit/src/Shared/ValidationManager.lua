--!strict
-- Small reusable validators. These functions return (isValid, errorMessage).

local ValidationManager = {}

function ValidationManager.isFiniteNumber(value: any): boolean
    return type(value) == "number" and value == value and value ~= math.huge and value ~= -math.huge
end

function ValidationManager.isInteger(value: any): boolean
    return ValidationManager.isFiniteNumber(value) and value % 1 == 0
end

function ValidationManager.isPositiveNumber(value: any): boolean
    return ValidationManager.isFiniteNumber(value) and value > 0
end

function ValidationManager.isNonNegativeNumber(value: any): boolean
    return ValidationManager.isFiniteNumber(value) and value >= 0
end

function ValidationManager.isNonEmptyString(value: any): boolean
    return type(value) == "string" and value:match("%S") ~= nil
end

function ValidationManager.requireType(value: any, expectedType: string, name: string?): (boolean, string?)
    if typeof(value) ~= expectedType then
        return false, (name or "value") .. " must be a " .. expectedType
    end
    return true, nil
end

function ValidationManager.clampInteger(value: number, minimum: number, maximum: number): number
    assert(ValidationManager.isFiniteNumber(value), "value must be finite")
    assert(ValidationManager.isInteger(minimum) and ValidationManager.isInteger(maximum), "bounds must be integers")
    assert(minimum <= maximum, "minimum must be <= maximum")
    return math.clamp(math.floor(value), minimum, maximum)
end

return ValidationManager
