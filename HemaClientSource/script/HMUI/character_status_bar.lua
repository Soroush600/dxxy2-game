--======================================================================--
local 场景类_人物状态栏 = class()
local min = math.min
local tp,zts,zts1,zts2
local floor = math.floor
local insert = table.insert
local keyaz = 引擎.按键按住
local mousea = 引擎.鼠标弹起
local mouseb = 引擎.鼠标按住
local jsq = 0

local function 写入人物状态探针(文本)
	local 文件 = io.open("./person_status_probe.txt", "a")
	if 文件 ~= nil then
		文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
		文件:close()
	end
end

function 场景类_人物状态栏:初始化(根)
	self.ID = 4
	self.x = 436
	self.y = 64
	self.xx = 0
	self.yy = 0
	self.注释 = "人物状态栏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	tp = 根
	zts = tp.字体表.普通字体
	zts1 = tp.字体表.大话字体2
	zts2 = tp.字体表.大话字体
	--zts1:置行间距(2.7)
	self.临时潜力 = {根骨=0,灵性=0,力量=0,敏捷=0}
	self.窗口时间 = 0
	self._打开冷却 = 0
end

function 场景类_人物状态栏:打开()
	if self.可视 then
		self:从窗口栈移除()
		insert(tp.窗口_, self)
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
		写入人物状态探针("打开复用 可视=true 窗口栈=" .. tostring(type(tp.窗口_) == "table" and #tp.窗口_ or -1))
		return
	end
	窗口音效(true)
	insert(tp.窗口_,self)
	self:加载资源()
    tp.运行时间 = tp.运行时间 + 1
    self.窗口时间 = tp.运行时间
    self.可视 = true
    self.潜力 = tonumber(tp.队伍[1].潜力 or 0) or 0
	self._打开冷却 = 2
	写入人物状态探针("打开首次 可视=true 窗口栈=" .. tostring(type(tp.窗口_) == "table" and #tp.窗口_ or -1))
end

function 场景类_人物状态栏:关闭(来源)
	if not self.可视 then
		return
	end
	self.状态 = 1
	self.子类状态 = 1
	self.资源组 = nil
	self.临时潜力 = {根骨=0,灵性=0,力量=0,敏捷=0}
	self:从窗口栈移除()
	窗口音效(false)
	self.可视 = false
	self._打开冷却 = 0
	写入人物状态探针("关闭 来源=" .. tostring(来源 or "unknown") .. " 可视=false")
end

function 场景类_人物状态栏:从窗口栈移除()
	if type(tp) ~= "table" or type(tp.窗口_) ~= "table" then
		return
	end
	for i = #tp.窗口_, 1, -1 do
		if tp.窗口_[i] == self then
			table.remove(tp.窗口_, i)
			break
		end
	end
end

function 场景类_人物状态栏:确保打开()
	if self.可视 then
		self:打开()
		return true
	end
	local ok = pcall(function()
		self:打开()
	end)
	if not ok then
		self.资源组 = nil
		self.可视 = false
		return false
	end
	return true
end

function 场景类_人物状态栏:加载资源()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local tx = 引擎.取大话头像(tp.队伍[1].模型)
	local 头像资源 = 'dhdkt.wdf'
	local 头像id = 0x00000083
	if type(tx) == "table" and tx[5] ~= nil and tx[4] ~= nil then
		头像资源 = tx[5]
		头像id = tx[4]
	end
	 self.资源组 = {
	 	[1] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000120),--背景
	 	[2] = 资源:载入(头像资源 ,"网易WDF动画",头像id ),--头像
	 	[3] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000122),--头像前框
	 	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	 	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000097),0,0,3,true,true),-- <-
	 	[6] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000097),0,0,3,true,true),-- <-
	 	[7] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000097),0,0,3,true,true),-- <-
	 	[8] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000097),0,0,3,true,true),-- <-
	 	[9] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000086),0,0,3,true,true),-- ->
	 	[10] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000086),0,0,3,true,true),-- ->
		[11] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000086),0,0,3,true,true),-- ->
		[12] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000086),0,0,3,true,true),-- ->
		[13] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"七十二变"),
		[14] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"人物技能"),
		[15] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 法 宝"),
		[16] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 坐 骑"),
		[17] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 抗 性"),
		[18] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000137),0,0,3,true,true," 作 坊"),
		[19] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"名字"),
		[20] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"I D"),
		[21] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"称谓"),
		[22] = 按钮(自适应.创建(13,4,51,16,1,3),0,0,3,true,true,"切属性"),
		[23] = 按钮(自适应.创建(13,4,51,16,1,3),0,0,3,true,true,"推荐加点"),
		[24] = 按钮(自适应.创建(13,4,51,16,1,3),0,0,3,true,true,"确认加点"),
		[25] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000156),
		}
		for i=4,24 do
		self.资源组[i]:绑定窗口_(4)
		end
	self.资源组[13]:置偏移(3,-3)
	self.资源组[14]:置偏移(3,-3)
	self.资源组[15]:置偏移(0,-3)
	self.资源组[16]:置偏移(0,-3)
	self.资源组[17]:置偏移(0,-3)
	self.资源组[18]:置偏移(0,-3)
	self.资源组[19]:置偏移(-4,-1)
	self.资源组[20]:置偏移(-2,-2)
	self.资源组[21]:置偏移(-4,-2)
	self.资源组[22]:置偏移(-1,-1)
	self.资源组[23]:置偏移(-8,-1)
	self.资源组[24]:置偏移(-8,-1)

end

function 场景类_人物状态栏:刷新()
	self.师门技能 = {}
	self.师门法术 = {}
	self.选中师门技能 = 0
	self.选中师门法术 = 0
	self.子类状态 = 1
end

function 场景类_人物状态栏:显示(dt,x,y)
	if self.资源组 == nil then
		return
	end
	if type(tp) ~= "table" or type(tp.队伍) ~= "table" or type(tp.队伍[1]) ~= "table" then
		return
	end
	if (self._打开冷却 or 0) > 0 then
		self._打开冷却 = (self._打开冷却 or 0) - 1
	end
	local 可处理点击 = (self._打开冷却 or 0) <= 0
	self.焦点 = false
	local 右键点击=false
	local rw = tp.队伍[1]
	local function 数值(v)
		return tonumber(v or 0) or 0
	end
	local function 文本(v)
		if v == nil then
			return ""
		end
		return tostring(v)
	end
	self.潜力 = 数值(self.潜力)
	local 装备三围 = type(rw.装备三围) == "table" and rw.装备三围 or {根骨 = 0, 灵性 = 0, 力量 = 0, 敏捷 = 0}
	local 根骨值 = 数值(rw.根骨)
	local 灵性值 = 数值(rw.灵性)
	local 力量值 = 数值(rw.力量)
	local 敏捷值 = 数值(rw.敏捷)
	local 当前经验值 = 数值(rw.当前经验)
	local 最大经验值 = 数值(rw.最大经验)
	if 最大经验值 <= 0 then
		最大经验值 = 1
	end

--###########################逻辑部分#####################################
	if 可处理点击 and mousea(0) and x >= self.x + 310 and x <= self.x + 330 and y >= self.y + 2 and y <= self.y + 22 then
		self:关闭("顶部叉号命中")
		return
	end

	if 可处理点击 and self.资源组[17]:事件判断() then
	    tp.窗口.抗性栏:打开()
	elseif 可处理点击 and self.资源组[14]:事件判断() then
	    tp.窗口.人物技能栏:打开()
	elseif 可处理点击 and self.资源组[13]:事件判断() then
	    tp.窗口.七十二变:打开()
	elseif 可处理点击 and self.资源组[15]:事件判断() then
		发送数据(127)
	    --tp.窗口.灵宝:打开()
	elseif 可处理点击 and self.资源组[16]:事件判断() then

		if tp.窗口.坐骑.可视 then
		   tp.窗口.坐骑:打开()
		else
			发送数据(6301)
		end


	elseif 可处理点击 and self.资源组[18]:事件判断() then
	   发送数据(107)
	elseif 可处理点击 and self.资源组[21]:事件判断() then
		tp.窗口.称谓:打开()
	   --table.print(tp.队伍[1].称谓)
	elseif 可处理点击 and self.资源组[24]:事件判断() then--确定加点
		if self.临时潜力.根骨>0 or self.临时潜力.灵性>0 or self.临时潜力.力量>0 or self.临时潜力.敏捷>0 then
			发送数据(8,self.临时潜力)
			self.临时潜力 = {根骨=0,灵性=0,力量=0,敏捷=0}
		end
	elseif 可处理点击 and self.资源组[4]:事件判断() then--
		self:关闭("关闭按钮事件")
		return
	end


		if self.资源组[9]:是否选中(x,y) then--根骨
			if mousea(0) then
				jsq=0
				if keyaz(KEY.SHIFT) then
					if self.潜力>=10 then
					self.临时潜力.根骨=self.临时潜力.根骨+10
					self.潜力=self.潜力-10
				     end
				 else
				 	if self.潜力>0 then
					self.临时潜力.根骨=self.临时潜力.根骨+1
					self.潜力=self.潜力-1
				    end
				end
			end
			if mouseb(0) then
				jsq=jsq+1
				if jsq>30 and self.潜力>0 then
					self.临时潜力.根骨=self.临时潜力.根骨+1
					self.潜力=self.潜力-1
				end
			end
		elseif self.资源组[5]:是否选中(x,y) then--根骨
			if mousea(0) then
				jsq=0
				if keyaz(KEY.SHIFT) then
					if self.临时潜力.根骨>=10 then
				   self.临时潜力.根骨=self.临时潜力.根骨-10
				   self.潜力=self.潜力+10
				     end
				     else
				   if self.临时潜力.根骨>0 then
				   self.临时潜力.根骨=self.临时潜力.根骨-1
				   self.潜力=self.潜力+1
				end
				end
			end
			if mouseb(0) then
				jsq=jsq+1

				if jsq>30 and self.临时潜力.根骨>0 then
				   self.临时潜力.根骨=self.临时潜力.根骨-1
				   self.潜力=self.潜力+1
				end
			end
		elseif self.资源组[10]:是否选中(x,y) then--灵性
			if mousea(0) then
				jsq=0
			if keyaz(KEY.SHIFT) then
				if self.潜力>=10 then
					self.临时潜力.灵性=self.临时潜力.灵性+10
					self.潜力=self.潜力-10
				end
			else
				if self.潜力>0 then
					self.临时潜力.灵性=self.临时潜力.灵性+1
					self.潜力=self.潜力-1
				end
			end

			end
			if mouseb(0) then
				jsq=jsq+1
				if jsq>30 and self.潜力>0 then
					self.临时潜力.灵性=self.临时潜力.灵性+1
					self.潜力=self.潜力-1
				end
			end

		elseif self.资源组[6]:是否选中(x,y) then--灵性
			if mousea(0) then
				jsq=0
			if keyaz(KEY.SHIFT) then
				if self.临时潜力.灵性>=10 then
					self.临时潜力.灵性=self.临时潜力.灵性-10
					self.潜力=self.潜力+10
				end
			else
				if self.临时潜力.灵性>0 then
					self.临时潜力.灵性=self.临时潜力.灵性-1
					self.潜力=self.潜力+1
				end
			end

			end
			if mouseb(0) then
				jsq=jsq+1
				if jsq>30 and self.临时潜力.灵性>0 then
					self.临时潜力.灵性=self.临时潜力.灵性-1
					self.潜力=self.潜力+1
				end
			end
		elseif self.资源组[11]:是否选中(x,y) then--力量
			if mousea(0) then
				jsq=0
			if keyaz(KEY.SHIFT) then
				if self.潜力>=10 then
					self.临时潜力.力量=self.临时潜力.力量+10
					self.潜力=self.潜力-10
				end
			else
				if self.潜力>0 then
					self.临时潜力.力量=self.临时潜力.力量+1
					self.潜力=self.潜力-1
				end
			end

			end
			if mouseb(0) then
				jsq=jsq+1
				if jsq>30 and self.潜力>0 then
					self.临时潜力.力量=self.临时潜力.力量+1
					self.潜力=self.潜力-1
				end
			end

		elseif self.资源组[7]:是否选中(x,y) then--力量
			if mousea(0) then
				jsq=0
			if keyaz(KEY.SHIFT) then
				if self.临时潜力.力量>=10 then
					self.临时潜力.力量=self.临时潜力.力量-10
					self.潜力=self.潜力+10
				end
			else
				if self.临时潜力.力量>0 then
					self.临时潜力.力量=self.临时潜力.力量-1
					self.潜力=self.潜力+1
				end

			end

			end
			if mouseb(0) then
				jsq=jsq+1
				if jsq>30 and self.临时潜力.力量>0 then
					self.临时潜力.力量=self.临时潜力.力量-1
					self.潜力=self.潜力+1
				end
			end
		elseif self.资源组[12]:是否选中(x,y) then--敏捷
			if mousea(0) then
				jsq=0
			if keyaz(KEY.SHIFT) then
				if self.潜力>=10 then
					self.临时潜力.敏捷=self.临时潜力.敏捷+10
					self.潜力=self.潜力-10
				end
			else
				if self.潜力>0 then
					self.临时潜力.敏捷=self.临时潜力.敏捷+1
					self.潜力=self.潜力-1
				end
			end

			end
			if mouseb(0) then
				jsq=jsq+1
				if jsq>30 and self.潜力>0 then
					self.临时潜力.敏捷=self.临时潜力.敏捷+1
					self.潜力=self.潜力-1
				end
			end



		elseif self.资源组[8]:是否选中(x,y) then--敏捷
			if mousea(0) then
				jsq=0
			if keyaz(KEY.SHIFT) then
				if self.临时潜力.敏捷>=10 then
					self.临时潜力.敏捷=self.临时潜力.敏捷-10
					self.潜力=self.潜力+10
				end
			else
				if self.临时潜力.敏捷>0 then
					self.临时潜力.敏捷=self.临时潜力.敏捷-1
					self.潜力=self.潜力+1
				end
			end

			end
			if mouseb(0) then
				jsq=jsq+1
				if jsq>30 and self.临时潜力.敏捷>0 then
					self.临时潜力.敏捷=self.临时潜力.敏捷-1
					self.潜力=self.潜力+1
				end
			end




		end




	--####################显示部分##########################
	self.资源组[1]:显示(self.x,self.y)

	self.资源组[2]:显示(self.x+45,self.y+59)--:显示(x,y)
	self.资源组[3]:显示(self.x+36,self.y+50)
	self.资源组[4]:更新(x,y)
	self.资源组[4]:显示(self.x+310,self.y+2)

	self.资源组[5]:更新(x,y,self.临时潜力.根骨~=0)
	--print(self.资源组[5].按钮.hdj)
	--table.print(self.资源组[5].按钮.信息组)
	self.资源组[6]:更新(x,y,self.临时潜力.灵性~=0)
	self.资源组[7]:更新(x,y,self.临时潜力.力量~=0)
	self.资源组[8]:更新(x,y,self.临时潜力.敏捷~=0)
	self.资源组[9]:更新(x,y)
	self.资源组[10]:更新(x,y)
	self.资源组[11]:更新(x,y)
	self.资源组[12]:更新(x,y)
	self.资源组[13]:更新(x,y)
	self.资源组[14]:更新(x,y)
	self.资源组[15]:更新(x,y)
	self.资源组[16]:更新(x,y)
	self.资源组[17]:更新(x,y)
	self.资源组[18]:更新(x,y)
	self.资源组[19]:更新(x,y)
	self.资源组[20]:更新(x,y)
	self.资源组[21]:更新(x,y)
	self.资源组[22]:更新(x,y)
	self.资源组[23]:更新(x,y)
	self.资源组[24]:更新(x,y)
	self.资源组[5]:显示(self.x+284,self.y+228)
	self.资源组[6]:显示(self.x+284,self.y+252)
	self.资源组[7]:显示(self.x+284,self.y+276)
	self.资源组[8]:显示(self.x+284,self.y+300)
	self.资源组[9]:显示(self.x+296,self.y+228)
	self.资源组[10]:显示(self.x+296,self.y+252)
	self.资源组[11]:显示(self.x+296,self.y+276)
	self.资源组[12]:显示(self.x+296,self.y+300)
	self.资源组[13]:显示(self.x+22,self.y+382,nil,3)--七十二变
	self.资源组[14]:显示(self.x+22,self.y+417,nil,3)--人物技能
	self.资源组[15]:显示(self.x+134,self.y+382,nil,3)--
	self.资源组[16]:显示(self.x+134,self.y+417,nil,3)
	self.资源组[17]:显示(self.x+228,self.y+382,nil,3)
	self.资源组[18]:显示(self.x+228,self.y+417,nil,3)
	self.资源组[19]:显示(self.x+145,self.y+48,nil,4)
	self.资源组[20]:显示(self.x+145,self.y+72,nil,4)
	self.资源组[21]:显示(self.x+145,self.y+169,nil,4)
	self.资源组[22]:显示(self.x+140,self.y+203,nil,4)
	self.资源组[23]:显示(self.x+200,self.y+322,nil,4)
	self.资源组[24]:显示(self.x+257,self.y+322,nil,4)
    self.资源组[25]:显示(self.x+56,self.y+326)
	zts:置颜色(白色)
	zts:显示(self.x+190,self.y+50,文本(rw.名称))
	zts:置颜色(0xFFBBA54B)
	zts:显示(self.x+190,self.y+74,文本(rw.数字id))
	zts:置颜色(白色)
	if rw.当前称谓~=nil and rw.当前称谓~="" and rw.当前称谓~="无称谓" then
	zts:显示(self.x+190,self.y+170,文本(rw.当前称谓))
	end
	zts2:显示(self.x+190,self.y+96,文本(rw.帮派))
	zts2:显示(self.x+190,self.y+121,文本(rw.声望))
	zts2:显示(self.x+190,self.y+145,文本(rw.战绩))--268-203
	zts2:显示(self.x+268,self.y+203,self.潜力)
	self.资源组[25]:置区域(0,0,min(floor(当前经验值 / 最大经验值 * 127),127),12)
	if self.资源组[22]:事件判断() then
		发送数据(121)
  elseif  self.资源组[19]:事件判断()then
      tp.窗口.修改名称:打开()



	end
	if self.临时潜力.根骨>0 then
		zts2:置颜色(绿色)
	end
	zts2:显示(self.x+241,self.y+226,根骨值+self.临时潜力.根骨+数值(装备三围.根骨))
	zts2:置颜色(白色)
	if self.临时潜力.灵性>0 then
		zts2:置颜色(绿色)
	end
	zts2:显示(self.x+241,self.y+250,灵性值+self.临时潜力.灵性+数值(装备三围.灵性))
	zts2:置颜色(白色)
	if self.临时潜力.力量>0 then
		zts2:置颜色(绿色)
	end
	zts2:显示(self.x+241,self.y+274,力量值+self.临时潜力.力量+数值(装备三围.力量))
	zts2:置颜色(白色)
	if self.临时潜力.敏捷>0 then
		zts2:置颜色(绿色)
	end
	zts2:置颜色(白色)
	zts2:显示(self.x+241,self.y+298,敏捷值+self.临时潜力.敏捷+数值(装备三围.敏捷))

	zts1:置颜色(0xFFBBA54B):显示(self.x+28,self.y+165,文本(rw.模型).."·"..文本(rw.种族).."族")
	if rw.飞升==nil then
		zts2:显示(self.x+56,self.y+205,文本(rw.转生).."转"..文本(rw.等级).."级")
	else
		zts2:显示(self.x+56,self.y+205,"飞升"..文本(rw.等级).."级")
	end

	zts2:显示(self.x+56,self.y+228,文本(rw.气血).."/"..文本(rw.最大气血))
	zts2:显示(self.x+56,self.y+251,文本(rw.魔法).."/"..文本(rw.最大魔法))
	zts2:显示(self.x+56,self.y+276,文本(rw.伤害))
	zts2:显示(self.x+56,self.y+300,文本(rw.速度))
	zts2:显示(self.x+56,self.y+323,文本(rw.当前经验))
end

function 场景类_人物状态栏:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 场景类_人物状态栏:初始移动(x,y)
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

function 场景类_人物状态栏:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_人物状态栏
