local Input = {}

Input.buttons = {
    triangle = {id = 1, pressAge = -1, key = "1"},
    circle = {id = 2, pressAge = -1, key = "2"},
    cross = {id = 3, pressAge = -1, key = "3"},
    square = {id = 4, pressAge = -1, key = "4"},
    l1 = {id = 5, pressAge = -1, key = "5"},
    r1 = {id = 6, pressAge = -1, key = "6"}
}

function Input.update(dt)
    for _, button in pairs(Input.buttons) do
        if love.keyboard.isDown(button.key) then
            button.pressAge = button.pressAge + 1
        else
            button.pressAge = -1
        end
    end
end

return Input