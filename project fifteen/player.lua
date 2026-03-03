local Player = {}

function Player.new()
    return {
        x = 400,
        y = 300,
        speed = 200,
        size = 20,
        hp = 50,
        maxHp = 50,
        inventory = {
            potion = 3
        }
    }
end

function Player.update(player, dt)
    if love.keyboard.isDown("w") then
        player.y = player.y - player.speed * dt
    end
    if love.keyboard.isDown("s") then
        player.y = player.y + player.speed * dt
    end
    if love.keyboard.isDown("a") then
        player.x = player.x - player.speed * dt
    end
    if love.keyboard.isDown("d") then
        player.x = player.x + player.speed * dt
    end
end

function Player.draw(player)
    love.graphics.rectangle("fill", player.x, player.y, player.size, player.size)
end

return Player