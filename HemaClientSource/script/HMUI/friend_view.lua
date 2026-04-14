-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-06 22:01:10
local 好友查看 = class()
local insert = table.insert
local tp
local qtx = 引擎.取大话头像
local qtx1 = 引擎.取特殊头像
local zt
function 好友查看:初始化(根)
	self.ID = 51
	self.x = 212
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "好友查看"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zt=tp.字体表.普通字体16号粗体
end

function 好友查看:打开(数据)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		--self.临时数据=数据
		insert(tp.窗口_,self)
		self:加载数据()
		self:刷新数据(数据)
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 好友查看:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
	[1] =资源:载入("image/000/10.png","图片"),
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(自适应.创建(12,4,100,26,1,3),0,0,3,true,true,"好友分组"),
	[4] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"交易"),
	[5] = 按钮(自适应.创建(12,4,100,26,1,3),0,0,3,true,true,"申请入队"),
	[6] = 按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"断交"),
	[7] = 按钮(自适应.创建(13,4,52,16,1,3),0,0,3,true,true," 举 报 "),
    [10] = 资源:载入('dhdkt.wdf',"网易WDF动画",0x00000122),--头像前框
	}
	self.资源组[4]:置偏移(3,-3)
	self.资源组[6]:置偏移(-4,-1)
	self.资源组[7]:置偏移(-4,-1)
	self.资源组[3]:置偏移(8,-3)
	self.资源组[5]:置偏移(8,-3)
	for k=2,7 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
end
function 好友查看:刷新数据(数据)
self.资源组[8]=nil
self.资源组[9]=nil
self.临时数据=数据
local zy = qtx(self.临时数据.模型)
local zy1 = qtx1(self.临时数据.模型)
self.资源组[8]=tp.资源:载入(zy[5],"网易WDF动画",zy[4])
self.资源组[9]=tp.资源:载入(zy1[10],"网易WDF动画",zy1[13])
end

function 好友查看:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[6]:更新(x,y)
	self.资源组[7]:更新(x,y)
	self.资源组[2]:显示(self.x+541,self.y-1)--x=地图宽度-25
	self.资源组[3]:显示(self.x+24,self.y+372,nil,3)--24-372  -133-372 -202-372
	self.资源组[4]:显示(self.x+133,self.y+372,nil,3)
	self.资源组[5]:显示(self.x+202,self.y+372,nil,3)
	self.资源组[6]:显示(self.x+20,self.y+59,nil,4)
	self.资源组[7]:显示(self.x+55,self.y+59,nil,4)
	if self.资源组[8]~=nil then
	    self.资源组[8]:显示(self.x+22,self.y+83)
	    self.资源组[9]:显示(self.x+316,self.y+62)

	    zt:显示(self.x+184,self.y+52,self.临时数据.名称)
	    zt:显示(self.x+184,self.y+75,self.临时数据.名称)
	    zt:置颜色(0xffcbb55b):显示(self.x+184,self.y+98,self.临时数据.id)
	    if self.临时数据.飞升~=nil then
	    	zt:置颜色(0xfff8f8ff):显示(self.x+184,self.y+120,"飞升"..self.临时数据.等级.."级")
	    else
	        zt:置颜色(0xfff8f8ff):显示(self.x+184,self.y+120,self.临时数据.转生.."转"..self.临时数据.等级.."级")
	    end
	    zt:置颜色(0xfff8f8ff):显示(self.x+184,self.y+143,self.临时数据.种族)
	    zt:置颜色(0xfff8f8ff):显示(self.x+184,self.y+166,"好友")
	    zt:置颜色(0xfff8f8ff):显示(self.x+184,self.y+191,self.临时数据.好友度 or 0 )
	    zt:置颜色(0xfff8f8ff):显示(self.x+105,self.y+243,self.临时数据.称谓)
	    zt:置颜色(0xfff8f8ff):显示(self.x+105,self.y+289,self.临时数据.帮派)
	end
	self.资源组[10]:显示(self.x+18,self.y+76)
	if self.资源组[3]:事件判断() then
		if self.临时数据 == nil or self.临时数据.id == nil or self.临时数据.名称 == nil then
			tp.提示:写入("#Y/当前好友数据无效，暂时无法整理分组。")
		else
			发送数据(3777.1,{id=self.临时数据.id,名称=self.临时数据.名称,模型=self.临时数据.模型,等级=self.临时数据.等级,转生=self.临时数据.转生,飞升=self.临时数据.飞升,种族=self.临时数据.种族,称谓=self.临时数据.称谓,帮派=self.临时数据.帮派,好友度=self.临时数据.好友度})
		end
	elseif self.资源组[4]:事件判断() then
		if self.临时数据 == nil or self.临时数据.名称 == nil then
			tp.提示:写入("#Y/当前好友数据无效，暂时无法发起交易。")
		else
			发送数据(3718,{id=self.临时数据.id,名称=self.临时数据.名称,模型=self.临时数据.模型,等级=self.临时数据.等级,转生=self.临时数据.转生,飞升=self.临时数据.飞升,种族=self.临时数据.种族,称谓=self.临时数据.称谓,帮派=self.临时数据.帮派,好友度=self.临时数据.好友度,类型="好友"})
		end
	elseif self.资源组[5]:事件判断() then
		if self.临时数据 == nil or self.临时数据.id == nil or self.临时数据.名称 == nil then
			tp.提示:写入("#Y/当前好友数据无效，暂时无法申请入队。")
		else
			发送数据(4002,{id=self.临时数据.id,名称=self.临时数据.名称,模型=self.临时数据.模型,等级=self.临时数据.等级,转生=self.临时数据.转生,飞升=self.临时数据.飞升,种族=self.临时数据.种族,性别=self.临时数据.性别})
		end
	elseif self.资源组[6]:事件判断() then
		发送数据(23,{id=self.临时数据.id,类型="好友"})
	    self:打开()
	    return
	elseif self.资源组[7]:事件判断() then
		if self.临时数据 == nil or self.临时数据.id == nil or self.临时数据.名称 == nil then
			tp.提示:写入("#Y/当前好友数据无效，暂时无法加入黑名单。")
		else
			发送数据(3777.2,{id=self.临时数据.id,名称=self.临时数据.名称,模型=self.临时数据.模型,等级=self.临时数据.等级,转生=self.临时数据.转生,飞升=self.临时数据.飞升,种族=self.临时数据.种族,称谓=self.临时数据.称谓,帮派=self.临时数据.帮派,好友度=self.临时数据.好友度})
			self:打开()
			return
		end
	elseif self.资源组[2]:事件判断() then
	    self:打开()
	    return

	end









	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 好友查看:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 好友查看:初始移动(x,y)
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

function 好友查看:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 好友查看



