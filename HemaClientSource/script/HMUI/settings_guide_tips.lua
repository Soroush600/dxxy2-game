-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:04
local 设置攻略提示 = class()
local insert = table.insert
local tp,ss,sss,ssss
function 设置攻略提示:初始化(根)
	self.ID = 77
	self.x = (全局游戏宽度-444)/2
	self.y = (全局游戏高度-443)/2
	self.xx = 0
	self.yy = 0
	self.注释 = "设置攻略提示"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	ss=tp.字体表.汉仪楷体14号
	sss=tp.字体表.普通字体
	ssss=tp.字体表.汉仪楷体14号
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1

	self.背景=资源:载入('dhdh.wdf',"网易WDF动画",0x3B5109E5)--底图
	self.关闭按钮=按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true)--关闭
	self.上翻=按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000001),0,0,3,true,true)--上翻
	self.下翻=按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000003),0,0,3,true,true)--下翻
	--self.背景:绑定窗口_(77)
	self.关闭按钮:绑定窗口_(77)
	self.上翻:绑定窗口_(77)
	self.下翻:绑定窗口_(77)




	self.丰富文本 = 根._丰富文本(400,387)
 	for n=0,2110 do
 		if 根.包子表情动画[n]~=nil then
 		    self.丰富文本:添加元素(n,根.包子表情动画[n])
 		end
    end
	self.公告内容 = ""
	self.丰富文本:置文字 (sss)
	self.介绍加入 = 0

end

function 设置攻略提示:打开()
	if self.可视 then
		self.窗口时间 = 0
		--窗口音效(false)
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		self.丰富文本:清空()
		self.丰富文本:添加文字("新手攻略及各项功能攻略请到客户端游戏攻略文件夹自行查看！")
		self.介绍加入=0
		for i=1,#self.丰富文本.显示表 - 40 do
			self.丰富文本:滚动(1)
		end

		insert(tp.窗口_,self)
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    --窗口音效(true)
	    self.可视 = true
	    窗口音效(self.可视)
	end
end


function 设置攻略提示:显示(dt,x,y)
    self.焦点 = false
	self.关闭按钮:更新(x,y)
	self.上翻:更新(x,y)
	self.下翻:更新(x,y)
	self.背景:显示(self.x,self.y)
	self.关闭按钮:显示(self.x+419,self.y+4)
	self.上翻:显示(self.x+409,self.y+40)
	self.下翻:显示(self.x+409,self.y+401)
	self.丰富文本:显示(self.x+10,self.y+30)
	ss:置颜色(0xFFBBA54B)
	ss:显示(self.x+190,self.y+10,"游戏攻略")


	if self.关闭按钮:事件判断() then
	     self:打开()

	elseif self.下翻:事件判断() then--self.jswb.滚动值 > 0
		if self.丰富文本.滚动值 > 0 then
			self.丰富文本:滚动(-1)
			self.介绍加入=self.介绍加入+1
		end
	elseif self.上翻:事件判断() then
		if self.丰富文本.滚动值 < #self.丰富文本.显示表 -10 then
			self.丰富文本:滚动(1)
			self.介绍加入=self.介绍加入-1
		end

	end


end

function 设置攻略提示:检查点(x,y)
	if self.可视 and self.背景:是否选中(x,y)  then
		return true
	end
end

function 设置攻略提示:初始移动(x,y)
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

function 设置攻略提示:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 设置攻略提示