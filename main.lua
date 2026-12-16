function love.load()
    santa = {
        gravity = 9.8,
        velocity = 0,
        x = 100,
        y = 100
    }
end

function love.update(dt)
    santa.velocity = santa.velocity + santa.gravity * dt
    santa.y = santa.y + santa.velocity
end

function love.draw()
    love.graphics.rectangle("fill", santa.x, santa.y, 50, 50)
end

function love.keypressed(key, scancode, isrepeat)
    if key == "space" then
        santa.velocity = -5
    end
end