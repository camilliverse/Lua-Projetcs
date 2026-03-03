local Enemy = {}

function Enemy.new(x, y)
    return {
        x = x,
        y = y,
        size = 20,
        speed = 100,
        hp = 30
    }
end

function Enemy.update(enemy, player, dt)
    local dx = player.x - enemy.x
    local dy = player.y - enemy.y
    local dist = math.sqrt(dx*dx + dy*dy)

    if dist > 0 then
        enemy.x = enemy.x + (dx/dist) * enemy.speed * dt
        enemy.y = enemy.y + (dy/dist) * enemy.speed * dt
    end
end

function Enemy.draw(enemy)
    love.graphics.setColor(1, 0, 0)
    love.graphics.rectangle("fill", enemy.x, enemy.y, enemy.size, enemy.size)
    love.graphics.setColor(1, 1, 1)
end

return Enemy