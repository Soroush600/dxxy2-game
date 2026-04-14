--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-04-05 22:46:19
--======================================================================--
local 场景类_任务追踪栏 = class()

local floor = math.floor
local format = string.format
local insert = table.insert
local remove = table.remove
local zt
local tp
local xxx = 0
local yyy = 0
local box = 引擎.画矩形
local min = math.min
local max = math.max
local ceil = math.ceil
local mousea = 引擎.鼠标按下
local mouseb = 引擎.鼠标弹起

function 场景类_任务追踪栏:初始化(根)
	self.x = 0
	self.y = 100
	self.xx = 0
	self.yy = 0
	self.焦点 = false
	self.移动窗口 = false
	self.可移动窗口 = false
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	local 自适应 = 根._dh自适应1
	tp = 根
	self.资源组 = {
		[1] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000139),--标题栏
		[2] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000145),--上
		[3] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000144),--下
		[4] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000143),--中
		[5] = 图像类("image/000/2.png"),
		[6] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000007),0,0,3),--缩进
		[7] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000006),0,0,3),--展开
		[8] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000171),0,0,3),--标题栏
		-- [8] = 按钮(资源:载入('wzife.wd4',"网易WDF动画",0x36DDB607),0,0,4),
		-- [9] = 根._自适应.创建(75,1,1,1,3,9),
		-- [10] = 资源:载入('common/item.wdf',"网易WDF动画",1928344100),
		-- [11] = 资源:载入('common/item.wdf',"网易WDF动画",0xCDDC07C1),
	}
	self.状态 = 2
	self.显示状态 = 2
	self.介绍加入 = 0
	self.窗口时间 = 0
	self.hhh=0
	self.罗羹效果 = false
	self.介绍文本 = require("script/system_class/rich_text")(175,170)
	self.介绍文本:置文字(tp.字体表.普通字体_)
	:添加元素("L",-16776961)
	zt=tp.字体表.普通字体
	self.task = 根.任务列表
	self.数据记录={}
	--self.显示状态=2
	--self.wz文字 = require("gge_text_class").创建(wdf配置.."/font/hyh1gjm.ttf",21,false,true,false)
end

function 场景类_任务追踪栏:加载(名称_,介绍_,描述_,取中间数据_)
	insert(self.task,{名称=名称_,介绍=介绍_,描述=描述_,取中间数据=取中间数据_})
	self.介绍文本:清空()
	for i=1,#self.task do
		if self.task[i].名称=="摄妖香" and self.task[i].取中间数据~=nil and self.task[i].取中间数据>0 then
		    引擎.场景.摄妖香剩余功效时辰=self.task[i].取中间数据
		else
			-- if self.task[i].名称=="罗羹效果" then
			--     self.罗羹效果=true
			-- end
			self.介绍文本:添加文本(format("#Y/·%s\n%s",self.task[i].名称,self.task[i].介绍))
		end
	    if i < #self.task then
		    self.介绍文本:添加文本("")
		end
	end
	if self.介绍文本.行数量>12 then
	    self.介绍文本:滚动(self.介绍文本.行数量-12)
	end
	-- for i=1,#self.介绍文本.显示表 - 10 do
	-- 	self.介绍文本:滚动(1)
	-- end
	-- if #self.介绍文本.显示表 > 10 and self.介绍加入 ~= 0 then
	-- 	--self.资源组[6]:置起始点(self.资源组[6]:取百分比转换(self.介绍加入+1,10,#self.介绍文本.显示表))
	-- 	--self.介绍加入 = --min(ceil((#self.介绍文本.显示表-10)*self.资源组[6]:取百分比()),#self.介绍文本.显示表-10)
	-- 	self.介绍文本.加入 = self.介绍加入
	-- end
end

function 场景类_任务追踪栏:修改内容(名称,内容,描述,取中间数据_)
	for i=1,#self.task do
		if self.task[i].名称 == 名称 then
		   	self.task[i].介绍 = 内容
		   	self.task[i].描述 = 描述
		   	if self.选中 ~= 0 and self.task[self.选中].名称 == 名称  then
		   		self.介绍文本:清空()
				if 描述 ~= nil then
					self.介绍文本:添加文本("")
					self.介绍文本:添加文本("")
					self.介绍文本:添加文本("#ms")
					self.介绍文本:添加文本("#W/"..描述)
				end
				for i=1,#self.介绍文本.显示表 - 13 do
					self.介绍文本:滚动(1)
				end
				self.介绍加入 = 0
		   	end
		   	break
		end
	end
end

function 场景类_任务追踪栏:删除(名称)
	for i=1,#self.task do
	    if self.task[i].名称 == 名称 then
			if self.task[i].名称=="摄妖香" then
			    引擎.场景.摄妖香剩余功效时辰=0
			end
			if self.task[i].名称=="六脉化神丸" then
				tp.红瓶子=0
				tp.蓝瓶子=0
				tp.窗口.人物框:删除小图标信息(4)
				tp.窗口.人物框:删除小图标信息(5)
			end
			if self.task[i].名称=="变身卡" then
				tp.变身卡剩余时间=0
			end
			if self.task[i].名称=="双倍时间" then
				tp.双倍剩余时间=0
			end
			if self.task[i].名称=="强法符文" then
				tp.强法符文时间=0
			end
			if self.task[i].名称=="抗性符文" then
				tp.抗性符文时间=0
			end
			if self.task[i].名称=="增益符文" then
				tp.增益符文时间=0
			end





	    	if #self.task > 12 then
		    	self.资源组[6]:置起始点(self.资源组[6]:取百分比转换(self.加入-1,11,#self.task))
		    	self.选中 = self.选中 - 1
		    else
		    	self.选中 = max(self.选中 - 1,0)
		    	self.加入 = 0
		    end
	    	if self.状态 == 1 and self.选中 ~= 0 and 名称 == self.task[self.选中].名称 then
	    		self.介绍文本:清空()
	    	end
		   	remove(self.task,i)
		   	break
		end
	end
end

function 场景类_任务追踪栏:刷新(名称,介绍,起始,结束,剩余提示)
	self.数据记录[#self.数据记录+1]={名称=名称,介绍=介绍,起始=起始,结束=结束,剩余提示=剩余提示}
	self.介绍文本:清空()
	local 聂妖香 = false
	local 强法 = false
	local 抗性 = false
	local 增益 = false
	local 六脉 = false
	local 双倍 = false
	local 变身 = false
	for i=1,#self.数据记录 do
		if self.数据记录[i].名称==nil then
		else
			if self.数据记录[i].名称=="摄妖香"  then
			    tp.摄妖香剩余功效时辰=math.floor((self.数据记录[i].结束-(os.time()-self.数据记录[i].起始))/60)
			    聂妖香 =true
			    tp.窗口.人物框:加入小图标信息(3,self.数据记录[i].介绍,tp.摄妖香剩余功效时辰)
			    tp.窗口.人物框:修改小图标信息(3,self.数据记录[i].介绍,tp.摄妖香剩余功效时辰)
			elseif self.数据记录[i].名称=="灵兽园" then
			elseif self.数据记录[i].名称=="强法符文" then
				tp.强法符文时间=math.floor((self.数据记录[i].结束-(os.time()-self.数据记录[i].起始))/60)
				强法=true
				tp.窗口.人物框:加入小图标信息(10,self.数据记录[i].介绍,tp.强法符文时间)
				tp.窗口.人物框:修改小图标信息(10,self.数据记录[i].介绍,tp.强法符文时间)
			elseif self.数据记录[i].名称=="抗性符文" then
				tp.抗性符文时间=math.floor((self.数据记录[i].结束-(os.time()-self.数据记录[i].起始))/60)
				抗性=true
				tp.窗口.人物框:加入小图标信息(9,self.数据记录[i].介绍,tp.抗性符文时间)
				tp.窗口.人物框:修改小图标信息(9,self.数据记录[i].介绍,tp.抗性符文时间)
			elseif self.数据记录[i].名称=="增益符文" then
				tp.增益符文时间=math.floor((self.数据记录[i].结束-(os.time()-self.数据记录[i].起始))/60)
				增益=true
				tp.窗口.人物框:加入小图标信息(8,self.数据记录[i].介绍,tp.增益符文时间)
				tp.窗口.人物框:修改小图标信息(8,self.数据记录[i].介绍,tp.增益符文时间)
			elseif self.数据记录[i].名称=="六脉化神丸" then
				tp.红瓶子=self.数据记录[i].起始
				tp.蓝瓶子=self.数据记录[i].结束
				if tp.红瓶子>0 then
					tp.窗口.人物框:加入小图标信息(4,"六脉化神丸剩余气血:",tp.红瓶子)
					tp.窗口.人物框:修改小图标信息(4,"六脉化神丸剩余气血:",tp.红瓶子)
				end
				if tp.蓝瓶子>0 then
					tp.窗口.人物框:加入小图标信息(5,"玉枢返虚丸剩余魔法:",tp.蓝瓶子)
					tp.窗口.人物框:修改小图标信息(5,"玉枢返虚丸剩余魔法:",tp.蓝瓶子)
				end
				六脉=true
			elseif self.数据记录[i].名称=="双倍时间" then
				tp.双倍剩余时间=math.floor((self.数据记录[i].结束-(os.time()-self.数据记录[i].起始))/60)
				双倍=true
				tp.窗口.人物框:加入小图标信息(6,"双倍剩余时间:",tp.双倍剩余时间)
				tp.窗口.人物框:修改小图标信息(6,"双倍剩余时间:",tp.双倍剩余时间)
			elseif self.数据记录[i].名称=="变身卡" then
				tp.变身卡剩余时间=math.floor((self.数据记录[i].结束-(os.time()-self.数据记录[i].起始))/60)
				变身=true
				tp.窗口.人物框:加入小图标信息(7,self.数据记录[i].介绍,tp.变身卡剩余时间)
				tp.窗口.人物框:修改小图标信息(7,self.数据记录[i].介绍,tp.变身卡剩余时间)
			else
				if  self.数据记录[i].剩余提示~=nil and self.数据记录[i].剩余提示==true then
					self.介绍文本:添加文本(format("#Y/·%s\n%s",self.数据记录[i].名称,self.数据记录[i].介绍.."#W/剩余#R/"..math.floor((self.数据记录[i].结束-(os.time()-self.数据记录[i].起始))/60).."#W/分钟"))
				else
				    self.介绍文本:添加文本(format("#Y/·%s\n%s",self.数据记录[i].名称,self.数据记录[i].介绍.."#W/"))
				end
				self.介绍文本:添加文本("")
			end
		end
	end
	if not 聂妖香 then
	    引擎.场景.摄妖香剩余功效时辰=0
	end
	if not 强法 then
	    tp.强法符文时间=0
	end
	if not 抗性 then
	    tp.抗性符文时间=0
	end
	if not 增益 then
	    tp.增益符文时间=0
	end
	if not 六脉 then
	    tp.红瓶子=0
	    tp.蓝瓶子=0
	end
	if not 双倍 then
	    tp.双倍剩余时间=0
	end
	if not 变身 then
	    tp.变身卡剩余时间=0
	end






	if self.介绍文本.行数量>12 then
	    self.介绍文本:滚动(self.介绍文本.行数量-12)
	end

	-- for i=1,#self.介绍文本.显示表 - 10 do
	-- 	self.介绍文本:滚动(1)
	-- end
	-- if #self.介绍文本.显示表 > 10 and self.介绍加入 ~= 0 then
	-- 	self.资源组[6]:置起始点(self.资源组[6]:取百分比转换(self.介绍加入+1,10,#self.介绍文本.显示表))
	-- 	self.介绍加入 = min(ceil((#self.介绍文本.显示表-10)*self.资源组[6]:取百分比()),#self.介绍文本.显示表-10)
	-- 	self.介绍文本.加入 = self.介绍加入
	-- end
end

function 场景类_任务追踪栏:显示(dt,x,y)
	if not tp.剧情开关.任务追踪 then
		return
	end
	self.x = 0
	self.焦点 = false
	if self.显示状态==1 then
		local yyy = 0--底部便宜y
		local yyyy = #self.介绍文本.显示表-2--循环次数
		if #self.介绍文本.显示表<3 then
		yyyy=0
		end
		if yyyy==7 then
		yyyy=8
		elseif yyyy>10 then
		yyyy=10
		end
		for i=1,yyyy do
		yyy=i*14
		self.资源组[4]:显示(0,197+i*14-14)
		end

		self.资源组[6]:更新(x,y)

		if not self.资源组[6]:是否选中(x,y) then
		   self.资源组[8]:更新(x,y)
		end
		self.资源组[1]:显示(0,152)
		self.资源组[2]:显示(0,152)
		self.资源组[8]:显示(0,152)
		self.资源组[6]:显示(170,155)
		self.资源组[3]:显示(0,197+yyy)
		if #self.介绍文本.显示表 == 0 then
		zt:置颜色(白色)
		zt:显示(30,192,"当前身上没有任务")
		end
		self.介绍文本:显示(10,180)
		if y>58 and y<355 and x>0 and x<185 then
			if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
				if self.介绍文本.滚动值 < #self.介绍文本.显示表 -12 then
					self.介绍文本:滚动(1)
				end
			elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
				if self.介绍文本.滚动值 > 0 then
					self.介绍文本:滚动(-1)
				end
			end
		end










		if self.资源组[6]:事件判断()  then
			self.显示状态=2
		elseif self.资源组[8]:事件判断()  then
		    self.显示状态=3
		end

		elseif self.显示状态==2  then
			self.资源组[7]:更新(x,y)
			self.资源组[7]:显示(0,155)
			if self.资源组[7]:事件判断()  then
			    self.显示状态=1
			end
		elseif self.显示状态==3  then
			self.资源组[8]:显示(0,152)
			self.资源组[6]:显示(170,155)
			self.资源组[6]:更新(x,y)
			if not self.资源组[6]:是否选中(x,y) then
			   self.资源组[8]:更新(x,y)
			end
			if self.资源组[8]:事件判断()  then
			    self.显示状态=1
			elseif self.资源组[6]:事件判断()  then
			    self.显示状态=4
			end
		elseif self.显示状态==4  then
			self.资源组[7]:更新(x,y)
			self.资源组[7]:显示(0,155)
			if self.资源组[7]:事件判断()  then
			    self.显示状态=3
			end



	end

end

function 场景类_任务追踪栏:检查点(x,y)
	if not tp.战斗中 and tp.剧情开关.任务追踪 and  (self.资源组[1]:是否选中(x,y) or self.资源组[6]:是否选中(x,y) ) then--or self.资源组[9]:是否选中(x,y)
		return true
	end
end

function 场景类_任务追踪栏:初始移动(x,y)
	if tp.消息栏焦点 then
  		return
 	end
	if not self.焦点 then
		self.移动窗口 = true
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 场景类_任务追踪栏:开始移动(x,y)
	self.x = x - self.xx
	self.y = y - self.yy
end

return 场景类_任务追踪栏
