function love.load()
    spriteSheet = love.graphics.newImage("sprite_sheet.png")
    spriteSheet:setFilter("nearest", "nearest")
    playerImg = love.graphics.newImage("player.png")
    playerImg:setFilter("nearest", "nearest")
    tileQuad = love.graphics.newQuad(0, 0, 16, 16, spriteSheet:getDimensions())
    playerX, playerY = love.graphics.getWidth()/2+16, love.graphics.getHeight()/2-12
    speed = 200
end

function love.update(dt)
    playerY = playerY - speed*dt*(love.keyboard.isDown("w", "up") and 1 or 0)
    playerY = playerY + speed*dt*(love.keyboard.isDown("s", "down") and 1 or 0)
    playerX = playerX - speed*dt*(love.keyboard.isDown("a", "left") and 1 or 0)
    playerX = playerX + speed*dt*(love.keyboard.isDown("d", "right") and 1 or 0)
end

function love.draw()
    screenW, screenH = love.graphics.getWidth(), love.graphics.getHeight()
    for i = 0, screenW, 64 do for j = 0, screenH, 64 do love.graphics.draw(spriteSheet, tileQuad, i, j, 0, 4, 4) end end
    scale = math.min(64/playerImg:getWidth(), 64/playerImg:getHeight()) 
    love.graphics.draw(playerImg, playerX - playerImg:getWidth()*scale/2, playerY - playerImg:getHeight()*scale/2, 0, scale, scale)
end