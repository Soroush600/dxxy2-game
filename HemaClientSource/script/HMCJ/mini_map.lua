--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-09 09:44:07
--======================================================================--
local 场景类_小地图 = class()
local tp
local xys = 生成XY
local floor = math.floor
local format = string.format
local mousea = 引擎.鼠标按住
local mouseb = 引擎.鼠标弹起
local wns = 引擎.文件是否存在
local insert = table.insert
local remove = table.remove
local zt

local function 写入小地图探针(文本)
	local 文件 = io.open("./codex_minimap_probe.txt", "a")
	if 文件 then
		文件:write(os.date("%H:%M:%S") .. " " .. tostring(文本) .. "\n")
		文件:close()
	end
end

local function 取小地图场景编号(地图编号)
	if 地图编号 == 1464 or 地图编号 == 1484 or 地图编号 == 1208 then
		return 1208
	end
	return 地图编号
end

local function 归一化东海渔村编号(地图编号)
	地图编号 = tonumber(地图编号 or 0) or 0
	if 地图编号 == 1464 then
		return 1208
	end
	return 地图编号
end

local function 计算场景小地图布局(原始宽度, 原始高度)
	local 外边距 = 12
	local 最大内容宽度 = 612
	local 最大内容高度 = 339
	local 安全宽度 = math.max(1, math.floor(tonumber(原始宽度) or 1))
	local 安全高度 = math.max(1, math.floor(tonumber(原始高度) or 1))
	local 比例 = math.min(最大内容宽度 / 安全宽度, 最大内容高度 / 安全高度, 1)
	local 显示宽度 = math.max(1, math.floor(安全宽度 * 比例))
	local 显示高度 = math.max(1, math.floor(安全高度 * 比例))
	return {
		内容左 = 外边距,
		内容上 = 外边距,
		内容宽度 = 显示宽度,
		内容高度 = 显示高度,
		边框宽度 = 显示宽度 + 外边距 * 2,
		边框高度 = 显示高度 + 外边距 * 2,
		显示比例 = 比例,
	}
end

local function 取游戏视图宽高()
	local 宽度 = tonumber(rawget(_G, "全局游戏宽度"))
	local 高度 = tonumber(rawget(_G, "全局游戏高度"))
	if 宽度 and 高度 and 宽度 > 0 and 高度 > 0 then
		return 宽度, 高度
	end
	if type(引擎) == "table" then
		宽度 = tonumber(引擎.宽度)
		高度 = tonumber(引擎.高度)
		if 宽度 and 高度 and 宽度 > 0 and 高度 > 0 then
			return 宽度, 高度
		end
	end
	if love and love.graphics then
		return love.graphics.getWidth(), love.graphics.getHeight()
	end
	return 1024, 720
end

local function 居中窗口位置(窗口宽度, 窗口高度)
	local 视图宽度, 视图高度 = 取游戏视图宽高()
	local x = math.floor((视图宽度 - math.max(1, math.floor(tonumber(窗口宽度) or 1))) / 2)
	local y = math.floor((视图高度 - math.max(1, math.floor(tonumber(窗口高度) or 1))) / 2)
	return math.max(0, x), math.max(0, y)
end

function 场景类_小地图:初始化(根)
	self.ID = 1
	self.注释 = "小地图"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.x=100
	self.y=100
	self.xx=0
	self.yy=0
	self.可移动 = true
	self.记忆地图 = 0
	self.窗口时间 = 0
	self.目标格子 = xys()
	self.右键关闭 = true
	self.最近切换时间 = 0
	tp = 根
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	local 自适应 = 根._dh自适应1

	self.背景窗口=自适应.创建(3,1,1,1,3,9)

	--self.方框=tp.资源:载入("dhdh.wdf","网易WDF动画",0xF5EC4330)
	self.高级搜索=按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000231),0,0,3,true,true,"高级搜索")
	self.下拉= 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000232),0,0,3,true,true)
	self.搜索= 按钮.创建(资源:载入('xdt.wdf',"网易WDF动画",0x00000233),0,0,3,true,true)
	self.关闭按钮= 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000317),0,0,3,true,true)
	--self.透明=tp.资源:载入("dhdh.wdf","网易WDF动画",0x0B564B84)
	--self.透明2=tp.资源:载入("dhdh.wdf","网易WDF动画",0x9C9D7805)
	self.红点=tp.资源:载入("dhdh.wdf","网易WDF动画",0x091DB6E3)--091DB6E3
	self.驿 = 资源:载入('dhdh.wdf',"网易WDF动画",0x4BD569F7)
	self.路点=资源:载入('dhdh.wdf',"网易WDF动画",0X00000211)
	self.小旗子 =资源:载入('dhdh.wdf',"网易WDF动画",0x00000209)
	self.高级搜索:置偏移(0,-1)
	self.全部=按钮(资源:载入('xdt.wdf',"网易WDF动画",0x00000230),0,0,3,true,true)--方框打钩
	self.全部开关=true
	self.传送=按钮(资源:载入('xdt.wdf',"网易WDF动画",0x00000230),0,0,3,true,true)--方框打钩
	self.传送开关=true
	self.普通=按钮(资源:载入('xdt.wdf',"网易WDF动画",0x00000230),0,0,3,true,true)--方框打钩
	self.普通开关=true
	self.任务=按钮(资源:载入('xdt.wdf',"网易WDF动画",0x00000230),0,0,3,true,true)--方框打钩
	self.任务开关=true
	self.商业=按钮(资源:载入('xdt.wdf',"网易WDF动画",0x00000230),0,0,3,true,true)--方框打钩
	self.商业开关=true
	self.高级搜索:置偏移(0,0)
	zt=tp.字体表.普通字体_
end

function 场景类_小地图:取场景小地图资源(地图编号)
	local 场景编号 = 取小地图场景编号(tonumber(地图编号 or 0) or 0)
	local 文件 = "wdf/scene/smap/s" .. tostring(场景编号) .. ".png"
	if wns and wns(文件) then
		return 文件, 场景编号
	end
	if love and love.filesystem and love.filesystem.getSource then
		local src = love.filesystem.getSource()
		if type(src) == "string" and src ~= "" then
			local 源路径文件 = src .. "/" .. 文件
			if wns and wns(源路径文件) then
				return 源路径文件, 场景编号
			end
		end
	end
	return nil, 场景编号
end

function 场景类_小地图:从窗口栈移除()
	if tp == nil or tp.窗口_ == nil then
		return
	end
	local 删除数量 = 0
	for i = #tp.窗口_, 1, -1 do
		if tp.窗口_[i] == self then
			remove(tp.窗口_, i)
			删除数量 = 删除数量 + 1
		end
	end
	if 删除数量 > 0 then
		写入小地图探针("从窗口栈移除 count=" .. tostring(删除数量) .. " 可视=" .. tostring(self.可视))
	end
end

function 场景类_小地图:关闭()
	if not self.可视 then
		写入小地图探针("关闭 跳过 可视=false 栈长=" .. tostring(tp and tp.窗口_ and #tp.窗口_ or -1))
		self:从窗口栈移除()
		return
	end
	self.qx = nil
	self.qy = nil
	self.鼠标 = false
	self.焦点 = false
	self.选中人物 = false
	self.可视 = false
	self.最近切换时间 = 引擎.取时间戳 and 引擎.取时间戳() or math.floor(os.clock() * 1000)
	tp.选中窗口 = 0
	tp.所在窗口 = 0
	tp.按下中 = false
	写入小地图探针("关闭 地图=" .. tostring(self.地图编号) .. " 世界=" .. tostring(self.世界) .. " 栈长前=" .. tostring(tp and tp.窗口_ and #tp.窗口_ or -1))
	self:从窗口栈移除()
	写入小地图探针("关闭完成 地图=" .. tostring(self.地图编号) .. " 栈长后=" .. tostring(tp and tp.窗口_ and #tp.窗口_ or -1))
	窗口音效(self.可视)
end

function 场景类_小地图:确保打开(map,世界)
	map = 归一化东海渔村编号(map)
	写入小地图探针("确保打开 map=" .. tostring(map) .. " 世界=" .. tostring(世界) .. " 可视=" .. tostring(self.可视) .. " 当前地图=" .. tostring(self.地图编号) .. " 栈长=" .. tostring(tp and tp.窗口_ and #tp.窗口_ or -1))
	if self.可视 and self.地图编号 == map and self.世界 == 世界 then
		return
	end
	self:从窗口栈移除()
	if self.可视 then
		self:关闭()
	end
	self:打开(map,世界)
end

function 场景类_小地图:打开(map,世界)
	map = 归一化东海渔村编号(map)
	写入小地图探针("打开 map=" .. tostring(map) .. " 世界=" .. tostring(世界) .. " 可视前=" .. tostring(self.可视))
	self.世界=世界
	self:从窗口栈移除()
	local Smap,Smapa = 小地图资源加载(map)
	local Xmap,Xmapa = 小地图介绍加载(map)
	if Smap == nil then
		if self.可视 then
			self:关闭()
		else
			tp.窗口.消息框:添加文本("此场景无法查看小地图")
		end
	else

		if self.可视 then
		    self:关闭()
		else
			self.NPC列表=场景取假人表(map,nil,1)
			self.地图编号=map
			local 场景小地图文件 = nil
			场景小地图文件,self.场景文件编号 = self:取场景小地图资源(map)
			self.使用场景小地图 = 场景小地图文件 ~= nil
			if self.使用场景小地图 then
				self.地图边框 = tp.资源:载入("wdf/scene/smap/smallmapbox.png","图片")
				self.小地图 = tp.资源:载入(场景小地图文件,"图片")
				self.小地图介绍 = nil
				self.宽度 = self.小地图:取宽度()
				self.高度 = self.小地图:取高度()
				self.介绍宽度 = 0
				self.介绍高度 = 0
				local 布局 = 计算场景小地图布局(self.宽度, self.高度)
				self.边框宽度 = 布局.边框宽度
				self.边框高度 = 布局.边框高度
				self.内容左 = 布局.内容左
				self.内容上 = 布局.内容上
				self.内容宽度 = 布局.内容宽度
				self.内容高度 = 布局.内容高度
				self.显示比例 = 布局.显示比例
				self.背景窗口:置宽高(self.边框宽度,self.边框高度)
				self.x, self.y = 居中窗口位置(self.边框宽度, self.边框高度)
			else
				self.地图边框 = nil
				self.小地图=tp.资源:载入(Smap,"网易WDF动画",Smapa)
				self.宽度 = self.小地图:取宽度()
				self.高度 = self.小地图:取高度()
				self.小地图介绍=tp.资源:载入(Xmap,"网易WDF动画",Xmapa)
				self.介绍宽度 = self.小地图介绍:取宽度()
				self.介绍高度 = self.小地图介绍:取高度()
				self.背景窗口:置宽高(self.宽度+self.介绍宽度-6,self.高度+32*2)
				self.x, self.y = 居中窗口位置(self.宽度 + self.介绍宽度 - 6, self.高度 + 32 * 2)
			end
			self.可视 = true
			self.最近切换时间 = 引擎.取时间戳 and 引擎.取时间戳() or math.floor(os.clock() * 1000)
			窗口音效(self.可视)
			insert(tp.窗口_,self)
			写入小地图探针("打开完成 map=" .. tostring(map) .. " 使用场景小地图=" .. tostring(self.使用场景小地图) .. " 栈长后=" .. tostring(tp and tp.窗口_ and #tp.窗口_ or -1))
			tp.运行时间 = tp.运行时间 + 1
			self.窗口时间 = tp.运行时间
		end
	end
end

function 场景类_小地图:清空()
	self.目标格子 = nil
end

function 场景类_小地图:取玩家像素坐标()
	local 主坐标x, 主坐标y
	if type(tp.角色坐标) == "table" then
		主坐标x = tonumber(tp.角色坐标.x)
		主坐标y = tonumber(tp.角色坐标.y)
	end
	local 队伍坐标x, 队伍坐标y
	if type(tp.队伍) == "table" and type(tp.队伍[1]) == "table" and type(tp.队伍[1].角色坐标) == "table" then
		队伍坐标x = tonumber(tp.队伍[1].角色坐标.x)
		队伍坐标y = tonumber(tp.队伍[1].角色坐标.y)
	end
	if (主坐标x == nil or 主坐标y == nil) and 队伍坐标x ~= nil and 队伍坐标y ~= nil then
		return xys(队伍坐标x, 队伍坐标y)
	end
	if 主坐标x ~= nil and 主坐标y ~= nil and 队伍坐标x ~= nil and 队伍坐标y ~= nil then
		if 主坐标x <= 1 and 主坐标y <= 1 and (队伍坐标x > 1 or 队伍坐标y > 1) then
			return xys(队伍坐标x, 队伍坐标y)
		end
	end
	return xys(主坐标x or 0, 主坐标y or 0)
end

function 场景类_小地图:绘制玩家蓝色呼吸灯(角色坐标x, 角色坐标y)
	if self.地图编号 ~= tp.当前地图 then
		return
	end
	local 中心x = 角色坐标x + 2
	local 中心y = 角色坐标y + 2
	if love and love.graphics then
		local 当前时间 = (love.timer and love.timer.getTime and love.timer.getTime()) or os.clock()
		local 呼吸 = (math.sin(当前时间 * 5.2) + 1) * 0.5
		local 外圈半径 = 5.5 + 呼吸 * 3.2
		local 外圈透明 = 0.2 + (1 - 呼吸) * 0.45
		love.graphics.push("all")
		love.graphics.setLineWidth(1.8)
		love.graphics.setColor(0.05, 0.65, 1.0, 0.26)
		love.graphics.circle("fill", 中心x, 中心y, 3.8 + 呼吸 * 0.8)
		love.graphics.setColor(0.25, 0.78, 1.0, 外圈透明)
		love.graphics.circle("line", 中心x, 中心y, 外圈半径)
		love.graphics.setColor(0.67, 0.9, 1.0, 0.95)
		love.graphics.circle("fill", 中心x, 中心y, 2.2)
		love.graphics.pop()
		return
	end
	if self.红点 then
		self.红点:显示(角色坐标x,角色坐标y)
	end
end

function 场景类_小地图:绘制目标红色呼吸灯(目标x, 目标y)
	if not (love and love.graphics) then return end
	local 中心x = 目标x + 2
	local 中心y = 目标y + 2
	local 当前时间 = (love.timer and love.timer.getTime and love.timer.getTime()) or os.clock()
	local 呼吸 = (math.sin(当前时间 * 4.0) + 1) * 0.5
	local 外圈半径 = 5.5 + 呼吸 * 3.5
	local 外圈透明 = 0.25 + (1 - 呼吸) * 0.5
	love.graphics.push("all")
	love.graphics.setLineWidth(1.8)
	love.graphics.setColor(1.0, 0.15, 0.1, 0.3)
	love.graphics.circle("fill", 中心x, 中心y, 4.0 + 呼吸 * 1.0)
	love.graphics.setColor(1.0, 0.3, 0.2, 外圈透明)
	love.graphics.circle("line", 中心x, 中心y, 外圈半径)
	love.graphics.setColor(1.0, 0.85, 0.7, 0.95)
	love.graphics.circle("fill", 中心x, 中心y, 2.2)
	love.graphics.pop()
end

function 场景类_小地图:绘制路径点(点x, 点y)
	if not (love and love.graphics) then return end
	local 中心x = 点x + 2
	local 中心y = 点y + 2
	love.graphics.push("all")
	love.graphics.setLineWidth(1.2)
	love.graphics.setColor(1.0, 0.78, 0.18, 0.95)
	love.graphics.circle("fill", 中心x, 中心y, 2.7)
	love.graphics.setColor(1.0, 0.52, 0.12, 0.9)
	love.graphics.circle("line", 中心x, 中心y, 4.2)
	love.graphics.pop()
end

function 场景类_小地图:绘制加密路径点(起点x, 起点y, 终点x, 终点y)
	if not (love and love.graphics) then return end
	local dx = (tonumber(终点x) or 0) - (tonumber(起点x) or 0)
	local dy = (tonumber(终点y) or 0) - (tonumber(起点y) or 0)
	local distance = math.sqrt(dx * dx + dy * dy)
	local stepCount = math.max(1, math.floor(distance / 12))
	for stepIndex = 0, stepCount do
		local ratio = stepIndex / stepCount
		local px = math.floor((tonumber(起点x) or 0) + dx * ratio)
		local py = math.floor((tonumber(起点y) or 0) + dy * ratio)
		self:绘制路径点(px, py)
	end
end

function 场景类_小地图:显示(dt,x,y)
	local ok, err = xpcall(function()
	local 当前地图编号 = 归一化东海渔村编号(tp.当前地图)
	if self.小地图 == nil or self.背景窗口 == nil then
		return
	end
	self.焦点 = false
	if not self.使用场景小地图 then
		self.关闭按钮:更新(x,y)
		self.搜索:更新(x,y)
		self.下拉:更新(x,y)
		self.高级搜索:更新(x,y)
	end
	local 地图显示x = self.x + 3
	local 地图显示y = self.y + 40
	local 地图显示宽度 = self.宽度
	local 地图显示高度 = self.高度
	if self.使用场景小地图 then
		地图显示宽度 = self.内容宽度
		地图显示高度 = self.内容高度
		地图显示x = self.x + self.内容左 + math.floor((self.内容宽度 - 地图显示宽度) / 2)
		地图显示y = self.y + self.内容上 + math.floor((self.内容高度 - 地图显示高度) / 2)
		if self.地图边框 then
			if type(self.地图边框.置拉伸) == "function" then
				self.地图边框:置拉伸(self.x, self.y, self.x + self.边框宽度, self.y + self.边框高度)
			end
			self.地图边框:显示(self.x,self.y)
		end
		self.小地图:置拉伸(地图显示x,地图显示y,地图显示x + 地图显示宽度,地图显示y + 地图显示高度)
		self.小地图:显示(地图显示x,地图显示y)
	else
		self.小地图:显示(地图显示x,地图显示y)
		self.小地图介绍:显示(self.x+self.宽度-3,self.y+40)
		self.背景窗口:显示(self.x,self.y)
		zt:置颜色(白色)
		zt:显示(self.x+21,self.y+12,"通过NPC名字查询")
		self.下拉:显示(self.x+137,self.y+6)
		zt:显示(self.x+171,self.y+12,"查询坐标")
		self.搜索:显示(self.x+250,self.y+7)
		self.关闭按钮:显示(self.x+self.宽度+self.介绍宽度-50,self.y+8)
		self.全部:更新(x,y)
		self.传送:更新(x,y)
		self.普通:更新(x,y)
		self.任务:更新(x,y)
		self.商业:更新(x,y)
		self.全部:显示(self.x+18+1*56-56,self.y+self.高度+40,true,nil,nil,self.全部开关 ==true,2)
		self.传送:显示(self.x+18+2*56-56,self.y+self.高度+40,true,nil,nil,self.传送开关 ==true,2)
		self.普通:显示(self.x+18+3*56-56,self.y+self.高度+40,true,nil,nil,self.普通开关 ==true,2)
		self.任务:显示(self.x+18+4*56-56,self.y+self.高度+40,true,nil,nil,self.任务开关 ==true,2)
		self.商业:显示(self.x+18+5*56-56,self.y+self.高度+40,true,nil,nil,self.商业开关 ==true,2)
	    zt:置颜色(0xffffebcd)
		zt:显示(self.x+35,self.y+43+self.高度,"全部     传送     普通     任务     商业")
		self.高级搜索:显示(self.x+280,self.y+8,nil,8)
	end
	local 当前地图尺寸 = (self.地图编号==当前地图编号 and type(tp.场景) == "table" and type(tp.场景.地图) == "table") and tp.场景.地图 or 地图宽高表[self.地图编号]
	if type(当前地图尺寸) ~= "table" then
		当前地图尺寸 = {宽度 = 20, 高度 = 20}
	end
	self.偏移X = 地图显示宽度 / (当前地图尺寸.宽度 or 20)
	self.偏移Y = 地图显示高度 / (当前地图尺寸.高度 or 20)
	if self.地图编号==当前地图编号 then
		for i=1,#self.NPC列表 do
			if self.NPC列表[i].分类~=nil then
				if self.NPC列表[i].分类=="普通" and self.普通开关 then
				zt:置颜色(绿色)
				zt:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8,self.NPC列表[i].名称)
				elseif self.NPC列表[i].分类=="任务" and self.任务开关 then
				zt:置颜色(黄色)
				zt:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8,self.NPC列表[i].名称)
				elseif self.NPC列表[i].分类=="商业" and self.商业开关 then
				zt:置颜色(0xFF00ffff)
				zt:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8,self.NPC列表[i].名称)
				elseif self.NPC列表[i].分类=="传送" and self.传送开关 then
				self.驿:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8)
				end
			else
				zt:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8,self.NPC列表[i].名称)
			end
		end
	else
			for i=1,#self.NPC列表 do
		if self.NPC列表[i].分类~=nil then
			if self.NPC列表[i].分类=="普通" and self.普通开关 then
			zt:置颜色(绿色)
			zt:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8,self.NPC列表[i].名称)
			elseif self.NPC列表[i].分类=="任务" and self.任务开关 then
			zt:置颜色(黄色)
			zt:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8,self.NPC列表[i].名称)
			elseif self.NPC列表[i].分类=="商业" and self.商业开关 then
			zt:置颜色(0xFF00ffff)
			zt:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8,self.NPC列表[i].名称)
			elseif self.NPC列表[i].分类=="传送" and self.传送开关 then
			self.驿:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8)
			end
		else
			zt:显示(地图显示x+self.NPC列表[i].X*20*self.偏移X-15,地图显示y+self.NPC列表[i].Y*20*self.偏移Y-8,self.NPC列表[i].名称)
		end
	  end
	end
	zt:置颜色(白色)
	local 玩家坐标 = self:取玩家像素坐标()
	local 角色坐标x = floor(玩家坐标.x * self.偏移X + 地图显示x-2)
	local 角色坐标y = floor(玩家坐标.y * self.偏移Y + 地图显示y-5)
	local 鼠标坐标 = xys(
		floor((x - 地图显示x + 2)/(地图显示宽度/((当前地图尺寸.宽度 or 20)/20))),
		floor((y - 地图显示y)/(地图显示高度/((当前地图尺寸.高度 or 20)/20)))
	)

	self:绘制玩家蓝色呼吸灯(角色坐标x, 角色坐标y)

	-- LOVE2D 小地图寻路路径绘制 + 目标红色呼吸灯
	if love and love.graphics and self.地图编号 == 当前地图编号 then
		local lge = package.loaded["script.bootstrap.love_game_entry"]
		if lge and type(lge.getMovePath) == "function" then
			local movePath = lge.getMovePath()
			if type(movePath) == "table" and #movePath > 0 then
				for n = 1, #movePath do
					local px = floor(movePath[n].x * self.偏移X + 地图显示x - 2)
					local py = floor(movePath[n].y * self.偏移Y + 地图显示y - 5)
					if n == #movePath then
						self:绘制目标红色呼吸灯(px, py)
					else
						local nextNode = movePath[n + 1]
						if type(nextNode) == "table" then
							local nextPx = floor(nextNode.x * self.偏移X + 地图显示x - 2)
							local nextPy = floor(nextNode.y * self.偏移Y + 地图显示y - 5)
							self:绘制加密路径点(px, py, nextPx, nextPy)
						else
							self:绘制路径点(px, py)
						end
					end
				end
			end
		end
	end

	self.间隔计次=0
	local 当前人物对象 = (type(tp.场景) == "table" and type(tp.场景.人物) == "table") and tp.场景.人物 or nil
	if 当前人物对象~=nil and type(当前人物对象.目标格子) == "table" then
		if self.地图编号==当前地图编号 then
			for n=1,#当前人物对象.目标格子 do
				self.临时坐标x=floor(当前人物对象.目标格子[n].x*20 * self.偏移X  + 地图显示x-2)
				self.临时坐标y=floor(当前人物对象.目标格子[n].y*20 * self.偏移Y  + 地图显示y-5)
				if n==#当前人物对象.目标格子 then
					self.小旗子:更新(dt*0.8)
					self.小旗子:显示(self.临时坐标x-10,self.临时坐标y-25)
				else
					local 下一个目标 = 当前人物对象.目标格子[n + 1]
					if type(下一个目标) == "table" then
						local 下一个坐标x = floor(下一个目标.x * 20 * self.偏移X + 地图显示x - 2)
						local 下一个坐标y = floor(下一个目标.y * 20 * self.偏移Y + 地图显示y - 5)
						self:绘制加密路径点(self.临时坐标x, self.临时坐标y, 下一个坐标x, 下一个坐标y)
					else
						self:绘制路径点(self.临时坐标x,self.临时坐标y)
					end
				end
			end
		end
	end

	-- 地图区域命中检测 + 点击寻路 (独立于当前人物对象)
	local 地图命中 = x >= 地图显示x and x <= 地图显示x + 地图显示宽度 and y >= 地图显示y and y <= 地图显示y + 地图显示高度
	if  地图命中 and self.鼠标 and not tp.消息栏焦点 and (self.目标格子 == nil or (self.目标格子.x ~= x-self.x and self.目标格子.y ~= y-self.y))  then
		tp.提示:自定义(x+6,y+6,format("#Y/%d，%d", 鼠标坐标.x,鼠标坐标.y))
		if mouseb(0) and not tp.战斗中 and self.鼠标 and not self.选中人物  then
			if self.地图编号==当前地图编号 and self.世界~="世界" then
				tp.运行时间 = tp.运行时间 + 1
				self.窗口时间 = tp.运行时间
				-- LOVE2D寻路模式
				local lge = love and package.loaded["script.bootstrap.love_game_entry"] or nil
				if lge and type(lge.requestMinimapMove) == "function" then
					lge.requestMinimapMove(鼠标坐标.x * 20, 鼠标坐标.y * 20)
				elseif 当前人物对象 then
					local a = xys(floor(tp.角色坐标.x / 20),floor(tp.角色坐标.y / 20))
					local 内容={x=鼠标坐标.x,y=鼠标坐标.y,距离=0}
					当前人物对象:设置路径(内容)
					当前人物对象.行为="奔跑"
					客户端:发送数据(1001,{x=鼠标坐标.x,y=鼠标坐标.y,行为="奔跑"},1)
				end
				if type(记录表) == "table" and 记录表[self.地图编号]==nil then
				    记录表[self.地图编号]={宽度=当前地图尺寸.宽度 or 20,高度=当前地图尺寸.高度 or 20}
				    --table.print(记录表)
				end
			else
				if self.世界=="世界" then
				   发送数据(3732,{地图编号=self.地图编号,x=鼠标坐标.x,y=鼠标坐标.y})--1005
				end

			end
		end
	end
	if self:检查点(x,y) and mouseb(1) then
	self.调试关闭原因 = "窗口内右键"
	写入小地图探针("显示触发关闭 原因=窗口内右键 x=" .. tostring(x) .. " y=" .. tostring(y))
	self:关闭()
		return
	elseif not self.使用场景小地图 and self.关闭按钮:事件判断() then
	self.调试关闭原因 = "旧关闭按钮"
	写入小地图探针("显示触发关闭 原因=旧关闭按钮")
	self:关闭()
		return
	elseif not self.使用场景小地图 and self.搜索:事件判断() then

	elseif not self.使用场景小地图 and self.下拉:事件判断() then
	elseif not self.使用场景小地图 and self.高级搜索:事件判断() then
	elseif not self.使用场景小地图 and self.全部:事件判断() then
		--if self.全部开关=true then
		    self.全部开关=true
		    self.传送开关=true
		    self.普通开关=true
		    self.任务开关=true
		    self.商业开关=true
		--end

	elseif not self.使用场景小地图 and self.传送:事件判断() then
		if  self.传送开关==true then
		    self.传送开关=false
		else
			self.传送开关=true
		end

	elseif not self.使用场景小地图 and self.普通:事件判断() then
		if  self.普通开关==true then
		    self.普通开关=false
		else
			self.普通开关=true
		end
	elseif not self.使用场景小地图 and self.任务:事件判断() then
		if  self.任务开关==true then
		    self.任务开关=false
		else
			self.任务开关=true
		end
	elseif not self.使用场景小地图 and self.商业:事件判断() then
		if  self.商业开关==true then
		    self.商业开关=false
		else
			self.商业开关=true
		end
	end
	if not self.使用场景小地图 and self.商业开关==true and self.任务开关==true and self.普通开关==true and self.传送开关==true then
	   self.全部开关=true
	elseif not self.使用场景小地图 then
		self.全部开关=false
	end
	end, debug.traceback)
	if not ok then
		写入小地图探针("显示异常 " .. tostring(err))
		error(err)
	end
end

function 场景类_小地图:检查点(x,y)
	if self.使用场景小地图 and x >= self.x and x <= self.x + (self.边框宽度 or 0) and y >= self.y and y <= self.y + (self.边框高度 or 0) then
		return true
	elseif self.背景窗口:是否选中(x,y)  then
		return true
	end
end

function 场景类_小地图:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not tp.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		tp.移动窗口 = true
	end
	if self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 场景类_小地图:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_小地图
