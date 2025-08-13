player = {}

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    player.x = love.graphics.getWidth()/2
    player.y = love.graphics.getHeight()/2
    player.speed = 200
    player.idle_animation = newAnimation(love.graphics.newImage("characters/player/flower_idle.png"), 32, 32, 1)
    player.current_animation = player.idle_animation
end

function love.update(dt)
    player.current_animation.currentTime = player.current_animation.currentTime + dt
    if player.current_animation.currentTime >= player.current_animation.duration then
        player.current_animation.currentTime = player.current_animation.currentTime - player.current_animation.duration
    end

    if love.keyboard.isDown('d') then                   
		player.x = player.x + (player.speed * dt)
	elseif love.keyboard.isDown('a') then     
		player.x = player.x - (player.speed * dt)
	end   
end

function love.draw()
    local spriteNum = math.floor(player.current_animation.currentTime / player.current_animation.duration * #player.current_animation.quads) + 1
    love.graphics.draw(player.current_animation.spriteSheet, player.current_animation.quads[spriteNum], player.x, player.y, 0, 4)
end

function newAnimation(image, width, height, duration)
    local animation = {}
    animation.spriteSheet = image;
    animation.quads = {};

    for y = 0, image:getHeight() - height, height do
        for x = 0, image:getWidth() - width, width do
            table.insert(animation.quads, love.graphics.newQuad(x, y, width, height, image:getDimensions()))
        end
    end

    animation.duration = duration or 1
    animation.currentTime = 0

    return animation
end