local flux = require "libraries.flux"
local Assets = require "source.misc.Assets"

local guideButtonColor, guideButtonSize = {1, 1, 1, 0}, {width = 2, height = 0}
local chartIconScale = 1

local Chart = {}

function Chart.getChartIconPixelX(ChartTileX)
    return ChartXPosition + (ChartTileX * ChartIconSize)
end

function Chart.initializeChart(refreshing)
    print((refreshing and "Refreshing" or "Initializing") .. " chart...")

    for i = #MasterChartButtons, 1, -1 do
        table.remove(MasterChartButtons, i)
    end
    for i = #PlayerChartButtons, 1, -1 do
        table.remove(PlayerChartButtons, i)
    end
    for i = #PlayerGuideButtons, 1, -1 do
        table.remove(PlayerGuideButtons, i)
    end

    guideButtonColor, guideButtonSize = {1, 1, 1, 0}, {width = 2, height = 0}

    local stageData = love.filesystem.load("source/stageData/Stage" .. StageID .. "/StageData" .. StageID .. ".lua")()

    for _, barTable in ipairs(stageData.chart) do --loop through every bar

        for __, chartBars in pairs(barTable.chartBars) do -- loop through every chartbars item in bar

            if chartBars == ChartBar then -- if chartbars item is the current chart bar

                for _, noteTable in ipairs(barTable.notes) do -- loop through every note in bar
                    ChartButton.newButton(noteTable.type, Chart.getChartIconPixelX(noteTable.tileX))
                end

                break -- stop loop
            end

        end

    end

    if refreshing then return end

    Music.bpm = 60
    Music.songAsset = nil
    Music.delayInBeats = 0

    Music.bpm = stageData.bpm
    Music.songAsset = stageData.songAsset
    Music.delayInBeats = stageData.delayInBeats

    Music.songAsset:play()
end

function Chart.drawChart(rapper)
    local Yposition = ChartYPosition + (rapper.id - 1) * ChartIconSize

    for i = 0, ChartLength - 1 do
        local ClipToUse = Assets.quads.ChartIcons[8]
        local ScaleToUse = 1
        local IconX = Chart.getChartIconPixelX(i)
        if (i) % 4 == 0 then
            ScaleToUse = chartIconScale
            ClipToUse = Assets.quads.ChartIcons[9]
        end

        love.graphics.draw(Assets.images.ChartIcons, ClipToUse, IconX + ChartIconSize / 2, Yposition + ChartIconSize / 2, math.rad(((ScaleToUse - 1) * 1.5) * 90), ScaleToUse, ScaleToUse, ChartIconSize / 2, ChartIconSize / 2)

        if IconX < rapper.x then
            love.graphics.setBlendMode("add")
            love.graphics.draw(Assets.images.ChartIcons, ClipToUse, IconX + ChartIconSize / 2, Yposition + ChartIconSize / 2, math.rad(((ScaleToUse - 1) * 1.5) * 90), ScaleToUse, ScaleToUse, ChartIconSize / 2, ChartIconSize / 2)
            love.graphics.setBlendMode("alpha")
        end
    end

    if rapper == MasterRapper then return end

    for i, button in ipairs(PlayerGuideButtons) do
        love.graphics.setColor(guideButtonColor)

        love.graphics.draw(
        Assets.images.ChartIcons, --Image
        Assets.quads.ChartIcons[button.button], --Quad
        button.posX + ChartIconSize / 2, --X position
        (ChartYPosition + ChartIconSize / 2) + ChartIconSize, --Y position
        0, --Rotation
        guideButtonSize.width * 0.75, --Width
        guideButtonSize.height * 0.75, --Height
        ChartIconSize / 2, --X Origin
        ChartIconSize / 2 --Y Origin
        )
    end
    
    love.graphics.setColor(1, 1, 1, 1)
end

function Chart.draw()
    Chart.drawChart(MasterRapper)
    Chart.drawChart(PlayerRapper)
end

function Chart.update(dt)
    if ChartPlayerButtonsFadeInCounter == 1 then
        flux.to(guideButtonColor, 0.5, {[4] = 0.75}):ease("sineout")
        flux.to(guideButtonSize, 0.5, {width = 1, height = 1}):ease("sineout")
    end

    if chartIconScale > 1 then
        chartIconScale = chartIconScale - (dt * 2)
        if chartIconScale < 1 then
            chartIconScale = 1
        end
    end

    if Music.onBeat then
        chartIconScale = 1.5
    end
end

return Chart