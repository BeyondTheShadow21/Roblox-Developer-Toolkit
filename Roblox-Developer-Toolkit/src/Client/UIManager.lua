--!strict
-- Basic ScreenGui visibility manager.

local UIManager = {}

function UIManager.SetVisible(gui: ScreenGui, visible: boolean)
    assert(gui and gui:IsA("ScreenGui"), "gui must be a ScreenGui")
    gui.Enabled = visible
end

function UIManager.Toggle(gui: ScreenGui): boolean
    assert(gui and gui:IsA("ScreenGui"), "gui must be a ScreenGui")
    gui.Enabled = not gui.Enabled
    return gui.Enabled
end

return UIManager
