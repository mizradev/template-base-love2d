msgCount = 5;
BUTTON_HEIGHT = 64

local MenuScene = {}

function newButton(text, fn)
    return {
        text = text,
        fn = fn,

        now = false,
        last = false
    }
end

local buttons = {}
local font = nil

function MenuScene.load()
    love.window.setMode(400, 400, {resizable=true, minwidth=400, minheight=300})
    font = love.graphics.newFont(24)
    table.insert(buttons, newButton("Iniciar", function() print("Iniciar juego...") end))
    table.insert(buttons, newButton("Cargando", function() print("Cargando juego...") end))
    table.insert(buttons, newButton("Salir", function() love.event.quit() end))
end

function MenuScene.update(dt)

end

function MenuScene.draw()
    local ww = love.graphics.getWidth()
    local wh = love.graphics.getHeight()

    local buttonWidth = ww * (0.8)
    local margin = 16
    
    local totalHeight = (BUTTON_HEIGHT + margin) * #buttons
    local cursor_y = 0

    for i, button in ipairs(buttons) do
        button.last = button.now
        local bx = (ww * 0.5) - (buttonWidth * 0.5) 
        local by = (wh * 0.5) - (totalHeight * 0.5) + cursor_y
        local color = {0.4, 0.4, 0.5, 1.0}
        local mx, my = love.mouse.getPosition()
        local hot = mx >= bx and mx <= (bx + buttonWidth) and my >= by and my <= (by + BUTTON_HEIGHT)

        if hot then
            color = {0.8, 0.8, 0.9, 1.0}
            if love.mouse.isDown(1) then
                button.fn()
            end
        end

        love.graphics.setColor(unpack(color))
        love.graphics.rectangle(
            "fill",
            bx, 
            by, 
            buttonWidth, 
            BUTTON_HEIGHT,
            7
        )
        love.graphics.setColor(0, 0, 0, 1)
        local textWidth = font:getWidth(button.text)
        local textHeight = font:getHeight(button.text)
        love.graphics.print(
            button.text, 
            font,
            bx + (buttonWidth - textWidth) / 2,
            by + (BUTTON_HEIGHT - textHeight) / 2
        )
        cursor_y = cursor_y + (BUTTON_HEIGHT + margin)

    end

end

return MenuScene