--!strict
-- Quest progress tracker. Store returned quest state in the player's profile.

local QuestManager = {}

function QuestManager.Create(questId: string, objectives: {[string]: number})
    assert(type(questId) == "string" and questId ~= "", "questId is required")
    assert(type(objectives) == "table" and next(objectives) ~= nil, "objectives are required")
    local progress = {}
    for objectiveId, target in pairs(objectives) do
        assert(type(objectiveId) == "string" and objectiveId ~= "", "invalid objective id")
        assert(type(target) == "number" and target > 0 and target % 1 == 0, "objective targets must be positive integers")
        progress[objectiveId] = { current = 0, target = target }
    end
    return { id = questId, objectives = progress, completed = false }
end

function QuestManager.AddProgress(quest, objectiveId: string, amount: number?): (boolean, boolean)
    assert(type(quest) == "table" and type(quest.objectives) == "table", "invalid quest")
    local objective = quest.objectives[objectiveId]
    if not objective or quest.completed then return false, quest.completed == true end
    local increment = amount or 1
    assert(increment > 0 and increment % 1 == 0, "amount must be a positive integer")
    objective.current = math.min(objective.target, objective.current + increment)

    local complete = true
    for _, item in pairs(quest.objectives) do
        if item.current < item.target then complete = false break end
    end
    quest.completed = complete
    return true, complete
end

return QuestManager
