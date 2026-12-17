function love.load()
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
    score = 0
    gameOver = false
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
end

function love.draw()
    love.graphics.setBackgroundColor(0.5, 0.8, 1)
    love.graphics.setColor(1, 0.2, 0.2)
    love.graphics.rectangle("fill", santa.x, santa.y, santa.width, santa.height)
    love.graphics.setColor(0.1, 0.7, 0.2)
    for _, p in ipairs(pipe.list) do
        love.graphics.rectangle("fill", p.x, 0, pipe.width, p.gapY - pipe.gap / 2)
        love.graphics.rectangle("fill", p.x, p.gapY + pipe.gap / 2, pipe.width, 720 - ground.height - (p.gapY + pipe.gap / 2))
    end
    love.graphics.setColor(0.6, 0.35, 0.1)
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