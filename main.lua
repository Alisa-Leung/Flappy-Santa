function love.load()
    santa = {
        gravity = 9.8,
        velocity = 0,
        x = 100,
        y = 100,
        height = 50,
        width = 50
    }
    pipe = {
        width = 50,
        height = 200,
    }
    ground = {
        width = 1280,
        height = 100,
        x = 0,
        y = 720 - 50
    }
    gameOver = false
end

function love.update(dt)
    santa.velocity = santa.velocity + santa.gravity * dt
    santa.y = santa.y + santa.velocity
    if checkCollision(santa, ground) then
        gameOver = true
    end
    if gameOver then
        santa.velocity = 0
        santa.y = ground.y - santa.height
    end
end

function love.draw()
    love.graphics.rectangle("fill", santa.x, santa.y, santa.width, santa.height)
    love.graphics.rectangle("fill", ground.x, ground.y, ground.width, ground.height)
end

function love.keypressed(key, scancode, isrepeat)
    if key == "space" then
        santa.velocity = -5
    end
end

function checkCollision(a, b)
    local hitbox = 20
    return a.x < b.x + b.width - hitbox and
        a.x + a.width > b.x + hitbox and
        a.y + hitbox < b.y + b.height - hitbox and
        a.y + a.height - hitbox > b.y + hitbox
end