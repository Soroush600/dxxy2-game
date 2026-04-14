--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-21 15:24:22
--======================================================================--
local 场景类_战斗道具栏 = class()
local require = require
local tp
local mousea = 引擎.鼠标弹起
local insert = table.insert
local qjq = 引擎.取金钱颜色
function 场景类_战斗道具栏:初始化(根)
	self.ID = 104
	self.x = 158
	self.y = 50
	self.xx = 0
	self.yy = 0
	self.注释 = "战斗"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.状态=1
	self.装备坐标 = {x={23,81,23,81,23,81,252,310,252,310,252,310},y={45,45,101,101,157,157,45,45,101,101,157,157},xx={10,63,115},yy={144,144,144}}

	tp = 根
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	--local n = 引擎.取大话模型(tp.队伍[1].模型,tp.队伍[1].武器数据.类型,tp.队伍[1].武器数据.光效)
	self.资源组 = {
		[1] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000121),
		--[2] = 资源:载入(n[5],"网易WDF动画",n[1]),
		[3] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[4]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"整理"),
		[5]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"换装"),
		[6]=  按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000096),0,0,3,true,true),--枷锁
		[7]=  按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000118),0,0,3,true,true),--解锁
		[8]=  按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000108),0,0,3,true,true),--时间锁
		[9] = 按钮(自适应.创建(13,4,17,16,1,3),0,0,3,true,true,"设"),
		[10] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"存款"),
		[11] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"摆摊"),
		[12] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"装扮"),
		[13] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"检查"),
		[14] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000148),0,0,3,true,true),--任务
		[15] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹
		[16] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹2
		[17] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹3
		[18] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹4
		[19] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),--包裹5
	}
	self.资源组[4]:置偏移(3,-3)
	self.资源组[5]:置偏移(3,-3)
	self.资源组[9]:置偏移(-6,-1)
	self.资源组[10]:置偏移(-4,-1)
	self.资源组[11]:置偏移(-4,-1)
	self.资源组[12]:置偏移(-4,-1)
	self.资源组[13]:置偏移(-4,-1)





	self.物品 = {}
	local 格子 = require("script/display/item_slot")
	local 底图 = tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000150)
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
	local k = 引擎.取大话模型(tp.队伍[1].模型,tp.队伍[1].武器数据.类型,tp.队伍[1].武器数据.光效)
	self.资源组[2] = tp.资源:载入(k[5],"网易WDF动画",k[1])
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
	if self.资源组[2]~=nil then
	self.资源组[2]:更新(dt)
	self.资源组[2]:显示(self.x+194,self.y+163)
	end

	self.资源组[3]:更新1(x,y)
	self.资源组[4]:更新1(x,y)
	self.资源组[5]:更新1(x,y)
	self.资源组[6]:更新1(x,y)
	self.资源组[7]:更新1(x,y)
	self.资源组[8]:更新1(x,y)
	self.资源组[9]:更新1(x,y)
	self.资源组[10]:更新1(x,y)
	self.资源组[11]:更新1(x,y)
	self.资源组[12]:更新1(x,y)
	self.资源组[13]:更新1(x,y)


	self.资源组[4]:显示(self.x+215,self.y+241,nil,3)
	self.资源组[5]:显示(self.x+290,self.y+241,nil,3)
	self.资源组[3]:显示(self.x+361,self.y-1)
	银两显示(zts,tp.金钱,self.x+57,self.y+222)
	zts:置颜色(白色)
	if tp.师贡==nil then--待删除
	tp.师贡=0
	end
	zts:显示(self.x+57,self.y+246,tp.师贡)

 --pt=true
	self.资源组[6]:显示(self.x+150,self.y+195)--169--192
	self.资源组[7]:显示(self.x+169,self.y+195)
	self.资源组[8]:显示(self.x+192,self.y+195)
	self.资源组[9]:显示(self.x+212,self.y+195,nil,4)--213-195--162-222--216-218--266-218-316-218
	self.资源组[10]:显示(self.x+162,self.y+222,nil,4)
	self.资源组[11]:显示(self.x+216,self.y+218,nil,4)
	self.资源组[12]:显示(self.x+266,self.y+218,nil,4)
	self.资源组[13]:显示(self.x+316,self.y+218,nil,4)
	if tp.队伍[1].转生==0 then
	self.资源组[14]:更新1(x,y)
	self.资源组[14]:显示(self.x+330,self.y+307)
	self.资源组[15]:更新1(x,y,self.状态 ~=1)
	self.资源组[15]:显示(self.x+330,self.y+272,nil,nil,nil,self.状态 ==1,2)
	elseif tp.队伍[1].转生==1 then
	self.资源组[14]:更新1(x,y)
	self.资源组[14]:显示(self.x+330,self.y+342)
	self.资源组[15]:更新1(x,y,self.状态 ~=1)
	self.资源组[15]:显示(self.x+330,self.y+272,nil,nil,nil,self.状态 ==1,2)
	self.资源组[16]:更新1(x,y,self.状态 ~=2)
	self.资源组[16]:显示(self.x+330,self.y+307,nil,nil,nil,self.状态 ==2,2)
	elseif tp.队伍[1].转生==2 then
	self.资源组[14]:更新1(x,y)
	self.资源组[14]:显示(self.x+330,self.y+377)
	self.资源组[15]:更新1(x,y,self.状态 ~=1)
	self.资源组[15]:显示(self.x+330,self.y+272,nil,nil,nil,self.状态 ==1,2)
	self.资源组[16]:更新1(x,y,self.状态 ~=2)
	self.资源组[16]:显示(self.x+330,self.y+307,nil,nil,nil,self.状态 ==2,2)
	self.资源组[17]:更新1(x,y,self.状态 ~=3)
	self.资源组[17]:显示(self.x+330,self.y+342,nil,nil,nil,self.状态 ==3,2)
	elseif tp.队伍[1].转生==3 then
	self.资源组[14]:更新1(x,y)
	self.资源组[14]:显示(self.x+330,self.y+447)
	self.资源组[15]:更新1(x,y,self.状态 ~=1)
	self.资源组[15]:显示(self.x+330,self.y+272,nil,nil,nil,self.状态 ==1,2)
	self.资源组[16]:更新1(x,y,self.状态 ~=2)
	self.资源组[16]:显示(self.x+330,self.y+307,nil,nil,nil,self.状态 ==2,2)
	self.资源组[17]:更新1(x,y,self.状态 ~=3)
	self.资源组[17]:显示(self.x+330,self.y+342,nil,nil,nil,self.状态 ==3,2)
	self.资源组[18]:更新1(x,y,self.状态 ~=4)
	self.资源组[18]:显示(self.x+330,self.y+377,nil,nil,nil,self.状态 ==4,2)
	self.资源组[19]:更新1(x,y,self.状态 ~=5)
	self.资源组[19]:显示(self.x+330,self.y+412,nil,nil,nil,self.状态 ==5,2)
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
			self.物品[o]:置坐标(l * 51 - 33 + self.x+4,h * 51 + 222 + self.y)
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
		elseif self.资源组[15]:事件判断() then
			self.状态=1
			self.开始=1
		elseif self.资源组[16]:事件判断() then
			self.状态=2
			self.开始=25
		elseif self.资源组[17]:事件判断() then
			self.状态=3
			self.开始=49
		elseif self.资源组[18]:事件判断() then
			self.状态=4
			self.开始=73
		elseif self.资源组[19]:事件判断() then
            self.状态=5
			self.开始=97
		elseif self.资源组[14]:事件判断() then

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