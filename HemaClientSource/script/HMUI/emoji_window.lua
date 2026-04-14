--======================================================================--
--	☆ 作者：飞蛾扑火 QQ：1415559882
--======================================================================--
local 场景类_消息框窗口 = class()

local floor = math.floor
local tp
local insert = table.insert
local mousea = 引擎.鼠标按下

function 场景类_消息框窗口:初始化(根)
	self.ID = 31
	self.x = 120
	self.y = 全局游戏高度-500
	self.xx = 0
	self.yy = 0
	self.注释 = "消息框窗口"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = false
	self.状态=1
	self.开始=1
	local 资源 = 根.资源
	local 自适应=根._dh自适应1
	local 按钮 = 根._按钮
	self.资源组 = {
		[1] = 根._dh自适应1.创建(6,1,530,420,3,9),
		[2] = 按钮(自适应.创建(6,1,30,140,3,9),0,0,1,true,true,"表\n情"),
		[3] = 按钮(自适应.创建(6,1,30,140,3,9),0,0,1,true,true,"大\n表\n情"),
		[4] = 按钮(自适应.创建(6,1,30,140,3,9),0,0,1,true,true,"俏\n皮\n话\n"),
		[5] = 按钮(自适应.创建(6,1,60,25,3,9),0,0,1,true,true,"上一页"),
		[6] = 按钮(自适应.创建(6,1,60,25,3,9),0,0,1,true,true,"下一页"),
	}
		self.资源组[2]:置偏移(-2,45)
		self.资源组[3]:置偏移(-2,35)
		self.资源组[4]:置偏移(-2,35)
		self.资源组[5]:置偏移(-4,-2)
		self.资源组[6]:置偏移(-4,-2)

  for i=2,6 do
  self.资源组[i]:绑定窗口_(31)
  end

	self.窗口时间 = 0
	tp = 根
end

function 场景类_消息框窗口:打开()
	if self.可视 then
		self.可视 = false
		 tp.下一次确定 = true
		 窗口音效(self.可视)
	else
		self.页数=1
		insert(tp.窗口_,self)
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end


function 场景类_消息框窗口:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[2]:显示(self.x-30,self.y,nil,3)
	self.资源组[3]:显示(self.x-30,self.y+140,nil,3)
	self.资源组[4]:显示(self.x-30,self.y+280,nil,3)

	if self.资源组[5]:事件判断() then
	    self.页数=1
	elseif self.资源组[6]:事件判断() then
	    self.页数=2
	end
	local 偏移 = 0
	if self.页数==2 then
	    偏移=8
	end
	self.y = 全局游戏高度-500
	local v = self.开始-2
	local ll = 0
	local hh = 0
	if self.页数==1 then
		for i=0,9 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+1*(57+偏移)-(47+偏移),self.y+i*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=10,19 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+2*(57+偏移)-(47+偏移),self.y+(i-10)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=20,29 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+3*(57+偏移)-(47+偏移),self.y+(i-20)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=30,39 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+4*(57+偏移)-(47+偏移),self.y+(i-30)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=40,49 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+5*(57+偏移)-(47+偏移),self.y+(i-40)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=50,59 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+6*(57+偏移)-(47+偏移),self.y+(i-50)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=60,62 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+7*(57+偏移)-(47+偏移),self.y+(i-60)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=74,80 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+7*(57+偏移)-(47+偏移),self.y+(i-71)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=81,90 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+8*(57+偏移)-(47+偏移),self.y+(i-81)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=91,98 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+9*(57+偏移)-(47+偏移),self.y+(i-91)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=100,101 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+9*(57+偏移)-(47+偏移),self.y+(i-92)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
	else
		for i=102,111 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+1*(57+偏移)-(47+偏移),self.y+(i-102)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		tp.包子表情动画[112]:显示(self.x+2*(57+偏移)-(47+偏移),self.y+(112-112)*39+39)
		if tp.包子表情动画[112]:是否选中(x,y) and self.鼠标 then
			tp.按钮焦点=true
			if mousea(0) then
			self:打开()
			tp.窗口.消息框.输入:添加文本("#"..112)
			end
		end
		for i=116,124 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+2*(57+偏移)-(47+偏移),self.y+(i-115)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=125,134 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+3*(57+偏移)-(47+偏移),self.y+(i-125)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=135,144 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+4*(57+偏移)-(47+偏移),self.y+(i-135)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end

		for i=145,152 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+5*(57+偏移)-(47+偏移),self.y+(i-145)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=184,185 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+5*(57+偏移)-(47+偏移),self.y+(i-176)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=186,195 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+6*(57+偏移)-(47+偏移),self.y+(i-186)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=196,205 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+7*(57+偏移)-(47+偏移),self.y+(i-196)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
		for i=206,211 do
			if tp.包子表情动画[i]~=nil then
				tp.包子表情动画[i]:显示(self.x+8*(57+偏移)-(47+偏移),self.y+(i-206)*39+39)
			    if tp.包子表情动画[i]:是否选中(x,y) and self.鼠标 then
			    	tp.按钮焦点=true
			    	if mousea(0) then
				 		self:打开()
						tp.窗口.消息框.输入:添加文本("#"..i)
				 		break
				 	end
				end
			end
		end
	end
	if self.页数==1 then
		self.资源组[6]:显示(self.x+317,self.y+391,nil,3)
	elseif self.页数==2 then
	   self.资源组[5]:显示(self.x+195,self.y+391,nil,3)
	end
end


function 场景类_消息框窗口:检查点(x,y)
	if self.资源组[1]:是否选中(x,y) or self.资源组[2]:是否选中(x,y)or self.资源组[3]:是否选中(x,y)or self.资源组[4]:是否选中(x,y) then
	    return true
	end
	return false
end

function 场景类_消息框窗口:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not tp.消息栏焦点 then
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

function 场景类_消息框窗口:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_消息框窗口