-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-10-20 18:48:31
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-27 00:32:26
local min = math.min
local floor = math.floor
local insert = table.insert
local 场景类_战斗人物栏 = class()
local tp
local ani = 引擎.取大话战斗模型
local bw = require("gge_bounding_box")(0,0,125,19)
local 战斗界面布局 = require("script/battle/battle_ui_layout")
local zts,zts1,zts2
function 场景类_战斗人物栏:初始化(根)
	self.ID = 105
	self.x, self.y = 战斗界面布局.取窗口默认位置("人物栏")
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
	local 自适应 = 根._dh自适应

	self.资源组 = {
		[1] = 资源:载入('dhxui.wdf',"网易WDF动画",0x00000106),
		[2] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000163),0,0,3,true,true),--关闭
		[4] = 资源:载入('dhxui.wdf',"网易WDF动画",0x00000334),--经验条
		[5] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000286),0,0,3,true,true," 抗 性"),
        [6] = 按钮(自适应.创建(13,8,34,18,1,3),0,0,3,true,true,"名字"),
		[7] = 按钮(自适应.创建(13,8,34,18,1,3),0,0,3,true,true,"I D"),
		[8] = 按钮(自适应.创建(13,8,34,18,1,3),0,0,3,true,true,"称谓"),
		[9] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000286),0,0,3,true,true," 作 坊"),
		[10] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000082),0,0,3,true,true,"七十二变"),
		[11] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000082),0,0,3,true,true,"人物技能"),
		[12] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000286),0,0,3,true,true," 法 宝"),
		[13] = 按钮(资源:载入('dhxui.wdf',"网易WDF动画",0x00000286),0,0,3,true,true," 坐 骑"),
	}

	self.资源组[5]:置偏移(5,3)
	self.资源组[6]:置偏移(-4,-1)
	self.资源组[7]:置偏移(-2,-2)
	self.资源组[8]:置偏移(-4,-1)
	self.资源组[9]:置偏移(5,3)
	self.资源组[10]:置偏移(7,3)
	self.资源组[11]:置偏移(7,3)
	self.资源组[12]:置偏移(5,3)
	self.资源组[13]:置偏移(5,3)
	zts = tp.字体表.普通字体
	zts1 = tp.字体表.大话字体2
	zts2 = tp.字体表.普通字体16号粗体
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
		local 关闭x, 关闭y = 战斗界面布局.取人物栏控件坐标("关闭按钮")
		local 抗性x, 抗性y = 战斗界面布局.取人物栏控件坐标("抗性按钮")
		local 作坊x, 作坊y = 战斗界面布局.取人物栏控件坐标("作坊按钮")
		local 七十二变x, 七十二变y = 战斗界面布局.取人物栏控件坐标("七十二变")
		local 技能x, 技能y = 战斗界面布局.取人物栏控件坐标("人物技能")
		local 法宝x, 法宝y = 战斗界面布局.取人物栏控件坐标("法宝按钮")
		local 坐骑x, 坐骑y = 战斗界面布局.取人物栏控件坐标("坐骑按钮")
		local 头像x, 头像y = 战斗界面布局.取人物栏显示坐标("头像")
		local 经验条x, 经验条y = 战斗界面布局.取人物栏显示坐标("经验条")
		local 名字标签x, 名字标签y = 战斗界面布局.取人物栏显示坐标("名字标签")
		local ID标签x, ID标签y = 战斗界面布局.取人物栏显示坐标("ID标签")
		local 称谓标签x, 称谓标签y = 战斗界面布局.取人物栏显示坐标("称谓标签")
		local 名字x, 名字y = 战斗界面布局.取人物栏显示坐标("名字")
		local 数字IDx, 数字IDy = 战斗界面布局.取人物栏显示坐标("数字ID")
		local 当前称谓x, 当前称谓y = 战斗界面布局.取人物栏显示坐标("当前称谓")
		local 帮派x, 帮派y = 战斗界面布局.取人物栏显示坐标("帮派")
		local 声望x, 声望y = 战斗界面布局.取人物栏显示坐标("声望")
		local 战绩x, 战绩y = 战斗界面布局.取人物栏显示坐标("战绩")
		local 潜力x, 潜力y = 战斗界面布局.取人物栏显示坐标("潜力")
		local 根骨x, 根骨y = 战斗界面布局.取人物栏显示坐标("根骨")
		local 灵性x, 灵性y = 战斗界面布局.取人物栏显示坐标("灵性")
		local 力量x, 力量y = 战斗界面布局.取人物栏显示坐标("力量")
		local 敏捷x, 敏捷y = 战斗界面布局.取人物栏显示坐标("敏捷")
		local 模型种族x, 模型种族y = 战斗界面布局.取人物栏显示坐标("模型种族")
		local 等级x, 等级y = 战斗界面布局.取人物栏显示坐标("等级")
		local 气血x, 气血y = 战斗界面布局.取人物栏显示坐标("气血")
		local 魔法x, 魔法y = 战斗界面布局.取人物栏显示坐标("魔法")
		local 伤害x, 伤害y = 战斗界面布局.取人物栏显示坐标("伤害")
		local 速度x, 速度y = 战斗界面布局.取人物栏显示坐标("速度")
		local 当前经验x, 当前经验y = 战斗界面布局.取人物栏显示坐标("当前经验")
		self.资源组[2]:更新1(x,y)
		self.资源组[5]:更新1(x,y)
		self.资源组[2]:显示(self.x + 关闭x,self.y + 关闭y)
        self.资源组[6]:更新(x,y)
	    self.资源组[7]:更新(x,y)
	    self.资源组[8]:更新(x,y)
        self.资源组[9]:更新(x,y)
        self.资源组[10]:更新(x,y)
		self.资源组[11]:更新(x,y)
		self.资源组[12]:更新(x,y)
		self.资源组[13]:更新(x,y)
		if self.资源组[3]~=nil then
			self.资源组[3]:显示(self.x + 头像x,self.y + 头像y)
		end
		self.资源组[4]:显示(self.x + 经验条x,self.y + 经验条y)
		self.资源组[5]:显示(self.x + 抗性x,self.y + 抗性y,nil,6)
		self.资源组[6]:显示(self.x + 名字标签x,self.y + 名字标签y,nil,8)
	    self.资源组[7]:显示(self.x + ID标签x,self.y + ID标签y,nil,8)
	    self.资源组[8]:显示(self.x + 称谓标签x,self.y + 称谓标签y,nil,8)
	    self.资源组[9]:显示(self.x + 作坊x,self.y + 作坊y,nil,6)
	    self.资源组[10]:显示(self.x + 七十二变x,self.y + 七十二变y,nil,6)--七十二变
		self.资源组[11]:显示(self.x + 技能x,self.y + 技能y,nil,6)--人物技能
		self.资源组[12]:显示(self.x + 法宝x,self.y + 法宝y,nil,6)--
		self.资源组[13]:显示(self.x + 坐骑x,self.y + 坐骑y,nil,6)
		local rw = tp.队伍[1]
		local 装备三围 = type(rw.装备三围) == "table" and rw.装备三围 or {根骨 = 0, 灵性 = 0, 力量 = 0, 敏捷 = 0}

			zts:置颜色(白色)
			zts:显示(self.x + 名字x,self.y + 名字y,rw.名称)
			zts:置颜色(0xFFBBA54B)
			zts:显示(self.x + 数字IDx,self.y + 数字IDy,rw.数字id)
			zts:置颜色(白色)
			if rw.当前称谓~=nil and rw.当前称谓~="" and rw.当前称谓~="无称谓" then
			zts:显示(self.x + 当前称谓x,self.y + 当前称谓y,rw.当前称谓)
			end
			zts2:显示(self.x + 帮派x,self.y + 帮派y,rw.帮派)
			zts2:显示(self.x + 声望x,self.y + 声望y,rw.声望)
			zts2:显示(self.x + 战绩x,self.y + 战绩y,rw.战绩)
			zts2:显示(self.x + 潜力x,self.y + 潜力y,rw.潜力)
			self.资源组[4]:置区域(0,0,min(floor(tp.队伍[1].当前经验 / tp.队伍[1].最大经验 * 127),127),18)
			zts2:显示(self.x + 根骨x,self.y + 根骨y,rw.根骨+装备三围.根骨)
			zts2:显示(self.x + 灵性x,self.y + 灵性y,rw.灵性+装备三围.灵性)
			zts2:显示(self.x + 力量x,self.y + 力量y,rw.力量+装备三围.力量)
			zts2:显示(self.x + 敏捷x,self.y + 敏捷y,rw.敏捷+装备三围.敏捷)
			zts1:显示(self.x + 模型种族x,self.y + 模型种族y,rw.模型.."·"..rw.种族.."族")
			if rw.飞升~=nil then
			zts2:显示(self.x + 等级x,self.y + 等级y,"飞升"..rw.等级.."级")
			else
			zts2:显示(self.x + 等级x,self.y + 等级y,rw.转生.."转"..rw.等级.."级")
			end

		if self.临时属性~=nil and self.临时属性.最大气血~=nil then
			zts2:显示(self.x + 气血x,self.y + 气血y,self.临时属性.气血.."/"..self.临时属性.最大气血)
			zts2:显示(self.x + 魔法x,self.y + 魔法y,self.临时属性.魔法.."/"..self.临时属性.最大魔法)
			zts2:显示(self.x + 伤害x,self.y + 伤害y,self.临时属性.伤害)
			zts2:显示(self.x + 速度x,self.y + 速度y,self.临时属性.速度)
			zts2:显示(self.x + 当前经验x,self.y + 当前经验y,rw.当前经验)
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
