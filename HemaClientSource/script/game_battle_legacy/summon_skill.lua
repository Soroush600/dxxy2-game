-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-04 21:46:55
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-21 11:48:31
local 场景类_宝宝技能栏 = class()
local insert = table.insert
local tp
local zts
local x = 1
local type = type
function 场景类_宝宝技能栏:初始化(根)
	self.ID = 9
	self.x = 240
	self.y = 55
	self.xx = 0
	self.yy = 0
	self.注释 = "宝宝技能栏"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.选中技能=0
	self.选中天生技能=0
	self.可移动 = true
	self.jsq=0
	self.选中 = 0
	self.窗口时间 = 0
	self.坐标组={[1]={x=134,y=157},[2]={x=64,y=195},[3]={x=38,y=264},[4]={x=64,y=334},[5]={x=134,y=374},[6]={x=204,y=335},[7]={x=229,y=264},[8]={x=203,y=195},[9]={x=134,y=264}}
	self.临时技能={}
	self.天生技能={}
	tp = 根
	zts = tp.字体表.普通字体
	self.说明本文=根._丰富文本(190,270)
	self.说明本文:置行距(2)
	self.说明本文:置行度(2)
end

function 场景类_宝宝技能栏:打开(编号)
	if self.可视 then
		self.选中 = 0
		self.窗口时间 = 0
		self.可视 = false
		self.资源组 = nil
		self.jsq=0
		return
	else
		self.jsq=0
		self.选中 = 编号
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 场景类_宝宝技能栏:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应
	self.资源组={
	[1]=资源:载入("image/000/8.png","图片"),
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000154),0,0,1,true,true),--格子背景
	[4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0xEE52DE10),0,0,3,true,true),--骰子
	[7]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[8]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[9] = 按钮(自适应.创建(13,4,68,16,1,3),0,0,3,true,true,"支援列表"),
	[10] = 按钮(自适应.创建(13,4,68,16,1,3),0,0,3,true,true,"删除技能"),
	[11]=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000146),
	[12] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[13] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[14] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[15] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[16] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[17] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[18] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[19] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[20] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[21] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155),0,0,1,true,true),----封
	[22] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[23] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[24] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[25] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[26] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[27] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[28] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[29] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[30] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	[31] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000152),0,0,1,true,true),--未开
	}
	self.资源组[9]:置偏移(0,-1)
	self.资源组[10]:置偏移(0,-1)
	self.格子总数=tp.队伍[1].宝宝列表[self.选中].技能格子
	self.已开格子=tp.队伍[1].宝宝列表[self.选中].已开格子
	self.格子=8
	if tp.队伍[1].宝宝列表[self.选中].类型>=5 then
	   self.格子=9
	end
	self.技能数=type(tp.队伍[1].宝宝列表[self.选中].技能) == "table" and #tp.队伍[1].宝宝列表[self.选中].技能 or 0
	self.临时技能={}
	self.天生技能={}
	self.选中技能=0
	self.选中天生技能=0
	for n=1,self.技能数 do
		local jn={}
		if tp.队伍[1].宝宝列表[self.选中].技能[n].介绍~=nil then
		   jn = 引擎.取大话技能(tp.队伍[1].宝宝列表[self.选中].技能[n].名称)
		else
		   jn = 引擎.取大话技能(tp.队伍[1].宝宝列表[self.选中].技能[n])
		end
		self.临时技能[n]={}
		self.临时技能[n].信息={}
		self.临时技能[n].信息.名称=tp.队伍[1].宝宝列表[self.选中].技能[n]
		self.临时技能[n].信息.介绍=jn[1]
		self.临时技能[n].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
	end
	if tp.队伍[1].宝宝列表[self.选中].神兽技能~=nil then
		local jn = 引擎.取大话技能(tp.队伍[1].宝宝列表[self.选中].神兽技能)
		self.临时技能[9]={}
		self.临时技能[9].信息={}
		self.临时技能[9].信息.名称=tp.队伍[1].宝宝列表[self.选中].神兽技能
		self.临时技能[9].信息.介绍=jn[1]
		self.临时技能[9].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
	end
	local 天生技能列表 = type(tp.队伍[1].宝宝列表[self.选中].天生技能) == "table" and tp.队伍[1].宝宝列表[self.选中].天生技能 or {}
	for i=1,#天生技能列表 do
		local jn = 引擎.取大话技能(tp.队伍[1].宝宝列表[self.选中].天生技能[i])
		self.天生技能[i]={}
		self.天生技能[i].信息={}
		self.天生技能[i].信息.名称=tp.队伍[1].宝宝列表[self.选中].天生技能[i]
		self.天生技能[i].信息.介绍=jn[1]
		self.天生技能[i].图标=tp.资源:载入(jn[6],"网易WDF动画",jn[4])
	end
end

function 场景类_宝宝技能栏:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[2]:显示(self.x+523,self.y-1)
	for i=1,self.格子 do
		if i<=self.已开格子 then
		self.资源组[3]:显示(self.x+self.坐标组[i].x,self.y+self.坐标组[i].y)--背景
		elseif i<=self.格子总数 then--封
		self.资源组[i+11]:更新(x,y)
		self.资源组[i+11]:显示(self.x+self.坐标组[i].x,self.y+self.坐标组[i].y)
			if self.资源组[i+11]:是否选中(x,y) then
			   tp.提示:自定义(x+8,y+40,"#Y/技能格（封印)\n#Y/解封技能格方式:\n#Y/1.明雷战斗可随机开启;\n#Y/2.地宫积分开启;")
			end
		else--
		self.资源组[i+21]:更新(x,y)
		self.资源组[i+21]:显示(self.x+self.坐标组[i].x,self.y+self.坐标组[i].y)
			if self.资源组[i+21]:是否选中(x,y) then
				tp.提示:自定义(x+8,y+40,"#R/技能格(未获得)\n#Y/获得技能格方式:\n#Y/1、召唤兽点化后,每次升级有几率获得(封印状态);\n#Y/2、召唤兽点化后,使用提炼过的聚魄丹时有几率获得;\n#Y/3、台唤兽启灵时,有儿举获得（封印状态);\n#Y/4、在木息（蓬莱·瀛洲,52,42)处使用积分和金钱兑换有几率获得（封印状态);")
			end
		end
	end
	for n=1,9 do
		if self.临时技能[n]~=nil then
			self.临时技能[n].图标:显示(self.x+self.坐标组[n].x,self.y+self.坐标组[n].y)
			if self.临时技能[n].图标:是否选中(x,y) and self.鼠标 then
				if self.临时技能[n].信息.名称=="？？？" then
					if tp.队伍[1].宝宝列表[self.选中].问号修炼[n]~=nil then
					    tp.提示:自定义(x+8,y+40,"#Y/"..tp.队伍[1].宝宝列表[self.选中].问号修炼[n].经验.."#Y//999")
					end
				end
				self.焦点 = true
				if 引擎.鼠标弹起(左键) then
				self.选中技能=n
				self.选中天生技能=0
				self.说明本文:清空()
				if self.临时技能[n].信息.名称~=nil and type(self.临时技能[n].信息.名称)~="table" then
				   self.说明本文:添加文本("#Y/"..self.临时技能[n].信息.名称.."\n"..self.临时技能[n].信息.介绍)
				end
				end
			end
		end
	end

	for n=1,#天生技能列表 do
		self.天生技能[n].图标:显示(self.x+(270-(#天生技能列表*50/2)-(#天生技能列表-1)*5)+60*n-60,self.y+62)
		if self.天生技能[n].图标:是否选中(x,y)  then
			self.焦点 = true
			if 引擎.鼠标弹起(左键) then
			self.选中天生技能=n
			self.选中技能=0
			self.说明本文:清空()
			self.说明本文:添加文本("#Y/"..self.天生技能[n].信息.名称.."\n"..self.天生技能[n].信息.介绍)
			end
		end
	end
	if self.选中技能~=0 then
		self.资源组[11]:显示(self.x+self.坐标组[self.选中技能].x,self.y+self.坐标组[self.选中技能].y)
	elseif self.选中天生技能~=0 then
		self.资源组[11]:显示(self.x+(270-(#天生技能列表*50/2)-(#天生技能列表-1)*5)+60*self.选中天生技能-60,self.y+62)
	end
	if self.资源组[2]:事件判断() then
		self:打开()
		return
	end
	self.说明本文:显示(self.x+301,self.y+163)


	if self:检查点(x,y)  then
		if 引擎.鼠标弹起(右键) then
		    self:打开()
		end
	    if 引擎.鼠标按下(左键) then
	        self:初始移动(x,y)
	    end
	    if 引擎.鼠标按住(左键)  then
  			self.jsq=self.jsq+1
  			if self.jsq>30 then
  			    self:开始移动(x,y)
  			end
	    end
	    if 引擎.鼠标弹起(左键) then
	       self.jsq=0
	    end
	end

end

function 场景类_宝宝技能栏:检查点(x,y)
	local n = false
	self.鼠标=false
	if self.可视 and self.资源组[1]:是否选中(x,y)  then
		n  = true
		self.鼠标=true
	end
	return n
end

function 场景类_宝宝技能栏:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not 引擎.消息栏焦点 then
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

function 场景类_宝宝技能栏:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_宝宝技能栏
