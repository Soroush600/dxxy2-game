--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-12-13 16:52:28
--======================================================================--
local 场景类_战斗自动栏 = class()
local 战斗界面布局 = require("script/battle/battle_ui_layout")
local 状态 = "取消"
local 开启自动 = false
local format = string.format
local tp

local function 取玩家战斗单位(单位类型)
	if 战斗类 == nil or type(战斗类.战斗单位) ~= "table" or tp == nil or type(tp.队伍) ~= "table" or type(tp.队伍[1]) ~= "table" then
		return nil, nil
	end
	for i = 1, #战斗类.战斗单位 do
		local 单位 = 战斗类.战斗单位[i]
		if type(单位) == "table"
			and type(单位.数据) == "table"
			and 单位.数据.类型 == 单位类型
			and 单位.数据.id == tp.队伍[1].数字id then
			return i, 单位
		end
	end
	return nil, nil
end

local function 构造自动法术指令(单位序号, 单位)
	if type(单位) ~= "table" then
		return nil
	end
	if type(单位.数据) == "table" and 单位.数据.类型 == "角色" then
		local 快捷法术 = 战斗类 ~= nil and type(战斗类.战斗快捷键法术) == "table" and 战斗类.战斗快捷键法术[单位序号] or nil
		if type(快捷法术) == "table" and 快捷法术.名称 ~= nil then
			local 技能信息 = 引擎.取大话技能(快捷法术.名称)
			return {类型 = "法术", 参数 = 快捷法术.名称, 附加 = tonumber(技能信息 and 技能信息[10] or 0) or 0}
		end
	elseif type(单位.数据) == "table" and 单位.数据.类型 == "bb" then
		local 快捷编号 = 战斗类 ~= nil and type(战斗类.宠物战斗快捷键法术) == "table" and 战斗类.宠物战斗快捷键法术[单位序号] or nil
		if type(快捷编号) == "number" and type(单位.主动技能) == "table" then
			local 快捷法术 = 单位.主动技能[快捷编号]
			if type(快捷法术) == "table" and 快捷法术.名称 ~= nil then
				local 技能信息 = 引擎.取大话技能(快捷法术.名称)
				return {类型 = "法术", 参数 = 快捷法术.名称, 附加 = tonumber(技能信息 and 技能信息[10] or 0) or 0}
			end
		end
	end
	return nil
end

function 场景类_战斗自动栏:初始化(根)
	self.ID = 102
	self.x, self.y = 战斗界面布局.取窗口默认位置("自动栏")
	self.xx = 0
	self.yy = 0
	self.注释 = "战斗"
	self.可视 = false
	self.可视化 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.人物操作=""
	self.bb操作=""
	self.窗口时间 = 0
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	local 自适应 = 根._dh自适应
	self.资源组 = {
		[1] = 自适应.创建(6,1,155,100,3,9),
		[2] = 按钮.创建(根.资源:载入('dhdh.wdf',"网易WDF动画",0x00000346),0,0,1),
		[3] = 按钮.创建(根.资源:载入('dhdh.wdf',"网易WDF动画",0x00000345),0,0,1),
		--[4] = 按钮.创建(自适应.创建(12,4,55,22,1,3),0,0,4,true,true,"助战"),
	}

	tp = 根
	self.第一次 = false

end

function 场景类_战斗自动栏:打开(sf)
	if self.可视化 then
		self.可视化 = false
	else
		self.可视化 = true
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
		if sf ~= false then
		  	状态 = "取消"
		else
		    状态 = "开启"
		end
	end
end

function 场景类_战斗自动栏:更新(dt,x,y)
end

function 场景类_战斗自动栏:取自动语句(类型)

 	if 类型==1 then --人物
     	local 编号=0
     	for n=1,#战斗类.战斗单位 do
         	if 战斗类.战斗单位[n].数据.类型=="角色" and 战斗类.战斗单位[n].数据.id==tp.队伍[1].数字id  then--
            	编号=n
         	end
     	end
      	local 语句="攻击"
      	if 编号==0 then return 语句 end
     	if 战斗类.战斗单位[编号].数据.自动指令~=nil then
         	if 战斗类.战斗单位[编号].数据.自动指令.类型=="法术" then
             	语句=""..战斗类.战斗单位[编号].数据.自动指令.参数
            else
             	语句=""..战斗类.战斗单位[编号].数据.自动指令.类型
         	end
     	end
       	return 语句
   	elseif 类型==2 then --人物
    	local 编号=0
	    for n=1,#战斗类.战斗单位 do
	        if 战斗类.战斗单位[n].数据.类型=="bb" and 战斗类.战斗单位[n].数据.id==tp.队伍[1].数字id then
	            编号=n
	        end
	    end
      	if 编号==0 then return "" end
      	local 语句="攻击"
     	if 战斗类.战斗单位[编号].数据.自动指令~=nil then
         	if 战斗类.战斗单位[编号].数据.自动指令.类型=="法术" then
             	语句=""..战斗类.战斗单位[编号].数据.自动指令.参数
            else
             	语句=""..战斗类.战斗单位[编号].数据.自动指令.类型
         	end
     	end
       	return 语句
 	end
end
function 场景类_战斗自动栏:取自动状态()
	状态="开启"
  	for n=1,#战斗类.战斗单位 do
        if 战斗类.战斗单位[n].数据.自动战斗 and 战斗类.战斗单位[n].数据.类型=="角色" and 战斗类.战斗单位[n].数据.id==tp.队伍[1].数字id then
            状态="取消"
        end
    end
  	--if self.资源组[3].按钮文字~=状态 then
      	--self.资源组[3]:置文字(状态)
   -- end
 end

function 场景类_战斗自动栏:取自动策略()
	local _, 人物单位 = 取玩家战斗单位("角色")
	local _, 召唤兽单位 = 取玩家战斗单位("bb")
	local 人物已配置 = type(人物单位) == "table" and type(人物单位.数据) == "table" and type(人物单位.数据.自动指令) == "table"
	local 召唤兽已配置 = type(召唤兽单位) == "table" and type(召唤兽单位.数据) == "table" and type(召唤兽单位.数据.自动指令) == "table"
	if 人物已配置 or 召唤兽已配置 then
		return "skill"
	end
	return "attack"
end

function 场景类_战斗自动栏:切换自动策略()
	local 人物序号, 人物单位 = 取玩家战斗单位("角色")
	local 召唤兽序号, 召唤兽单位 = 取玩家战斗单位("bb")
	local 当前策略 = self:取自动策略()
	if 当前策略 == "skill" then
		if type(人物单位) == "table" and type(人物单位.数据) == "table" then
			人物单位.数据.自动指令 = nil
		end
		if type(召唤兽单位) == "table" and type(召唤兽单位.数据) == "table" then
			召唤兽单位.数据.自动指令 = nil
		end
		if tp ~= nil and tp.提示 ~= nil then
			tp.提示:写入("#Y/自动战斗已切换为默认攻击。")
		end
		return "attack"
	end
	local 已设置 = false
	local 人物指令 = 构造自动法术指令(人物序号, 人物单位)
	local 召唤兽指令 = 构造自动法术指令(召唤兽序号, 召唤兽单位)
	if type(人物单位) == "table" and type(人物单位.数据) == "table" then
		人物单位.数据.自动指令 = 人物指令
		已设置 = 已设置 or 人物指令 ~= nil
	end
	if type(召唤兽单位) == "table" and type(召唤兽单位.数据) == "table" then
		召唤兽单位.数据.自动指令 = 召唤兽指令
		已设置 = 已设置 or 召唤兽指令 ~= nil
	end
	if tp ~= nil and tp.提示 ~= nil then
		if 已设置 then
			tp.提示:写入("#Y/自动战斗已切换为快捷法术优先。")
		else
			tp.提示:写入("#Y/未设置战斗快捷法术，自动战斗仍使用默认攻击。")
		end
	end
	return 已设置 and "skill" or "attack"
end

function 场景类_战斗自动栏:显示(dt,x,y)
	if  tp.战斗中 then
		self.人物操作=self:取自动语句(1)
		self.bb操作=self:取自动语句(2)
	end
	self:取自动状态()
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	local 剩余标题x, 剩余标题y = 战斗界面布局.取自动栏显示坐标("剩余回合标题")
	local 人物标题x, 人物标题y = 战斗界面布局.取自动栏显示坐标("人物标题")
	local 召唤兽标题x, 召唤兽标题y = 战斗界面布局.取自动栏显示坐标("召唤兽标题")
	local 剩余值x, 剩余值y = 战斗界面布局.取自动栏显示坐标("剩余回合值")
	local 人物操作x, 人物操作y = 战斗界面布局.取自动栏显示坐标("人物操作")
	local 召唤兽操作x, 召唤兽操作y = 战斗界面布局.取自动栏显示坐标("召唤兽操作")
	tp.字体表.普通字体_:置颜色(白色)
	tp.字体表.普通字体_:显示(self.x + 剩余标题x,self.y + 剩余标题y,"自动还剩余  回合")
	tp.字体表.普通字体_:显示(self.x + 人物标题x,self.y + 人物标题y,"人  物")
	tp.字体表.普通字体_:显示(self.x + 召唤兽标题x,self.y + 召唤兽标题y,"召唤兽")
	tp.字体表.普通字体_:置颜色(红色)
	tp.字体表.普通字体_:显示(self.x + 剩余值x,self.y + 剩余值y,"∞")
	tp.字体表.普通字体_:置颜色(0xFFfeff72)
	tp.字体表.普通字体_:显示(self.x + 人物操作x,self.y + 人物操作y,self.人物操作)
	tp.字体表.普通字体_:显示(self.x + 召唤兽操作x,self.y + 召唤兽操作y,self.bb操作)
	tp.字体表.普通字体_:置颜色(白色)
	self.资源组[2]:更新1(x,y)
	self.资源组[3]:更新1(x,y)
	local 取消x, 取消y = 战斗界面布局.取自动栏控件坐标("取消按钮")
	local 设置x, 设置y = 战斗界面布局.取自动栏控件坐标("设置按钮")
	if self.鼠标 then
		if self.资源组[2]:事件判断() then
			if tp.战斗中 then
				发送数据(5507)
				战斗类.自动开关 = false
			else
				发送数据(124)
				战斗类.自动开关 = false
			end

		elseif self.资源组[3]:事件判断() then
			if tp.战斗中 then
				self:切换自动策略()
			end
		end
	end
	self.资源组[2]:显示(self.x + 取消x,self.y + 取消y)
	self.资源组[3]:显示(self.x + 设置x,self.y + 设置y)
	if tp.按钮焦点 then
		self.焦点 = true
	end
	if 引擎.鼠标弹起(1) and not tp.禁止关闭 and self.鼠标
		and not self.资源组[2]:是否选中(x,y) and not self.资源组[3]:是否选中(x,y) then
		self:打开()
	end

	if self:检查点(x,y) and not self.资源组[2]:是否选中(x,y) and not self.资源组[3]:是否选中(x,y) then
	    if 引擎.鼠标按下(左键) then
	        self:初始移动(x,y)

	    end
	    if 引擎.鼠标按住(左键)  then
			self:开始移动(x,y)
	    end

	end



end

function 场景类_战斗自动栏:检查点(x,y)
	if self.资源组[1]:是否选中(x,y)  then
	  	self.鼠标=true
		return true
	end
end
function 场景类_战斗自动栏:初始移动(x,y)

	if not self.焦点 then
		tp.移动窗口 = true
	end
	if  self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 场景类_战斗自动栏:开始移动(x,y)
	if  self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_战斗自动栏