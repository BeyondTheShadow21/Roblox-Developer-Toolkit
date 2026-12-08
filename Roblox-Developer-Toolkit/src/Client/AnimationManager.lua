--!strict
-- Small TweenService wrapper.

local TweenService = game:GetService("TweenService")
local AnimationManager = {}

function AnimationManager.Play(instance: Instance, duration: number, properties: {[string]: any}, style: Enum.EasingStyle?, direction: Enum.EasingDirection?): Tween
    assert(instance ~= nil and instance.Parent ~= nil, "instance must be parented")
    assert(duration >= 0, "duration must be non-negative")
    local tween = TweenService:Create(instance, TweenInfo.new(
        duration,
        style or Enum.EasingStyle.Quad,
        direction or Enum.EasingDirection.Out
    ), properties)
    tween:Play()
    return tween
end

return AnimationManager
