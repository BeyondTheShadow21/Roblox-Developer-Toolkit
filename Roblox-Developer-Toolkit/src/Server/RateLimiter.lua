--!strict
-- Token-bucket rate limiter for server-side RemoteEvent handlers.

local RateLimiter = {}
local buckets: {[string]: {tokens: number, updatedAt: number}} = {}

function RateLimiter.Allow(key: string, capacity: number, refillPerSecond: number, cost: number?): boolean
    assert(type(key) == "string" and key ~= "", "key is required")
    assert(capacity > 0 and capacity < math.huge, "capacity must be positive and finite")
    assert(refillPerSecond >= 0 and refillPerSecond < math.huge, "refill rate must be non-negative and finite")
    local tokenCost = cost or 1
    assert(tokenCost > 0 and tokenCost <= capacity, "cost must be positive and <= capacity")

    local now = os.clock()
    local bucket = buckets[key] or { tokens = capacity, updatedAt = now }
    local elapsed = math.max(0, now - bucket.updatedAt)
    bucket.tokens = math.min(capacity, bucket.tokens + elapsed * refillPerSecond)
    bucket.updatedAt = now

    if bucket.tokens < tokenCost then
        buckets[key] = bucket
        return false
    end

    bucket.tokens -= tokenCost
    buckets[key] = bucket
    return true
end

function RateLimiter.Forget(key: string)
    buckets[key] = nil
end

function RateLimiter.Clear()
    table.clear(buckets)
end

return RateLimiter
