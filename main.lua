times = 0
rotation_deg = 0

function love.load()
	font = love.graphics.newFont("assets/puhuiti.otf",18)
	fozhu = love.graphics.newImage("assets/sprite/fozhu.png")
	bgm = love.audio.newSource("assets/bgm/bgm.mp3","stream")
	bgm:setLooping(true)
	bgm:play()
end

function love.draw()
	local width = fozhu:getWidth()
	local height = fozhu:getHeight()
	love.graphics.setBackgroundColor(248/255,244/255,227/255,1)
	love.graphics.setFont(font)
	love.graphics.setColor(1,1,1)
	local rotation_rad = math.rad(rotation_deg)
	love.graphics.draw(fozhu,width/2,height/2,rotation_rad,1,1,width/2,height/2)
	love.graphics.setColor(0,0,0,1)
	love.graphics.print("使用鼠标滚轮，左键存档，右键读档,R重置存档",400,60)
	love.graphics.print("次数"..times,400,78)
end

function love.mousepressed(x,y,button,istouch)
	if button == 1 then
		love.filesystem.write("data.txt",times)
	elseif button == 2 then
		local contents,size = love.filesystem.read("data.txt")
		times = contents
	end
end

function love.wheelmoved(x,y)
	if y< 0 then
		times = times+1
		rotation_deg = rotation_deg -20
	end
end

function love.keypressed(key,scancode,isrepeat)
	if key == "r" then
		times = 0
		love.filesystem.write("data.txt",times)
	end
end