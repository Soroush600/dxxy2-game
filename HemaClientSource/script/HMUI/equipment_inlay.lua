-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:04
local 装备镶嵌 = class()
local insert = table.insert
local tp
local zt,zts,zts1
function 装备镶嵌:初始化(根)
	self.ID = 62
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "装备镶嵌"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.装备开始=0
	self.宝石开始=0
	self.装备选中=0
	self.宝石选中=0
	self.宝石数量=0
	self.装备数量=0
	self.宝石x组={305,362,420}--305-79--362--420
	self.当前宝石={}
	tp = 根
	zt=tp.字体表.普通字体
	zts = tp.字体表.道具数量
	zts1 = tp.字体表.大话字体2
end

function 装备镶嵌:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self.宝石数量=0
		self.装备数量=0
		self.装备开始=0
		self.宝石开始=0
		self.装备选中=0
		self.宝石选中=0
		self.当前宝石={}
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间

	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 装备镶嵌:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('hmui.wdf',"网易WDF动画",0x00000154),--底图
	[2]=资源:载入('hmui.wdf',"网易WDF动画",0x00000153),--双孔底图
	[3]=资源:载入('hmui.wdf',"网易WDF动画",0x00000155),--装备列表底图
	[4]=资源:载入('hmui.wdf',"网易WDF动画",0x00000156),--装备列表宝石底图
	[5]=资源:载入('hmui.wdf',"网易WDF动画",0x00000157),--选中底图
	[6] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[7]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--装备列表上返
	[8]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--装备列表下返
	[9]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--宝石上返
	[10]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--宝石下返
	[11]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"打造"),
	[12] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"拆除"),
	[13] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"拆除"),
	[14] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"拆除"),

	}
	self.宝石图标组={
        赤焰石=资源:载入('item.wdf',"网易WDF动画",0x00003650),
        紫烟石=资源:载入('item.wdf',"网易WDF动画",0x00003771),
        孔雀石=资源:载入('item.wdf',"网易WDF动画",0x00003659),
        落星石=资源:载入('item.wdf',"网易WDF动画",0x00003665),
        沐阳石=资源:载入('item.wdf',"网易WDF动画",0x00003668),
        芙蓉石=资源:载入('item.wdf',"网易WDF动画",0x00003653),
        寒山石=资源:载入('item.wdf',"网易WDF动画",0x00003656),
        琉璃石=资源:载入('item.wdf',"网易WDF动画",0x00003662),
	}

	for k=6,6 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[11]:置偏移(3,-3)
	self.资源组[12]:置偏移(-4,-1)
	self.资源组[13]:置偏移(-4,-1)
	self.资源组[14]:置偏移(-4,-1)
	local 格子 = tp._物品格子
	self.宝石 = {}
	for i=1,24 do
	self.宝石[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	self.装备 = {}
	for i=1,24 do
	self.装备[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end



	self:刷新装备列表()

end
function 装备镶嵌:取是否装备(分类)
	if 分类==2 or 分类==3 or 分类==4 or 分类==6 or 分类==8  then
	   return true
	end
	return false
end
function 装备镶嵌:被动刷新()
	self:刷新装备列表()
	if self.装备选中~=0 then
	   self:刷新宝石列表(self.装备[self.装备选中].物品.分类)
	   self:刷新当前宝石(self.装备[self.装备选中].物品)
	end
end
function 装备镶嵌:取装备种类(分类)
	local 分类表 = {
	[2]="帽子",
	[3]="武器",
	[4]="衣服",
	[6]="鞋子",
	[8]="项链",
	}
	return 分类表[分类]
end
function 装备镶嵌:刷新装备列表()


	--分类 // 1披风 2帽子 3武器 4衣服 5挂坠 6鞋子 7面具 8项链 9戒指 10腰带 11护符
	for i=1,24 do
		self.装备[i]:置物品()
		self.宝石[i]:置物品()
	end
	self.装备数量=0
	for i=1,96 do
		if tp.道具列表[i]~=nil and tp.道具列表[i].总类==2  and self:取是否装备(tp.道具列表[i].分类) and self.装备数量<24 then
			self.装备数量=self.装备数量+1
			self.装备[self.装备数量]:置物品(tp.道具列表[i])
			self.装备[self.装备数量].物品.记录编号=i
		end
	end
	if self.装备[self.装备选中]==nil or self.装备[self.装备选中].物品==nil then
		self.装备开始=0
		self.装备选中=0
	end
end
function 装备镶嵌:取是否可镶嵌(装备分类,宝石名称)
	--分类 // 1披风 2帽子 3武器 4衣服 5挂坠 6鞋子 7面具 8项链 9戒指 10腰带 11护符
	if 装备分类==2 then--2帽子
		if 宝石名称=="落星石" or 宝石名称=="芙蓉石"  then
			return true
		end
	elseif 装备分类==3 then--2武器
		if 宝石名称=="赤焰石" or 宝石名称=="紫烟石" or 宝石名称=="孔雀石"    then
			return true
		end
	elseif 装备分类==4 then--2衣服
		if 宝石名称=="落星石" or 宝石名称=="沐阳石"  then
			return true
		end
	elseif 装备分类==6 then--2鞋子
		if 宝石名称=="琉璃石" or 宝石名称=="寒山石"  then
			return true
		end
	elseif 装备分类==8 then--2项链
		if 宝石名称=="沐阳石" or 宝石名称=="芙蓉石"  then
			return true
		end
	end
	return false
end
function 装备镶嵌:刷新宝石列表(分类)
	self.宝石开始=0
	self.宝石选中=0
	for i=1,24 do
		self.宝石[i]:置物品()
	end
	self.宝石数量=0
	for i=1,96 do
		if tp.道具列表[i]~=nil and tp.道具列表[i].总类==7  and self:取是否可镶嵌(分类,tp.道具列表[i].名称) and self.宝石数量<24 then
			self.宝石数量=self.宝石数量+1
			self.宝石[self.宝石数量]:置物品(tp.道具列表[i])
			self.宝石[self.宝石数量].物品.记录编号=i
		end
	end
end
function 装备镶嵌:刷新当前宝石(item)
	self.当前宝石={}
	if item.宝石镶嵌~=nil then
		for i=1,#item.宝石镶嵌 do
			local zy = 引擎.取大话物品(item.宝石镶嵌[i].名称)
			self.当前宝石[i]=item.宝石镶嵌[i]
			self.当前宝石[i].介绍=zy[1]
			self.当前宝石[i].总类=zy[2]
			self.当前宝石[i].分类=zy[3]
			self.当前宝石[i].资源=zy[11]
			self.当前宝石[i].大模型资源=zy[13]
			self.当前宝石[i].小模型资源=zy[12]
			self.当前宝石[i].图标=tp.资源:载入(zy[11],"网易WDF动画",zy[12])
		end

	end






end
function 装备镶嵌:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[9]:更新(x,y)
	self.资源组[10]:更新(x,y)
	self.资源组[11]:更新(x,y)
	self.资源组[6]:显示(self.x+501,self.y-1)--x=地图宽度-25
	self.资源组[7]:显示(self.x+184,self.y+58)--184-58-338--479-294-329
	self.资源组[8]:显示(self.x+184,self.y+338)
	self.资源组[9]:显示(self.x+479,self.y+294)
	self.资源组[10]:显示(self.x+479,self.y+329)
	self.资源组[11]:显示(self.x+325,self.y+252,nil,3)
	if self.资源组[7]:事件判断() then
	    if self.装备开始>0 then
	       self.装备开始=self.装备开始-1
	    end
	elseif self.资源组[8]:事件判断() then
	    if self.装备开始<self.装备数量-4 then
	       self.装备开始=self.装备开始+1
	    end
	end


	local p = self.装备开始
	for i=1,4 do
		p=p+1
		if self.装备[p]~=nil and self.装备[p].物品~=nil then
			self.资源组[3]:显示(self.x+31,self.y+63+73*i-73)
			if self.资源组[3]:是否选中(x,y) then
			    if 引擎.鼠标弹起(左键) then
			    	if self.装备选中==p then
						self.装备选中=0
						self:刷新宝石列表(0)
			    	else
			    		self.装备选中=p
			    		self:刷新宝石列表(self.装备[p].物品.分类)
			    		self:刷新当前宝石(self.装备[p].物品)
			    	end
			    end
			end
			self.装备[p]:置坐标(self.x+42,self.y+70+73*i-73)
			self.装备[p]:显示(dt,x,y,self.鼠标)
			local ks = 2
			local jg = 31
			if self.装备[p].物品.分类==3 then
				ks=3
				jg = 27
			end
			for n=1,ks do
				self.资源组[4]:显示(self.x+97+n*jg-jg,self.y+94+73*i-73)
				if self.装备[p].物品.宝石镶嵌~=nil and self.装备[p].物品.宝石镶嵌[n]~=nil then
					local mc = self.装备[p].物品.宝石镶嵌[n].名称
					self.宝石图标组[mc]:置拉伸(self.x+97+n*jg-jg,self.y+94+73*i-73,self.x+97+n*jg-jg+30,self.y+94+73*i-73+30)
				    self.宝石图标组[mc]:显示(self.x+97+n*jg-jg,self.y+94+73*i-73)
				end
			end
			zts1:显示(self.x+102,self.y+75+73*i-73,self:取装备种类(self.装备[p].物品.分类))
			if self.装备选中==p then
			   self.资源组[5]:显示(self.x+30,self.y+58+73*i-73)
			end
		   	if self.装备[p].焦点 and not tp.消息栏焦点 then
		   		tp.提示:道具行囊(x,y,self.装备[p].物品)
			end
			-- if self.装备[p].物品 then
			--     --do
			-- end


		end
	end
	local 消耗银两 = 0
	local 宝石精华 = 0
	if self.装备选中~=0 and self.装备[self.装备选中]~=nil and self.装备[self.装备选中].物品~=nil then
		if self.装备[self.装备选中].物品.分类~=3 then
		   self.资源组[2]:显示(self.x+222,self.y+70)
		end


		self.装备[self.装备选中]:置坐标(self.x+236,self.y+81)
		self.装备[self.装备选中]:显示(dt,x,y,self.鼠标)
		for k=1,#self.当前宝石 do
			self.当前宝石[k].图标:显示(self.x+305+k*57-57,self.y+80)
			zts:显示(self.x+308+k*57-57,self.y+83,self.当前宝石[k].等级.."级")
			if self.当前宝石[k].图标:是否选中(x,y) then
			    tp.提示:道具行囊(x,y,self.当前宝石[k],nil,nil,nil,1)
			end
			self.资源组[11+k]:更新(x,y)
			self.资源组[11+k]:显示(self.x+313+k*57-57,self.y+130,nil,4)
			if self.资源组[11+k]:事件判断() then
			   发送数据(4524,{宝石位置=k,装备格子=self.装备[self.装备选中].物品.记录编号})
			end
		end
		local o = self.宝石开始
		for i=1,5 do
			o=o+1
			if self.宝石[o]~=nil and self.宝石[o].物品~=nil then
				local zb = 1
				if self.装备[self.装备选中].物品.宝石镶嵌~=nil then
				   zb=#self.装备[self.装备选中].物品.宝石镶嵌+1
				end
				if self.宝石选中==o then
					self.宝石[o]:置坐标(self.x+self.宝石x组[zb],self.y+79)--305-79--362--420
				else
					self.宝石[o]:置坐标(self.x+222+i*51-51,self.y+295)
				end

				self.宝石[o]:显示(dt,x,y,self.鼠标,1)
			   	if self.宝石[o].焦点 and not tp.消息栏焦点 then
			   		tp.提示:道具行囊(x,y,self.宝石[o].物品)
			   		if 引擎.鼠标弹起(左键) then
			   			if self.装备[self.装备选中].物品.分类~=3 then
			   				if zb<=2  then
						    	if  self.宝石选中==o then
									self.宝石选中=0
						    	else
						    		self.宝石选中=o
						    	end
					    	end
			   			else
			   				if zb<=3  then
						    	if  self.宝石选中==o then
									self.宝石选中=0
						    	else
						    		self.宝石选中=o
						    	end
					    	end
			   			end
			   		end
				end
			end
		end
		if self.宝石选中~=0 and self.宝石[self.宝石选中]~=nil and self.宝石[self.宝石选中].物品~=nil then
			消耗银两=self.宝石[self.宝石选中].物品.等级*1000000
			宝石精华=self.宝石[self.宝石选中].物品.等级*10
		end


		if self.资源组[11]:事件判断() then
			if self.宝石选中~=0 and self.装备选中~=0 then
			   发送数据(4523,{宝石格子=self.宝石[self.宝石选中].物品.记录编号,装备格子=self.装备[self.装备选中].物品.记录编号})
			   self.宝石选中=0
			else
				tp.提示:写入("#Y/请先选择宝石和装备后再进行镶嵌。")
			end
		end
		if self.资源组[9]:事件判断() then
		    if self.宝石开始>0 then
		       self.宝石开始=self.宝石开始-1
		    end
		elseif self.资源组[10]:事件判断() then
		    if self.宝石开始<self.宝石数量-5 then
		       self.宝石开始=self.宝石开始+1
		    end
		end
	end
	zt:显示(self.x+370,self.y+180," x "..宝石精华)
	银两显示(zt,消耗银两,self.x+342,self.y+204)
	银两显示(zt,tp.金钱,self.x+342,self.y+227)
	--print(self.x,self.y)
end

function 装备镶嵌:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 装备镶嵌:初始移动(x,y)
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

function 装备镶嵌:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 装备镶嵌
