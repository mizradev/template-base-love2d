
-- module requires
local menu = require("scenes.MenuScene")

function love.load()
    menu.load()
end

function love.update(dt)
   menu.update(dt)
end


function love.draw()
    menu.draw()
end
