-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 变身卡商店 = class()
local insert = table.insert
local 属性库 = 变身卡属性库
local 名称总表 = 变身卡名称表
local 种类 = {"人","兽","妖","鬼","神"}
local 五行 = {"五行","金","木","水","火","土"}
local 类型表 = {"抗性","物理","强法"}
local 属性表 = {"请选择属性","加强混乱","加强封印","加强昏睡","加强火","加强风","加强雷","加强水","加强鬼火","加强遗忘","加强毒伤害","加三尸虫回血程度"}
--local 五行表 = {"抗性","物理","强法"}
local qwp = 引擎.取大话物品
local ceil = math.ceil
local zts
local tp
function 变身卡商店:初始化(根)
	self.ID = 34
	self.x = 62
	self.y = 58
	self.xx = 0
	self.yy = 0
	self.注释 = "变身卡商店"
	self.五行选中=0
	self.类型选中=0
	self.属性选中=0
	self.商品选中=0
	self.购买数量=1
	self.开始=1
	self.五行下拉=false
	self.属性下拉=false
	self.属性下拉开始=19
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.介绍文本 = 根._丰富文本(155,175)
	tp = 根
	zts=tp.字体表.普通字体
  	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("变身卡搜索",0,0,100,14)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(10)
	self.输入框:屏蔽快捷键(true)
	self.输入框:置光标颜色(0xFFFFFFFF)
	self.输入框:置文字颜色(0xFFFFFFFF)








end

function 变身卡商店:打开()
	if self.可视 then
		self.窗口时间 = 0
		self.输入框:置可视(false,false)
		--窗口音效(false)
		self.五行选中=0
		self.类型选中=0
		self.属性选中=0
		self.商品选中=0
		self.购买数量=1
		self.开始=1
		self.五行下拉=false
		self.属性下拉=false
		self.属性下拉开始=19


		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		self.输入框:置可视(true,true)
		--self.输入框:置文本("飞鱼卡")
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 变身卡商店:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000368),--底图
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"查询"),
	[4]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"购买"),
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--抗性
	[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--物理
	[7] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000293),0,0,3,true,true),--强法
	[8]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--五行下啦
	[9]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--五行上返
	[10]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--五行下返
	[11]=按钮类.创建("image/001/0015.png",3,"金",3,nil,"白色2",14,nil,90),
	[12]=按钮类.创建("image/001/0015.png",3,"木",3,nil,"白色2",14,nil,90),
	[13]=按钮类.创建("image/001/0015.png",3,"水",3,nil,"白色2",14,nil,90),
	[14]=按钮类.创建("image/001/0015.png",3,"火",3,nil,"白色2",14,nil,90),
	[15]=按钮类.创建("image/001/0015.png",3,"土",3,nil,"白色2",14,nil,90),
	[16]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--属性下拉
	[17]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--属性上返
	[18]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--属性下返
	[19]=按钮类.创建("image/001/0015.png",3,"加强混乱",3,nil,"白色2",14,nil,90),
	[20]=按钮类.创建("image/001/0015.png",3,"加强封印",3,nil,"白色2",14,nil,90),
	[21]=按钮类.创建("image/001/0015.png",3,"加强昏睡",3,nil,"白色2",14,nil,90),
	[22]=按钮类.创建("image/001/0015.png",3,"加强火",3,nil,"白色2",14,nil,90),
	[23]=按钮类.创建("image/001/0015.png",3,"加强风",3,nil,"白色2",14,nil,90),
	[24]=按钮类.创建("image/001/0015.png",3,"加强雷",3,nil,"白色2",14,nil,90),
	[25]=按钮类.创建("image/001/0015.png",3,"加强水",3,nil,"白色2",14,nil,90),
	[26]=按钮类.创建("image/001/0015.png",3,"加强鬼火",3,nil,"白色2",14,nil,90),
	[27]=按钮类.创建("image/001/0015.png",3,"加强遗忘",3,nil,"白色2",14,nil,90),
	[28]=按钮类.创建("image/001/0015.png",3,"加强毒伤害",3,nil,"白色2",14,nil,90),
	[29]=按钮类.创建("image/001/0015.png",3,"加三尸虫回",3,nil,"白色2",14,nil,90),
	[30]=按钮类.创建("image/001/0015.png",3,"属性选中10",3,nil,"白色2",14,nil,90),
	[31]=按钮类.创建("image/001/0015.png",3,"属性选中10",3,nil,"白色2",14,nil,90),
	[32]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--说明上返
	[33]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--说明下返
	[34]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--商品上返
	[35]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--商品下返
	[36] = 自适应.创建(4,1,430,19,1,3,nil,18),
	[37] = 自适应.创建(4,1,30,19,1,3,nil,18),
	[38] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000371),--底图
	[39] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000372),--底图
	[40] = 自适应.创建(4,1,85,19,1,3,nil,18),
	}
	for k=2,32 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	self.资源组[3]:置偏移(3,-3)
	self.资源组[4]:置偏移(3,-3)
	self:刷新商品信息()
end










function 变身卡商店:刷新商品信息(查询)
	self.商品清单={}
	self.商品选中=0
	self.购买数量=1
	self.介绍文本:清空()
	self.小卡片=nil
	local 入表 = true
	for i=1,#名称总表 do
		local 临时引索 = 名称总表[i].."卡"
		local 临时引索2 = 名称总表[i].."属性卡"
		for n=1,#属性库[临时引索] do
			入表 = true
			local wpxx = qwp(临时引索)
			if self.类型选中~=0 and  属性库[临时引索][n][1].类型~=类型表[self.类型选中]  then
			   入表=false
			end
			if self.五行选中~=0  and wpxx[self.五行选中+5]<=0  then
			    入表=false
			end
			if self.属性选中~=0 then
				入表=false
			    for k=2,#属性库[临时引索][n] do
			    	if 属性库[临时引索][n][k].类型==属性表[self.属性选中+1] then
			    	    入表=true
			    	    break
			    	end
			    end
			end
			if 查询~=nil  then
				入表=false
				if 临时引索==查询 or 名称总表[i]==查询 or 临时引索2==查询 then
					入表=true
			    end
			end


			if 入表==true then
				self.商品清单[#self.商品清单+1]={
				名称=临时引索,
				价格=属性库[临时引索][n][1].数值,
				序号=n,
				属性引索=临时引索,
				模型=名称总表[i],
				种类=wpxx[4],
				亲和力=wpxx[14],
				等级=wpxx[5],
				类型=wpxx[3],
				介绍=wpxx[1],
				金=wpxx[6],
				木=wpxx[7],
				水=wpxx[8],
				火=wpxx[9],
				土=wpxx[10],
				按钮=按钮类.创建("image/001/0015.png",3,临时引索,3,nil,"白色2",14,nil,390),
				}
				self.商品清单[#self.商品清单].按钮:绑定窗口_(self.ID)
				self.商品清单[#self.商品清单+1]={
				名称=临时引索2,
				价格=属性库[临时引索][n][1].数值,
				序号=n,
				属性引索=临时引索,
				模型=名称总表[i],
				种类=wpxx[4],
				亲和力=wpxx[14],
				等级=wpxx[5],
				类型=2,
				介绍=wpxx[1],
				金=wpxx[6],
				木=wpxx[7],
				水=wpxx[8],
				火=wpxx[9],
				土=wpxx[10],
				按钮=按钮类.创建("image/001/0015.png",3,临时引索2,3,nil,"白色2",14,nil,390),
				}
				self.商品清单[#self.商品清单].按钮:绑定窗口_(self.ID)



			end

		-- self.商品清单[#self.商品清单+1]={
		-- 	名称=临时引索2,
		-- 	序号=n,
		-- 	按钮=按钮类.创建("image/001/0015.png",3,临时引索2,3,nil,"白色2",14,nil,90),
		-- }
		end
	end









end

local function 取五行(item)
	local 语组 = ""
	for i=2,6 do
		if item[五行[i]]~=nil and item[五行[i]]~=0 then
		    语组=语组..五行[i]..item[五行[i]]
		end
	end
	return 语组
end
function 变身卡商店:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[8]:更新(x,y)
	self.资源组[16]:更新(x,y)
	self.资源组[32]:更新(x,y)
	self.资源组[33]:更新(x,y)
	self.资源组[34]:更新(x,y)
	self.资源组[35]:更新(x,y)
	self.资源组[2]:显示(self.x+671,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+185,self.y+34,nil,3)--查询
	self.资源组[4]:显示(self.x+557,self.y+431,nil,3)--购买
	self.资源组[5]:显示(self.x+64,self.y+72,nil,nil,nil,self.类型选中 ==1,2)--抗性
	self.资源组[6]:显示(self.x+123,self.y+72,nil,nil,nil,self.类型选中 ==2,2)--物理
	self.资源组[7]:显示(self.x+182,self.y+72,nil,nil,nil,self.类型选中 ==3,2)--强法
	self.资源组[8]:显示(self.x+337,self.y+71)--五行下拉
	self.资源组[16]:显示(self.x+459,self.y+71)--属性下拉
	self.资源组[32]:显示(self.x+656,self.y+82)--说明商贩
	self.资源组[33]:显示(self.x+656,self.y+242)--说明下贩
	self.资源组[34]:显示(self.x+462,self.y+117)--商品上贩
	self.资源组[35]:显示(self.x+462,self.y+437)--商品下贩
	local o =self.开始-1
	for i=1,16 do
		o=o+1
		if self.商品清单[o]~=nil then
			if self.五行下拉==false and self.属性下拉==false then
			   self.商品清单[o].按钮:更新(dt)
			end
			if self.商品清单[o].按钮:是否选中(x,y) and self.资源组[38]:是否选中(x,y)~=true and self.资源组[39]:是否选中(x,y)~=true then
			   self.资源组[36]:显示(self.x+27,self.y+97+i*21)
			end
			self.商品清单[o].按钮:显示(self.x+30,self.y+100+i*21)
			zts:置颜色(白色)
			zts:显示(self.x+150,self.y+100+i*21,种类[self.商品清单[o].种类])
			zts:显示(self.x+200,self.y+100+i*21,self.商品清单[o].亲和力)
			zts:显示(self.x+238,self.y+100+i*21,self.商品清单[o].价格)
			zts:显示(self.x+315,self.y+100+i*21,取五行(self.商品清单[o]))
			if self.商品清单[o].按钮:取是否单击() then
			    if self.商品选中==o then
			        self.购买数量=self.购买数量+1
			    else
			    	self:切换商品信息(o)
			    end
			end
		end
	end
	zts:显示(self.x+627,self.y+275,tp.队伍[1].上限限制.卡集限制)
	zts:显示(self.x+627,self.y+299,self.购买数量)
	zts:显示(self.x+302,self.y+73,五行[self.五行选中+1])
	zts:显示(self.x+370,self.y+73,属性表[self.属性选中+1])
	self.介绍文本:显示(self.x+495,self.y+85)
	if self.商品选中~=0 then
	银两显示(zts,self.商品清单[self.商品选中].价格,self.x+540,self.y+359)
	银两显示(zts,self.商品清单[self.商品选中].价格*self.购买数量,self.x+540,self.y+383)
		if self.小卡片~=nil then
		   self.小卡片:显示(self.x+497,self.y+269)
		end
	end
	银两显示(zts,tp.金钱,self.x+540,self.y+407)

	if self.资源组[2]:事件判断() then
	    self:打开()
	    return
	elseif self.资源组[5]:事件判断() then
		if self.类型选中==1 then
		   self.类型选中=0
		else
			self.类型选中=1
		end
		self:刷新商品信息()
	elseif self.资源组[6]:事件判断() then
		if self.类型选中==2 then
		   self.类型选中=0
		else
			self.类型选中=2
		end
		self:刷新商品信息()
	elseif self.资源组[7]:事件判断() then
		if self.类型选中==3 then
		   self.类型选中=0
		else
			self.类型选中=3
		end
		self:刷新商品信息()
	elseif self.资源组[8]:事件判断() then
		if self.五行下拉==true then
		    self.五行下拉=false
		else
			self.五行下拉=true
		end

	elseif self.资源组[16]:事件判断() then
		if self.属性下拉==true then
		    self.属性下拉=false
		else
			self.属性下拉=true
		end
	elseif self.资源组[3]:事件判断() then
		if self.输入框:取文本()=="" then
		    tp.提示:写入("#Y/请输入你要查询的变身卡名称")
		else
			self:刷新商品信息(self.输入框:取文本())
			self.输入框:置文本("")
		end
	elseif self.资源组[4]:事件判断() then
		self:购买请求()

	elseif self.资源组[32]:事件判断() then
		if self.介绍文本.滚动值 < #self.介绍文本.显示表 -10 then
			self.介绍文本:滚动(1)
		end
	elseif self.资源组[33]:事件判断() then
				if self.介绍文本.滚动值 > 0 then
					self.介绍文本:滚动(-1)
				end
	elseif self.资源组[34]:事件判断() then
		if self.开始>1 then
		    self.开始=self.开始-16
		    if self.开始<1 then
		        self.开始=1
		    end
		end

	elseif self.资源组[35]:事件判断() then
		if self.开始<ceil(#self.商品清单/16)*16 then
		    self.开始=self.开始+16
		    if self.开始>=ceil(#self.商品清单/16)*16 then
		        self.开始=ceil(#self.商品清单/16)*16-15
		    end
		end







	end




	if self.五行下拉==true then
		self.资源组[38]:显示(self.x+298,self.y+91)--298-91
		for i=1,5 do
			if self.资源组[10+i]:是否选中(x,y) then
			self.资源组[37]:显示(self.x+302,self.y+77+i*20)
			end
			self.资源组[10+i]:更新(dt)
			self.资源组[10+i]:显示(self.x+305,self.y+80+i*20)--298-91
			if self.资源组[10+i]:取是否单击() then
				if self.五行选中==i then
					self.五行选中=0
				else
					self.五行选中=i
				end
			    self.五行下拉=false
			    self:刷新商品信息()
			end

		end



	-- [11]=按钮类.创建("image/001/0015.png",3,"金",3,nil,"白色2",13,nil,90),
	-- [12]=按钮类.创建("image/001/0015.png",3,"木",3,nil,"白色2",13,nil,90),
	-- [13]=按钮类.创建("image/001/0015.png",3,"水",3,nil,"白色2",13,nil,90),
	-- [14]=按钮类.创建("image/001/0015.png",3,"火",3,nil,"白色2",13,nil,90),
	-- [15]=按钮类.创建("image/001/0015.png",3,"土",3,nil,"白色2",13,nil,90),





	end
	if self.属性下拉==true then
		self.资源组[39]:显示(self.x+364,self.y+91)--364-91
		self.资源组[17]:更新(x,y)--456-91
		self.资源组[18]:更新(x,y)
		self.资源组[17]:显示(self.x+456,self.y+91)--456-91
		self.资源组[18]:显示(self.x+456,self.y+191)
		if self.资源组[17]:事件判断() then
			if self.属性下拉开始>19 then
			    self.属性下拉开始=self.属性下拉开始-1
			end
		elseif self.资源组[18]:事件判断() then
			if self.属性下拉开始<25 then
			    self.属性下拉开始=self.属性下拉开始+1
			end
		end
		local xl = self.属性下拉开始-1
		for i=1,5 do
			xl=xl+1
			if self.资源组[xl]:是否选中(x,y) then
				self.资源组[40]:显示(self.x+367,self.y+77+i*21)
			end
			self.资源组[xl]:更新(dt)
			self.资源组[xl]:显示(self.x+370,self.y+80+i*21)--298-91
			if self.资源组[xl]:取是否单击() then
				if self.属性选中==xl-18 then
				    self.属性选中=0
				else
					self.属性选中=xl-18
				end


			    self.属性下拉=false
			    self:刷新商品信息()
			end
		end
	end
	self.输入框:置坐标(self.x+63,self.y+41)
	self.控件类:显示(x,y)
	self.控件类:更新(dt,x,y)
	if self.输入框._已碰撞 then
	 	self.焦点 = true
	end

	if y>self.y+100 and y<self.y+450 and x>self.x+35 and x<self.x+450 then
		if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
			if self.开始>1 then
			    self.开始=self.开始-16
			    if self.开始<1 then
			        self.开始=1
			    end
			end
		elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
			if self.开始<ceil(#self.商品清单/16)*16 then
			    self.开始=self.开始+16
			    if self.开始>=ceil(#self.商品清单/16)*16 then
			        self.开始=ceil(#self.商品清单/16)*16-15
			    end
			end
		end
	end







end

local function 取可购买(模型)
	if 模型=="五叶" or 模型=="垂云叟" or 模型=="颜如玉" or 模型=="浪淘沙" or 模型=="范式之魂" or 模型=="年兽" or 模型=="画中仙" or 模型=="精卫" or 模型=="迦楼罗王" or 模型=="冥灵妃子" or 模型=="龙马" or 模型=="画皮娘子" or 模型=="金不换" or 模型=="赭炎" or 模型=="当康" or 模型=="吉祥果" or 模型=="松鼠" or 模型=="妖蝎" or 模型=="孔雀明王" or 模型=="剑精灵" or 模型=="哥俩好" or 模型=="狮蝎"  then
		return true
	end
	return true
end
function 变身卡商店:购买请求(编号)
	if self.商品选中==0 then
	  tp.提示:写入("#Y/请先选择要购买的变身卡。")
	  return
	elseif tp.金钱<self.商品清单[self.商品选中].价格*self.购买数量 then
	  tp.提示:写入("#Y/当前银两不足。")
	  return
	end
	local 类型 = 1
	if self.购买数量>=4 then
	    类型=2
	end
	local 物品名称 = self.商品清单[self.商品选中].名称
	local 属性引索 = self.商品清单[self.商品选中].属性引索
	local 序号引索 = self.商品清单[self.商品选中].序号
	local 卡片类型 = self.商品清单[self.商品选中].类型
	local 模型 = self.商品清单[self.商品选中].模型
	if 取可购买(模型)==false then
		tp.提示:写入("#Y/当前商品不可购买。")
	   return
	end



	--local 物品类型 = self.商品清单[self.商品选中].类型
	--print(发送了)
	发送数据(6401,{数量=self.购买数量,物品名称=物品名称,属性引索=属性引索,序号引索=序号引索,卡片类型=卡片类型,模型=模型})




		-- self.五行选中=0
		-- self.类型选中=0
		-- self.属性选中=0
		-- self.商品选中=0
		-- self.购买数量=1
		-- self.开始=1
		-- self.五行下拉=false
		-- self.属性下拉=false
		-- self.属性下拉开始=19










end
local function 取变身卡属性类型(类型)
	if 类型=="气血"or 类型=="法力"or 类型=="速度"or 类型=="力量" then
	 return true
	end
	return false
end
function 变身卡商店:切换商品信息(编号)
	self.商品选中=编号
	self.购买数量=1
	self.介绍文本:清空()
	self.介绍文本:添加文本(self.商品清单[self.商品选中].介绍)
	self.介绍文本:添加文本("【等级】"..self.商品清单[self.商品选中].等级)
	self.介绍文本:添加文本("【亲和力】"..self.商品清单[self.商品选中].亲和力)
	self.介绍文本:添加文本("【种类】"..种类[self.商品清单[self.商品选中].种类])
	local 名称 = self.商品清单[self.商品选中].名称
	local 模型 = self.商品清单[self.商品选中].模型
	local 序号 = self.商品清单[self.商品选中].序号
	local 属性引索 = self.商品清单[self.商品选中].属性引索
	for i=2,#属性库[属性引索][序号] do
		if 取变身卡属性类型(属性库[属性引索][序号][i].类型) then
		self.介绍文本:添加文本("#YY/"..属性库[属性引索][序号][i].类型..":"..属性库[属性引索][序号][i].数值.."%")
		else
		self.介绍文本:添加文本("#GG/"..属性库[属性引索][序号][i].类型..":"..属性库[属性引索][序号][i].数值.."%")
		end
	end
	self.介绍文本:添加文本("#LL/持续时间: 60分钟")
	local 五行组 =  取五行(self.商品清单[self.商品选中])
	self.介绍文本:添加文本("#YY/"..五行组)
	if self.介绍文本.行数量>10 then
	    self.介绍文本:滚动(self.介绍文本.行数量-10)
	end
	local wpxx = qwp(名称)
	self.小卡片=tp.资源:载入(wpxx[11],"网易WDF动画",wpxx[12])
end
function 变身卡商店:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 变身卡商店:初始移动(x,y)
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

function 变身卡商店:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 变身卡商店

