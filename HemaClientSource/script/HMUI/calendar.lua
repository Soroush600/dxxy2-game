-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2024-03-25 15:55:06
local 日历 = class()
local insert = table.insert
local tp
local zt,zt1,zts
local floor = math.floor
local min = math.min
function 日历:初始化(根)
	self.ID = 68
	self.x = 72
	self.y = 78
	self.xx = 0
	self.yy = 0
	self.注释 = "日历"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	self.名称文本 = 根._丰富文本(160,240)
	self.状态文本 = 根._丰富文本(160,240)
	self.积分文本 = 根._丰富文本(160,240)
	self.操作文本 = 根._丰富文本(160,240)
	self.坐标组={168,240,312,390,466,541}
	self.宝盒=0
	self.已经领取={[1]=false,[2]=false,[3]=false,[4]=false,[5]=false,[6]=false}
	self.状态="活动日历"
	zt=tp.字体表.普通字体16
	zt1=tp.字体表.普通字体14号
	zts=tp.字体表.普通字体
end
function 日历:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入("image/000/图片1.png","图片"),--资源:载入('dhdh.wdf',"网易WDF动画",0x00000288),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('mj.wdf',"网易WDF动画",0x00000180),0,0,1,true,true),--关闭
	[4] = 按钮(资源:载入('mj.wdf',"网易WDF动画",0x00000180),0,0,1,true,true),--关闭
	[5] = 按钮(资源:载入('mj.wdf',"网易WDF动画",0x00000180),0,0,1,true,true),--关闭
	[6] = 按钮(资源:载入('mj.wdf',"网易WDF动画",0x00000180),0,0,1,true,true),--关闭
	[7] = 按钮(资源:载入('mj.wdf',"网易WDF动画",0x00000180),0,0,1,true,true),--关闭
	[8] = 按钮(资源:载入('mj.wdf',"网易WDF动画",0x00000180),0,0,1,true,true),--关闭
	[9] = 按钮(资源:载入('mj.wdf',"网易WDF动画",0x00000181),0,0,1,true,true),--关闭
    [10] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000177),--经验条
    [11] = 资源:载入("image/000/24.png","图片"),
    [12] = 资源:载入("image/000/25.png","图片"),
    [13] = 按钮(资源:载入('xdt.wdf',"网易WDF动画",0x00000250),0,0,3,true,true,"活动日历"),--
    [14] = 按钮(资源:载入('xdt.wdf',"网易WDF动画",0x00000250),0,0,3,true,true,"天道酬勤"),--
    [15] = 图像类("image/007/5.png"),--五环
    [16] = 图像类("image/007/12.png"),--灵猴
    [17] = 图像类("image/007/11.png"),--帮派
    [18] = 图像类("image/007/10.png"),--前殿
    [19] = 图像类("image/007/10.png"),--移山
    [20] = 图像类("image/007/5.png"),--客栈
    [21] = 图像类("image/007/1.png"),--大雁塔
    [22] = 图像类("image/007/3.png"),--地宫
    [23] = 图像类("image/007/7.png"),--寻芳
    [24] = 图像类("image/007/2.png"),--孤竹
    [25] = 图像类("image/007/9.png"),--明堂
    [26] = 图像类("image/007/8.png"),--秦陵
    [27] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--五环
	[28] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--灵猴
	[29] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--帮派
	[30] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--前殿
	[31] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--移山
	[32] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--客栈
	[33] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--大雁塔
	[34] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--地宫
	[35] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--寻芳
	[36] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--孤竹
	[37] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--明堂
	[38] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"前往"),--秦陵
	}
	for k=2,8 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	for q=27,38 do
	self.资源组[q]:置偏移(3,-5)
	end
	self.资源组[13]:绑定窗口_(self.ID)
	self.资源组[14]:绑定窗口_(self.ID)
end
function 日历:打开(内容)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		self.名称文本:清空()
		self.积分文本:清空()
		窗口音效(self.可视)
		self.宝盒=0
		self.资源组 = nil
		return
	else
		self.x = 全局游戏宽度/2-350
		self.y = 全局游戏高度/2-250
		self.数据=内容
		self.活跃度=内容.活跃度
		-- table.print(内容)
		if self.活跃度<=19 then
		    self.宝盒=0
		elseif self.活跃度<=39 then
		    self.宝盒=1
		elseif self.活跃度<=59 then
		    self.宝盒=2
		elseif self.活跃度<=89 then
		    self.宝盒=3
		elseif self.活跃度<=119 then
		    self.宝盒=4
		elseif self.活跃度<=179 then
		    self.宝盒=5
		else
		    self.宝盒=6
		end
		insert(tp.窗口_,self)
	for k,v in pairs{
		{name="每赞助200仙玉",积分=1},
		{name="每日小鬼任务*30次",积分=3},
		{name="每日天庭任务*30次",积分=6},
		{name="每日鬼王任务*30次",积分=9},
		{name="每日修罗任务*30次",积分=60},
		{name="每日情花任务*30次",积分=12},
		{name="每日师门任务*30次",积分=6},
		{name="每日帮派任务*30次",积分=6},
		{name="每日宝象降魔*20次",积分=20},
		{name="每日地宫任务*4次",积分=24},
		{name="每日大雁塔1层*1次",积分=1},
		{name="每日大雁塔2层*1次",积分=2},
		{name="每日大雁塔3层*1次",积分=3},
		{name="每日大雁塔4层*1次",积分=4},
		{name="每日大雁塔5层*1次",积分=5},
		{name="每日大雁塔6层*1次",积分=6},
		{name="每日大雁塔7层*1次",积分=7},
		{name="每日魔王前殿*6次",积分=12},
		{name="每日移山大殿*6次",积分=24},
		{name="每日地煞11星*2次",积分=2},
		{name="每日地煞12星*2次",积分=4},
		{name="每日地煞13星*2次",积分=5},
		{name="每日地煞14星*2次",积分=6},
		{name="每日地煞15星*2次",积分=10},
		{name="每日天立星*1次",积分=10},
		{name="每日天罡星*1次",积分=20},
		{name="每日天机星*1次",积分=30},
		{name="每日穷奇*1次",积分=50},
		{name="每日孤竹*2次",积分=50},
		} do
	self.名称文本:添加文本(v.name)
	self.积分文本:添加文本(tostring(v.积分))
	end
	if self.名称文本.行数量>15 then
		--self.丰富文本.滚动值 =self.丰富文本.行数量-12
	   self.名称文本:滚动(self.名称文本.行数量-15)
	   self.积分文本:滚动(self.积分文本.行数量-15)

	end

		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)




	end
end

function 日历:刷新数据(活跃度,已领取)
	   self.活跃度=活跃度
		self.最大活跃=最大活跃
		if self.活跃度<=19 then
		    self.宝盒=0
		elseif self.活跃度<=39 then
		    self.宝盒=1
		elseif self.活跃度<=59 then
		    self.宝盒=2
		elseif self.活跃度<=89 then
		    self.宝盒=3
		elseif self.活跃度<=119 then
		    self.宝盒=4
		elseif self.活跃度<=179 then
		    self.宝盒=5
		else
		    self.宝盒=6
		end
		for k,v in pairs(已领取) do
			self.已经领取[k]=v
		end
end
function 日历:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[13]:更新(x,y,self.状态~="活动日历")
	self.资源组[14]:更新(x,y,self.状态~="天道酬勤")
	self.资源组[2]:显示(self.x+631,self.y-1)--x=地图宽度-25
    self.资源组[13]:显示(self.x+33,self.y+25,true,3,nil,self.状态 == "活动日历",2)
	self.资源组[14]:显示(self.x+130,self.y+25,true,3,nil,self.状态 == "天道酬勤",2)
	if self.资源组[13]:事件判断() then
	    self.状态="活动日历"
	elseif  self.资源组[14]:事件判断() then
	    self.状态="天道酬勤"
	end

	if self.状态=="活动日历" then
        self.资源组[12]:显示(self.x+55,self.y+80)
        self.资源组[13]:置偏移(2,6)
        self.资源组[14]:置偏移(2,10)
        self.资源组[27]:更新(x,y)
        self.资源组[28]:更新(x,y)
        self.资源组[29]:更新(x,y)
        self.资源组[30]:更新(x,y)
        self.资源组[31]:更新(x,y)
        self.资源组[32]:更新(x,y)
        self.资源组[33]:更新(x,y)
        self.资源组[34]:更新(x,y)
        self.资源组[35]:更新(x,y)
        self.资源组[36]:更新(x,y)
        self.资源组[37]:更新(x,y)
        self.资源组[38]:更新(x,y)
        self.资源组[27]:显示(self.x+230,self.y+115,nil,3)
        self.资源组[28]:显示(self.x+230,self.y+115+57,nil,3)
        self.资源组[29]:显示(self.x+230,self.y+115+57*2,nil,3)
        self.资源组[30]:显示(self.x+230,self.y+115+57*3,nil,3)
        self.资源组[31]:显示(self.x+230,self.y+115+57*4,nil,3)
        self.资源组[32]:显示(self.x+230,self.y+115+57*5,nil,3)

        self.资源组[33]:显示(self.x+500,self.y+115,nil,3)
        self.资源组[34]:显示(self.x+500,self.y+115+57,nil,3)
        self.资源组[35]:显示(self.x+500,self.y+115+57*2,nil,3)
        self.资源组[36]:显示(self.x+500,self.y+115+57*3,nil,3)
        self.资源组[37]:显示(self.x+500,self.y+115+57*4,nil,3)
        self.资源组[38]:显示(self.x+500,self.y+115+57*5,nil,3)

        self.资源组[15]:显示(self.x+71,self.y+110)
        self.资源组[16]:显示(self.x+71,self.y+110+57)
        self.资源组[17]:显示(self.x+71,self.y+110+57*2)
        self.资源组[18]:显示(self.x+71,self.y+110+57*3)
        self.资源组[19]:显示(self.x+71,self.y+110+57*4)
        self.资源组[20]:显示(self.x+71,self.y+110+57*5)
        zt:置颜色(白色):显示(self.x+120,self.y+110,"五环任务")
        zt:置颜色(白色):显示(self.x+120,self.y+110+57,"天降灵猴")
        zt:置颜色(白色):显示(self.x+120,self.y+110+57*2,"帮派任务")
        zt:置颜色(白色):显示(self.x+120,self.y+110+57*3,"魔王前殿")
        zt:置颜色(白色):显示(self.x+120,self.y+110+57*4,"移山大殿")
        zt:置颜色(白色):显示(self.x+120,self.y+110+57*5,"客栈任务")
        zt1:置颜色(白色):显示(self.x+120,self.y+137,self.数据.五环.."/".."2")
        zt1:置颜色(白色):显示(self.x+120,self.y+137+57,self.数据.灵猴.."/".."无限制")
        zt1:置颜色(白色):显示(self.x+120,self.y+137+57*2,self.数据.帮派.."/".."60")
        zt1:置颜色(白色):显示(self.x+120,self.y+137+57*3,self.数据.前殿.."/".."20")
        zt1:置颜色(白色):显示(self.x+120,self.y+137+57*4,self.数据.移山.."/".."20")
        zt1:置颜色(白色):显示(self.x+120,self.y+137+57*5,self.数据.客栈.."/".."20")
        self.资源组[21]:显示(self.x+346,self.y+110)
        self.资源组[22]:显示(self.x+346,self.y+110+57)
        self.资源组[23]:显示(self.x+346,self.y+110+57*2)
        self.资源组[24]:显示(self.x+346,self.y+110+57*3)
        self.资源组[25]:显示(self.x+346,self.y+110+57*4)
        self.资源组[26]:显示(self.x+346,self.y+110+57*5)
        zt:置颜色(白色):显示(self.x+397,self.y+110,"雁塔除妖")
        zt:置颜色(白色):显示(self.x+397,self.y+110+57,"地宫挑战")
        zt:置颜色(白色):显示(self.x+397,self.y+110+57*2,"东君寻芳")
        zt:置颜色(白色):显示(self.x+397,self.y+110+57*3,"孤竹城")
        zt:置颜色(白色):显示(self.x+397,self.y+110+57*4,"神都疑云")
        zt:置颜色(白色):显示(self.x+397,self.y+110+57*5,"秦陵幽宫")
        zt1:置颜色(白色):显示(self.x+397,self.y+137,self.数据.大雁塔.."/".."1")
        zt1:置颜色(白色):显示(self.x+397,self.y+137+57,self.数据.地宫.."/".."1")
        zt1:置颜色(白色):显示(self.x+397,self.y+137+57*2,self.数据.寻芳.."/".."1")
        zt1:置颜色(白色):显示(self.x+397,self.y+137+57*3,self.数据.孤竹.."/".."2")
        zt1:置颜色(白色):显示(self.x+397,self.y+137+57*4,self.数据.明堂.."/".."1")
        zt1:置颜色(白色):显示(self.x+397,self.y+137+57*5,self.数据.秦陵.."/".."1")
        if self.资源组[27]:事件判断(x,y) then
        	if self.数据.五环>=2 then
        	    tp.提示:写入("#Y/你今天的五环任务已完成。#32")
        	else
			发送数据(3813)
		    end
		elseif self.资源组[28]:事件判断(x,y) then
			if self.数据.灵猴>=30 then
        	    tp.提示:写入("#Y/灵猴快捷前往最多只能使用30次。#32")
        	else
			发送数据(3813.1)
		    end
		elseif self.资源组[29]:事件判断(x,y) then
			if self.数据.帮派>=60 then
        	    tp.提示:写入("#Y/你今天的帮派任务已完成。#32")
        	else
			发送数据(3813.2)
			end
		elseif self.资源组[30]:事件判断(x,y) then
			if self.数据.前殿>=20 then
        	    tp.提示:写入("#Y/你今天的魔王窟前殿任务已完成。#32")
        	else
			发送数据(3813.3)
			end
		elseif self.资源组[31]:事件判断(x,y) then
			if self.数据.移山>=20 then
        	    tp.提示:写入("#Y/你今天的移山大殿任务已完成。#32")
        	else
			发送数据(3813.4)
			end
		elseif self.资源组[32]:事件判断(x,y) then
			if self.数据.客栈>=20 then
        	    tp.提示:写入("#Y/你今天的客栈任务已完成。#32")
        	else
			发送数据(3813.5)
			end
		elseif self.资源组[33]:事件判断(x,y) then
			if self.数据.大雁塔>=1 then
        	    tp.提示:写入("#Y/你今天的雁塔除妖副本已完成。#32")
        	else
			发送数据(3813.6)
			end
		elseif self.资源组[34]:事件判断(x,y) then
			if self.数据.地宫>=2 then
        	    tp.提示:写入("#Y/你今天的地宫挑战副本已完成。#32")
        	else
			发送数据(3813.7)
			end
		elseif self.资源组[35]:事件判断(x,y) then
			if self.数据.寻芳>=1 then
        	    tp.提示:写入("#Y/你今天的芳副本已完成。#32")
        	else
			发送数据(3813.8)
			end
		elseif self.资源组[36]:事件判断(x,y) then
			if self.数据.孤竹>=2 then
        	    tp.提示:写入("#Y/你今天的孤竹城副本已完成。#32")
        	else
			发送数据(3814)
			end
		elseif self.资源组[37]:事件判断(x,y) then
			if self.数据.明堂>=1 then
        	    tp.提示:写入("#Y/你今天的神都疑云副本已完成。#32")
        	else
			发送数据(3813.9)
			end
        elseif self.资源组[38]:事件判断(x,y) then
        	if self.数据.秦陵>=1 then
        	    tp.提示:写入("#Y/你今天的秦陵幽宫副本已完成。#32")
        	else
			发送数据(3813.8)
			end
        end
	elseif self.状态=="天道酬勤" then
		self.资源组[13]:置偏移(2,10)
        self.资源组[14]:置偏移(2,6)
		self.资源组[11]:显示(self.x+20,self.y+80)
		self.名称文本:显示(self.x+80,self.y+187)
		self.状态文本:显示(self.x+268,self.y+187)
		self.积分文本:显示(self.x+418,self.y+187)
		self.资源组[10]:显示(self.x+172,self.y+143)
		self.资源组[10]:置区域(0,0,min(floor(self.活跃度 / 180 * 393),393),13)
		zts:显示(self.x+77,self.y+119,math.floor(self.活跃度))
		for i=1,self.宝盒 do
			self.资源组[i+2]:更新(x,y)
			if self.已经领取[i]==false then
				self.资源组[i+2]:显示(self.x+self.坐标组[i],self.y+77)
				if self.资源组[i+2]:事件判断(x,y) then
				   发送数据(138,{礼包=i})
				end
			else
				self.资源组[9]:显示(self.x+self.坐标组[i],self.y+77)
			end
		end
		if x-self.x>40 and x-self.x<589 and y-self.y>187 and y-self.y<425 then
			if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
				if self.名称文本.滚动值 < #self.名称文本.显示表 -15 then
					self.名称文本:滚动(1)
				end
				if self.积分文本.滚动值 < #self.积分文本.显示表 -15 then
					self.积分文本:滚动(1)
				end
			elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
				if self.名称文本.滚动值 > 0 then
					self.名称文本:滚动(-1)
				end
				if self.积分文本.滚动值 > 0 then
					self.积分文本:滚动(-1)
				end
			end
		end
	end
	if  self.资源组[2]:事件判断() then
	    self:打开()
	end
end
function 日历:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end
function 日历:初始移动(x,y)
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
function 日历:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 日历

