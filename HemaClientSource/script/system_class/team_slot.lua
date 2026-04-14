--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-10-04 23:49:09
--======================================================================--
local 系统类_队伍格子 = class()
local bw = require("gge_bounding_box")
local zts
local tp;
local qms = 引擎.取大话模型
local mouseb = 引擎.鼠标弹起
local n,m
local 颜色表 = 人物名称颜色表

function 系统类_队伍格子:初始化(x,y,ID,根)
	self.x = x
	self.y = y+1
	self.ID = ID
	self.物品 = nil
	self.模型 = nil
	self.种族 =nil
	self.事件 = false
	self.焦点 = false
	self.禁止 = false
	self.包围盒  = bw(x,y,75,170)
end

function 系统类_队伍格子:置人物(人物)
	self.坐骑 = nil
	if 人物 ~= nil then
		if tp == nil then
			tp = 引擎.场景
			zts = tp.字体表.普通字体16
		end
		if  人物.名称 ~= nil and 人物.名称 ~= 0 then
			self.坐骑 = nil
			self.坐骑饰品 = nil
			self.临时方向=4
			n = qms(人物.模型)
			self.模型 = tp.资源:载入(n[5],"网易WDF动画",n[1])
			self.种族 = tp._按钮(tp._dh自适应.创建(13,4,35,17,1,3),0,0,3,true,true,人物.种族.."族")
			self.种族:置偏移(-4,-1)
			self.模型:置方向(4)
			self.人物 = 人物
		end
	else
	    self.模型 = nil
	    self.种族 =nil
		self.人物 = nil
	end
end

function 系统类_队伍格子:显示(dt,x,y,条件,数据,x1,y1)
	self.事件 = false
	self.焦点 = false
	self.互换 = false
	if self.模型 == nil then
		self.武器 = nil
		self.种族 =nil
		self.坐骑 = nil
		self.模型身体 = nil
		self.坐骑饰品 = nil
	end
	if self.模型 ~= nil and self.人物 ~= nil then
		if self.坐骑 ~= nil then
			self.坐骑:更新(dt)
			if self.坐骑饰品 ~= nil then
				self.坐骑饰品:更新(dt)
			end
		end
		self.模型:更新(dt)
	end
	if 条件 and self.包围盒:检查点(x,y) and not tp.消息栏焦点 then
		self.焦点 = true
		if self.模型 ~= nil and self.人物 ~= nil then
			tp.按钮焦点 = true
			tp.禁止关闭 = true
			if mouseb(0) then
				self.事件 = true
			end
			if mouseb(1) then
				self.互换 = true
			end
		end
	end
	if self.禁止 then
		tp.队伍格子确定_:显示(self.x,self.y)
	end
	local 人物 = 数据[self.ID]
	--zts:显示(self.x-26+i*95-#self.临时数据[i].名称*7*0.5,self.y+186,self.临时数据[i].名称)
	if 人物 ~= nil then
		zts:置颜色(颜色表[人物.转生+1])
		if 人物.飞升~=nil then
			zts:置颜色(ARGB(200,75,0,108))
		end
		local xpy = 0
		if #人物.名称>6 then
		    xpy=0-(#人物.名称-6)*3.25
		end
		zts:显示(self.x + 30+(x1 or 0)+xpy,self.y + 160+(y1 or 0),人物.名称)
		--zts:显示(self.x + 20+(x1 or 0),self.y + 125+(y1 or 0),人物.名称)
		local dj = ""
		if 人物.飞升~=nil then
			dj="飞升"..人物.等级.."级"
		--zts:显示(self.x + 21+(x1 or 0),self.y + 148+(y1 or 0),"飞升"..人物.等级)
		else
			dj=人物.转生.."转"..人物.等级.."级"

		end
		local dpy = 0
		if #dj>6 then
		   dpy=0-(#dj-6)*3.25
		end
		zts:显示(self.x + 24+(x1 or 0)+dpy,self.y + 188+(y1 or 0),dj)

		zts:置颜色(白色)
	end
	if self.模型 ~= nil and 人物 ~= nil and self.种族 ~=nil then
		if self.坐骑 ~= nil then
			self.坐骑:显示(self.x,self.y)
			if self.坐骑饰品 ~= nil then
				self.坐骑饰品:显示(self.x,self.y )
			end
		end
		self.模型:显示(self.x+52,self.y+120)
		self.种族:显示(self.x+4,self.y+131,nil,8)
	end
end

function 系统类_队伍格子:释放()

end

function 系统类_队伍格子:置坐标(x,y)
	self.x = x
	self.y = y
	self.包围盒:置坐标(x,y)
end

return 系统类_队伍格子