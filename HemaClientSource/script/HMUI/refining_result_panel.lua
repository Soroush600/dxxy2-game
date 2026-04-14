-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-21 20:06:00
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-08 13:11:02
local 炼化结果面板 = class()
local insert = table.insert
local zts
local zts2
local tp
function 炼化结果面板:初始化(根)
	self.ID = 16
	self.x = 187
	self.y = 166
	self.xx = 0
	self.yy = 0
	self.注释 = "炼化结果面板"
	self.可视 = false
	self.鼠标 = true
	self.状态=2
	self.原数据={}
	self.新数据={}
	self.动态数据={}
	self.计时=0
	self.计时2=0
	self.开关=false
	self.剩余次数=0
	self.滚动开关=true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp=根
	zts = tp.字体表.普通字体_
	zts2 = tp.字体表.描边字体
end
function 炼化结果面板:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		self.计时=0
		self.计时2=0
		--self.滚动开关=true
		self.开关=false
		self.原数据={}
		self.新数据={}
		self.动态数据={}
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 炼化结果面板:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000283),--单底图
	[2]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000282),--双底图
	[3]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000276),--属性底图
	[4]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000275),--属性进度条
	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000272),0,0,4,true,true),--确定
	[7] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000281),0,0,3,true,true),--再次炼化
	[8] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000279),0,0,3,true,true),--保留原属性
	[9] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000280),0,0,3,true,true),--替换新属性
	[10] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩滚动开关
	}


	for i=5,10 do
		self.资源组[i]:绑定窗口_(self.ID)
	end
end

function 炼化结果面板:刷新新特技(数据)
	self.特技={}
	self.特技=数据
end
function 炼化结果面板:刷新数据(数据)
	self.状态=数据.状态+0
	if self.滚动开关==true then
	    self.开关=true
	end
	self.新数据=数据.新属性
	self.原数据=数据.旧属性
	self.特技={}
	self.特技=数据.特技

	if 数据.事件=="佩饰" then
	  	self.新数据={}
		for i=1,#数据.新基础属性 do
		    self.新数据[#self.新数据+1]=数据.新基础属性[i]
		end
		for i=1,#数据.新附加属性 do
		    self.新数据[#self.新数据+1]=数据.新附加属性[i]
		end
		self.属性要求=数据.属性要求
		self.原数据={}
		if 数据.旧基础属性~=nil then
			for i=1,#数据.旧基础属性 do
			    self.原数据[#self.原数据+1]=数据.旧基础属性[i]
			end
			for i=1,#数据.旧附加属性 do
			    self.原数据[#self.原数据+1]=数据.旧附加属性[i]
			end
		end
	elseif 数据.事件=="护身符洗练"  then
	  	self.新数据={}
		for i=1,#数据.新基础属性 do
		    self.新数据[#self.新数据+1]=数据.新基础属性[i]
		end
		self.原数据={}
		if 数据.旧基础属性~=nil then
			for i=1,#数据.旧基础属性 do
			    self.原数据[#self.原数据+1]=数据.旧基础属性[i]
			end
			for i=1,#数据.旧附加属性 do
			    self.原数据[#self.原数据+1]=数据.旧附加属性[i]
			end
		end
	elseif 数据.事件=="护身符炼化"  then
	  	self.新数据={}
		for i=1,#数据.新附加属性 do
		    self.新数据[#self.新数据+1]=数据.新附加属性[i]
		end
		self.原数据={}
		if 数据.旧基础属性~=nil then
			for i=1,#数据.旧基础属性 do
			    self.原数据[#self.原数据+1]=数据.旧基础属性[i]
			end
			for i=1,#数据.旧附加属性 do
			    self.原数据[#self.原数据+1]=数据.旧附加属性[i]
			end
		end

	    --do
	end

	if self.原数据==nil then
	    self.原数据={}
	end
	if self.新数据==nil then
	    self.新数据={}
	end
	--table.print(数据.旧属性)
	-- if self.状态==1 then
	-- self.x = 312
	-- self.y = 162
	-- elseif self.状态==2 then
	-- self.x = 187
	-- self.y = 166
	-- end
	self.事件=数据.事件
	if 数据.事件=="装备" or 数据.事件=="佩饰" or 数据.事件=="炼器" or 数据.事件=="护身符洗练" or 数据.事件=="护身符炼化" then
		--local 扣除数 = 1
		self.剩余次数=数据.剩余次数[#数据.剩余次数].次数
		for i=1,#数据.剩余次数 do
			if 数据.剩余次数~=nil and 数据.剩余次数[i].次数==0 then
			    tp.窗口.作坊:设置格子(nil,数据.剩余次数[i].序号+1)
			else
				if tp.窗口.作坊.物品[tp.窗口.作坊.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品~=nil then
					if tp.窗口.作坊.物品[tp.窗口.作坊.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.名称=="落魂砂" then
					tp.窗口.作坊.物品[tp.窗口.作坊.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.数量=tp.窗口.作坊.物品[tp.窗口.作坊.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.数量-3 --:设置格子(nil,数据.剩余次数[i].序号)
					else
					tp.窗口.作坊.物品[tp.窗口.作坊.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.数量=tp.窗口.作坊.物品[tp.窗口.作坊.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.数量-1 --:设置格子(nil,数据.剩余次数[i].序号)
					end
					if tp.窗口.作坊.物品[tp.窗口.作坊.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.数量<=0 then
					   tp.窗口.作坊.物品[tp.窗口.作坊.格子[数据.剩余次数[i].序号+1].物品.记录编号]:置物品()
					end
				end
			end
		end
		if self.状态==1 then
			if 数据.事件=="装备" then
				if tp.窗口.作坊.格子[1].物品~=nil then
				    tp.窗口.作坊.格子[1].物品.炼化属性={}
				    tp.窗口.作坊.格子[1].物品.特技={}
				    tp.窗口.作坊.格子[1].物品.特技=数据.特技
				    for i=1,#self.新数据 do
				    	tp.窗口.作坊.格子[1].物品.炼化属性[i]={}
				    	tp.窗口.作坊.格子[1].物品.炼化属性[i].数值=self.新数据[i].数值
				    	tp.窗口.作坊.格子[1].物品.炼化属性[i].类型=self.新数据[i].类型
				    end
				end
			elseif 数据.事件=="佩饰" then
				if tp.窗口.作坊.格子[1].物品~=nil then
				    tp.窗口.作坊.格子[1].物品.基础属性={}
				    tp.窗口.作坊.格子[1].物品.附加属性={}
				    tp.窗口.作坊.格子[1].物品.属性要求={}
				    tp.窗口.作坊.格子[1].物品.基础属性=数据.新基础属性
				    tp.窗口.作坊.格子[1].物品.附加属性=数据.新附加属性
				    tp.窗口.作坊.格子[1].物品.属性要求=数据.属性要求
				    tp.窗口.作坊.格子[1].物品.等级要求=数据.等级要求
				end
			elseif 数据.事件=="护身符洗练"  or 数据.事件=="护身符炼化"  then
				if tp.窗口.作坊.格子[1].物品~=nil then
				    tp.窗口.作坊.格子[1].物品.基础属性={}
				    tp.窗口.作坊.格子[1].物品.附加属性={}
				    tp.窗口.作坊.格子[1].物品.品质=数据.品质
				    tp.窗口.作坊.格子[1].物品.基础属性=数据.新基础属性
				    tp.窗口.作坊.格子[1].物品.附加属性=数据.新附加属性
				   -- tp.窗口.作坊.格子[1].物品.属性要求=数据.属性要求
				   -- tp.窗口.作坊.格子[1].物品.等级要求=数据.等级要求
				end
			elseif 数据.事件=="炼器" then
				if tp.窗口.作坊.格子[1].物品~=nil then
				    tp.窗口.作坊.格子[1].物品.炼器属性={}
				    for i=1,#self.新数据 do
				    	tp.窗口.作坊.格子[1].物品.炼器属性[i]={}
				    	tp.窗口.作坊.格子[1].物品.炼器属性[i].数值=self.新数据[i].数值
				    	tp.窗口.作坊.格子[1].物品.炼器属性[i].类型=self.新数据[i].类型
				    end
				end
			end
		end
	elseif 数据.事件=="神兵" or 数据.事件=="神兵炼化2"or 数据.事件=="仙器"or 数据.事件=="锻造特技"  then
		if #数据.剩余次数~=0 then
		    self.剩余次数=数据.剩余次数[#数据.剩余次数].次数
		else
		    self.剩余次数=0
		    if tp.窗口.仙器炼化.操作状态=="仙器炼化" then
		        if tp.窗口.仙器炼化.格子[2].物品~=nil and tp.窗口.仙器炼化.格子[2].物品.仙器~=nil then
		            tp.窗口.仙器炼化.格子[2]:置物品()
		        end
		    end
		end

		for i=1,#数据.剩余次数 do
			if 数据.剩余次数~=nil and 数据.剩余次数[i].次数==0 then
			    tp.窗口.仙器炼化:设置格子(nil,数据.剩余次数[i].序号+1)
			else
				if tp.窗口.仙器炼化.格子[数据.剩余次数[i].序号+1].物品~=nil then
				    if tp.窗口.仙器炼化.物品[tp.窗口.仙器炼化.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品~=nil then
				    	tp.窗口.仙器炼化.物品[tp.窗口.仙器炼化.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.数量=tp.窗口.仙器炼化.物品[tp.窗口.仙器炼化.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.数量-1 --:设置格子(nil,数据.剩余次数[i].序号)
						if tp.窗口.仙器炼化.物品[tp.窗口.仙器炼化.格子[数据.剩余次数[i].序号+1].物品.记录编号].物品.数量<=0 then
							tp.窗口.仙器炼化.物品[tp.窗口.仙器炼化.格子[数据.剩余次数[i].序号+1].物品.记录编号]:置物品()
						end
					end
				end
			end
		end
		if self.状态==1 then
			if 数据.事件=="神兵"or 数据.事件=="仙器"or 数据.事件=="神兵炼化2"or 数据.事件=="锻造特技" then
				if tp.窗口.仙器炼化.格子[1].物品~=nil then
					if 数据.事件~="神兵炼化2" then
					    tp.窗口.仙器炼化.格子[1].物品.炼化属性={}
					    for i=1,#self.新数据 do
					    	tp.窗口.仙器炼化.格子[1].物品.炼化属性[i]={}
					    	tp.窗口.仙器炼化.格子[1].物品.炼化属性[i].数值=self.新数据[i].数值
					    	tp.窗口.仙器炼化.格子[1].物品.炼化属性[i].类型=self.新数据[i].类型
					    end
					else
						tp.窗口.仙器炼化.格子[1].物品.附加属性={}
					    for i=1,#self.新数据 do
					    	tp.窗口.仙器炼化.格子[1].物品.附加属性[i]={}
					    	tp.窗口.仙器炼化.格子[1].物品.附加属性[i].数值=self.新数据[i].数值
					    	tp.窗口.仙器炼化.格子[1].物品.附加属性[i].类型=self.新数据[i].类型
					    end
					end

				    tp.窗口.仙器炼化.格子[1].物品.特技={}
				    tp.窗口.仙器炼化.格子[1].物品.特技=数据.特技
				end
			end
		end

	end

--table.print(数据)
end

function 炼化结果面板:刷新原数据(数据)
	if 数据.事件=="替换特技" then
		if tp.窗口.仙器炼化.可视 then
		    if tp.窗口.仙器炼化.格子[1]~=nil and tp.窗口.仙器炼化.格子[1].物品~=nil then
		       tp.窗口.仙器炼化.格子[1].物品.特技=数据.特技
		    end
		end
		return
	end
	self.原数据=数据.旧属性
	if 数据.事件=="佩饰" then
	    self.原数据={}
	    for i=1,#数据.基础属性 do
	    	self.原数据[#self.原数据+1]=数据.基础属性[i]
	    end
	    for i=1,#数据.附加属性 do
	    	self.原数据[#self.原数据+1]=数据.附加属性[i]
	    end

	elseif 数据.事件=="护身符洗练" or 数据.事件=="护身符炼化" then
	    self.原数据={}
	    for i=1,#数据.基础属性 do
	    	self.原数据[#self.原数据+1]=数据.基础属性[i]
	    end
	    for i=1,#数据.附加属性 do
	    	self.原数据[#self.原数据+1]=数据.附加属性[i]
	    end
	end
	if 数据.事件=="装备" then
		if tp.窗口.作坊.格子[1].物品~=nil then
		    tp.窗口.作坊.格子[1].物品.炼化属性={}
		    for i=1,#self.原数据 do
		    	tp.窗口.作坊.格子[1].物品.炼化属性[i]={}
		    	tp.窗口.作坊.格子[1].物品.炼化属性[i].数值=self.原数据[i].数值
		    	tp.窗口.作坊.格子[1].物品.炼化属性[i].类型=self.原数据[i].类型
		    end
		end
		if 数据.特技~=nil then
		   if tp.窗口.作坊.格子[1].物品~=nil then
			   	if tp.窗口.作坊.格子[1].物品.特技==nil then
			   	   tp.窗口.作坊.格子[1].物品.特技={}
			   	end
			  tp.窗口.作坊.格子[1].物品.特技 =数据.特技
		   end
		end
	elseif 数据.事件=="佩饰" then
		if tp.窗口.作坊.格子[1].物品~=nil then
		    tp.窗口.作坊.格子[1].物品.基础属性={}
		    tp.窗口.作坊.格子[1].物品.附加属性={}
		    tp.窗口.作坊.格子[1].物品.属性要求={}
		    for i=1,#数据.基础属性 do
		    	tp.窗口.作坊.格子[1].物品.基础属性[i]=数据.基础属性[i]
		    end
		    for i=1,#数据.附加属性 do
		    	tp.窗口.作坊.格子[1].物品.附加属性[i]=数据.附加属性[i]
		    end
			tp.窗口.作坊.格子[1].物品.属性要求=数据.属性要求

		end
	elseif 数据.事件=="护身符洗练" or 数据.事件=="护身符炼化" then
		if tp.窗口.作坊.格子[1].物品~=nil then
		    tp.窗口.作坊.格子[1].物品.基础属性={}
		    tp.窗口.作坊.格子[1].物品.附加属性={}
		    tp.窗口.作坊.格子[1].物品.品质=数据.品质
		    for i=1,#数据.基础属性 do
		    	tp.窗口.作坊.格子[1].物品.基础属性[i]=数据.基础属性[i]
		    end
		    for i=1,#数据.附加属性 do
		    	tp.窗口.作坊.格子[1].物品.附加属性[i]=数据.附加属性[i]
		    end
		end
	elseif 数据.事件=="炼器" then
		if tp.窗口.作坊.格子[1].物品~=nil then
		    tp.窗口.作坊.格子[1].物品.炼器属性={}
		    for i=1,#self.原数据 do
		    	tp.窗口.作坊.格子[1].物品.炼器属性[i]={}
		    	tp.窗口.作坊.格子[1].物品.炼器属性[i].数值=self.原数据[i].数值
		    	tp.窗口.作坊.格子[1].物品.炼器属性[i].类型=self.原数据[i].类型
		    end
		end
	elseif 数据.事件=="神兵" or 数据.事件=="仙器" then
		if tp.窗口.仙器炼化.格子[1].物品~=nil then
		    tp.窗口.仙器炼化.格子[1].物品.炼化属性={}
		    for i=1,#self.原数据 do
		    	tp.窗口.仙器炼化.格子[1].物品.炼化属性[i]={}
		    	tp.窗口.仙器炼化.格子[1].物品.炼化属性[i].数值=self.原数据[i].数值
		    	tp.窗口.仙器炼化.格子[1].物品.炼化属性[i].类型=self.原数据[i].类型
		    end
		end
		if 数据.特技~=nil then
		   if tp.窗口.仙器炼化.格子[1].物品~=nil then
			   	if tp.窗口.仙器炼化.格子[1].物品.特技==nil then
			   	   tp.窗口.仙器炼化.格子[1].物品.特技={}
			   	end
			  tp.窗口.仙器炼化.格子[1].物品.特技 =数据.特技
		   end
		end
	elseif 数据.事件=="神兵炼化2" then
		if tp.窗口.仙器炼化.格子[1].物品~=nil then
		    tp.窗口.仙器炼化.格子[1].物品.附加属性={}
		    for i=1,#self.原数据 do
		    	tp.窗口.仙器炼化.格子[1].物品.附加属性[i]={}
		    	tp.窗口.仙器炼化.格子[1].物品.附加属性[i].数值=self.原数据[i].数值
		    	tp.窗口.仙器炼化.格子[1].物品.附加属性[i].类型=self.原数据[i].类型
		    end
		end
		if 数据.特技~=nil then
		   if tp.窗口.仙器炼化.格子[1].物品~=nil then
			   	if tp.窗口.仙器炼化.格子[1].物品.特技==nil then
			   	   tp.窗口.仙器炼化.格子[1].物品.特技={}
			   	end
			  tp.窗口.仙器炼化.格子[1].物品.特技 =数据.特技
		   end
		end


	end




end

function 炼化结果面板:显示(dt,x,y)
	if not self.可视 then
	    return
	end
	self.焦点 = false
	if self.状态==1 then--单
		self.资源组[1]:显示(self.x,self.y)
		self.资源组[5]:更新(x,y)
		self.资源组[10]:更新(x,y)
		self.资源组[6]:更新(x,y,self.开关~=true)
		self.资源组[5]:显示(self.x+232,self.y+2)
		self.资源组[6]:显示(self.x+93,self.y+293)
		self.资源组[10]:显示(self.x+28-5,self.y+299,true,nil,nil,self.滚动开关 ==false,2)
		zts:置颜色(0xFFBBA54B):显示(self.x+28+10,self.y+299,"跳过动画")
		--print("剩余炼化次数"..self:计算剩余炼化次数())
		if self.开关 then
			self.计时=self.计时+1
			self.计时2=self.计时2+1
			if self.计时==3 then
				self.动态数据={}
				for i=1,6 do
				local hh = 取随机数(1,#武器炼化范围)
				self.动态数据[#self.动态数据+1]={}
				self.动态数据[#self.动态数据].类型=武器炼化范围[hh].名称
				self.动态数据[#self.动态数据].数值=武器炼化范围[hh].上限
				end
				self.计时=0
			end
			for i=1,6 do
				self.资源组[3]:显示(self.x+35,self.y+47+26+i*29)
				if self.动态数据[i]~=nil then
					zts:显示(self.x+40,self.y+56+25+i*29,self.动态数据[i].类型)
					if 取数值类型(self.动态数据[i].类型) then
					zts2:显示(self.x+177,self.y+54+25+i*29,"+"..self.动态数据[i].数值)
					else
					zts2:显示(self.x+177,self.y+54+25+i*29,"+"..self.动态数据[i].数值.."%")
					end
				end
			end
			if self.计时2==120 then
				self.计时=0
			    self.计时2=0
			    self.开关=false
			end
		else
			self.资源组[7]:更新(x,y)
			self.资源组[7]:显示(self.x+156,self.y+37)
			zts:置颜色(0xFFBBA54B):显示(self.x+32,self.y+31,"使用当前炼化材料，\n你还可以炼化"..self.剩余次数.."次！")
			--zts:置颜色(0xFFBBA54B):显示(self.x+60,self.y+31,self.剩余次数.."次！")
			zts:置颜色(白色)
			for i=1,#self.新数据 do
				self.资源组[3]:显示(self.x+35,self.y+47+26+i*29)
				if self.新数据[i]~=nil then
				zts:置颜色(绿色):显示(self.x+40,self.y+56+25+i*29,self.新数据[i].类型)
				if 取数值类型(self.新数据[i].类型) then
					zts2:置颜色(绿色):显示(self.x+177,self.y+54+25+i*29,"+"..self.新数据[i].数值)
					else
					zts2:置颜色(绿色):显示(self.x+177,self.y+54+25+i*29,"+"..self.新数据[i].数值.."%")
					end
					zts:置颜色(白色)
					zts2:置颜色(白色)
				end
			end
			if self.特技~=nil then
				if self.特技[1]~=nil then
					zts2:显示(self.x+39,self.y+239,"特技:"..self.特技[1])
				end
				if self.特技[2]~=nil then
					zts2:显示(self.x+39,self.y+239+15,"特技:"..self.特技[2])
				end
			end
			if self.资源组[7]:事件判断() then
				if self.剩余次数>0 then
					if self.事件=="装备" then
						local 符合 = true
						for i=1,6 do
							if tp.窗口.作坊.格子[i].物品==nil then
							    符合 = false
							end
						end
						if 符合 == true then
							if self.特技~=nil and #self.特技>=1 then
								local 事件 = function()
									发送数据(4529,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,材料格子=tp.窗口.作坊.格子[2].物品.记录编号,保留=tp.窗口.作坊.保留属性})
								return
								end
								tp.窗口.文本栏:载入("目前属性比较优质，确定再次炼化么？#55",nil,true,事件)
							else
								发送数据(4529,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,材料格子=tp.窗口.作坊.格子[2].物品.记录编号,保留=tp.窗口.作坊.保留属性})
								self:打开()
							   	return
							end




					   		--发送数据(4501,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,保留属性=tp.窗口.作坊.保留属性,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号,材料3=tp.窗口.作坊.格子[4].物品.记录编号,材料4=tp.窗口.作坊.格子[5].物品.记录编号,材料5=tp.窗口.作坊.格子[6].物品.记录编号,材料5=tp.窗口.作坊.格子[6].物品.记录编号,作坊=tp.窗口.作坊.按钮组[tp.窗口.作坊.选中作坊].分组})
					   	end
					   	-- self:打开()
					   	-- return
					elseif self.事件=="佩饰" then
						local 符合 = true
						for i=1,6 do
							if tp.窗口.作坊.格子[i].物品==nil then
							    符合 = false
							end
						end
						if 符合 == true then
					   		发送数据(4508,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,保留属性=tp.窗口.作坊.保留属性,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号,材料3=tp.窗口.作坊.格子[4].物品.记录编号,材料4=tp.窗口.作坊.格子[5].物品.记录编号,材料5=tp.窗口.作坊.格子[6].物品.记录编号,作坊=1})
					   	end
					   	self:打开()
					   	return
					elseif self.事件=="护身符炼化" then
						local 符合 = true
						for i=1,6 do
							if tp.窗口.作坊.格子[i].物品==nil then
							    符合 = false
							end
						end
						if 符合 == true then
					   		发送数据(4519,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,保留属性=tp.窗口.作坊.保留属性,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号,材料3=tp.窗口.作坊.格子[4].物品.记录编号,材料4=tp.窗口.作坊.格子[5].物品.记录编号,材料5=tp.窗口.作坊.格子[6].物品.记录编号,作坊=1})
					   	end
					   	self:打开()
					   	return
					elseif self.事件=="护身符洗练" then
						local 符合 = true
						for i=1,3 do
							if tp.窗口.作坊.格子[i].物品==nil then
							    符合 = false
							end
						end
						if 符合 == true then
					   		发送数据(4516,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号})
					   	end
					   	self:打开()
					   	return
					elseif self.事件=="炼器" then
						local cf = 0
						if tp.窗口.作坊.格子[1].物品~=nil and tp.窗口.作坊.格子[1].物品.炼器属性~=nil then
							for n=1,#tp.窗口.作坊.格子[1].物品.炼器属性 do
								for i=1,#tp.窗口.作坊.格子[1].物品.炼器属性 do
									if n~=i and tp.窗口.作坊.格子[1].物品.炼器属性[n].类型 == tp.窗口.作坊.格子[1].物品.炼器属性[i].类型 then
									    cf=cf+1
									end

								end
							end
						end
						if cf==0 then
							if tp.窗口.作坊.格子[1].物品~=nil and tp.窗口.作坊.格子[2].物品~=nil and tp.窗口.作坊.格子[3].物品~=nil  then
						   	发送数据(4513,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号,作坊=7})
						   	elseif tp.窗口.作坊.格子[1].物品~=nil and tp.窗口.作坊.格子[2].物品~=nil  then
						   	发送数据(4513,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,材料1=tp.窗口.作坊.格子[2].物品.记录编号,作坊=7})

							end
						   	self:打开()
						   	return
						else
							tp.提示:写入("#Y/当前有一条以上的重复属性！确定继续炼化请点击确定按钮！")
						end
					elseif self.事件=="神兵" then
						if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[2].物品~=nil  then
						发送数据(4506,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
						end
						self:打开()
					   	return
					elseif self.事件=="神兵炼化2" then




						if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[2].物品~=nil  then
							if self.特技~=nil and #self.特技>=1 then
								local 事件 = function()
									发送数据(4528,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								return
								end
								tp.窗口.文本栏:载入("目前属性比较优质，确定再次炼化么？#55",nil,true,事件)
							else
								发送数据(4528,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
				   				self:打开()
					   			return
							end
						end
					elseif self.事件=="仙器" then
						if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[2].物品~=nil  then
							if self.特技~=nil and #self.特技>=1 then
								local 事件 = function()
									发送数据(4505,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								return
								end
								tp.窗口.文本栏:载入("目前属性比较优质，确定再次炼化么？#55",nil,true,事件)
							else
								发送数据(4505,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								self:打开()
							   	return
							end
						end

					elseif self.事件=="锻造特技" then
						if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[2].物品~=nil  then
							if self.特技~=nil and #self.特技>1 then
								local 事件 = function()
									发送数据(4529,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								return
								end
								tp.窗口.文本栏:载入("目前属性比较优质，确定再次炼化么？#55",nil,true,事件)
							else
								发送数据(4529,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								self:打开()
							   	return
							end
						end



					end
				end
			elseif self.资源组[5]:事件判断() then
				if not self.开关 then
				self:打开()
				end
			elseif self.资源组[6]:事件判断() then
				if not self.开关 then
				self:打开()
				end
			elseif self.资源组[10]:事件判断() then
				if self.滚动开关==false then
				    self.滚动开关=true
				else
					self.滚动开关=false
				end
			end
		end
	elseif self.状态==2 then--双
    	self.资源组[2]:显示(self.x,self.y)
    	self.资源组[5]:更新(x,y)
    	self.资源组[10]:更新(x,y)
    	self.资源组[5]:显示(self.x+439,self.y+2)
    	self.资源组[10]:显示(self.x+206,self.y+282,true,nil,nil,self.滚动开关 ==false,2)
		zts:置颜色(0xFFBBA54B):显示(self.x+206+15,self.y+282,"跳过动画")
		self.资源组[7]:更新(x,y,self.开关~=true)
		self.资源组[7]:显示(self.x+324,self.y+29)
		--zts:置颜色(0xFFBBA54B)
		if self.开关 then
			self.计时=self.计时+1
			self.计时2=self.计时2+1
			if self.计时==3 then
				self.动态数据={}
				for i=1,6 do
				local hh = 取随机数(1,#武器炼化范围)
				self.动态数据[#self.动态数据+1]={}
				self.动态数据[#self.动态数据].类型=武器炼化范围[hh].名称
				self.动态数据[#self.动态数据].数值=武器炼化范围[hh].上限
				end
				self.计时=0
			end
			for i=1,6 do
				self.资源组[3]:显示(self.x+45+201,self.y+55+i*29)
				self.资源组[3]:显示(self.x+36,self.y+55+i*29)
				if self.动态数据[i]~=nil then
					zts:显示(self.x+48+201,self.y+56+7+i*29,self.动态数据[i].类型)
					zts:显示(self.x+39,self.y+56+7+i*29,self.动态数据[i].类型)
					if 取数值类型(self.动态数据[i].类型) then
					zts2:显示(self.x+185+201,self.y+54+6+i*29,"+"..self.动态数据[i].数值)
					zts2:显示(self.x+176,self.y+54+6+i*29,"+"..self.动态数据[i].数值)
					else
					zts2:显示(self.x+185+201,self.y+54+6+i*29,"+"..self.动态数据[i].数值.."%")
					zts2:显示(self.x+176,self.y+54+6+i*29,"+"..self.动态数据[i].数值.."%")
					end
				end
			end
			if self.计时2==120 then
				self.计时=0
			    self.计时2=0
			    self.开关=false
			end
		else
			local 麻烦 = 2
			if self.事件=="装备" or self.事件=="仙器" or self.事件=="神兵"or self.事件=="神兵炼化2"  then
				for i=2,#self.新数据 do
					self.资源组[3]:显示(self.x+45+201,self.y+55+(i-1)*29)
					if self.新数据[i]~=nil then
						zts:置颜色(绿色):显示(self.x+48+201,self.y+56+7+(i-1)*29,self.新数据[i].类型)
						if 取数值类型(self.新数据[i].类型) then
						zts2:置颜色(绿色):显示(self.x+185+201,self.y+54+6+(i-1)*29,"+"..self.新数据[i].数值)
						else
						zts2:置颜色(绿色):显示(self.x+185+201,self.y+54+6+(i-1)*29,"+"..self.新数据[i].数值.."%")
						end
						zts:置颜色(白色)
						zts2:置颜色(白色)
					end
				end

			else
				for i=1,#self.新数据 do
					self.资源组[3]:显示(self.x+45+201,self.y+55+i*29)
					if self.新数据[i]~=nil then
						zts:置颜色(绿色):显示(self.x+48+201,self.y+56+7+i*29,self.新数据[i].类型)
						if 取数值类型(self.新数据[i].类型) then
						zts2:置颜色(绿色):显示(self.x+185+201,self.y+54+6+i*29,"+"..self.新数据[i].数值)
						else
						zts2:置颜色(绿色):显示(self.x+185+201,self.y+54+6+i*29,"+"..self.新数据[i].数值.."%")
						end
						zts:置颜色(白色)
						zts2:置颜色(白色)
					end
				end
				if self.属性要求~=nil then
				    zts:显示(self.x+253,self.y+243,"属性要求:"..self.属性要求.类型..self.属性要求.数值)
				   -- print(x-self.x,y-self.y)
				end
			end
			if self.特技~=nil then
				if self.特技[1]~=nil then
					zts2:显示(self.x+48+201,self.y+225,"特技:"..self.特技[1])
				end
				if self.特技[2]~=nil then
					zts2:显示(self.x+48+201,self.y+225+15,"特技:"..self.特技[2])
				end
			end

			for k=1,#self.原数据 do
				self.资源组[3]:显示(self.x+36,self.y+55+k*29)
				if self.原数据[k]~=nil then
					zts:置颜色(绿色):显示(self.x+39,self.y+56+7+k*29,self.原数据[k].类型)
					if 取数值类型(self.原数据[k].类型) then
					zts2:置颜色(绿色):显示(self.x+176,self.y+54+6+k*29,"+"..self.原数据[k].数值)
					else
					zts2:置颜色(绿色):显示(self.x+176,self.y+54+6+k*29,"+"..self.原数据[k].数值.."%")
					end
					zts:置颜色(白色)
					zts2:置颜色(白色)
				end
			end
			if self.事件=="装备" then
				if tp.窗口.作坊.格子[1].物品~=nil and tp.窗口.作坊.格子[1].物品.特技~=nil then
					if tp.窗口.作坊.格子[1].物品.特技[1]~=nil then
						zts2:显示(self.x+39,self.y+225,"特技:"..tp.窗口.作坊.格子[1].物品.特技[1])
					end
					if tp.窗口.作坊.格子[1].物品.特技[2]~=nil then
						zts2:显示(self.x+39,self.y+225+15,"特技:"..tp.窗口.作坊.格子[1].物品.特技[2])
					end
				end
			elseif self.事件=="仙器" or self.事件=="锻造特技"or self.事件=="神兵炼化2" then
				if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[1].物品.特技~=nil then
					if tp.窗口.仙器炼化.格子[1].物品.特技[1]~=nil then
						zts2:显示(self.x+39,self.y+225,"特技:"..tp.窗口.仙器炼化.格子[1].物品.特技[1])
					end
					if tp.窗口.仙器炼化.格子[1].物品.特技[2]~=nil then
						zts2:显示(self.x+39,self.y+225+15,"特技:"..tp.窗口.仙器炼化.格子[1].物品.特技[2])
					end
				end
			end


			zts:置颜色(0xFFBBA54B):显示(self.x+60,self.y+31,"使用当前炼化材料，你还可以炼化"..self.剩余次数.."次！")
			--zts:置颜色(0xFFBBA54B):显示(self.x+60,self.y+31,self.剩余次数.."次！")
			zts:置颜色(白色)
			if self.资源组[7]:事件判断() then
				if self.剩余次数>0 then
					if self.事件=="装备" then
						local 符合 = true
						for i=1,6 do
							if tp.窗口.作坊.格子[i].物品==nil then
							    符合 = false
							end
						end
						if 符合 == true then
							if self.特技~=nil and #self.特技>=1 then
								local 事件 = function()
						   		发送数据(4501,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,保留属性=tp.窗口.作坊.保留属性,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号,材料3=tp.窗口.作坊.格子[4].物品.记录编号,材料4=tp.窗口.作坊.格子[5].物品.记录编号,材料5=tp.窗口.作坊.格子[6].物品.记录编号,作坊=1})
								return
								end
								tp.窗口.文本栏:载入("目前属性比较优质，确定再次炼化么？#55",nil,true,事件)
							else
						   		发送数据(4501,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,保留属性=tp.窗口.作坊.保留属性,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号,材料3=tp.窗口.作坊.格子[4].物品.记录编号,材料4=tp.窗口.作坊.格子[5].物品.记录编号,材料5=tp.窗口.作坊.格子[6].物品.记录编号,作坊=1})
				   				self:打开()
					   			return
							end
					   	end

					elseif self.事件=="佩饰" then
						local 符合 = true
						for i=1,6 do
							if tp.窗口.作坊.格子[i].物品==nil then
							    符合 = false
							end
						end
						if 符合 == true then
					   		发送数据(4508,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,保留属性=tp.窗口.作坊.保留属性,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号,材料3=tp.窗口.作坊.格子[4].物品.记录编号,材料4=tp.窗口.作坊.格子[5].物品.记录编号,材料5=tp.窗口.作坊.格子[6].物品.记录编号,作坊=1})
					   	end
					   	self:打开()
					   	return
					elseif self.事件=="炼器" then
						if tp.窗口.作坊.格子[1].物品~=nil and tp.窗口.作坊.格子[2].物品~=nil and tp.窗口.作坊.格子[3].物品~=nil then
					   		发送数据(4513,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,材料1=tp.窗口.作坊.格子[2].物品.记录编号,材料2=tp.窗口.作坊.格子[3].物品.记录编号,作坊=7})
					   	elseif tp.窗口.作坊.格子[1].物品~=nil and tp.窗口.作坊.格子[2].物品~=nil  then
						   	发送数据(4513,{装备格子=tp.窗口.作坊.格子[1].物品.记录编号,材料1=tp.窗口.作坊.格子[2].物品.记录编号,作坊=7})

						end
			   				self:打开()
				   			return

					elseif self.事件=="神兵" then
						if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[2].物品~=nil  then
						发送数据(4506,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
						end
						self:打开()
					   	return
					elseif self.事件=="神兵炼化2" then
						if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[2].物品~=nil  then
							if self.特技~=nil and #self.特技>=1 then
								local 事件 = function()
									发送数据(4528,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								return
								end
								tp.窗口.文本栏:载入("目前属性比较优质，确定再次炼化么？#55",nil,true,事件)
							else
								发送数据(4528,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
				   				self:打开()
					   			return
							end
						end
					elseif self.事件=="仙器" then
						if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[2].物品~=nil  then
							if self.特技~=nil and #self.特技>=1 then
								local 事件 = function()
									发送数据(4505,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								return
								end
								tp.窗口.文本栏:载入("目前属性比较优质，确定再次炼化么？#55",nil,true,事件)
							else
								发送数据(4505,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								self:打开()
							   	return
							end
						end

					elseif self.事件=="锻造特技" then
						if tp.窗口.仙器炼化.格子[1].物品~=nil and tp.窗口.仙器炼化.格子[2].物品~=nil  then
							if self.特技~=nil and #self.特技>=1 then
								local 事件 = function()
									发送数据(4529,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								return
								end
								tp.窗口.文本栏:载入("目前属性比较优质，确定再次炼化么？#55",nil,true,事件)
							else
								发送数据(4529,{装备格子=tp.窗口.仙器炼化.格子[1].物品.记录编号,材料格子=tp.窗口.仙器炼化.格子[2].物品.记录编号,保留=tp.窗口.仙器炼化.保留属性})
								self:打开()
							   	return
							end
						end
					end
				end
			end
		end

		self.资源组[8]:更新(x,y,self.开关~=true)
		self.资源组[9]:更新(x,y,self.开关~=true)
		self.资源组[8]:显示(self.x+73,self.y+275)
		self.资源组[9]:显示(self.x+285,self.y+275)
		if self.资源组[8]:事件判断() then
			self:打开()
		elseif self.资源组[9]:事件判断() then
			   发送数据(4502,{事件=self.事件})
		elseif self.资源组[5]:事件判断() then
			if not self.开关 then
			self:打开()
			end
		elseif self.资源组[10]:事件判断() then
			if self.滚动开关==false then
			    self.滚动开关=true
			else
				self.滚动开关=false
			end
		end


	end
--print(x-self.x,y-self.y)
end
function 炼化结果面板:检查点(x,y)
	if self.状态==1 then
		if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
			return true
		end
	elseif self.状态==2 then
		if self.资源组 ~= nil and self.资源组[2]:是否选中(x,y)  then
			return true
		end
	end

end

function 炼化结果面板:初始移动(x,y)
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

function 炼化结果面板:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 炼化结果面板
