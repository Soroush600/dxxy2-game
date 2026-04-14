--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-19 21:21:46
--======================================================================--
local 系统类_按钮 = class()

local tp,zts1,zts2,zts3
local mouse = 引擎.鼠标按住
local mouses = 引擎.鼠标弹起

local function 取偏移(w,h)
	if w == 55 and h == 28 then
		return 4,0
	elseif w == 78 and h == 34 then
		return 0,3
	elseif w == 31 and h == 31 then
		return -6,0
	elseif w == 37 and h == 26 then
		return -4,-1
	elseif w == 37 and h == 20 then
		return -4,-1
	elseif w == 43 and h == 27 then
		return 0,-1
	elseif w == 90 and h == 28 then
		return 8,0
	elseif w == 55 and h == 22 then
		return 5,0
	elseif w == 100 and h == 22 then
		return 13,0
	else
		return 0,0
	end
end

function 系统类_按钮:初始化(文件,宽度,高度,按钮数量,was,窗口按钮,按钮文字,可移动按钮)
	self.按钮 = 文件
	宽度 = 文件.宽度
	高度 = 文件.高度
	self.偏移x,self.偏移y = 取偏移(宽度,高度)
	self.焦点 = 0
	self.按钮数量 = 按钮数量
	self.按钮文字 = 按钮文字
	self.禁止 = false
	self.事件 = false
	self.按住 = false
	self.窗口按钮 = 窗口按钮
	self.文本栏按钮 = false
	self.连点开关=false
	self.连点计时=0
	if 可移动按钮 then
		self.确定按下 = false
	end
end
function 系统类_按钮:置偏移(x,y)
	self.偏移x = x
	self.偏移y = y
end
function 系统类_按钮:置根(根)
	tp = 根
		zts1 = tp.字体表.普通字体
		zts2 = tp.字体表.描边字体
		zts3 = tp.字体表.大话字体4
		zts4 = tp.字体表.普通字体_
		zts5 = tp.字体表.大话字体10
		zts6 = tp.字体表.汉仪楷体16号
	    zts7 = tp.字体表.普通字体13号
	    zts8 = tp.字体表.普通字体27号粗体
	    zts9 = tp.字体表.大话字体7
	    zts10 = tp.字体表.普通字体27号粗体

	-- table.print(zts1)
	-- zts1.大小=8
end
function 系统类_按钮:更新1(x,y,条件)
	if tp == nil then
	    tp = 引擎.场景
	end
	if tp == nil or tp.鼠标 == nil then
	   return
	end
	if tp.鼠标.取当前()=="道具" then
	   return
	end
 self.事件 = false
 if (self.按钮:是否选中(x,y) or self.确定按下)  then
	tp.按钮焦点 = true
      self.焦点 = 1
      if 引擎.鼠标弹起(左键) then

         self.焦点=2
         self.事件=true

      	 end
   else
   	 self.焦点=0
 	 end

 end
function 系统类_按钮:更新(x,y,条件,连点)



	self.事件 = false
	if tp==nil then
	    tp=引擎.场景
	end
	if tp.鼠标.取当前()=="添加" then
	   return
	end


	local 按钮命中 = (self.按钮 ~= nil and type(self.按钮.是否选中) == "function" and self.按钮:是否选中(x,y)) or false
	if (按钮命中 or self.确定按下) and not tp.第二窗口移动中 and not tp.第一窗口移动中 then
		local ck
		local 当前选中窗口 = (tp.窗口_ and tp.选中窗口 and tp.选中窗口 ~= 0) and tp.窗口_[tp.选中窗口] or nil
		if ((self.绑定窗口 ~= nil and (当前选中窗口 ~= nil and 当前选中窗口.ID == self.绑定窗口) )) then--or (tp.场景.战斗.选中窗口 ~= 0 and tp.场景.战斗.窗口_[tp.场景.战斗.选中窗口].ID == self.绑定窗口)
			tp.按钮焦点 = true
			ck = true
			if tp.消息栏焦点 and not self.文本栏按钮 then
				ck = nil
			end
		end
		local 启动流程 = (tp.进程 ~= nil and tp.进程 ~= 4)
		local 窗口判定通过 = ((self.窗口按钮 and tp.选中窗口 ~= 0) or (self.窗口按钮 == nil and tp.选中窗口 == 0) or 启动流程)
		if ((self.绑定窗口 == nil and (not tp.消息栏焦点 or  self.文本栏按钮)  and 窗口判定通过) or ck)  then
			tp.按钮焦点 = true
			self.焦点 = 1
			if (引擎.在外部 == nil and self.外部按钮 == nil and mouse(0)) or (引擎.在外部 and self.外部按钮 and 引擎.外部.鼠标按住(0)) then
				self.焦点 = 2

				self.按住 = true
				if self.确定按下 ~= nil and not tp.按下中 then
					self.确定按下 = true
					tp.按下中 = true
				end
			end

			--print(引擎.在外部,self.外部按钮,mouses(0))

			if (引擎.在外部 == nil and self.外部按钮 == nil and mouses(0)) or (引擎.在外部 and self.外部按钮 and 引擎.外部.弹起事件) then
				if (条件 == nil or 条件) then
					self.焦点 = 0
					self.事件 = true
					if self.确定按下 ~= nil then
						self.确定按下 = false
						tp.按下中 = false
					end
					if self.外部按钮 then
						引擎.外部.弹起事件 = nil
					end
				elseif self.允许再次点击 then
					self.事件 = true
					if self.确定按下 ~= nil then
						self.确定按下 = false
						tp.按下中 = false
					end
					if self.外部按钮 then
						引擎.外部.弹起事件 = nil
					end
				end
			end
		end
	else
		-- if tp.鼠标.取当前()=="事件" then
		--     tp.鼠标.置鼠标("普通")
		-- end
		if self.确定按下 ~= nil then
			self.确定按下 = false
			tp.按下中 = false
		end
		self.按住 = false
		self.焦点 = 0
	end
	if (条件 ~= nil and not 条件) then

		self.焦点 = 3

	end

 	if 连点模式 and 连点==1  then
     	if self.连点开关==false then
        	if self.焦点 == 2 then
              	if self.连点计时==0 then
                    self.连点计时=时间
              	end
         	end
          if 时间-self.连点计时>=3 then

             self.连点计时=0
             self.连点开关=true
             self.连点间隔=引擎.取游戏时间()+100


          	 end
        else
         if self.焦点 ~= 2 then

             self.连点开关=false
            elseif 时间>=self.连点间隔 and self.焦点==2 then
              self.连点间隔=引擎.取游戏时间()+100
              self.事件=true


         	 end

     	 end



 	 end
end
function 系统类_按钮:绑定窗口_(窗口ID)
	self.绑定窗口 = 窗口ID
end

function 系统类_按钮:文本栏按钮_(判断)
	self.文本栏按钮 = 判断
end

function 系统类_按钮:置文字(文字)
	self.按钮文字 = 文字
end
function 系统类_按钮:取文字()
	return self.按钮文字
end

function 系统类_按钮:置打勾框(v)
	self.打勾框 = v
	if v then
		self:置文字("√")
	else
		self:置文字("")
	end
end

function 系统类_按钮:是否选中(x,y)
	if self.按钮 ~= nil and type(self.按钮.是否选中) == "function" then
		return self.按钮:是否选中(x,y)
	end
	return false
end

function 系统类_按钮:事件判断()
	return self.事件
end

function 系统类_按钮:置混合(b)
	if self.按钮 ~= nil and type(self.按钮.置混合) == "function" then
		self.按钮:置混合(b)
	end
end

function 系统类_按钮:置颜色(v,i)
	if self.按钮 ~= nil and type(self.按钮.置颜色) == "function" then
		self.按钮:置颜色(v,i)
	end
end

function 系统类_按钮:置高亮(v)
self:置混合(1)
self:置颜色(-13158601)
--self.按钮:置颜色(ARGB(255,175,175,175))-- -13158601)
end

function 系统类_按钮:取消高亮(v)
self:置混合(0)
self:置颜色(4294967295)
--self.按钮:置颜色(4294967295)
end
function 系统类_按钮:置字体(v)
	zts1=v or tp.字体表.普通字体

end
function 系统类_按钮:显示(x,y,mf,mb,col,xsdf,zdjd,ab,ac,ad)
	if type(self.按钮) ~= "table" then
		return
	end
	local fjx = 0
	local fjy = 0
	if xsdf then
		self.焦点 = zdjd
	end
	if self.按钮数量 == 1 then
		self.按钮.当前帧 = 0
		if self.焦点 == 2 then
			fjx = 1
			fjy = 1
		end
	else
		if self.焦点 == 0 then
			self.按钮.当前帧 = ab or 0
		elseif self.焦点 == 1 then
		 	self.按钮.当前帧 = ac or 2
		elseif self.焦点 == 2 then
		 	self.按钮.当前帧 = ad or 1
		 	fjx = 1
		 	fjy = 1
		elseif self.焦点 == 3 then
		 	self.按钮.当前帧 = ad or 3
		elseif self.焦点 == 4 then
		 	self.按钮.当前帧 = ad or 4
		elseif self.焦点 == 5 then
		 	self.按钮.当前帧 = ad or 5
		end
	end
	if mf=="张" then
	self.按钮:更新纹理(mf)
	else
	self.按钮:更新纹理()
	end

	if self.按钮数量 == 1 or self.按钮数量 == 2 then
		self.按钮:显示(x+fjx,y+fjy)
	else
		self.按钮:显示(x,y)
	end
	if self.按钮文字 ~= nil then
		全局界面元素 = 读配置("./config.ini","mhxy","风格")
		if 全局界面元素=="经典红木" then
			if mb == nil or mb == 2 then
			if mb == 2 then
				zts1:置颜色(4294967295)
			else
				zts1:置颜色(4294967295)
			end
			zts1:显示(x+8+self.偏移x+fjx,y+4+self.偏移y+fjy,self.按钮文字)
			elseif mb==3 then
				zts3:置颜色(0xFFBBA54B)
			    zts3:显示(x+8+self.偏移x+fjx,y+4+self.偏移y+fjy,self.按钮文字)
			elseif mb==4 then
				zts4:置颜色(0xFFBBA54B)
				zts4:显示(x+8+self.偏移x+fjx,y+4+self.偏移y+fjy,self.按钮文字)
			elseif mb=="小号" then
				zts5:置颜色(0xFFBBA54B)
				zts5:显示(x+7+self.偏移x+fjx,y+2+self.偏移y+fjy,self.按钮文字)
	        elseif mb==5 then
				zts6:置颜色(0xFFBBA54B)
				zts6:显示(x+7+self.偏移x+fjx,y+2+self.偏移y+fjy,self.按钮文字)
			elseif mb==6 then
				zts6:置颜色(0xFFBBA54B)
				zts6:显示(x+7+self.偏移x+fjx,y+2+self.偏移y+fjy,self.按钮文字)
			elseif mb==7 then
				zts6:置颜色(0xFFBBA54B)
				zts6:显示(x+7+self.偏移x+fjx,y+2+self.偏移y+fjy,self.按钮文字)
			elseif mb==8 then
				zts4:置颜色(白色)
				zts4:显示(x+8+self.偏移x+fjx,y+4+self.偏移y+fjy,self.按钮文字)
			elseif mb==9 then
				zts3:置颜色(黑色)
				zts3:显示(x+8+self.偏移x+fjx,y+4+self.偏移y+fjy,self.按钮文字)
			elseif mb==10 then
				zts3:置颜色(白色)
				zts3:显示(x+8+self.偏移x+fjx,y+4+self.偏移y+fjy,self.按钮文字)
			else
				zts2:显示(x+7+self.偏移x+fjx,y+2+self.偏移y+fjy,self.按钮文字)
			end
		end
	end
end

return 系统类_按钮
