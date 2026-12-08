--!strict
-- Sound helper. Sounds should be created/configured by the experience.

local SoundManager = {}

function SoundManager.Play(sound: Sound, volume: number?)
    assert(sound and sound:IsA("Sound"), "sound must be a Sound")
    if volume ~= nil then sound.Volume = math.clamp(volume, 0, 10) end
    sound:Play()
end

function SoundManager.Stop(sound: Sound)
    assert(sound and sound:IsA("Sound"), "sound must be a Sound")
    sound:Stop()
end

function SoundManager.SetVolume(sound: Sound, volume: number)
    assert(sound and sound:IsA("Sound"), "sound must be a Sound")
    assert(type(volume) == "number", "volume must be a number")
    sound.Volume = math.clamp(volume, 0, 10)
end

return SoundManager
