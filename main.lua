local WIDTH = 800
local HEIGHT = 600
local SPEED = 800
function love.load()
    love.window.setMode(WIDTH, HEIGHT, {resizable = true})
    love.window.setTitle("My Love2D Game")
    image = love.graphics.newImage("img.jpg")
    sound = love.audio.newSource("music/game.mp3", "stream")
    sound:setVolume(0.3)
    sound:play()
end

function love.resize(w, h)
    WIDTH = w
    HEIGHT = h
end

local rect = {x = 100, y = 100, width = 50, height = 50, vitesseX = 500, vitesseY = 500}

local bar = {x = 100, y = 500, width = 100, height = 20}

local function isColliding(a, b)
    return a.x < b.x + b.width
        and a.x + a.width > b.x
        and a.y < b.y + b.height
        and a.y + a.height > b.y
end

function love.update(dt)
    rect.x = rect.x + rect.vitesseX * dt
    rect.y = rect.y + rect.vitesseY * dt

    if love.keyboard.isDown("left") then
        bar.x = bar.x - SPEED * dt
    end

    if love.keyboard.isDown("right") then
        bar.x = bar.x + SPEED * dt
    end

    if bar.x < 0 then
        bar.x = 0
    elseif bar.x + bar.width > WIDTH then
        bar.x = WIDTH - bar.width
    end

    if rect.x > (WIDTH - rect.width) or rect.x < 0 then
        rect.vitesseX = rect.vitesseX * (-1)
    end
    if rect.y > (HEIGHT - rect.height) or rect.y < 0 then
        rect.vitesseY = rect.vitesseY * (-1)
    end

   if isColliding(rect, bar) and rect.vitesseY > 0 then
        rect.vitesseY = -math.abs(rect.vitesseY)
        rect.y = bar.y - rect.height
    end
end




function love.draw()
    local screenW, screenH = love.graphics.getDimensions()
    local imgW, imgH = image:getDimensions()
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(image, 0, 0, 0, WIDTH / imgW, HEIGHT / imgH)
    love.graphics.setColor(1, 0, 0, 1)
    love.graphics.rectangle("fill", rect.x, rect.y, rect.width, rect.height)
    love.graphics.setColor(0, 1, 0, 1)
    love.graphics.rectangle("fill", bar.x, bar.y, bar.width, bar.height)
end