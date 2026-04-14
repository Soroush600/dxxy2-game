-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-10-20 18:48:31
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-19 23:16:02
local 场景类_战斗人物栏 = class()
local tp
local ani = 引擎.取大话战斗模型
local bw = require("gge_bounding_box")(0,0,125,19)
local zts,zts1,zts2
function 场景类_战斗人物栏:初始化(根)
	self.ID = 105
	self.x = 436
	self.y = 64
	self.xx = 0
	self.yy = 0
	self.注释 = "战斗"
	self.可视 = false
	self.可视化 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true

	self.窗口时间 = 0


	tp = 根
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	local 自适应 = 根._dh自适应1

	self.资源组 = {
		[1] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000120),
		[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		--[3] =
		[4] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000122),--头像前框
		[5] =按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 抗 性"),
	}

	self.资源组[5]:置偏移(0,-3)
	zts = tp.字体表.普通字体
	zts1 = tp.字体表.大话字体2
	zts2 = tp.字体表.大话字体
	self.临时属性={}
end



function 场景类_战斗人物栏:打开(属性)
	if self.可视 then
		self.可视 = false
	else
		self.可视 = true
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
		self.临时属性={}
		self.临时属性=属性
		local tx = 引擎.取大话头像(tp.队伍[1].模型)
		self.资源组[3]=tp.资源:载入(tx[5] ,"网易WDF动画",tx[4] )
	end
end
function 场景类_战斗人物栏:显示(dt,x,y)
	if self.可视 then
		self.资源组[1]:显示(self.x,self.y)
		self.资源组[2]:更新1(x,y)
		self.资源组[5]:更新1(x,y)
		self.资源组[2]:显示(self.x+310,self.y+2)


		if self.资源组[3]~=nil then
			self.资源组[3]:显示(self.x+45,self.y+59)
		end

		self.资源组[4]:显示(self.x+36,self.y+50)
		self.资源组[5]:显示(self.x+228,self.y+382,nil,3)

		local rw = tp.队伍[1]
		local 装备三围 = type(rw.装备三围) == "table" and rw.装备三围 or {根骨 = 0, 灵性 = 0, 力量 = 0, 敏捷 = 0}

			zts:置颜色(白色)
			zts:显示(self.x+190,self.y+50,rw.名称)
			zts:置颜色(0xFFBBA54B)
			zts:显示(self.x+190,self.y+74,rw.数字id)
			zts:置颜色(白色)
			if rw.当前称谓~=nil and rw.当前称谓~="" and rw.当前称谓~="无称谓" then
			zts:显示(self.x+190,self.y+170,rw.当前称谓)
			end
			zts2:显示(self.x+190,self.y+96,rw.帮派)
			zts2:显示(self.x+190,self.y+121,rw.声望)
			zts2:显示(self.x+190,self.y+145,rw.战绩)--268-203
			zts2:显示(self.x+268,self.y+203,rw.潜力)
			zts2:显示(self.x+241,self.y+226,rw.根骨+装备三围.根骨)
			zts2:显示(self.x+241,self.y+250,rw.灵性+装备三围.灵性)
			zts2:显示(self.x+241,self.y+274,rw.力量+装备三围.力量)
			zts2:显示(self.x+241,self.y+298,rw.敏捷+装备三围.敏捷)
			zts1:显示(self.x+28,self.y+165,rw.模型.."·"..rw.种族.."族")
			if rw.飞升~=nil then
			zts2:显示(self.x+56,self.y+205,"飞升"..rw.等级.."级")
			else
			zts2:显示(self.x+56,self.y+205,rw.转生.."转"..rw.等级.."级")
			end

		if self.临时属性~=nil and self.临时属性.最大气血~=nil then
			zts2:显示(self.x+56,self.y+228,self.临时属性.气血.."/"..self.临时属性.最大气血)
			zts2:显示(self.x+56,self.y+251,self.临时属性.魔法.."/"..self.临时属性.最大魔法)
			zts2:显示(self.x+56,self.y+276,self.临时属性.伤害)
			zts2:显示(self.x+56,self.y+300,self.临时属性.速度)
			zts2:显示(self.x+56,self.y+323,rw.当前经验)
		end






		if self.资源组[2]:事件判断() then
			self:打开()
			return
		elseif self.资源组[5]:事件判断() then
			发送数据(5518)
			return
		end



		if self:检查点(x,y)  then
			if 引擎.鼠标弹起(右键) then
			    self:打开()
			end
		    if 引擎.鼠标按下(左键) then
		        self:初始移动(x,y)
		    end
		    if 引擎.鼠标按住(左键)  then
				self:开始移动(x,y)
		    end
		end
	end
end
function 场景类_战斗人物栏:检查点(x,y)
	local n = false
	self.鼠标=false
	if self.可视 and self.资源组[1]:是否选中(x,y)  then
		n  = true
		self.鼠标=true
	end
	return n
end

function 场景类_战斗人物栏:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not 引擎.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		tp.移动窗口 = true
	end
	if self.可视 and self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 场景类_战斗人物栏:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end





return 场景类_战斗人物栏
