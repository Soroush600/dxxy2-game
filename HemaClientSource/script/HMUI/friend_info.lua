-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-07 00:36:36
local 好友信息 = class()
local insert = table.insert
local tp
local qtx = 引擎.取大话头像
local qtx1 = 引擎.取特殊头像
local zt
local zts
local ztss
function 好友信息:初始化(根)
	self.ID = 52
	self.x = 210
	self.y = 69
	self.xx = 0
	self.yy = 0
	self.注释 = "好友信息"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	self.战斗显示 = 0
	tp = 根
	self.丰富文本 =  require("script/system_class/rich_text")(280,195)
	self.控件类 = require("ggeui/loader_class")()
	local 总控件 = self.控件类:创建控件('给予总控件')
	总控件:置可视(true,true)
	self.输入框 = 总控件:创建输入("聊天输入",0,0,300,35)
	self.输入框:置可视(false,false)
	self.输入框:置限制字数(120)
	self.输入框:置多行(true)
	--self.输入框:屏蔽快捷键(true)
  	self.输入框:置光标颜色2(4294967295,14)
	self.输入框:置文字颜色(白色)
	zt=tp.字体表.普通字体_
	zts=tp.文字类.创建(nil,14,true,false,false)
	zts:置颜色(0xFFBBA54B)
	ztss=tp.文字类.创建(nil,14,true,false,false)





end

function 好友信息:打开(数据)
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.输入框:置可视(false,false)
		self.输入框:置焦点(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else

		self.临时数据=数据
		self.输入框:置可视(true,true)
		self.输入框:置文本("")
		self.丰富文本:清空()
		--self.丰富文本:添加文本("侧撒胡:fas22222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222 \n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3\n侧撒胡:fas3 ")
		if f函数.文件是否存在([[data/]]..tp.队伍[1].数字id) then
			if f函数.文件是否存在([[data/]]..tp.队伍[1].数字id..[[/]]..self.临时数据.id) then
			self.丰富文本:添加文本(读入文件([[data\]]..tp.队伍[1].数字id..[[\]]..self.临时数据.id..[[\记录.txt]]))
			else
			os.execute("md "..[[data\]]..tp.队伍[1].数字id..[[\]]..self.临时数据.id)
			local file =io.open([[data\]]..tp.队伍[1].数字id..[[\]]..self.临时数据.id..[[\记录.txt]],"w")
			file:write("")
			file:close()
			end
		else
			os.execute("md "..[[data\]]..tp.队伍[1].数字id)
			os.execute("md "..[[data\]]..tp.队伍[1].数字id..[[\]]..self.临时数据.id)
			local file =io.open([[data\]]..tp.队伍[1].数字id..[[\]]..self.临时数据.id..[[\记录.txt]],"w")
			file:write("")
			file:close()
		end

		--self.丰富文本:滚动(1)
		--print()
		--self.丰富文本.滚动值=#self.丰富文本.显示表
		  -- for i=1,#self.丰富文本.显示表 - 12 do
		  --   self.丰富文本:滚动(1)
		  -- end
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end

function 好友信息:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local zy = qtx(self.临时数据.模型)
	local zy1 = qtx1(self.临时数据.模型)
	self.资源组={
	[1] = 资源:载入("image/000/11.png","图片"),
	[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[3] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[4] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[5] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"发送"),
	[6] = 资源:载入(zy1[10],"网易WDF动画",zy1[13]),--大头像
	[7] = 资源:载入(zy[5],"网易WDF动画",zy[1]),--头像
    [8]=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000041),--头像康
	}
	for k=2,5 do
	self.资源组[5]:置偏移(3,-3)
	self.资源组[k]:绑定窗口_(self.ID)
	end

	-- local 格子 = tp._物品格子
	-- self.物品 = {}
	-- for i=1,24 do
	-- self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	-- end
end
function 好友信息:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	self.资源组[2]:更新(x,y)--x=地图宽度-25
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y)
	self.资源组[2]:显示(self.x+581,self.y+8)--x=地图宽度-25
	self.资源组[3]:显示(self.x+337,self.y+87)
	self.资源组[4]:显示(self.x+337,self.y+275)
	self.资源组[5]:显示(self.x+268,self.y+366,nil,3)
	self.资源组[6]:显示(self.x+374,self.y+70)
	self.资源组[8]:显示(self.x+16,self.y+15)
	self.资源组[7]:显示(self.x+22,self.y+21)
	zts:置颜色(0xffcbb55b):显示(self.x+71,self.y+27,self.临时数据.名称)
	zt:置颜色(0xffcbb55b):显示(self.x+71+#self.临时数据.名称*7+5,self.y+29,self.临时数据.id)
	if self.临时数据.飞升~= nil then
	    zt:置颜色(0xffcbb55b):显示(self.x+71,self.y+49,"飞升"..self.临时数据.等级.."级")
	else
		zt:置颜色(0xffcbb55b):显示(self.x+71,self.y+49,self.临时数据.转生.."转"..self.临时数据.等级.."级")
	end
	self.输入框:置坐标(self.x+25,self.y+323)
	if x>self.x+25 and x<self.x+307 and y<self.y+286 and y>self.y+90 then
		if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
			if self.丰富文本.滚动值 < #self.丰富文本.显示表 - 12 then
				self.丰富文本:滚动(1)
			end
		elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
			if self.丰富文本.滚动值 > 0 then
				self.丰富文本:滚动(-1)
			end
		end
	end

	if self.资源组[2]:事件判断() then
		self:打开()
		return
	elseif self.资源组[3]:事件判断() then
		if self.丰富文本.滚动值 < #self.丰富文本.显示表 - 12 then
			self.丰富文本:滚动(1)
		end

	elseif self.资源组[4]:事件判断() then

		if self.丰富文本.滚动值 > 0 then
			self.丰富文本:滚动(-1)
		end
	elseif self.资源组[5]:事件判断() or 引擎.按键弹起(KEY.ENTER) then
		if self.输入框:取文本()=="" then
		tp.提示:写入("#Y您想说点什么给对方听呢？")
		else
		发送数据(24,{
			id=self.临时数据.id,
			名称=self.临时数据.名称,
			模型=self.临时数据.模型,
			等级=self.临时数据.等级,
			转生=self.临时数据.转生,
			飞升=self.临时数据.飞升,
			种族=self.临时数据.种族,
			称谓=self.临时数据.称谓,
			帮派=self.临时数据.帮派,
			好友度=self.临时数据.好友度,
			内容=self.输入框:取文本()
		})
		self.输入框:置文本("")
		--self:打开()
		return
		end
	end


	self.控件类:更新(dt,x,y)
	self.控件类:显示(x,y)
	self.丰富文本:显示(self.x+23,self.y+90)
	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end

function 好友信息:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 好友信息:初始移动(x,y)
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

function 好友信息:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 好友信息

