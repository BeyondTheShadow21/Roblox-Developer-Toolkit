--!strict
-- Thin DataStore wrapper with bounded retries. Use from server scripts only.

local DataStoreService = game:GetService("DataStoreService")
local DataStoreManager = {}

local DEFAULT_RETRIES = 3

local function retry<T>(callback: () -> T, retries: number?): (boolean, T?)
    local attempts = math.clamp(math.floor(retries or DEFAULT_RETRIES), 1, 6)
    local lastError = nil
    for attempt = 1, attempts do
        local ok, result = pcall(callback)
        if ok then return true, result end
        lastError = result
        if attempt < attempts then task.wait(math.min(2 ^ (attempt - 1), 8)) end
    end
    warn("[DataStoreManager] DataStore request failed:", lastError)
    return false, nil
end

function DataStoreManager.GetStore(name: string): GlobalDataStore
    assert(type(name) == "string" and name ~= "", "store name is required")
    return DataStoreService:GetDataStore(name)
end

function DataStoreManager.Load(store: GlobalDataStore, key: string, retries: number?): (boolean, any)
    assert(type(key) == "string" and key ~= "", "key is required")
    return retry(function() return store:GetAsync(key) end, retries)
end

function DataStoreManager.Save(store: GlobalDataStore, key: string, value: any, retries: number?): boolean
    assert(type(key) == "string" and key ~= "", "key is required")
    local ok = retry(function()
        store:UpdateAsync(key, function()
            return value
        end)
        return true
    end, retries)
    return ok
end

function DataStoreManager.Update(store: GlobalDataStore, key: string, transform: (any) -> any, retries: number?): (boolean, any)
    assert(type(key) == "string" and key ~= "", "key is required")
    assert(type(transform) == "function", "transform must be a function")
    return retry(function()
        return store:UpdateAsync(key, transform)
    end, retries)
end

return DataStoreManager
