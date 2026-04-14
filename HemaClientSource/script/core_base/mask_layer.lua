
遮罩类 = class()


function 遮罩类:初始化(id,v)
	self.x = v.X
	self.y = v.Y
	self.w = v.Width
	self.h = v.Height
	self.id = id
	self.xy = 生成XY(v.X,v.Y)
end


function 遮罩类:载入(map)
	if not self.精灵 then
	    self.精灵 = map:取遮罩(self.id)
	    --self.精灵:取纹理():保存到文件("E:/游戏工程/梦幻综合/".. self.id ..".tga")
	end
	return self
end
function 遮罩类:取排序点()

	return self.y+self.h
end

function 遮罩类:显示(xy)
	-- table.print(xy)
	self.精灵:显示(self.xy+xy)
end