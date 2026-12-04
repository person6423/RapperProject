local Music = {}

local oldCurrentBeat = 0

Music.songAsset = nil
Music.bpm = 0
Music.songTime = 0
Music.beat = 0
Music.currentBeat = 0
Music.delayInBeats = 0
Music.onBeat = false

function Music.update(dt)
    Music.beat = Music.bpm / 60

    if Music.songAsset then
        Music.songTime = Music.songAsset:tell("seconds")
    end
    oldCurrentBeat = Music.currentBeat
    Music.currentBeat = Music.songTime * Music.beat
    Music.onBeat = math.floor(Music.currentBeat) > math.floor(oldCurrentBeat)
end

return Music