function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    santaImage = love.graphics.newImage("images/santa.png")
    house1 = love.graphics.newImage("images/house1.png")
    house2 = love.graphics.newImage("images/house2.png")
    house3 = love.graphics.newImage("images/house3.png")
    santa = {
        gravity = 1000,
        velocity = 0,
        x = 100,
        y = 100,
        height = 50,
        width = 50
    }
    pipe = {
        width = 70,
        gap = 220,
        speed = 300,
        timer = 0,
        spawnInterval = 2,
        list = {}
    }
    ground = {
        width = 1280,
        height = 100,
        x = 0,
        y = 720 - 100
    }
    houses = {
        list = {},
        timer = 0,
        spawnInterval = 3,
        speed = pipe.speed * 0.25
    }
    houseImages = {
        house1,
        house2,
        house3
    }
    score = 0
    gameOver = false
    spawnHouse()
    houses.list[1].x = 100
    spawnHouse()
    houses.list[2].x = 500
    spawnHouse()
    houses.list[3].x = 900
end

function love.update(dt)
    if gameOver then
        return
    end
    santa.velocity = santa.velocity + santa.gravity * dt
    santa.y = santa.y + santa.velocity * dt
    if checkCollision(santa, ground) then
        gameOver = true
    end
    if santa.y < 0 then
        gameOver = true
    end
    pipe.timer = pipe.timer + dt
    if pipe.timer >= pipe.spawnInterval then
        spawnPipe()
        pipe.timer = 0
    end
    for i = #pipe.list, 1, -1 do
        local p = pipe.list[i]
        p.x = p.x - pipe.speed * dt
        if not p.scored and p.x + pipe.width < santa.x then
            score = score + 1
            p.scored = true
        end
        if p.x + pipe.width < 0 then
            table.remove(pipe.list, i)
        end
        local topPipe = {
            x = p.x,
            y = 0,
            width = pipe.width,
            height = p.gapY - pipe.gap / 2
        }
        local bottomPipe = {
            x = p.x,
            y = p.gapY + pipe.gap / 2,
            width = pipe.width,
            height = 720 - ground.height - (p.gapY + pipe.gap / 2)
        }
        if checkCollision(santa, topPipe) or checkCollision(santa, bottomPipe) then
            gameOver = true
        end
    end
    houses.timer = houses.timer + dt
    if houses.timer >= houses.spawnInterval then
        spawnHouse()
        houses.timer = 0
    end
    for i = #houses.list, 1, -1 do
        local h = houses.list[i]
        h.x = h.x - houses.speed * dt
        if h.x + h.width < 0 then
            table.remove(houses.list, i)
        end
    end
end

function love.draw()
    love.graphics.setBackgroundColor(0.5, 0.8, 1)
    love.graphics.draw(santaImage, santa.x, santa.y, 0, 3, 3)
    love.graphics.setColor(1, 1, 1)
    for _, h in ipairs(houses.list) do
        love.graphics.draw(h.image, h.x, h.y, 0, h.scale, h.scale)
    end
    love.graphics.setColor(0.91, 0.345, 0.22)
    for _, p in ipairs(pipe.list) do
        love.graphics.rectangle("fill", p.x, 0, pipe.width, p.gapY - pipe.gap / 2)
        love.graphics.rectangle("fill", p.x, p.gapY + pipe.gap / 2, pipe.width, 720 - ground.height - (p.gapY + pipe.gap / 2))
    end
    love.graphics.setColor(0.922,0.933, 1)
    love.graphics.rectangle("fill", ground.x, ground.y, ground.width, ground.height)
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf("Score: " .. score, 0, 30, 1280, "center")
    if gameOver then
        love.graphics.setColor(1, 1, 1)
        love.graphics.printf("Game Over\nScore: " .. score .. "\n Press R to restart", 0, 300, 1280, "center")
    end
end

function love.keypressed(key, scancode, isrepeat)
    if key == "space" and not gameOver then
        santa.velocity = -400
    end
    if key == "r" and gameOver then
        love.load()
    end
end

function checkCollision(a, b)
    local hitbox = 10
    return a.x < b.x + b.width - hitbox and
        a.x + a.width > b.x + hitbox and
        a.y + hitbox < b.y + b.height - hitbox and
        a.y + a.height - hitbox > b.y + hitbox
end

function spawnPipe()
    local gapY = love.math.random(200, 520)
    table.insert(pipe.list, {
        x = 1280,
        gapY = gapY,
        scored = false
    })
end

function spawnHouse()
    local houseImage = houseImages[love.math.random(1, #houseImages)]
    local scale = 4
    local width = houseImage:getWidth() * scale
    local height = houseImage:getHeight() * scale
    table.insert(houses.list, {
        image = houseImage,
        x = 1280,
        y = ground.y - height,
        width = width,
        height = height,
        scale = scale
    })
end