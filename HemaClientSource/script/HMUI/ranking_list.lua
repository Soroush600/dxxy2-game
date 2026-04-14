-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 排行榜 = class()
local insert = table.insert
local tp
local bw = require("gge_bounding_box")(0,0,160,19)
local bw2 = require("gge_bounding_box")(0,0,10,19)
local box = 引擎.画矩形
local zt,zts
function 排行榜:初始化(根)
	self.ID = 63
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "排行榜"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.分类={"练功狂人榜","超级富豪榜","宝象降魔榜","宝宝评价榜","兵器排行榜","召唤兽总榜","水陆战绩榜","种族比武榜","坐骑排行榜","法宝品质榜","孩子评价榜"}
	self.状态=1
	self.页数=1
	self.开始=1
	self.我的排名=0
	self.显示数据={}
	tp = 根
	zt=tp.字体表.普通字体
	zts = tp.文字类.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf", 18,false,false,true)
end

function 排行榜:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		self.开始=1
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --self.状态=1
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end
function 排行榜:刷新显示数据(数据)
	self.显示数据={}
	self.显示数据=数据
	self.我的排名=0
	for i=1,#self.显示数据 do
		if self.显示数据[i].id+0==tp.队伍[1].数字id+0 then
		   self.我的排名=i
		   break
		end
	end
end
function 排行榜:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000166),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[4]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻



	}
	for k=2,4 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 排行榜:切换状态(状态)
	self.开始=1
	self.状态=状态
	发送数据(134,{分类=self.状态,页数=self.页数})
end
function 排行榜:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)

	self.资源组[2]:显示(self.x+591,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+574,self.y+109)
	self.资源组[4]:显示(self.x+574,self.y+391)
	zts:置颜色(0xFFBBA54B)
	for i=1,4 do
		if self.状态==i then
		box(self.x+25,self.y+45+i*20-20,self.x+25+160,self.y+45+i*20,0xFF6b797b)
		end
		bw:置坐标(self.x+25,self.y+45+i*20-20)
		if bw:检查点(x,y) then
			box(self.x+25,self.y+45+i*20-20,self.x+25+160,self.y+45+i*20,0xFF498e81)
			if 引擎.鼠标弹起(左键) then
				self:切换状态(i)

			end
		end
		zts:显示(self.x+55,self.y+45+i*20-20,self.分类[i])
	end

	local o=(self.开始-1)*15
	if self.状态==1 or self.状态==2 or self.状态==3 then
		for i=1,15 do
			o=o+1
			if self.显示数据[o]~=nil then
				if o<=3 then
				    zt:置颜色(黄色)
				end
				if self.显示数据[o].等级~=nil then
					zt:显示(self.x+245,self.y+110+i*20-20,o)
					zt:显示(self.x+285,self.y+110+i*20-20,self.显示数据[o].名称)
					if self.显示数据[o].飞升~=nil then
					zt:显示(self.x+405,self.y+110+i*20-20,"飞升"..self.显示数据[o].等级)
					else
					zt:显示(self.x+405,self.y+110+i*20-20,self.显示数据[o].转生.."转"..self.显示数据[o].等级)
					end
					if self.状态==3 and self.显示数据[o].次数~=nil then

					   zt:显示(self.x+491,self.y+110+i*20-20,self.显示数据[o].次数.."次")
					end
				end
				zt:置颜色(白色)
			end
		end
	elseif self.状态==4 then
		for i=1,15 do
			o=o+1
			if self.显示数据[o]~=nil then
				if o<=3 then
				    zt:置颜色(黄色)
				end
				if self.显示数据[o].评价~=nil then
					zt:显示(self.x+245,self.y+110+i*20-20,o)
					zt:显示(self.x+285,self.y+110+i*20-20,self.显示数据[o].主人)
					zt:显示(self.x+405,self.y+110+i*20-20,self.显示数据[o].名称)
					zt:显示(self.x+491,self.y+110+i*20-20,self.显示数据[o].评价)
				end
				zt:置颜色(白色)
			end
		end
	end





	zts:置颜色(0xFFBBA54B)
	if self.状态==1 then
	    zts:显示(self.x+233,self.y+90,"名次")
	    zts:显示(self.x+305,self.y+90,"昵称")
	    zts:显示(self.x+410,self.y+90,"等级")
		zt:置颜色(黄色)
		zt:显示(self.x+228,self.y+50,"你的等级:")
		zt:置颜色(白色)
		if tp.队伍[1].飞升==nil then
			zt:显示(self.x+295,self.y+50,tp.队伍[1].转生.."转"..tp.队伍[1].等级)
		else
			zt:显示(self.x+295,self.y+50,"飞升"..tp.队伍[1].等级)
		end
		zt:置颜色(黄色)
		zt:显示(self.x+228,self.y+70,"你目前的排行:")
		zt:置颜色(白色)
		if self.我的排名==0 then
			zt:显示(self.x+325,self.y+70,"暂时未能上榜，请继续加油")
		else
			zt:显示(self.x+325,self.y+70,self.我的排名)
		end
	elseif self.状态==2 then
	    zts:显示(self.x+233,self.y+90,"名次")
	    zts:显示(self.x+305,self.y+90,"昵称")
	    zts:显示(self.x+410,self.y+90,"等级")
		zt:置颜色(黄色)
		zt:显示(self.x+228,self.y+50,"你的银两:")
		zt:置颜色(白色)
		zt:显示(self.x+295,self.y+50,tp.金钱)
		zt:置颜色(黄色)
		zt:显示(self.x+228,self.y+70,"你目前的排行:")
		zt:置颜色(白色)
		if self.我的排名==0 then
			zt:显示(self.x+325,self.y+70,"暂时未能上榜，请继续加油")
		else
			zt:显示(self.x+325,self.y+70,self.我的排名)
		end
	elseif self.状态==3 then
	    zts:显示(self.x+233,self.y+90,"名次")
	    zts:显示(self.x+305,self.y+90,"昵称")
	    zts:显示(self.x+410,self.y+90,"等级")
	    zts:显示(self.x+490,self.y+90,"次数")
		zt:置颜色(黄色)
		zt:显示(self.x+228,self.y+50,"你的等级:")
		zt:置颜色(白色)
		if tp.队伍[1].飞升==nil then
			zt:显示(self.x+295,self.y+50,tp.队伍[1].转生.."转"..tp.队伍[1].等级)
		else
			zt:显示(self.x+295,self.y+50,"飞升"..tp.队伍[1].等级)
		end
		zt:置颜色(黄色)
		zt:显示(self.x+228,self.y+70,"你目前的排行:")
		zt:置颜色(白色)
		if self.我的排名==0 then
			zt:显示(self.x+325,self.y+70,"暂时未能上榜，请继续加油")
		else
			zt:显示(self.x+325,self.y+70,self.我的排名)
		end
	elseif self.状态==4 then
	    zts:显示(self.x+233,self.y+90,"名次")
	    zts:显示(self.x+305,self.y+90,"主人")
	    zts:显示(self.x+410,self.y+90,"名称")
	    zts:显示(self.x+490,self.y+90,"评价")
		-- zt:置颜色(黄色)
		-- zt:显示(self.x+228,self.y+50,"你的评价:")
		-- zt:置颜色(白色)
		-- zt:显示(self.x+295,self.y+50,"飞升"..tp.队伍[1].等级)

		zt:置颜色(黄色)
		zt:显示(self.x+228,self.y+70,"你目前的排行:")
		zt:置颜色(白色)
		if self.我的排名==0 then
			zt:显示(self.x+325,self.y+70,"暂时未能上榜，请继续加油")
		else
			zt:显示(self.x+325,self.y+70,self.我的排名)
		end










	end
	zts:置颜色(白色)

	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[3]:事件判断() then
		if self.开始>1 then
		   self.开始=self.开始-1
		end
	elseif self.资源组[4]:事件判断() then
		if self.开始<7 then
		   self.开始=self.开始+1
		end
	end




	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 排行榜:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 排行榜:初始移动(x,y)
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

function 排行榜:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 排行榜
