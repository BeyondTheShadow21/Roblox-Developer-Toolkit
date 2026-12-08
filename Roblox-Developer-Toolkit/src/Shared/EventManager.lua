--!strict
-- Lightweight named event registry. Connections are explicitly disconnected by Destroy.

local EventManager = {}
EventManager.__index = EventManager

export type EventManager = typeof(setmetatable({} :: {
    _events: {[string]: BindableEvent},
}, EventManager))

function EventManager.new()
    return setmetatable({ _events = {} }, EventManager)
end

function EventManager:GetEvent(name: string): BindableEvent
    assert(type(name) == "string" and name ~= "", "event name is required")
    if not self._events[name] then
        self._events[name] = Instance.new("BindableEvent")
    end
    return self._events[name]
end

function EventManager:Connect(name: string, callback: (...any) -> ()): RBXScriptConnection
    assert(type(callback) == "function", "callback must be a function")
    return self:GetEvent(name).Event:Connect(callback)
end

function EventManager:Fire(name: string, ...: any)
    local event = self._events[name]
    if event then
        event:Fire(...)
    end
end

function EventManager:Destroy()
    for _, event in pairs(self._events) do
        event:Destroy()
    end
    table.clear(self._events)
end

return EventManager
