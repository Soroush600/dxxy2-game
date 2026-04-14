-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-21 02:04:57
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:04
local 飞行驭器 = class()
local tp,飞行驭器字体1,飞行驭器字体2,飞行驭器字体3,飞行驭器字体4,飞行驭器标题
local insert=table.insert
local qjq = 引擎.取金钱颜色

local 飞行驭器类型={"莲","毯","筝","云","羽","扇"}
local 升阶经验表={600,600,1800,4800,9600,0}
local 升阶金钱表={1000000,5000000,30000000,50000000,120000000,0}
local 升阶速度表={110,120,130,140,150,0}

local qms = 引擎.取大话模型

function 飞行驭器:初始化(根)
	self.ID = 9999
	self.x = 160
	self.y = 160
	self.xx = 0
	self.yy = 0
	self.注释 = "飞行驭器"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.选中人物 = 0
	self.窗口时间 = 0
	tp = 根
	格子 = tp._物品格子
	飞行驭器字体1=tp.字体表.方正简体18号
	飞行驭器字体2=tp.字体表.汉仪楷体14号
	飞行驭器字体3=tp.字体表.普通字体14号
	飞行驭器字体4=tp.字体表.普通字体12号
	飞行驭器标题=tp.字体表.方正简体20号
	self.飞行道具={}
	self.飞行器模型={}
end

function 飞行驭器:打开()
	if self.可视 then
		self.可视 = false
		return
	else
		self.x = ((全局游戏宽度-491)/2)
		self.y = ((全局游戏高度-402)/2)
		if tp.队伍[1].飞行数据==nil or tp.队伍[1].飞行驭器==nil then
			tp.提示:写入("你还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
			return
		end
		if #tp.队伍[1].飞行驭器==0 then
			tp.提示:写入("你还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
			return
		end
		if tp.队伍[1].飞行数据.装备~=nil and 飞行驭器类型[tp.队伍[1].飞行数据.装备]~=nil then
			self.选择=tp.队伍[1].飞行数据.装备
		end
		if tp.队伍[1].飞行驭器[self.选择]==nil or tp.队伍[1].飞行驭器[self.选择].名称==nil or tp.队伍[1].飞行驭器[self.选择].阶段==nil then
			tp.提示:写入("你还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
			return
		end
		self:加载资源()
		self:置模型()
		insert(tp.窗口_,self)
	    tp.运行时间 = tp.运行时间 + 1
	  	self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 飞行驭器:加载资源()
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 资源 = tp.资源
	self.主背景=资源:载入('nidvd.wdf',"网易WDF动画",0xAB000010)
	self.关闭按钮=按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true)
	self.补充=按钮.创建(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"补充")
	self.升级=按钮.创建(自适应.创建(12,4,60,22,1,3),0,0,3,true,true,"升阶")
	self.升级:置偏移(3,-4)
	self.装备=按钮.创建(自适应.创建(12,4,60,22,1,3),0,0,3,true,true,"装备")
	self.装备:置偏移(3,-3)
	self.飞行=按钮.创建(自适应.创建(12,4,60,22,1,3),0,0,3,true,true,"飞行")
	self.飞行:置偏移(3,-3)
	self.角色背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000039)
	self.选中边框=资源:载入('cestup.wdf',"网易WDF动画",0x00000040)
	self.装备标志=资源:载入('cestup.wdf',"网易WDF动画",0x00000041)
	self.选择=1
	self.飞行道具={}
	self.飞行器模型={}
end

function 飞行驭器:显示(dt,x,y)
	self.焦点 = false
	self.升级:更新(x,y)
	self.关闭按钮:更新(x,y)
	self.飞行:更新(x,y)
	self.补充:更新(x,y)
	self.装备:更新(x,y)
	self.关闭按钮:显示(self.x+462,self.y-1)
	self.主背景:显示(self.x,self.y)
	local 当前阶段 = tp.队伍[1].飞行驭器[self.选择].阶段
	local 下阶段经验 = 升阶经验表[当前阶段+1]
	local 下阶段金钱 = 升阶金钱表[当前阶段+1]
	飞行驭器字体1:置颜色(0xFFBBA54B)
	飞行驭器字体1:显示(self.x+270,self.y+56,tp.队伍[1].飞行驭器[self.选择].名称)
	飞行驭器字体1:显示(self.x+365,self.y+56,数字转换(当前阶段).."阶")
	飞行驭器字体3:置颜色(绿色)
	飞行驭器字体3:显示(self.x+178,self.y+280,当前阶段*1)
	飞行驭器字体3:显示(self.x+138,self.y+256,tp.队伍[1].飞行数据.燃灵值)
	飞行驭器字体1:置颜色(0xFFBBA54B)
	飞行驭器字体1:显示(self.x+250,self.y+210,"消耗金钱:")
	飞行驭器字体4:置颜色(红色)
	飞行驭器字体4:显示(self.x+343,self.y+120,下阶段经验 and (tp.队伍[1].飞行数据.飞行经验.."/"..下阶段经验) or "已满级")
	银两显示(nil,下阶段金钱 or 0,self.x+333,self.y+210)
	self.补充:显示(self.x+209,self.y+254,true,"小号")
	self.升级:显示(self.x+327,self.y+274,true,3,下阶段经验~=nil and tp.队伍[1].飞行数据.飞行经验>=下阶段经验)
	self.装备:显示(self.x+300,self.y+381,true,3)
	self.飞行:显示(self.x+378,self.y+381,true,3)
	if tp.队伍[1].飞行驭器[self.选择].阶段==1 then
		飞行驭器字体3:置颜色(绿色)
	    飞行驭器字体3:显示(self.x+343,self.y+95,"0".." /".."32")
		飞行驭器字体3:置颜色(0xFFBBA54B)
		飞行驭器字体3:显示(self.x+345,self.y+248,"110%".."    ".."120%")
	elseif tp.队伍[1].飞行驭器[self.选择].阶段==2 then
		飞行驭器字体3:置颜色(绿色)
	    飞行驭器字体3:显示(self.x+343,self.y+95,"4".." /".."32")
		飞行驭器字体3:置颜色(0xFFBBA54B)
		飞行驭器字体3:显示(self.x+345,self.y+248,"120%".."    ".."130%")
	elseif tp.队伍[1].飞行驭器[self.选择].阶段==3 then
		飞行驭器字体3:置颜色(绿色)
	    飞行驭器字体3:显示(self.x+343,self.y+95,"8".." /".."32")
		飞行驭器字体3:置颜色(0xFFBBA54B)
		飞行驭器字体3:显示(self.x+345,self.y+248,"130%".."    ".."140%")
	elseif tp.队伍[1].飞行驭器[self.选择].阶段==4 then
		飞行驭器字体3:置颜色(绿色)
	    飞行驭器字体3:显示(self.x+343,self.y+95,"16".." /".."32")
		飞行驭器字体3:置颜色(0xFFBBA54B)
		飞行驭器字体3:显示(self.x+345,self.y+248,"140%".."    ".."150%")
	elseif tp.队伍[1].飞行驭器[self.选择].阶段==5 then
		飞行驭器字体3:置颜色(绿色)
	    飞行驭器字体3:显示(self.x+343,self.y+95,"32".." /".."32")
		飞行驭器字体3:置颜色(0xFFBBA54B)
		飞行驭器字体3:显示(self.x+345,self.y+248,"150%")
	else
		飞行驭器字体3:显示(self.x+345,self.y+248,"100%".."    ".."100%")
	end
	if self.飞行器模型[self.选择]~=nil then
		self.飞行器模型[self.选择]:更新(dt)
		self.飞行器模型[self.选择]:显示(self.x+140,self.y+186)
	end
	if self.模型~=nil then
		self.模型:更新(dt)
		self.模型:显示(self.x+140,self.y+186)
	end
	if self.飞行:事件判断() then
		if not tp.飞行 then
			if tp.队伍[1].飞行数据==nil or tp.队伍[1].飞行驭器==nil then
				tp.提示:写入("你还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
				return
			end
			if tp.队伍[1].飞行数据.装备==nil then
				tp.提示:写入("你还没有装备飞行驭器,按下ALT+U可打开飞行驭器界面")
				return
			end
			if tp.队伍[1].飞行数据.燃灵值==nil or tp.队伍[1].飞行数据.燃灵值<=0 then
				tp.提示:写入("你的燃灵值不足,按下ALT+U可打开飞行驭器界面")
				return
			end
		end
		if tp.飞行冷却==0 then
			tp.飞行冷却=os.time()-2
		end
		if os.time()-tp.飞行冷却<2 then
			tp.提示:写入("操作太快了")
			return
		end
		tp.飞行冷却=os.time()
		tp.飞行=not tp.飞行
		发送数据(1008,{飞行=tp.飞行})
	elseif self.补充:事件判断() then
	    发送数据(140)
	elseif self.装备:事件判断() then
		if tp.队伍[1].飞行驭器[self.选择] == nil then
			tp.提示:写入("#Y/请先选择要装备的飞行驭器。")
		else
			发送数据(142,{编号=self.选择})
		end
	end
	if self.升级:事件判断() then
		if 下阶段经验 and tp.队伍[1].飞行数据.飞行经验 >= 下阶段经验 then
			发送数据(141,{消耗=下阶段金钱,经验=下阶段经验})
		elseif not 下阶段经验 then
			tp.提示:写入("#Y/当前飞行驭器已达到最高阶。")
		else
			tp.提示:写入("#Y/飞行经验不足,无法升级")
		end
	end

	for i=1,6 do
		local x坐标=self.x+46+8+(i-1)*66
		local y坐标=self.y+275-15
		if tp.队伍[1].飞行驭器[i]~=nil then
			self.飞行道具[i]=tp._物品格子.创建(0,0,1,"飞行道具")
			self.飞行道具[i]:置物品(tp.队伍[1].飞行驭器[i].名称)
			if self.飞行道具[i].物品~=nil then
				self.飞行道具[i]:置坐标(self.x+40+10,self.y+328-12)
				self.飞行道具[i]:显示(dt,x,y,self.鼠标)
				if self.飞行道具[i].焦点 and not tp.消息栏焦点 then
					tp.提示:道具行囊(x,y,self.飞行道具[i].物品)
					if 引擎.鼠标弹起(0) then
						self.选择=i
					end
				end
				if self.选择==i then
					self.选中边框:显示(x坐标-8,y坐标+52)
				end
				if tp.队伍[1].飞行数据.装备==i then
					self.装备标志:显示(x坐标+41,y坐标+45)
				end
			end
		end
	end
end

function 飞行驭器:置模型()
	if tp.队伍[1].飞行数据==nil or tp.队伍[1].飞行驭器==nil then
		tp.提示:写入("你还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
		return
	end
	if #tp.队伍[1].飞行驭器==0 then
		tp.提示:写入("你还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
		return
	end
	if tp.队伍[1].飞行数据.装备~=nil and 飞行驭器类型[tp.队伍[1].飞行数据.装备]~=nil then
		self.选择=tp.队伍[1].飞行数据.装备
	end
	if tp.队伍[1].飞行驭器[self.选择]==nil or tp.队伍[1].飞行驭器[self.选择].名称==nil or tp.队伍[1].飞行驭器[self.选择].阶段==nil then
		tp.提示:写入("你还没有飞行驭器,等级达到50级的玩家可以去广寒宫找嫦娥仙子领取一个飞行驭器")
		return
	end

	for i=1,6 do
		if tp.队伍[1].飞行驭器[i]~=nil then
			local 资源=引擎.飞行器(tp.队伍[1].飞行驭器[i].名称)
			if 资源~=nil and 资源[3]~=nil then
				self.飞行器模型[i]=tp.资源:载入(资源[3],"网易WDF动画",资源[1])
			end
		end
	end

	local n = qms(tp.队伍[1].模型)
	self.模型 = tp.资源:载入(n[5],"网易WDF动画",n[1])
	self.模型:置方向(4)
end

function 飞行驭器:检查点(x,y)
	if self.可视 and self.主背景:是否选中(x,y) then
		return true
	else
		return false
	end
end

function 飞行驭器:初始移动(x,y)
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

function 飞行驭器:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 飞行驭器
