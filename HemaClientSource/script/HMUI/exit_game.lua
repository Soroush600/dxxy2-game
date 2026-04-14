-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-11-23 04:31:21
local 退出游戏 = class()
local insert = table.insert
local tp
local zt
local function 提取退出坐标(对象)
	if 对象 == nil then
		return nil
	end
	local 成功, x, y = pcall(function()
		return 对象.x or 对象.X, 对象.y or 对象.Y
	end)
	if not 成功 then
		return nil
	end
	x = tonumber(x)
	y = tonumber(y)
	if x == nil or y == nil then
		return nil
	end
	return {x = x, y = y}
end
local function 取当前退出位置()
	local 保存数据 = {}
	if type(tp) == "table" then
		保存数据.地图 = tonumber(tp.当前地图 or 0) or nil
		保存数据.坐标 = 提取退出坐标(tp.角色坐标)
		if 保存数据.坐标 == nil and type(tp.场景) == "table" and type(tp.场景.人物) == "table" then
			保存数据.坐标 = 提取退出坐标(tp.场景.人物.坐标)
				or 提取退出坐标(tp.场景.人物.真实坐标)
				or 提取退出坐标(tp.场景.人物)
		end
		if 保存数据.坐标 == nil and type(tp.队伍) == "table" and type(tp.队伍[1]) == "table" then
			保存数据.坐标 = 提取退出坐标(tp.队伍[1].角色坐标)
				or 提取退出坐标(tp.队伍[1].坐标)
				or 提取退出坐标(tp.队伍[1].真实坐标)
				or 提取退出坐标(tp.队伍[1].地图数据)
		end
	end
	return 保存数据
end
function 退出游戏:初始化(根)
	self.ID = 26
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "退出游戏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zt=tp.字体表.普通字体12号
end

function 退出游戏:打开(内容)
	if self.可视 then
		if 内容 ~= nil then
			self.数据 = 内容
			tp.运行时间 = tp.运行时间 + 1
			self.窗口时间 = tp.运行时间
			return
		end
		self.窗口时间 = 0
		self.可视 = false
		self.资源组 = nil
		窗口音效(self.可视)
		return
	else
		self.x = 全局游戏宽度/2-350
		self.y = 全局游戏高度/2-250
		self.数据=内容 or self.数据 or {}
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 退出游戏:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000337),--底图
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"到主画面"),
	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"退出游戏"),
	}
	self.资源组[4]:置偏移(3,-3)
	self.资源组[5]:置偏移(3,-3)

end
function 退出游戏:显示(dt,x,y)
	self.焦点 = false
	if 引擎.鼠标弹起(左键) and x >= self.x+420 and x <= self.x+470 and y >= self.y and y <= self.y+36 then
		self:打开()
		return
	end
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[3]:显示(self.x+421,self.y-1)
	self.资源组[4]:显示(self.x+24,self.y+368,nil,3)--24-368-210-317
	self.资源组[5]:显示(self.x+317,self.y+368,nil,3)
    zt:置颜色(白色):显示(self.x+43,self.y+95, "钟馗捉鬼           "..self.数据.小鬼.."/".."1000")
    zt:置颜色(白色):显示(self.x+43,self.y+95+15, "天庭除妖           "..self.数据.天庭.."/".."600")
    zt:置颜色(白色):显示(self.x+43,self.y+95+15*2, "超度鬼王           "..self.数据.鬼王.."/".."800")
    zt:置颜色(白色):显示(self.x+43,self.y+95+15*3, "击退修罗           "..self.数据.修罗.."/".."1200")
    zt:置颜色(白色):显示(self.x+43,self.y+95+15*4, "域外降魔           "..self.数据.降魔.."/".."1200")
    zt:置颜色(白色):显示(self.x+43,self.y+95+15*5, "移山大殿           "..self.数据.移山.."/".."20")
    zt:置颜色(白色):显示(self.x+43,self.y+95+15*6, "魔王前殿           "..self.数据.前殿.."/".."20")

    zt:置颜色(白色):显示(self.x+43,self.y+230, "雁塔除妖               "..self.数据.大雁塔.."/".."1")
    zt:置颜色(白色):显示(self.x+43,self.y+230+15, "地宫挑战               "..self.数据.地宫.."/".."2")
    zt:置颜色(白色):显示(self.x+43,self.y+230+15*2, "东君寻芳               "..self.数据.孤竹.."/".."1")
    zt:置颜色(白色):显示(self.x+43,self.y+230+15*3, "孤竹城                 "..self.数据.寻芳.."/".."2")
    zt:置颜色(白色):显示(self.x+43,self.y+230+15*4, "神都疑云               "..self.数据.明堂.."/".."1")
    zt:置颜色(白色):显示(self.x+43,self.y+230+15*5, "秦陵幽宫               "..self.数据.秦陵.."/".."1")
   -- print(x-self.x,y-self.y)
	if self.资源组[5]:事件判断() then--退出
		引擎关闭开始()
	elseif self.资源组[3]:事件判断() then--退出
		self:打开()
		return
	elseif self.资源组[4]:事件判断() then
		tp.日常挂机.开启=false
        tp.音乐:停止(true)
		客户端:断开(取当前退出位置())
	    tp.进程2 = 0
		self:打开()
		tp.缓冲 = require("script/bootstrap_legacy/buffer").创建(tp)
		tp.缓冲:取随机背景()
		引擎.置宽高(800,600)
		tp.标题 = require("script/bootstrap_legacy/title").创建(tp)
		tp.公告 = require("script/bootstrap_legacy/notice").创建(tp)
		tp.注册 = require("script/bootstrap_legacy/register").创建(tp)
		tp.分区 = require("script/bootstrap_legacy/region").创建(tp)
		tp.登陆 = require("script/bootstrap_legacy/login").创建(tp)
		tp.创建 = require("script/bootstrap_legacy/create").创建(tp)
		tp.读取 = require("script/bootstrap_legacy/select_role").创建(tp)
		tp.退出 = require("script/bootstrap_legacy/exit").创建(tp)
		tp.窗口.提示确认1= require("script/HMUI/prompt_confirm").创建(tp)
		tp.进程 = 0
		系统退出=true
		for k,v in pairs(tp.窗口) do
			if k~="退出游戏" and tp.窗口[k].可视~=nil then
				tp.窗口[k].可视=false
			end
		end
		tp.队伍数据={}
	end

end

function 退出游戏:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	elseif x >= self.x and x <= self.x + 470 and y >= self.y and y <= self.y + 405 then
		return true
	end
end

function 退出游戏:初始移动(x,y)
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

function 退出游戏:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 退出游戏
