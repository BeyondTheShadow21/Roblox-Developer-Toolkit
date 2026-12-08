--!strict
-- Simple dictionary-based localization helper.

local LocalizationManager = {}
LocalizationManager.__index = LocalizationManager

function LocalizationManager.new(translations: {[string]: {[string]: string}}, defaultLanguage: string?)
    assert(type(translations) == "table", "translations must be a table")
    local language = defaultLanguage or "en"
    assert(translations[language], "default language is missing from translations")
    return setmetatable({
        _translations = translations,
        _defaultLanguage = language,
        _language = language,
    }, LocalizationManager)
end

function LocalizationManager:SetLanguage(language: string): boolean
    if not self._translations[language] then
        return false
    end
    self._language = language
    return true
end

function LocalizationManager:Get(key: string, replacements: {[string]: any}?): string
    local dictionary = self._translations[self._language] or self._translations[self._defaultLanguage]
    local fallback = self._translations[self._defaultLanguage]
    local result = dictionary[key] or fallback[key] or key

    if replacements then
        for name, value in pairs(replacements) do
            result = result:gsub("{" .. name .. "}", tostring(value))
        end
    end
    return result
end

return LocalizationManager
