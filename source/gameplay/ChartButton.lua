local flux = require "libraries.flux"
local Assets = require "source.misc.Assets"

local ChartButton = {}
ChartButton.__index = ChartButton

function ChartButton.newSingleButton(button, posX, forRapper)
    local self = setmetatable({}, ChartButton)
    self.button = button
    self.rotation = 0
    if FlowerMode then
        self.button = 7
    end
    self.posX = posX
    self.pressedTime = -1
    self.width = 1
    self.height = 1
    self.scale = 1
    self.additive = 0
    self.forRapper = forRapper
    return self
end

function ChartButton.newButton(button, posX)
    table.insert(MasterChartButtons, ChartButton.newSingleButton(button, posX, MasterRapper))
    table.insert(PlayerGuideButtons, ChartButton.newSingleButton(button, posX, PlayerRapper))
end

function ChartButton:pressButton()
    if self.pressedTime > -1 then return end

    self.pressedTime = 0
    self.additive = 1
    self.scale = 1.75
    flux.to(self, 0.4, {scale = 1, additive = 0}):ease("sineout")
    if not FlowerMode then
        flux.to(self, 0.4, {width = -1}):ease("sineinout"):after(self, 0.4, {width = 1}):ease("sineinout")
    else
        flux.to(self, 0.4, {rotation = math.rad(180)}):ease("sineout")
    end
end

function ChartButton:draw()
    if self.pressedTime < 0 then return end

    for draws = 1, 2 do
        love.graphics.setColor(1, 1, 1, 1)
        if draws > 1 then
            love.graphics.setColor(1, 1, 1, self.additive)
            love.graphics.setBlendMode("add")
        end
        love.graphics.draw(
        Assets.images.ChartIcons, --Image
        Assets.quads.ChartIcons[self.button], --Quad
        self.posX + ChartIconSize / 2, --X position
        (ChartYPosition + ChartIconSize / 2) + (self.forRapper.id - 1) * ChartIconSize, --Y position
        self.rotation, --Rotation
        self.width * self.scale, --Width
        self.height * self.scale, --Height
        ChartIconSize / 2, --X Origin
        ChartIconSize / 2 --Y Origin
        )

        if not (self.additive > 0) then
            break
        end
    end

    love.graphics.setBlendMode("alpha")
    love.graphics.setColor(1, 1, 1, 1)
end

function ChartButton:update(dt)
    if self.forRapper == MasterRapper then
        if self.forRapper.x > self.posX then
            self:pressButton()
        end
    elseif self.forRapper == PlayerRapper then
        self:pressButton()
    end

    if self.pressedTime > -1 then
        self.pressedTime = self.pressedTime + 1
    end
end

return ChartButton