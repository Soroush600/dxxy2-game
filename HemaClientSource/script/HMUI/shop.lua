-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-03-26 21:58:02
local 商店 = class()
local insert = table.insert
local mousea = 引擎.鼠标弹起
local mouses = 引擎.鼠标按住
local box = 引擎.画矩形
local tp
local zts
local 延时 = 0
local 商品库 = 商店数据

local function 写商店日志(文本)
	local msg = "[shop] " .. tostring(文本)
	local probe = rawget(_G, "writeProbe")
	if type(probe) == "function" then
		pcall(probe, msg)
	end
	local line = os.date("[%Y-%m-%d %H:%M:%S] ") .. msg .. "\r\n"
	pcall(function()
		local f = io.open("codex_runtime_probe.txt", "a")
		if f then
			f:write(line)
			f:close()
		end
	end)
	pcall(function()
		if love and love.filesystem then
			love.filesystem.append("codex_runtime_probe.txt", line)
		end
	end)
end

local function 取调用点()
	local info = debug.getinfo(3, "Sl")
	if info then
		return tostring(info.short_src) .. ":" .. tostring(info.currentline)
	end
	return "unknown"
end

function 商店:初始化(根)
	self.ID = 35
	self.x = 235
	self.y = 85
	self.xx = 0
	self.yy = 0
	self.注释 = "商店"
	self.选中商品=0
	self.购买数量=1
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.右键关闭 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体
    self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('商城购买')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("数量输入",0,0,70,15)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(8)
	self.输入框:置数字模式()
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(0xffffffff)
	self.输入框:置文字颜色(0xffffffff)
	self.预览小字体 = tp.字体表.普通字体_ or tp.字体表.普通字体
	if tp._丰富文本 ~= nil then
		self.预览文本 = tp._丰富文本(320,220,self.预览小字体)
	end
	self.悬停物品 = nil
	self.悬停x = 0
	self.悬停y = 0

end

function 商店:关闭(原因)
	if not self.可视 then
		写商店日志("close ignored: already hidden, reason=" .. tostring(原因 or "unknown"))
		return
	end
	写商店日志("close reason=" .. tostring(原因 or "unknown") .. " event=" .. tostring(self.事件) .. " from=" .. 取调用点())
	self.窗口时间 = 0
	self.事件=nil
	self.可视 = false
	self.输入框:置可视(false,false)
	窗口音效(self.可视)
	self.资源组 = nil
end

function 商店:打开(事件)
	写商店日志("open call event=" .. tostring(事件) .. " visible=" .. tostring(self.可视) .. " from=" .. 取调用点())
	if self.可视 then
		if 事件 ~= nil and 事件 ~= "" then
			if self.事件 == 事件 then
				self.窗口时间 = tp.运行时间
				写商店日志("refresh same event=" .. tostring(事件))
				return
			end
			self.事件 = 事件
			self.选中商品 = 0
			if self.资源组 == nil then
				self:加载数据()
			end
			if type(商品库) == "table" and type(商品库[self.事件]) == "table" then
				for q=1,#商品库[self.事件] do
					self.物品[q]:置物品(商品库[self.事件][q])
				end
			end
			self.输入框:置可视(true,true)
			self.输入框:置文本(1)
			写商店日志("switch event to=" .. tostring(事件))
			return
		end
		写商店日志("open ignored: empty event while visible")
		return
	else
		self.输入框:置可视(true,true)
	    self.输入框:置文本(1)
		insert(tp.窗口_,self)
		self.事件=事件
		self.选中商品=0
		self:加载数据()
		if type(商品库) == "table" and type(商品库[self.事件]) == "table" then
			for q=1,#商品库[self.事件] do
				self.物品[q]:置物品(商品库[self.事件][q])
			end
		end
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
		写商店日志("open success event=" .. tostring(self.事件))
	end
end

function 商店:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000369),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 购 买"),
	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000045),0,0,3,true),
	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000026),0,0,3,true),
	}
	self.资源组[3]:置偏移(0,-3)
	for k=2,5 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	local 格子 = tp._物品格子
	self.物品 = {}
	for i=1,24 do
	self.物品[i] = 格子.创建(0,0,i,"商店_物品")
	end
end
function 商店:显示(dt,x,y)
	local 单价 = 0
	self.焦点 = false
	self.悬停物品 = nil
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[2]:显示(self.x+331,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+245,self.y+273,nil,3)
	self.资源组[4]:显示(self.x+185,self.y+303)
	self.资源组[5]:显示(self.x+205,self.y+303)
	self.输入框:置坐标(self.x+77,self.y+305)
	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	if self.输入框._已碰撞 then
		self.焦点 = true
	end
	if self.输入框:取文本() == "" then
			self.输入框:置文本(1)
		end
		if tonumber(self.输入框:取文本()) > 9999 then
			self.输入框:置文本(9999)
		end
    local 数量=tonumber(self.输入框:取文本()) or 1
	local o = 0
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 33 + self.x+3,h * 51+self.y-5)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					self.悬停物品 = self.物品[o].物品
					self.悬停x = x
					self.悬停y = y
					local ok, err = pcall(function()
						tp.提示:道具行囊(x,y,self.物品[o].物品)
					end)
					if not ok and tp.提示 and tp.提示.自定义 then
						写商店日志("tooltip error=" .. tostring(err))
						tp.提示:自定义(x+8,y+24,"#Y/该物品提示暂不可用")
					end
				end

				 self.焦点 = true


				if mousea(0) then
					-- 延时=0
					if self.选中商品==o then
						-- if self.数量<9999 then
						--    self.数量=self.输入框:置文本(数量)
						-- end

					else
						if self.物品[self.选中商品]~=nil and self.物品[self.选中商品].物品~=nil  then
						   self.物品[self.选中商品].确定=false
						end

						self.选中商品=o
						self.物品[self.选中商品].确定=true
						self.数量=0
					end
				end
			end
		end
	end

	if self.悬停物品 ~= nil then
		local function 取分类文本(物品)
			if type(物品) ~= "table" then
				return "未知"
			end
			local 总类 = tonumber(物品.总类 or -1)
			local 分类 = tonumber(物品.分类 or -1)
			local 总类映射 = {
				[1] = "道具",
				[2] = "装备",
				[3] = "召唤兽",
				[4] = "符石",
				[5] = "灵饰",
				[6] = "坐骑",
				[7] = "宠物装备",
				[8] = "家具",
				[9] = "法宝",
			}
			local 道具分类映射 = {
				[1] = "材料",
				[2] = "消耗道具",
				[3] = "任务道具",
				[6] = "炼妖",
				[98] = "坐标道具",
				[99] = "飞行符",
			}
			if 总类 == 1 and 道具分类映射[分类] then
				return 道具分类映射[分类]
			end
			if 总类映射[总类] then
				return 总类映射[总类]
			end
			if 分类 >= 0 then
				return "分类"..tostring(分类)
			end
			return "未知"
		end
		local function 取标题颜色(物品)
			if type(物品) ~= "table" then
				return 0xFFFEFF72
			end
			local 品质 = tonumber(物品.品质 or 0) or 0
			local 等级 = tonumber(物品.等级 or 0) or 0
			if 品质 >= 900 then return 0xFFFFA63D end -- 传世/高品质橙
			if 品质 >= 700 then return 0xFF8FD3FF end -- 无价/珍藏蓝
			if 等级 >= 18 then return 0xFFFF5CC8 end -- 仙器紫粉
			if 等级 >= 17 then return 0xFFFFD24A end -- 神兵金
			if 物品.总类 == 2 then return 0xFF8CFF8C end -- 装备绿
			return 0xFFFEFF72
		end
		local function 取副标题(物品)
			if type(物品) ~= "table" then
				return ""
			end
			local 等级 = tonumber(物品.等级 or 0) or 0
			local 品质 = tonumber(物品.品质 or 0) or 0
			if 等级 > 0 and 品质 > 0 then
				return string.format("等级:%d  品质:%d", 等级, 品质)
			elseif 等级 > 0 then
				return string.format("等级:%d", 等级)
			elseif 品质 > 0 then
				return string.format("品质:%d", 品质)
			end
			return ""
		end
		local 预览x = self.悬停x + 28
		local 预览y = self.悬停y + 8
		local 预览w = 340
		local 预览h = 108
		local 物品名 = tostring(self.悬停物品.名称 or "未知物品")
		local 副标题 = 取副标题(self.悬停物品)
		local 标题颜色 = 取标题颜色(self.悬停物品)
		local 物品价 = tostring(tonumber(self.悬停物品.价格 or 0) or 0)
		local 物品介绍 = tostring(self.悬停物品.介绍 or "暂无说明")
		local 物品数量 = tonumber(self.悬停物品.数量 or 1) or 1
		local 物品分类 = 取分类文本(self.悬停物品)
		local 预览模型 = self.悬停物品.小模型
		if (预览模型 == nil or type(预览模型.显示) ~= "function") and tp and tp.资源 and self.悬停物品.资源 and self.悬停物品.小模型资源 then
			local okModel, model = pcall(function()
				return tp.资源:载入(self.悬停物品.资源,"网易WDF动画",self.悬停物品.小模型资源)
			end)
			if okModel and model and type(model.显示) == "function" then
				self.悬停物品.小模型 = model
				预览模型 = model
			end
		end
		local 文本起始x = 预览x + 6
		local 名称宽度 = 180
		if zts and zts.取宽度 then
			local okW, w = pcall(function()
				return zts:取宽度(物品名)
			end)
			if okW and tonumber(w) ~= nil then
				名称宽度 = tonumber(w) or 180
			end
		end
		if 预览模型 ~= nil and type(预览模型.显示) == "function" then
			文本起始x = 预览x + 66
		end
		local 额外边距 = (文本起始x - 预览x) + 16
		local 目标宽度 = math.floor((名称宽度 or 180) + 额外边距)
		if 目标宽度 > 预览w then
			预览w = 目标宽度
		end
		if 预览w < 340 then
			预览w = 340
		elseif 预览w > 420 then
			预览w = 420
		end
		if self.预览文本 ~= nil then
			local 文本可用宽 = 预览w - (文本起始x - 预览x) - 8
			if 文本可用宽 < 180 then
				文本可用宽 = 180
			end
			if self.预览文本.置宽高 then
				self.预览文本:置宽高(文本可用宽,260)
			end
			self.预览文本:清空()
			self.预览文本:添加文本("价格: "..物品价)
			self.预览文本:添加文本("数量: "..tostring(物品数量).."  分类: "..物品分类)
			if 副标题 ~= "" then
				self.预览文本:添加文本(副标题)
			end
			self.预览文本:添加文本("")
			self.预览文本:添加文本(物品介绍)
			local 动态高 = (self.预览文本.显示表 and self.预览文本.显示表.高度 or 76) + 38
			if 动态高 < 108 then
				动态高 = 108
			elseif 动态高 > 260 then
				动态高 = 260
			end
			预览h = 动态高
		end
		if 预览x + 预览w > 全局游戏宽度 - 10 then
			预览x = 全局游戏宽度 - 10 - 预览w
		end
		if 预览y + 预览h > 全局游戏高度 - 10 then
			预览y = 全局游戏高度 - 10 - 预览h
		end
		box(预览x,预览y,预览x+预览w,预览y+预览h,0xD0222A33)
		box(预览x+1,预览y+1,预览x+预览w-1,预览y+18,0xD04A8C82)
		if 预览模型 ~= nil and type(预览模型.显示) == "function" then
			box(预览x+6,预览y+24,预览x+58,预览y+76,0xD03A434D)
			pcall(function()
				预览模型:显示(预览x+14,预览y+32)
			end)
		end
		zts:置颜色(标题颜色)
		zts:显示(文本起始x,预览y+2,物品名)
		local 描述字体 = self.预览小字体 or zts
		if 描述字体 and 描述字体.置颜色 then
			描述字体:置颜色(0xFFFFFFFF)
		end
		if self.预览文本 ~= nil then
			self.预览文本:显示(文本起始x,预览y+24)
		else
			描述字体:显示(文本起始x,预览y+24,"价格: "..物品价)
			描述字体:显示(文本起始x,预览y+42,"数量: "..tostring(物品数量).."  分类: "..物品分类)
			if 副标题 ~= "" then
				描述字体:显示(文本起始x,预览y+60,副标题)
				描述字体:显示(文本起始x,预览y+78,物品介绍)
			else
				描述字体:显示(文本起始x,预览y+60,物品介绍)
			end
		end
	end

	if self.选中商品~=0 then
		if self.物品[self.选中商品]~=nil and self.物品[self.选中商品].物品~=nil then
		    单价=tonumber(self.物品[self.选中商品].物品.价格) or 0
		end
	end
	local 当前金钱 = tonumber(tp.金钱) or 0
	银两显示(zts,单价,self.x+77,self.y+280)
	zts:显示(self.x+77,self.y+305,数量)
	银两显示(zts,单价*数量,self.x+77,self.y+330)
	银两显示(zts,当前金钱,self.x+77,self.y+355)

	if self.资源组[3]:事件判断() then
		if self.选中商品~=0 and self.事件~=nil then
			if 当前金钱 > 0 and 当前金钱 < 数量*单价 then
			 tp.提示:写入("#Y/当前银两不足。")
			else
				发送数据(32,{数量=数量,分组=self.事件,商品=self.选中商品})
			end
		else
			tp.提示:写入("#Y/请先选择要购买的商品。")
		end
    elseif self.资源组[4]:事件判断() then
		--print(数量)
		if 数量<9999 then
		    数量=数量+1
		    self.输入框:置文本(数量)
		    if 数量>9999 then
		        数量=self.输入框:置文本(9999)
		    end
		end
	elseif self.资源组[5]:事件判断() then
		if 数量>1 then
		    数量=数量-1
		    self.输入框:置文本(数量)
		    if 数量<1 then
		        数量=self.输入框:置文本(1)
		    end
		end
	elseif self.资源组[2]:事件判断() then
	    self:关闭("close_button")
	    return
	end








	--print(x-self.x,y-self.y)
end

function 商店:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 商店:初始移动(x,y)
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

function 商店:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 商店
