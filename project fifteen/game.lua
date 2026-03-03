local Player = require("player")
local Enemy = require("enemy")

local Game = {}

local player
local enemies = {}
local spawnTimer = 0
local gameState = "playing"

function Game.load()
    player = Player.new()
    enemies = {}
    spawnTimer = 0
    gameState = "playing"
end

function Game.update(dt)

    if gameState ~= "playing" then
        return
    end

    Player.update(player, dt)

    -- spawn inimigos
    spawnTimer = spawnTimer - dt
    if spawnTimer <= 0 then
        table.insert(enemies, Enemy.new(math.random(0, 760), math.random(0, 560)))
        spawnTimer = 2
    end

    -- atualizar inimigos
    for i = #enemies, 1, -1 do
        local enemy = enemies[i]
        Enemy.update(enemy, player, dt)

        -- colisão
        if math.abs(player.x - enemy.x) < 20 and
           math.abs(player.y - enemy.y) < 20 then
            player.hp = player.hp - 20 * dt
        end

        if enemy.hp <= 0 then
            table.remove(enemies, i)
        end
    end

    -- verificar morte
    if player.hp <= 0 then
        gameState = "gameover"
    end
end

function Game.draw()

    if gameState == "playing" then

        Player.draw(player)

        for _, enemy in ipairs(enemies) do
            Enemy.draw(enemy)
        end

        love.graphics.print("HP: "..math.floor(player.hp), 10, 10)
        love.graphics.print("Poções: "..player.inventory.potion, 10, 30)

    elseif gameState == "gameover" then

        love.graphics.printf("GAME OVER",
            0,
            250,
            love.graphics.getWidth(),
            "center"
        )

        love.graphics.printf("Pressione R para reiniciar",
            0,
            300,
            love.graphics.getWidth(),
            "center"
        )
    end
end

function Game.keypressed(key)

    if gameState == "gameover" then
        if key == "r" then
            Game.load()
        end
        return
    end

    -- atacar
    if key == "space" then
        for i = #enemies, 1, -1 do
            local enemy = enemies[i]
            if math.abs(player.x - enemy.x) < 40 and
               math.abs(player.y - enemy.y) < 40 then
                enemy.hp = enemy.hp - 20
            end
        end
    end

    -- usar poção
    if key == "p" then
        if player.inventory.potion > 0 then
            player.hp = math.min(player.hp + 30, player.maxHp)
            player.inventory.potion = player.inventory.potion - 1
        end
    end
end

return Game