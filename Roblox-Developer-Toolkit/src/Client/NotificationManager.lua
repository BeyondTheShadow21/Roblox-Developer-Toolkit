--!strict
-- Basic client notification helper. Supply a TextLabel from a ScreenGui.

local TweenService = game:GetService("TweenService")
local NotificationManager = {}

function NotificationManager.Show(label: TextLabel, message: string, duration: number?)
    assert(label and label:IsA("TextLabel"), "label must be a TextLabel")
    assert(type(message) == "string", "message must be a string")
    label.Text = message
    label.Visible = true
    label.TextTransparency = 1
    local fadeIn = TweenService:Create(label, TweenInfo.new(0.2), { TextTransparency = 0 })
    fadeIn:Play()
    task.delay(duration or 2, function()
        if not label.Parent then return end
        local fadeOut = TweenService:Create(label, TweenInfo.new(0.2), { TextTransparency = 1 })
        fadeOut:Play()
        fadeOut.Completed:Wait()
        if label.Parent then label.Visible = false end
    end)
end

return NotificationManager
