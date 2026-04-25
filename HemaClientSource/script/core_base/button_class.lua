
按钮类=class()

local function 取左键码()
	if type(KEY) == "table" and KEY.LBUTTON ~= nil then
		return KEY.LBUTTON
	end
	return 左键
end

local function 鼠标左键按住中()
	local 键码 = 取左键码()
	local ok, ret = pcall(function()
		return 引擎.鼠标按下(键码)
	end)
	if ok and ret then
		return true
	end
	ok, ret = pcall(function()
		return 引擎.鼠标按住(键码)
	end)
	return ok and ret == true
end



function 按钮类:销毁()
      self.动画=nil
      self.宽度=nil
      self.高度=nil
      self.显示进程=nil
      self.显示宽度=nil

      self.获取焦点=nil
      self.包围盒=nil

 end

function 按钮类:绑定窗口_(窗口ID)
	self.绑定窗口 = 窗口ID
end
function 按钮类:取包围盒()

 return self.包围盒
 end

--按钮类.创建(纹理,类型,文字,3,nil,"白色",14,nil,150,5)
function 按钮类:初始化(纹理,类型,文字,四层,附加高度,颜色,大小,附加宽度,包围盒长度,字体) --类型={1为纯图，2为搭配文字,3=文字按钮}
	if 包围盒长度==nil then
	self.包围盒长度=0
	else
	self.包围盒长度=包围盒长度
	end
    self.pyx,self.pyy=0,0
	if not 包围盒宽度 then
	   包围盒宽度=0
	end
	self.包围盒宽度=包围盒宽度
	self.文字大小=大小 or 14
	self.动画=图像类(纹理)
	self.宽度=self.动画:取宽度()
	self.高度=self.动画:取高度()
	if 附加高度~=nil then self.文字高度=附加高度 else self.文字高度=0 end
	self.显示进程=1
	self.显示宽度=self.宽度/四层
	self.四层=四层
	self.哈哈=true
	self.动画:置区域(0,0,self.显示宽度,self.高度) -- 设置图像可显示的区域
	self.获取焦点=false
	self.x=0
	self.y=0
	self.包围盒=包围盒.创建(0,0,self.显示宽度,self.高度)


	self.包围盒坐标={x=0,y=0}
	self.类型=类型
	self.附加宽度=附加宽度
	if self.附加宽度==nil then self.附加宽度=0 end


	if(类型==1)then
		self.文字=nil
	elseif(类型==2)then--现在就是2
		self.文字=文字
		self.临时长度=string.len(self.文字)
		self.显示x=math.floor((self.宽度/self.临时长度)/12)+5


		if 字体==1 then
		self.字体=tp.字体表.描边字体--文字类.创建("C:/Windows/Fonts/simsun.ttc",14)
		elseif 字体==2 then
		self.字体=文字类.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14,false,true,true)
		--self.字体:置颜色(白色)
		else
			if 大小~=nil then
			self.字体=文字类.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",大小)
		else
			self.字体=文字类.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",14)
			end
			if 颜色~=nil then
			  self.字体:置颜色(颜色)
			end

		end
		--self.字体=文字类.创建("C:/Windows/Fonts/simsun.ttc",14)
	elseif(类型==3)then
		self.文字=文字
		self.点击x=0
		self.点击y=0
		if 颜色==nil then
			self.字体颜色={黑色,黄色,黑色}
		elseif 颜色=="紫色" then
			self.字体颜色={黑色,黑色,黑色}
		elseif 颜色=="白色" then
			self.字体颜色={白色,红色,白色}
		elseif 颜色=="白色2" then
			self.字体颜色={白色,白色,白色}
		elseif 颜色=="白色3" then
			self.字体颜色={白色,0xFFBBA54B,白色}
		elseif 颜色=="黄色" then
			self.字体颜色={黄色,白色,黄色}
		elseif 颜色=="绿色" then
			self.字体颜色={绿色,白色,绿色}
		elseif 颜色=="红色" then
			self.字体颜色={红色,白色,红色}
		elseif 颜色=="大话1" then
			self.字体颜色={0xFFBBA54B,0xFFBBA54B,0xFFBBA54B}
		end
		if 字体==5 then
		self.字体=文字类.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",大小)
		else
		self.字体=文字类.创建(wdf配置.."/font/AlibabaPuHuiTi-3-55-Regular.ttf",大小)
		end
			self.字体:置颜色(self.字体颜色[1])

			if self.包围盒宽度~=0 then
			    大小=self.包围盒宽度
			end
			self.包围盒高度=self.包围盒宽度
			self.包围盒长度=string.len(文字)+包围盒长度
			self.包围盒=包围盒.创建(0,0,self.包围盒长度,大小)

	end
			self.按键事件=false
			self.按键时间=0
			self._左键已按下=false
end
function 按钮类:文字点击动态()
	if 引擎.鼠标按下(左键) then
	self.点击x=1
	self.点击y=1
	end
	if 引擎.鼠标弹起(左键) then
	self.点击x=0
	self.点击y=0
	end
end
function 按钮类:是否选中(x,y,鼠标限制)
	local mx = x
	local my = y
	if mx == nil or my == nil then
		mx = 鼠标.x
		my = 鼠标.y
	end
	if self.包围盒:检查点(mx, my) then
		if self.绑定窗口 ~= nil and  tp.选中窗口 ~= 0 then
		    if tp.窗口_[tp.选中窗口].ID ~= self.绑定窗口 then
		        return false
		    end
		end
		if 鼠标限制==nil then
		    tp.按钮焦点 = true
		end

		return true
	else
		return false
	end
end

function 按钮类:事件判断()
	return self:取是否单击()
end
function 按钮类:取是否单击()
	if(self.显示进程==3) and self.哈哈 then
	按钮点击=true
	return true
	else
	return false
	end
end
--self.绑定窗口 ~= nil and ((tp.选中窗口 ~= 0 and tp.窗口_[tp.选中窗口].ID == self.绑定窗口) )))
function 按钮类:更新(条件,限制,条件2限制)
	--print(条件)
	self.包围盒:置坐标(self.x+self.包围盒坐标.x,self.y+self.包围盒坐标.y)


	if(self.包围盒:检查点(鼠标.x,鼠标.y))then
		local 左键按住中 = 鼠标左键按住中()
		if self.绑定窗口 ~= nil and  tp.选中窗口 ~= 0 then
		    if tp.窗口_[tp.选中窗口].ID ~= self.绑定窗口 then
		        return
		    end
		end

		if(self.获取焦点==false and self.显示进程~=3)then

		self.获取焦点=true
		self.显示进程=2

			if self.类型==3 then
			self.字体:置颜色(self.字体颜色[2])
			else
			self.动画:置区域(self.显示宽度*2,0,self.显示宽度,self.高度)
			end


		elseif(self.获取焦点 and self.显示进程~=3)then
			if 左键按住中 then
				self._左键已按下=true
			elseif self._左键已按下 then
			self.显示进程=3
			self._左键已按下=false
				if self.类型==3 then
				self.字体:置颜色(self.字体颜色[3])
				else
				self.动画:置区域(self.显示宽度*2,0,self.显示宽度,self.高度)
				end
			self.包围盒坐标.x=self.显示宽度*2
			end
		elseif(self.显示进程==3)then
		self.显示进程=1
		self.获取焦点=false
			if self.类型==3 then
			self.字体:置颜色(self.字体颜色[3])
			else
			self.动画:置区域(0,0,self.显示宽度,self.高度)
			end
		self.包围盒坐标.x=0
		end
	else
		if not 鼠标左键按住中() then
			self._左键已按下=false
		end
		if(self.获取焦点)then
		self.获取焦点=false
		self.显示进程=1
			if self.类型==3 then
			self.字体:置颜色(self.字体颜色[1])
			else
			self.动画:置区域(0,0,self.显示宽度,self.高度)
			end
		self.包围盒坐标.x=0
		else
		self.按键事件=false
		self.按键时间=0
		end

	end
	self.哈哈=true
		if 条件~=nil and not 条件 then

			if self.四层==4 then
				if 条件2限制 then
					self.动画:置区域(self.显示宽度,0,self.显示宽度,self.高度)
				else
				self.动画:置区域(self.显示宽度*3,0,self.显示宽度,self.高度)
				end

			else
				self.动画:置区域(self.显示宽度,0,self.显示宽度,self.高度)
			end

			if 限制 then

			else
			self.哈哈=false
			end

		elseif 条件~=nil and 条件 then
		   self.动画:置区域(0,0,self.显示宽度,self.高度)


		end
		if self.显示进程==2 then
			if 条件~=nil and not 条件 then
			else

		 self.动画:置区域(self.显示宽度*2,0,self.显示宽度,self.高度)
		 end
		end

end

function 按钮类:取按键事件()
  --return self.显示进程
  return self.按键事件

  end
function 按钮类:置文字字体(v)
	self.字体=v or self.字体
end
function 按钮类:置文字颜色(v)
	self.字体:置颜色(v)
end
function 按钮类:置文字内容(v)
	self.文字=v or ""
	if self._文字自动居中 then
		self:文字置居中()
	end
end

function 按钮类:取宽度()
	return string.len(self.文字)*7
end


function 按钮类:置偏移(x,y)
	self.pyx,self.pyy=x,y
end


function 按钮类:文字置居中()
	self._文字自动居中 = true
	local boxW = self.显示宽度 or self.包围盒长度 or 0
	local boxH = self.包围盒高度 or self.文字大小 or 0
	local text = self.文字 or ""
	local textW = 0
	local textH = self.文字大小 or 0
	if self.字体 ~= nil and type(self.字体.取宽度) == "function" then
		textW = tonumber(self.字体:取宽度(text)) or 0
	else
		textW = (self.文字大小 or 14) * string.len(text)
	end
	if self.字体 ~= nil and type(self.字体.取高度) == "function" then
		textH = tonumber(self.字体:取高度(text)) or textH
	end
	self.pyx = math.floor((boxW - textW) / 2)
	self.pyy = math.floor((boxH - textH) / 2)
end



function 按钮类:显示(x,y,f) --类型={1为纯图，2为搭配文字}

  self.x,self.y=x,y
 --print(self.类型,self.文字,self.附加宽度)
 if self.类型==3 then
 	if f~=nil then
 	 self.字体:置颜色(白色)
 	end
   self.字体:显示(x+self.点击x+self.pyx,y+self.点击y+self.pyy,self.文字)
  else
    self.动画:显示(x,y)
  end
  if self.文字~=nil and self.类型==2 then
		self.字体:显示(x+self.显示x+self.附加宽度,y+3+self.文字高度,self.文字)
	end
   if 引擎.鼠标按住(左键) and self.显示进程==2 then
      if self.按键时间==0 then
      	self.按键时间=引擎.取游戏时间()
      end
      if 引擎.取游戏时间()-self.按键时间>=1.5 then
      	self.按键事件=true
      end
    else
      self.按键事件=false
      self.按键时间=0

     end



end



return 按钮类
