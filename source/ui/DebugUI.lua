local Music = require "source.gameplay.Music"
local Input = require "source.player.Input"

local padding = 10
local textHeight = 15

local DebugUI = {}

function DebugUI.draw()
    local textToDraw = {
        "Max FPS: " .. TargetFPS,
        "FPS: " .. love.timer.getFPS(),
        "",
        "BPM: " .. Music.bpm,
        "Song Time: " .. Music.songTime,
        "Beat: " .. Music.beat,
        "Current Beat: " .. Music.currentBeat,
        "On Beat: " .. (Music.onBeat and "true" or "false"),
        "",
        "Chart Bar: " .. ChartBar,
        "Flower Mode: " .. (FlowerMode and "true" or "false"),
        "Rapper Turn: " .. (RapperTurn == 1 and "Master" or "Player"),
        "",
        "StageID: " .. StageID,
        "",
        "Player Can Input: " .. (PlayerCanInput and "true" or "false"),
        "Triangle Pressed Age: " .. Input.buttons.triangle.pressAge,
        "Circle Pressed Age: " .. Input.buttons.circle.pressAge,
        "Cross Pressed Age: " .. Input.buttons.cross.pressAge,
        "Square Pressed Age: " .. Input.buttons.square.pressAge,
        "L1 Pressed Age: " .. Input.buttons.l1.pressAge,
        "R1 Pressed Age: " .. Input.buttons.r1.pressAge,
    }

    local longestWidth = 0
    for _, i in pairs(textToDraw) do
        longestWidth = math.max(longestWidth, love.graphics.getFont():getWidth(i))
    end

    love.graphics.setColor(0, 0, 0, 0.5)
    love.graphics.rectangle("fill", 0, 0, longestWidth + padding * 2, (padding * 2) + #textToDraw * textHeight)
    love.graphics.setColor(1, 1, 1, 1)

    for _, i in pairs(textToDraw) do
        love.graphics.print(i, padding, padding + (_ - 1) * textHeight)
    end
end

return DebugUI