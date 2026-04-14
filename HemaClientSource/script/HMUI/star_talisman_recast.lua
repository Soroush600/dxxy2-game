-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-21 02:04:57
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:00
local 星符重铸 = class()
local insert = table.insert
local tp,格子,星符重铸标题,星符重铸字体1,星符重铸字体2,星符重铸字体3,星符重铸字体4
local bw = require("gge_bounding_box")(0,0,185,174)
local bw1 = require("gge_bounding_box")(0,0,185,174)

function 星符重铸:初始化(根)
	self.ID = 51
	self.x = 160
	self.y = 160
	self.xx = 0
	self.yy = 0
	self.注释 = "星符重铸"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.选中人物 = 0
	self.窗口时间 = 0
	tp = 根
	格子 = tp._物品格子
	星符重铸字体1=tp.字体表.汉仪楷体18号
	星符重铸字体2=tp.字体表.普通字体13号
	星符重铸字体3=tp.字体表.普通字体27号粗体
	星符重铸字体4=tp.字体表.普通字体14号
end

function 星符重铸:打开(数据)
	if self.可视 then
		self.可视 = false
		return
	else
		self.x = ((全局游戏宽度-470)/2)
		self.y = ((全局游戏高度-326)/2)
		self.数据=数据
		self:加载资源()

		insert(tp.窗口_,self)
	    tp.运行时间 = tp.运行时间 + 1
	  	self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 星符重铸:加载资源()
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 资源 = tp.资源
	self.主背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000036)
	self.属性背景=资源:载入('dhdh.wdf',"网易WDF动画",0x00000276)
	self.再次炼化=按钮.创建(资源:载入('dhdh.wdf',"网易WDF动画",0x00000281),0,0,3,true,true)--"再次重铸"
	self.保留原属性=按钮.创建(资源:载入('dhdh.wdf',"网易WDF动画",0x00000279),0,0,3,true,true)--"保留原属性"
	self.替换新属性=按钮.创建(资源:载入('dhdh.wdf',"网易WDF动画",0x00000280),0,0,3,true,true)--"替换新属性"
	self.关闭=按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true)
	--self.五行标题=资源:载入('sm.wdf',"网易WDF动画",0x00000009)


	self.保留原属性:置偏移(12,2)
	self.替换新属性:置偏移(12,2)
end

function 星符重铸:显示(dt,x,y)
	self.焦点 = false
	self.关闭:更新(x,y)
	self.再次炼化:更新(x,y)
	self.保留原属性:更新(x,y)
	self.替换新属性:更新(x,y)
	self.主背景:显示(self.x,self.y)
	星符重铸字体2:置颜色(红色):显示(self.x+223,self.y+31,"你还可以炼化"..self.数据.次数.."次！")
	self.关闭:显示(self.x+439,self.y+2)
	self.再次炼化:显示(self.x+344,self.y+29,nil,5)
	self.保留原属性:显示(self.x+68,self.y+276,nil,6)
	self.替换新属性:显示(self.x+275,self.y+276,nil,6)
	if self.数据.原资质~=nil then
		self.属性背景:显示(self.x+32,self.y+96)
		星符重铸字体2:置颜色(白色):显示(self.x+38,self.y+104,"资质")
		星符重铸字体2:置颜色(白色):显示(self.x+174,self.y+104,self.数据.原资质)
	end
	if self.数据.原属性~=nil then
		星符重铸字体1:置颜色(绿色):显示(self.x+250,self.y+59,"新神通属性")
	    星符重铸字体1:置颜色(0xFFBBA54B):显示(self.x+39,self.y+59,"原神通属性")
		for i=1,#self.数据.原属性 do
			self.属性背景:显示(self.x+32,self.y+96+i*31)
			for k,v in pairs(self.数据.原属性[i]) do
				星符重铸字体2:置颜色(白色):显示(self.x+38,self.y+104+i*31,k)
				if k=="加强三尸虫" or k=="附加攻击" or k=="附加魔法" or k=="附加速度" or k=="敏捷" then
					星符重铸字体2:置颜色(白色):显示(self.x+174,self.y+104+i*31,"+"..v)
				else
					星符重铸字体2:置颜色(白色):显示(self.x+174,self.y+104+i*31,"+"..GetPreciseDecimal(v,1).."%")
				end
			end
		end
	end
	if self.数据.原星阵~="无" and self.数据.原星阵~=nil then
		self.属性背景:显示(self.x+32,self.y+189)
		星符重铸字体2:置颜色(白色):显示(self.x+38,self.y+197,"星阵")
		星符重铸字体2:置颜色(白色):显示(self.x+174,self.y+197,self.数据.原星阵.名称)
	end

	if self.数据.新资质~=nil then
		self.属性背景:显示(self.x+242,self.y+96)
		星符重铸字体2:置颜色(绿色):显示(self.x+248,self.y+104,"资质")
		星符重铸字体2:置颜色(绿色):显示(self.x+384,self.y+104,self.数据.新资质)
	end
	if self.数据.新属性~=nil then
		for i=1,#self.数据.新属性 do
			self.属性背景:显示(self.x+242,self.y+96+i*31)
			for k,v in pairs(self.数据.新属性[i]) do
				星符重铸字体2:置颜色(绿色):显示(self.x+248,self.y+104+i*31,k)
				if k=="加强三尸虫" or k=="附加攻击" or k=="附加魔法" or k=="附加速度" or k=="敏捷" then
					星符重铸字体2:置颜色(绿色):显示(self.x+384,self.y+102+i*31,"+"..v)
				else
					星符重铸字体2:置颜色(绿色):显示(self.x+384,self.y+102+i*31,"+"..GetPreciseDecimal(v,1).."%")
				end
			end
		end
	end
	if self.数据.新星阵~=nil then
		self.属性背景:显示(self.x+242,self.y+189)
		星符重铸字体2:置颜色(绿色):显示(self.x+248,self.y+197,"星阵")
		星符重铸字体2:置颜色(绿色):显示(self.x+384,self.y+197,self.数据.新星阵.名称)
	end

	if self.数据.原五行~=nil then
	    星符重铸字体1:置颜色(绿色):显示(self.x+250,self.y+59,"新五行属性")
	    星符重铸字体1:置颜色(0xFFBBA54B):显示(self.x+39,self.y+59,"原五行属性")
	    local 计数=0
	    for k,v in pairs(self.数据.原五行) do
	    	self.属性背景:显示(self.x+32,self.y+96+计数*31)
	    	星符重铸字体2:置颜色(白色):显示(self.x+38,self.y+104+计数*31,k)
	    	星符重铸字体2:置颜色(白色):显示(self.x+174,self.y+104+计数*31,v)
	    	计数=计数+1
	    end
	    bw:置坐标(self.x+36,self.y+84)
	    local 文本=""
	    local 五行表={"金","木","水","火","土"}
	    for i=1,#五行表 do
	    	文本=文本.."#Y/加成"..五行表[i].."五行星阵之力：+"
	    	local 星阵之力=0
			local 生属性=取受增益五行(五行表[i])
			local 克属性=取受克制五行(五行表[i])
			if self.数据.原五行[生属性]~=nil then
				星阵之力=星阵之力+self.数据.原五行[生属性]*0.3
			end
			if self.数据.原五行[克属性]~=nil then
				星阵之力=星阵之力+self.数据.原五行[克属性]*0.1
			end
			for k,v in pairs(self.数据.原五行) do
				if k~=生属性 and k~=克属性 then
					星阵之力=星阵之力+v*0.2
				end
			end
			if i~=#五行表 then
			    文本=文本..GetPreciseDecimal(星阵之力,1).."%\n"
			else
				文本=文本..GetPreciseDecimal(星阵之力,1).."%"
			end
	    end
	    if bw:检查点(x,y) then
	        tp.提示:自定义(x-42,y+27,文本)
	    end
	end

	if self.数据.新五行~=nil then
	    local 计数=0
	    for k,v in pairs(self.数据.新五行) do
	    	self.属性背景:显示(self.x+242,self.y+96+计数*31)
	    	星符重铸字体2:置颜色(绿色):显示(self.x+248,self.y+104+计数*31,k)
	    	星符重铸字体2:置颜色(绿色):显示(self.x+384,self.y+104+计数*31,v)
	    	计数=计数+1
	    end
	    bw1:置坐标(self.x+246,self.y+84)
	    local 文本=""
	    local 五行表={"金","木","水","火","土"}
	    for i=1,#五行表 do
	    	文本=文本.."#Y/加成"..五行表[i].."五行星阵之力：+"
	    	local 星阵之力=0
			local 生属性=取受增益五行(五行表[i])
			local 克属性=取受克制五行(五行表[i])
			if self.数据.新五行[生属性]~=nil then
				星阵之力=星阵之力+self.数据.新五行[生属性]*0.3
			end
			if self.数据.新五行[克属性]~=nil then
				星阵之力=星阵之力+self.数据.新五行[克属性]*0.1
			end
			for k,v in pairs(self.数据.新五行) do
				if k~=生属性 and k~=克属性 then
					星阵之力=星阵之力+v*0.2
				end
			end
			if i~=#五行表 then
			    文本=文本..GetPreciseDecimal(星阵之力,1).."%\n"
			else
				文本=文本..GetPreciseDecimal(星阵之力,1).."%"
			end
	    end
	    if bw1:检查点(x,y) then
	        tp.提示:自定义(x-42,y+27,文本)
	    end
	end



	if self.关闭:事件判断() or self.保留原属性:事件判断() then
	    self:打开()
	    return
	elseif self.再次炼化:事件判断() then
		if tp.窗口.地煞星.可视 then
			if tp.窗口.地煞星.选中~=0 and tp.窗口.地煞星.星符道具[tp.窗口.地煞星.选中]~=nil and tp.窗口.地煞星.星符道具[tp.窗口.地煞星.选中].编号~=nil and tp.窗口.地煞星.材料选中~=0 and tp.窗口.地煞星.材料道具[tp.窗口.地煞星.材料选中]~=nil and tp.窗口.地煞星.材料道具[tp.窗口.地煞星.材料选中].序列~=nil then
			    if self.数据.原五行==nil then
			        发送数据(64,{编号=tp.窗口.地煞星.星符道具[tp.窗口.地煞星.选中].编号,序列=tp.窗口.地煞星.材料道具[tp.窗口.地煞星.材料选中].序列})
			    else
			        发送数据(66,{编号=tp.窗口.地煞星.星符道具[tp.窗口.地煞星.选中].编号,序列=tp.窗口.地煞星.材料道具[tp.窗口.地煞星.材料选中].序列})
			    end
			end
		else
			tp.提示:写入("#Y/地煞星界面已关闭,无法继续重铸")
		end
	elseif self.替换新属性:事件判断() then
		if tp.窗口.地煞星.可视 then
			if tp.窗口.地煞星.选中~=0 and tp.窗口.地煞星.星符道具[tp.窗口.地煞星.选中]~=nil and tp.窗口.地煞星.星符道具[tp.窗口.地煞星.选中].编号~=nil then
				if self.数据.原五行==nil then
			        发送数据(65,{编号=tp.窗口.地煞星.星符道具[tp.窗口.地煞星.选中].编号,资质=self.数据.新资质,属性=self.数据.新属性,星阵=self.数据.新星阵})
			    else
			    	发送数据(67,{编号=tp.窗口.地煞星.星符道具[tp.窗口.地煞星.选中].编号,五行=self.数据.新五行})
			    end
			end
			self:打开()
			return
		else
			tp.提示:写入("#Y/地煞星界面已关闭,无法继续重铸")
		end
	end
end

function 星符重铸:检查点(x,y)
	if self.可视 and self.主背景:是否选中(x,y) then
		return true
	else
		return false
	end
end

function 星符重铸:初始移动(x,y)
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

function 星符重铸:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 星符重铸