--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-16 15:27:24
--======================================================================--
local 场景类_战斗道具栏 = class()
local require = require
local tp
local mousea = 引擎.鼠标弹起
local insert = table.insert
local qjq = 引擎.取金钱颜色
local 战斗界面布局 = require("script/battle/battle_ui_layout")
function 场景类_战斗道具栏:初始化(根)
	self.ID = 104
	self.x, self.y = 战斗界面布局.取窗口默认位置("道具栏")
	self.xx = 0
	self.yy = 0
	self.注释 = "战斗"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.状态=1
	self.装备坐标 = {x={54,115,54,115,54,115,292,352,292,352,292,352},y={35,35,95,95,155,155,35,35,95,95,155,155},xx={10,63,115},yy={144,144,144}}
	tp = 根
	zts=tp.字体表.普通字体14号
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应
	--local n = 引擎.取大话模型(tp.队伍[1].模型,tp.队伍[1].武器数据.类型,tp.队伍[1].武器数据.光效)
	self.资源组 = {
		[1] = 资源:载入('dhxui.wdf',"网易WDF动画",0x00000275),
		--[2] = 资源:载入(zy[8],"网易WDF动画",zy[5]),
		[3] = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000163),0,0,3,true,true),--关闭
		[4] = 按钮(自适应.创建(12,4,60,25,1,3),0,0,3,true,true,"整理"),
		[5] = 按钮(自适应.创建(12,4,60,25,1,3),0,0,3,true,true,"星录"),
		[6] = 按钮(自适应.创建(13,4,34,18,1,3),0,0,3,true,true,"解锁"),--解锁
		[7] = 按钮(自适应.创建(13,4,34,18,1,3),0,0,3,true,true,"存款"),
		[8] = 按钮(自适应.创建(12,4,60,25,1,3),0,0,3,true,true,"摆摊"),
		[9] = 按钮(自适应.创建(12,4,60,25,1,3),0,0,3,true,true,"换装"),
		[10]= 按钮(自适应.创建(13,4,34,18,1,3),0,0,3,true,true,"清包"),
		[11] = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000284),0,0,3,true,true),--任务
		[12] = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000276),0,0,3,true,true),--包裹
		[13] = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000280),0,0,3,true,true),--包裹2
		[14] = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000281),0,0,3,true,true),--包裹3
		[15] = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000282),0,0,3,true,true),--包裹4
		[16] = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000283),0,0,3,true,true),--包裹5
		[17] = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000163),0,0,3,true,true),
		[18] = 资源:载入('dhxui.wdf',"网易WDF动画",0x00000075),--存款ui
		--[19] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000151),
		[20]= 按钮(自适应.创建(13,4,34,18,1,3),0,0,3,true,true,"当铺")
	}
	self.资源组[4]:置偏移(3,-3)
	self.资源组[5]:置偏移(3,-3)
	self.资源组[6]:置偏移(-4,-1)
	self.资源组[7]:置偏移(-4,-1)
	self.资源组[8]:置偏移(3,-3)
	self.资源组[9]:置偏移(3,-3)
	self.资源组[10]:置偏移(-4,-1)
    self.资源组[20]:置偏移(-4,-1)





	self.物品 = {}
	local 格子 = require("script/display/item_slot")
	local 底图 = tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000150)
	---local 底图 = self.资源组[19]
	 self.人物装备 = {}
	 for i=1,12 do
	 	self.人物装备[i] = 格子(0,0,i,"道具行囊_人物装备",底图)
	 end


	for n=1,120 do -- 创建十八页
		self.物品[n] = 格子(0,0,n,"战斗道具_物品")
	end
	self.开始 = 1
	self.状态=1
	--self.结束 = 24
	self.窗口时间 = 0

end

function 场景类_战斗道具栏:打开(人物)
	if self.可视 then
		self.可视 = false
		self.开始 = 1
		self.状态=1
		战斗类.战斗指令.道具开关=false
	else
	for n=1,120 do
		self.物品[n]:置物品(tp.道具列表[n])
		if tp.道具列表[n]~=nil then
			if self:取可用道具(tp.道具列表[n].名称,nil,tp.道具列表[n].总类,tp.道具列表[n].分类)==0 then
				self.物品[n]:置灰色()
			end
		end
	end
 	for i=1,12 do
 	   self.人物装备[i]:置物品(nil)
	   self.人物装备[i]:置物品(tp.队伍[1].装备[i])
	end
	local k = 引擎.取大话战斗模型(tp.队伍[1].模型,tp.队伍[1].武器数据.类型,tp.队伍[1].武器数据.光效)
	self.资源组[2] = tp.资源:载入(k[8],"网易WDF动画",k[5])
	self.可视 = true
	战斗类.战斗指令.道具开关=true
	tp.运行时间 = tp.运行时间 + 1
  	self.窗口时间 = tp.运行时间
	end
end

function 场景类_战斗道具栏:更新(dt,x,y)

 self.鼠标=self:检查点(x,y)
end
function 场景类_战斗道具栏:取可用道具(名称,物品,总类,分类)
 	-- local 加血道具={"金创药","小还丹","千年保心丹","金香玉","五龙丹","翡翠豆腐","佛跳墙","蛇蝎美人","风水混元丹","定神香","十香返生丸","佛光舍利子","九转回魂丹","珍露酒","虎骨酒","女儿红","蛇胆酒","醉生梦死","梅花酒","百味酒","天不老","紫石英","血色茶花","熊胆","鹿茸","六道轮回","凤凰尾","硫磺草","龙之心屑","火凤之睛","四叶花","天青地白","七叶莲","丁香水","月星子","仙狐涎","地狱灵芝","麝香","血珊瑚","餐风饮露","白露为霜","天龙水","孔雀红","紫丹罗","佛手","旋复花","龙须草","百色花","香叶","白玉骨头","鬼切草","灵脂","曼陀罗花"}
 	-- for n=1,#加血道具 do
  --    	if 加血道具[n]==名称 then return 5 end
 	-- end
 	-- if 名称=="乾坤袋" then
  --    	return 4
 	-- end
 	if 总类~=nil and 总类==1 and 分类==4  then
 		return 44
 	elseif 名称=="竹扫帚" and 战斗类.战斗类型==100036 then
 		return 4
  	elseif 名称=="惊天雷" and 战斗类.战斗类型==100034  then
 		return 4
 	elseif 名称=="隐身药"   then
 		return 4
 	elseif 名称=="火眼金睛"   then
 		return 4
 	end
  -- 	if 名称=="清心咒" or 名称=="乾坤玄火塔" or 名称=="混元伞"  or 名称=="五彩娃娃" or 名称=="苍白纸人" or 名称=="干将莫邪"  then
  --     	return 5
  --  	elseif 名称=="惊魂铃" or 名称=="发瘟匣" or 名称=="断线木偶"  or 名称=="摄魂" or 名称=="无魂傀儡" or 名称=="无尘扇"  then
  --     	return 4
  -- 	end
  	return 0
end
function 场景类_战斗道具栏:显示(dt,x,y)
	if not self.可视 then
		return false
	end
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[3]:更新1(x,y)
	self.资源组[4]:更新1(x,y)
	self.资源组[5]:更新1(x,y)
	self.资源组[6]:更新1(x,y)
	self.资源组[7]:更新1(x,y)
	self.资源组[8]:更新1(x,y)
	self.资源组[9]:更新1(x,y)
	self.资源组[10]:更新1(x,y)
	--self.资源组[19]:更新(dt)
	self.资源组[20]:更新1(x,y)
	local 关闭x, 关闭y = 战斗界面布局.取道具栏控件坐标("关闭按钮")
	local 整理x, 整理y = 战斗界面布局.取道具栏控件坐标("整理按钮")
	local 星录x, 星录y = 战斗界面布局.取道具栏控件坐标("星录按钮")
	local 解锁x, 解锁y = 战斗界面布局.取道具栏控件坐标("解锁按钮")
	local 存款x, 存款y = 战斗界面布局.取道具栏控件坐标("存款按钮")
	local 清包x, 清包y = 战斗界面布局.取道具栏控件坐标("清包按钮")
	local 当铺x, 当铺y = 战斗界面布局.取道具栏控件坐标("当铺按钮")
	local 摆摊x, 摆摊y = 战斗界面布局.取道具栏控件坐标("摆摊按钮")
	local 换装x, 换装y = 战斗界面布局.取道具栏控件坐标("换装按钮")
	local 金钱x, 金钱y = 战斗界面布局.取道具栏控件坐标("金钱显示")
	local 师贡x, 师贡y = 战斗界面布局.取道具栏控件坐标("师贡显示")
	local 人物模型x, 人物模型y = 战斗界面布局.取道具栏控件坐标("人物模型")
	self.资源组[3]:显示(self.x + 关闭x,self.y + 关闭y)
	self.资源组[4]:显示(self.x + 整理x,self.y + 整理y,nil,3)--整理
	self.资源组[5]:显示(self.x + 星录x,self.y + 星录y,nil,3)--星录
	self.资源组[6]:显示(self.x + 解锁x,self.y + 解锁y,nil,8)--解锁
	self.资源组[7]:显示(self.x + 存款x,self.y + 存款y,nil,4)--存款
	self.资源组[8]:显示(self.x + 摆摊x,self.y + 摆摊y,nil,3)--摆摊
	self.资源组[9]:显示(self.x + 换装x,self.y + 换装y,nil,3)--切换装备
	self.资源组[10]:显示(self.x + 清包x,self.y + 清包y,nil,4)--清包
	self.资源组[20]:显示(self.x + 当铺x,self.y + 当铺y,nil,4)--当铺
	银两显示(zts,tp.金钱,self.x + 金钱x,self.y + 金钱y)
	zts:置颜色(白色)
	if tp.师贡==nil then--待删除
	tp.师贡=0
	end
	zts:显示(self.x + 师贡x,self.y + 师贡y,tp.师贡)
	if self.资源组[2]~=nil then
	self.资源组[2]:更新(dt)
	self.资源组[2]:显示(self.x + 人物模型x,self.y + 人物模型y)
	end
	if tp.队伍[1].转生==0 then
	local 任务x, 任务y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "任务")
	local 包裹1x, 包裹1y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹1")
	self.资源组[11]:更新1(x,y,self.状态 ~=6)
	self.资源组[11]:显示(self.x + 任务x,self.y + 任务y,nil,nil,nil,self.状态 ==6,2)
	self.资源组[12]:更新1(x,y,self.状态 ~=1)
	self.资源组[12]:显示(self.x + 包裹1x,self.y + 包裹1y,nil,nil,nil,self.状态 ==1,2)
	elseif tp.队伍[1].转生==1 then
	local 任务x, 任务y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "任务")
	local 包裹1x, 包裹1y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹1")
	local 包裹2x, 包裹2y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹2")
	self.资源组[11]:更新1(x,y,self.状态 ~=6)
	self.资源组[11]:显示(self.x + 任务x,self.y + 任务y,nil,nil,nil,self.状态 ==6,2)
	self.资源组[12]:更新1(x,y,self.状态 ~=1)
	self.资源组[12]:显示(self.x + 包裹1x,self.y + 包裹1y,nil,nil,nil,self.状态 ==1,2)
	self.资源组[13]:更新1(x,y,self.状态 ~=2)
	self.资源组[13]:显示(self.x + 包裹2x,self.y + 包裹2y,nil,nil,nil,self.状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
	local 任务x, 任务y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "任务")
	local 包裹1x, 包裹1y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹1")
	local 包裹2x, 包裹2y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹2")
	local 包裹3x, 包裹3y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹3")
	self.资源组[11]:更新1(x,y,self.状态 ~=6)
	self.资源组[11]:显示(self.x + 任务x,self.y + 任务y,nil,nil,nil,self.状态 ==6,2)
	self.资源组[12]:更新1(x,y,self.状态 ~=1)
	self.资源组[12]:显示(self.x + 包裹1x,self.y + 包裹1y,nil,nil,nil,self.状态 ==1,2)
	self.资源组[13]:更新1(x,y,self.状态 ~=2)
	self.资源组[13]:显示(self.x + 包裹2x,self.y + 包裹2y,nil,nil,nil,self.状态 ==2,2)
	self.资源组[14]:更新1(x,y,self.状态 ~=3)
	self.资源组[14]:显示(self.x + 包裹3x,self.y + 包裹3y,nil,nil,nil,self.状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
	local 任务x, 任务y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "任务")
	local 包裹1x, 包裹1y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹1")
	local 包裹2x, 包裹2y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹2")
	local 包裹3x, 包裹3y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹3")
	local 包裹4x, 包裹4y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹4")
	local 包裹5x, 包裹5y = 战斗界面布局.取道具栏分页坐标(tp.队伍[1].转生, "包裹5")
	self.资源组[11]:更新1(x,y,self.状态 ~=6)
	self.资源组[11]:显示(self.x + 任务x,self.y + 任务y,nil,nil,nil,self.状态 ==6,2)
	self.资源组[12]:更新1(x,y,self.状态 ~=1)
	self.资源组[12]:显示(self.x + 包裹1x,self.y + 包裹1y,nil,nil,nil,self.状态 ==1,2)
	self.资源组[13]:更新1(x,y,self.状态 ~=2)
	self.资源组[13]:显示(self.x + 包裹2x,self.y + 包裹2y,nil,nil,nil,self.状态 ==2,2)
	self.资源组[14]:更新1(x,y,self.状态 ~=3)
	self.资源组[14]:显示(self.x + 包裹3x,self.y + 包裹3y,nil,nil,nil,self.状态 ==3,2)
	self.资源组[15]:更新1(x,y,self.状态 ~=4)
	self.资源组[15]:显示(self.x + 包裹4x,self.y + 包裹4y,nil,nil,nil,self.状态 ==4,2)
	self.资源组[16]:更新1(x,y,self.状态 ~=5)
	self.资源组[16]:显示(self.x + 包裹5x,self.y + 包裹5y,nil,nil,nil,self.状态 ==5,2)
	end

		for i=1,12 do
				self.人物装备[i]:置坐标(self.x+self.装备坐标.x[i],self.y+self.装备坐标.y[i],nil,nil,4,-1)
				self.人物装备[i]:显示(dt,x,y,self.鼠标,nil,1,-3,nil,1)

			if self.人物装备[i].物品 ~= nil and self.人物装备[i].焦点 then
				tp.提示:道具行囊(x,y,self.人物装备[i].物品)
			end
			if self.人物装备[i].焦点 then
				self.焦点 = true
			end
		end

	local o = self.开始 - 1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51.5 - 33 + self.x+37,h * 51.5 + 231.5 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标,nil,nil,nil,1,1)
			if self.物品[o].焦点  then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
					if 引擎.鼠标弹起(左键) and self:取可用道具(self.物品[o].物品.名称,nil,self.物品[o].物品.总类,self.物品[o].物品.分类)~=0 and self.鼠标 then
     				战斗类.战斗指令:设置道具参数(o,self:取可用道具(self.物品[o].物品.名称,nil,self.物品[o].物品.总类,self.物品[o].物品.分类))
     				self:打开()
     				return
					end
				end
				self.焦点 = true
			end
	 	end
	end
	if self.鼠标 then
		if self.资源组[3]:事件判断()  then
		    self:打开()
		    return
		elseif self.资源组[12]:事件判断() then
			self.状态=1
			self.开始=1
		elseif self.资源组[13]:事件判断() then
			self.状态=2
			self.开始=25
		elseif self.资源组[14]:事件判断() then
			self.状态=3
			self.开始=49
		elseif self.资源组[15]:事件判断() then
			self.状态=4
			self.开始=73
		elseif self.资源组[16]:事件判断() then
            self.状态=5
			self.开始=97
		end
	end
	if tp.按钮焦点 then
		self.焦点 = true
	end
	if 引擎.鼠标弹起(1)  and not tp.禁止关闭 and self.鼠标 then
		self:打开()
	end
end

function 场景类_战斗道具栏:检查点(x,y)
	if self.可视 and self.资源组[1]:是否选中(x,y)  then
		return true
	end
	return false
end

function 场景类_战斗道具栏:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not 引擎.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		tp.场景.战斗.移动窗口 = true
	end
	if self.可视 and self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 场景类_战斗道具栏:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_战斗道具栏