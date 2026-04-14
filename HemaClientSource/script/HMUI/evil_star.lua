-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-21 02:04:57
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-03 13:12:01
local 地煞星 = class()
local insert = table.insert
local tp,格子,地煞星标题,地煞星字体1,地煞星字体2,地煞星字体3,地煞星字体4
local 大图标={0x00000160,0x00000161,0x00000162,0x00000163,0x00000164,0x00000165,0x00000166,0x00000167,0x00000168,0x00000169,0x00000170,0x00000171,0x00000172,0x00000173,0x00000164,0x00000165,0x00000166,0x00000167,0x00000168,0x00000169,0x00000170,0x00000171,0x00000172,0x00000173}
local bw = require("gge_bounding_box")(0,0,18,18)
local bw1 = require("gge_bounding_box")(0,0,18,18)

function 地煞星:初始化(根)
	self.ID = 50
	self.x = 160
	self.y = 160
	self.xx = 0
	self.yy = 0
	self.注释 = "地煞星"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.选中人物 = 0
	self.窗口时间 = 0
	tp = 根
	格子 = tp._物品格子
	地煞星字体1=tp.字体表.汉仪楷体18号
	地煞星字体2=tp.字体表.普通字体13号
	地煞星字体3=tp.字体表.普通字体27号粗体
	地煞星字体4=tp.字体表.普通字体14号

end

function 地煞星:打开(数据)
	if self.可视 then
		self.可视 = false
		return
	else

		self.x = ((全局游戏宽度-623)/2)
		self.y = ((全局游戏高度-443)/2)
		self.分页=1
		self.子页=1
		self.小分页=1
		self.选中=1
		self.材料选中=0
		self.数据=数据
		self.星符道具={}
		self.材料道具={}
		for i=1,24 do
			self.星符道具[i]=格子.创建(0,0,i,"星符道具")
			if self.数据.星符.待机[i]~=nil then
			    self.星符道具[i]:置物品(tp.星符数据[self.数据.星符.待机[i]])
			    self.星符道具[i].编号=self.数据.星符.待机[i]
			    if self.数据.星符.参战~=nil and self.数据.星符.参战==self.数据.星符.待机[i] then
					self.选中=i
					self.星符道具[self.选中].确定=true
			    end
			end
		end
		self:加载资源()
		self.属性:置偏移(4,2)
		self.重铸:置偏移(4,6)
		insert(tp.窗口_,self)
	    tp.运行时间 = tp.运行时间 + 1
	  	self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end

function 地煞星:加载资源()
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 资源 = tp.资源
	self.主背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000024)
	self.星卡背景=资源:载入('dhdhss.wdf',"网易WDF动画",0x00000357)
	self.培养背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000027)
	self.升级背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000028)
	self.重洗背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000030)
	self.炼星背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000031)
	self.物品格子=资源:载入('cestup.wdf',"网易WDF动画",0x00000033)
	self.星卡大图={}
	for i=1,24 do
		self.星卡大图[i]=资源:载入('sm.wdf',"网易WDF动画",大图标[i])
	end
	self.星卡前景=资源:载入('dhdlxx.wdf',"网易WDF动画",0x00000490)
	self.水墨横条=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000129)
    self.战力背景=资源:载入('cestup.wdf',"网易WDF动画",0x00000029)
	self.关闭=按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true)

	self.兑换=按钮(自适应.创建(12,4,46,23,1,3),0,0,3,true,true,"兑换")
	--self.地煞星称谓=按钮(自适应.创建(17,4,85,23,1,3),0,0,3,true,true,"地煞星称谓")
	self.补充=按钮(自适应.创建(12,4,50,23,1,3),0,0,3,true,true,"补充")
	self.参战=按钮(自适应.创建(12,4,53,26,1,3),0,0,3,true,true,"参战")
	self.取出=按钮(自适应.创建(12,4,55,26,1,3),0,0,3,true,true,"取出")
	self.魂归=按钮(自适应.创建(12,4,55,26,1,3),0,0,3,true,true,"魂归")
	self.属性=按钮(自适应.创建(12,6,52,24,1,3),0,0,3,true,true,"属性")
	self.重铸=按钮(自适应.创建(12,6,52,24,1,3),0,0,3,true,true,"重铸")

	self.培养=按钮(自适应.创建(12,4,46,23,1,3),0,0,3,true,true,"培养")
	self.升级=按钮(自适应.创建(12,4,46,23,1,3),0,0,3,true,true,"升级")
	self.重洗=按钮(自适应.创建(12,4,46,23,1,3),0,0,3,true,true,"重洗")
	self.炼星=按钮(自适应.创建(12,4,46,23,1,3),0,0,3,true,true,"炼星")

	self.培养页=按钮.创建(资源:载入('cestup.wdf',"网易WDF动画",0x00000035),0,0,3,true,true,"培\n养")
	self.升级页=按钮.创建(资源:载入('cestup.wdf',"网易WDF动画",0x00000035),0,0,3,true,true,"升\n级")
	self.重洗页=按钮.创建(资源:载入('cestup.wdf',"网易WDF动画",0x00000035),0,0,3,true,true,"重\n洗")
	self.炼星页=按钮.创建(资源:载入('cestup.wdf',"网易WDF动画",0x00000035),0,0,3,true,true,"炼\n星")

	self.圆点=资源:载入('sm.wdf',"网易WDF动画",0x00000005)
	self.星阵标志=资源:载入('sm.wdf',"网易WDF动画",0x00000008)

	self.培养页:置偏移(-5,5)
	self.升级页:置偏移(-5,2)
	self.重洗页:置偏移(-5,2)
	self.炼星页:置偏移(-5,2)

	self.兑换:置偏移(-4,1)
	self.补充:置偏移(-1,1)
	--self.地煞星称谓:置偏移(0,1)
	self.参战:置偏移(1,1)
	self.取出:置偏移(3,2)
	self.魂归:置偏移(3,2)
	self.培养:置偏移(3,3)
	self.升级:置偏移(3,3)
	self.重洗:置偏移(3,3)
	self.炼星:置偏移(3,3)
end

function 地煞星:显示(dt,x,y)
	self.焦点 = false
	self.关闭:更新(x,y)
	self.兑换:更新(x,y)
	self.属性:更新(x,y,self.分页~=1)
	self.重铸:更新(x,y,self.分页~=2)
	self.主背景:显示(self.x,self.y)
	self.关闭:显示(self.x+585,self.y+1)
	self.兑换:显示(self.x+375,self.y+35,nil,5)
	地煞星字体2:置颜色(黄色):显示(self.x+300,self.y+42,tp.队伍[1].积分组.星芒)
	self.属性:显示(self.x+28,self.y+36,nil,7,nil,self.分页==1,2)
	self.重铸:显示(self.x+78,self.y+36,nil,7,nil,self.分页==2,2)
	self.重铸:置偏移(1,1)
	self.属性:置偏移(1,1)
	if self.属性:事件判断() then
	    self.分页=1
	    self.属性:置偏移(1,1)
		self.重铸:置偏移(1,1)

	elseif self.重铸:事件判断() then
	    self.分页=2 self.子页=1
	    self.属性:置偏移(1,1)
		self.重铸:置偏移(1,1)
		self:筛选道具(1)
	elseif self.兑换:事件判断() then
		发送数据(81)
	elseif self.补充:事件判断() then
		if self.选中~=0 and self.星符道具[self.选中]~=nil and self.星符道具[self.选中].物品~=nil then
			发送数据(3778.1,{编号=self.星符道具[self.选中].编号})
		else
			tp.提示:写入("#Y/请先选中地煞星符。")
		end
	end
	local 临时星卡=格子.创建(0,0,1,"临时星卡")
	if self.数据.星符.待机[self.选中]~=nil then
	    临时星卡:置物品(tp.星符数据[self.数据.星符.待机[self.选中]])
	end
	local 临时材料=格子.创建(0,0,1,"临时材料")
	if self.材料道具[self.材料选中]~=nil then
	    临时材料:置物品(tp.道具列表[self.材料道具[self.材料选中].序列])
	end
	if self.分页==1 then
		self.补充:更新(x,y)
		self.参战:更新(x,y)
		self.取出:更新(x,y)
		self.魂归:更新(x,y)
		self.星卡背景:显示(self.x+25,self.y+68)

		if self.星符道具[self.选中]~=nil and self.星符道具[self.选中].物品~=nil then
			if self.星卡大图[self.选中]~=nil then
				-- print(self.星符道具[self.选中].物品.上限等级)
				self.星卡大图[self.星符道具[self.选中].物品.上限等级]:显示(self.x+31,self.y+79)
                self.战力背景:显示(self.x+30,self.y+277)
				self.补充:显示(self.x+122,self.y+358,nil,5)
				self.水墨横条:显示(self.x+212,self.y+77)
				self.星卡前景:显示(self.x+31,self.y+79)

				地煞星字体1:置颜色(0xffc2cc39):显示(self.x+215,self.y+77,self.星符道具[self.选中].物品.名称)
				地煞星字体2:置颜色(黄色):显示(self.x+211,self.y+106,"【等级】")
				地煞星字体3:置颜色(红色):显示(self.x+273,self.y+88,self.星符道具[self.选中].物品.等级)
				地煞星字体2:置颜色(黄色):显示(self.x+306,self.y+107,"/ "..self.星符道具[self.选中].物品.上限等级)
				地煞星字体2:置颜色(红色):显示(self.x+211,self.y+126,"【神通】资质："..self.星符道具[self.选中].物品.资质.."/100")
				local 计数=0
				for i=1,#self.星符道具[self.选中].物品.神通 do
					for k,v in pairs(self.星符道具[self.选中].物品.神通[i]) do
						if k=="加强三尸虫" or k=="附加攻击" or k=="附加魔法" or k=="附加速度" or k=="敏捷" then
					        地煞星字体2:置颜色(0xff00ff00):显示(self.x+215,self.y+147+计数*15,k.." +"..v)
					    else
					        if k~="四抗上限" and k~="抗遗忘上限" and k~="抗混乱上限" and k~="抗封印上限" and k~="抗昏睡上限" then
					            地煞星字体2:置颜色(0xff00ff00):显示(self.x+215,self.y+147+计数*15,k.." +"..GetPreciseDecimal(v,2).."%")
					        else
					            地煞星字体2:置颜色(0xff00ff00):显示(self.x+215,self.y+147+计数*15,k.." +"..GetPreciseDecimal(v,2).."%")
					            if k=="四抗上限" then
					            	计数=计数+1
					            	地煞星字体2:置颜色(0xff00ff00):显示(self.x+215,self.y+147+计数*15,"四抗".." -"..GetPreciseDecimal(v,2).."%")
					            elseif k=="抗遗忘上限" then
					            	计数=计数+1
					            	地煞星字体2:置颜色(0xff00ff00):显示(self.x+215,self.y+147+计数*15,"抗遗忘".." -"..GetPreciseDecimal(v,2).."%")
					            elseif k=="抗混乱上限" then
					            	计数=计数+1
					            	地煞星字体2:置颜色(0xff00ff00):显示(self.x+215,self.y+147+计数*15,"抗混乱".." -"..GetPreciseDecimal(v,2).."%")
					            elseif k=="抗封印上限" then
					            	计数=计数+1
					            	地煞星字体2:置颜色(0xff00ff00):显示(self.x+215,self.y+147+计数*15,"抗封印".." -"..GetPreciseDecimal(v,2).."%")
					            elseif k=="抗昏睡上限" then
					            	计数=计数+1
					            	地煞星字体2:置颜色(0xff00ff00):显示(self.x+215,self.y+147+计数*15,"抗昏睡".." -"..GetPreciseDecimal(v,2).."%")
					            end
					        end
					    end
					end
					计数=计数+1
				end

				地煞星字体2:置颜色(白色):显示(self.x+210,self.y+198,"【五行】")
				计数=0
				for k,v in pairs(self.星符道具[self.选中].物品.五行) do
					地煞星字体2:置颜色(0xFFFFFF00):显示(self.x+215,self.y+213+计数*15,k.." "..v.."/100")
					计数=计数+1
				end
				if self.星符道具[self.选中].物品.星阵=="无" then
					地煞星字体2:置颜色(0xFFFFFF00):显示(self.x+215,self.y+198+(计数+1)*15,"无星阵，五行暂不生效")
					地煞星字体2:置颜色(白色):显示(self.x+212,self.y+315,"【星阵之力】 无")
				else
					if self.星符道具[self.选中].物品.星阵之力~=nil then
					    地煞星字体2:置颜色(0xFFFFFF00):显示(self.x+215,self.y+198+(计数+1)*15,"五行加成星阵之力")
					    地煞星字体2:置颜色(绿色):显示(self.x+325,self.y+198+(计数+1)*15,GetPreciseDecimal(self.星符道具[self.选中].物品.星阵之力,1).."%")
					end
					地煞星字体2:置颜色(白色):显示(self.x+215,self.y+315,"【星阵之力】"..self.星符道具[self.选中].物品.星阵.名称)
					self.星阵标志:显示(self.x+248,self.y+330)
					local 文本=""
					if type(self.星符道具[self.选中].物品.星阵.文本)=="string" then
					    文本="#G/"..self.星符道具[self.选中].物品.星阵.文本
					elseif type(self.星符道具[self.选中].物品.星阵.文本)=="table" then
					    for i=1,#self.星符道具[self.选中].物品.星阵.文本 do
					    	if i~=#self.星符道具[self.选中].物品.星阵.文本 then
					    		文本=文本..self.星符道具[self.选中].物品.星阵.文本[i].."\n"
					    	else
					    		文本=文本..self.星符道具[self.选中].物品.星阵.文本[i]
					    	end
					    end
					end
					if self.星阵标志:是否选中(x,y) then
						tp.提示:自定义(x-42,y+27,文本)
					end
				end
				local 上限=self.星符道具[self.选中].物品.等级*200
				地煞星字体2:置颜色(红色):显示(self.x+95,self.y+313,self.星符道具[self.选中].物品.神力.."/"..上限)
				上限=self.星符道具[self.选中].物品.等级*100
				地煞星字体2:置颜色(红色):显示(self.x+95,self.y+338,self.星符道具[self.选中].物品.战力.."/"..上限)
				self.参战:显示(self.x+42,self.y+358,nil,6)
				if self.数据.星符.参战~=nil and self.数据.星符.参战==self.星符道具[self.选中].编号 then
					self.参战:置文字("待机")
				else
					self.参战:置文字("参战")
				end
				self.取出:显示(self.x+430,self.y+369,nil,6)
				self.魂归:显示(self.x+512,self.y+369,nil,6)
				if self.参战:事件判断() then
					发送数据(3778.2,{编号=self.星符道具[self.选中].编号,类型=self.参战:取文字()})
				end
			end
		end
	elseif self.分页==2 then
		self.培养页:更新(x,y,self.子页~=1)
		self.升级页:更新(x,y,self.子页~=2)
		self.重洗页:更新(x,y,self.子页~=3)
		self.炼星页:更新(x,y,self.子页~=4)
		if self.子页==1 then
			self.培养:置偏移(-4,1)
			self.培养:更新(x,y)
		    self.培养背景:显示(self.x+80,self.y+66)
		    self.物品格子:显示(self.x+60,self.y+266)
		    self.培养:显示(self.x+208,self.y+219,nil,6)
		    if 临时星卡~=nil and 临时星卡.物品~=nil then
				临时星卡:置坐标(self.x+156,self.y+92)
				临时星卡:显示(dt,x,y,self.鼠标)
				if 临时星卡.焦点 and not tp.消息栏焦点 then
				    tp.提示:道具行囊(x,y,临时星卡.物品)
				end
		    end
			if 临时材料~=nil and 临时材料.物品~=nil then
				临时材料:置坐标(self.x+243,self.y+91)
				临时材料:显示(dt,x,y,self.鼠标)
				if 临时材料.焦点 and not tp.消息栏焦点 then
					tp.提示:道具行囊(x,y,临时材料.物品)
				end
				if 临时星卡~=nil and 临时星卡.物品~=nil then
					local 金钱=1000000
					if 临时材料.物品.名称=="演星册" then
						金钱=2000000
					end
					地煞星字体4:置颜色(白色):显示(self.x+203,self.y+175,金钱)
					地煞星字体4:置颜色(白色):显示(self.x+203,self.y+196,临时星卡.物品.神力)
					if self.培养:事件判断() then
						发送数据(3778.5,{编号=self.星符道具[self.选中].编号,序列=self.材料道具[self.材料选中].序列})
					end
				end
			end
		elseif self.子页==2 then
			self.升级:置偏移(-4,1)
			self.升级:更新(x,y)
		    self.升级背景:显示(self.x+80,self.y+66)
		    self.物品格子:显示(self.x+60,self.y+266)
			self.升级:显示(self.x+205,self.y+218,nil,6)
			if 临时星卡~=nil and 临时星卡.物品~=nil then
				临时星卡:置坐标(self.x+150,self.y+86)
				临时星卡:显示(dt,x,y,self.鼠标)
				if 临时星卡.焦点 and not tp.消息栏焦点 then
				    tp.提示:道具行囊(x,y,临时星卡.物品)
				end
		    end
		    if 临时材料~=nil and 临时材料.物品~=nil then
				临时材料:置坐标(self.x+236,self.y+84)
				临时材料:显示(dt,x,y,self.鼠标)
				if 临时材料.焦点 and not tp.消息栏焦点 then
					tp.提示:道具行囊(x,y,临时材料.物品)
				end
				if 临时星卡~=nil and 临时星卡.物品~=nil then
					local 金钱=临时星卡.物品.等级*10000000
					银两显示(地煞星字体4,金钱,self.x+203,self.y+173)
					银两显示(地煞星字体4,tp.金钱,self.x+203,self.y+199)
					if self.升级:事件判断() then
						发送数据(3778.6,{编号=self.星符道具[self.选中].编号,序列=self.材料道具[self.材料选中].序列})
					end
				end
			end
		elseif self.子页==3 then
			self.重洗:置偏移(-4,1)
		    self.重洗:更新(x,y)
		    self.重洗背景:显示(self.x+80,self.y+66)
		    self.物品格子:显示(self.x+60,self.y+266)
			self.重洗:显示(self.x+195,self.y+216,nil,6)
			bw:置坐标(self.x+125,self.y+76)
			bw1:置坐标(self.x+230,self.y+76)
			地煞星字体3:置颜色(白色):显示(self.x+121,self.y+57,"o")
			地煞星字体3:置颜色(白色):显示(self.x+226,self.y+57,"o")
			local 临时坐标={{125,76},{230,76}}
			self.圆点:显示(self.x+临时坐标[self.小分页][1],self.y+临时坐标[self.小分页][2])
			if bw:检查点(x,y) and 引擎.鼠标弹起(0) then
			    self:筛选道具(3.1)
			    self.小分页=1
			elseif bw1:检查点(x,y) and 引擎.鼠标弹起(0) then
			    self:筛选道具(3.2)
			    self.小分页=2
			end
			if self.小分页==1 then
				地煞星字体2:置颜色(0xff666666):显示(self.x+155,self.y+132,"地煞星")
				地煞星字体2:置颜色(0xff666666):显示(self.x+243,self.y+132,"浑天石")
				if 临时星卡~=nil and 临时星卡.物品~=nil then
					临时星卡:置坐标(self.x+150,self.y+112)
					临时星卡:显示(dt,x,y,self.鼠标)
					if 临时星卡.焦点 and not tp.消息栏焦点 then
					    tp.提示:道具行囊(x,y,临时星卡.物品)
					end
			    end
			    if 临时材料~=nil and 临时材料.物品~=nil then
					临时材料:置坐标(self.x+236,self.y+113)
					临时材料:显示(dt,x,y,self.鼠标)
					if 临时材料.焦点 and not tp.消息栏焦点 then
						tp.提示:道具行囊(x,y,临时材料.物品)
					end
					if 临时星卡~=nil and 临时星卡.物品~=nil then
					local 金钱=1000000
					    银两显示(地煞星字体4,金钱,self.x+204,self.y+176)
					    银两显示(地煞星字体4,tp.金钱,self.x+204,self.y+200)
					    if self.重洗:事件判断() then
							发送数据(3778.7,{编号=self.星符道具[self.选中].编号,序列=self.材料道具[self.材料选中].序列})
						end
					end
				end

			elseif self.小分页==2 then
				地煞星字体2:置颜色(0xff666666):显示(self.x+155,self.y+132,"地煞星")
				地煞星字体2:置颜色(0xff666666):显示(self.x+243,self.y+132,"易象符")
				if 临时星卡~=nil and 临时星卡.物品~=nil then
					临时星卡:置坐标(self.x+150,self.y+112)
					临时星卡:显示(dt,x,y,self.鼠标)
					if 临时星卡.焦点 and not tp.消息栏焦点 then
					    tp.提示:道具行囊(x,y,临时星卡.物品)
					end
			    end
			    if 临时材料~=nil and 临时材料.物品~=nil then
					临时材料:置坐标(self.x+236,self.y+113)
					临时材料:显示(dt,x,y,self.鼠标)
					if 临时材料.焦点 and not tp.消息栏焦点 then
						tp.提示:道具行囊(x,y,临时材料.物品)
					end
					if 临时星卡~=nil and 临时星卡.物品~=nil then
					local 金钱=1000000
					    银两显示(地煞星字体4,金钱,self.x+204,self.y+176)
					    银两显示(地煞星字体4,tp.金钱,self.x+204,self.y+200)
					    if self.重洗:事件判断() then
							发送数据(3778.8,{编号=self.星符道具[self.选中].编号,序列=self.材料道具[self.材料选中].序列})
						end
					end
				end
			end
		elseif self.子页==4 then
			self.炼星:置偏移(-4,1)
		    self.炼星:更新(x,y)
		    self.炼星背景:显示(self.x+80,self.y+66)
		    self.物品格子:显示(self.x+60,self.y+266)
			self.炼星:显示(self.x+195,self.y+224,nil,6)
			地煞星字体2:置颜色(白色):显示(self.x+117,self.y+85,"注：有一定几率地煞星符最高等级+1；")
			地煞星字体2:置颜色(白色):显示(self.x+117,self.y+100,"非100%成功,若失败不影响地煞星符。")
			地煞星字体2:置颜色(0xff666666):显示(self.x+153,self.y+138,"地煞星")
			地煞星字体2:置颜色(0xff666666):显示(self.x+241,self.y+138,"炼星石")
			if 临时星卡~=nil and 临时星卡.物品~=nil then
				临时星卡:置坐标(self.x+149,self.y+120)
				临时星卡:显示(dt,x,y,self.鼠标)
				if 临时星卡.焦点 and not tp.消息栏焦点 then
					tp.提示:道具行囊(x,y,临时星卡.物品)
				end
			end
			local 数量=0
			if 临时材料~=nil and 临时材料.物品~=nil and 临时材料.物品.数量~=nil then
				数量=临时材料.物品.数量
			end
			if 数量>=10 then
				地煞星字体2:置颜色(白色):显示(self.x+243,self.y+180,数量.."/10")
			else
				地煞星字体2:置颜色(红色):显示(self.x+243,self.y+180,数量.."/10")
			end
			if 临时材料~=nil and 临时材料.物品~=nil then
				临时材料:置坐标(self.x+236,self.y+120)
				临时材料:显示(dt,x,y,self.鼠标)
				if 临时材料.焦点 and not tp.消息栏焦点 then
					tp.提示:道具行囊(x,y,临时材料.物品)
				end
				if 临时星卡~=nil and 临时星卡.物品~=nil and 数量>=10 then
					if self.炼星:事件判断() then
						发送数据(3778.9,{编号=self.星符道具[self.选中].编号,序列=self.材料道具[self.材料选中].序列})
					end
				end
			end
		end
		if self.子页==1 or self.子页==2 or self.子页==3 or self.子页==4 then
			local o=0
			for h=1,2 do
				for l=1,6 do
					o=o+1
					if self.材料道具[o]~=nil and self.材料道具[o].物品~=nil then
					    self.材料道具[o]:置坐标(self.x+63+(l-1)*51,self.y+268+(h-1)*51)
						self.材料道具[o]:显示(dt,x,y,self.鼠标)
						if self.材料道具[o].焦点 and not tp.消息栏焦点 then
							tp.提示:道具行囊(x,y,self.材料道具[o].物品)
							if 引擎.鼠标弹起(0) then
							    if self.材料道具[o].物品~=nil then
							    	self.材料选中=o
									self.材料道具[self.材料选中].确定=true
							    end
							end
							self.焦点 = true
						end
						if self.材料选中~=o then
							self.材料道具[o].确定=false
						end
					end
				end
			end
		end
		self.培养页:显示(self.x+46,self.y+67,nil,7)
		self.升级页:显示(self.x+46,self.y+118,nil,7)
		self.重洗页:显示(self.x+46,self.y+167,nil,7)
		self.炼星页:显示(self.x+46,self.y+217,nil,7)
		self.培养页:置偏移(5,2)
		self.升级页:置偏移(5,2)
		self.重洗页:置偏移(5,2)
		self.炼星页:置偏移(5,2)
		if self.培养页:事件判断() then
			self.培养页:置偏移(5,2)
			self.升级页:置偏移(5,2)
			self.重洗页:置偏移(5,2)
			self.炼星页:置偏移(5,2)
			self.子页=1
			self:筛选道具(self.子页)
		elseif self.升级页:事件判断() then
		    self.培养页:置偏移(5,2)
			self.升级页:置偏移(5,2)
			self.重洗页:置偏移(5,2)
			self.炼星页:置偏移(5,2)
			self.子页=2
			self:筛选道具(self.子页)
		elseif self.重洗页:事件判断() then
		    self.培养页:置偏移(5,2)
			self.升级页:置偏移(5,2)
			self.重洗页:置偏移(5,2)
			self.炼星页:置偏移(5,2)
			self.子页=3
			self.小分页=1
			self:筛选道具(3.1)
		elseif self.炼星页:事件判断() then
		    self.培养页:置偏移(5,2)
			self.升级页:置偏移(5,2)
			self.重洗页:置偏移(5,2)
			self.炼星页:置偏移(5,2)
			self.子页=4
			self:筛选道具(self.子页)
		end
	end
	local o=0
	for h=1,6 do
		for l=1,4 do
			o=o+1
			self.星符道具[o]:置坐标(self.x+380+(l-1)*51,self.y+58+(h-1)*51)
			self.星符道具[o]:显示(dt,x,y,self.鼠标)
			if self.星符道具[o].焦点 and not tp.消息栏焦点 then
				tp.提示:道具行囊(x,y,self.星符道具[o].物品)
				if 引擎.鼠标弹起(0) then
				    if self.星符道具[o].物品~=nil then
				    	self.选中=o
						self.星符道具[self.选中].确定=true
				    end
				end
				self.焦点 = true
			end
			if self.选中~=o then
				self.星符道具[o].确定=false
			end
		end
	end
	if self.关闭:事件判断() then
	    self:打开()
	    return
	elseif self.取出:事件判断() then
	    if self.选中~=0 and self.星符道具[self.选中]~=nil and self.星符道具[self.选中].物品~=nil then
	    	发送数据(3778.3,{编号=self.星符道具[self.选中].编号,序列=self.选中})
		else
			tp.提示:写入("#Y/请先选中地煞星符。")
	    end
	elseif self.魂归:事件判断() then
	    if self.选中~=0 and self.星符道具[self.选中]~=nil and self.星符道具[self.选中].物品~=nil then
	    	发送数据(3778.4,{编号=self.星符道具[self.选中].编号,序列=self.选中})
		else
			tp.提示:写入("#Y/请先选中地煞星符。")
	    end
	end
end

function 地煞星:筛选道具(类型)
	local 需求表={}
	if 类型==1 then
		需求表={"演星册","观星册"}
	elseif 类型==2 then
	    需求表={"千年寒铁","天外飞石","盘古精铁","补天神石","六魂之玉"}
	elseif 类型==3.1 then
		需求表={"浑天石"}
	elseif 类型==3.2 then
		需求表={"易象符"}
	elseif 类型==4 then
		需求表={"炼星石"}
	end
	self.材料道具={}
	local 道具表={}
	for i=1,96 do
		if tp.道具列表[i]~=nil then
			for n=1,#需求表 do
				if tp.道具列表[i].名称==需求表[n] then
					道具表[#道具表+1]=tp.道具列表[i]
					道具表[#道具表].序列=i
				end
			end
		end
	end
	for i=1,#道具表 do
		self.材料道具[i]=格子.创建(0,0,i,"材料道具")
		self.材料道具[i]:置物品(道具表[i])
		self.材料道具[i].序列=道具表[i].序列
	end
	self.材料选中=0
	-- local 需求表={"千年寒铁","天外飞石","盘古精铁","补天神石","六魂之玉","炼星石","演星册","观星册","易象符","浑天石"}
	-- self.材料道具={}
	-- local 道具表={}
	-- for i=1,96 do
	-- 	if tp.道具列表[i]~=nil then
	-- 		for n=1,#需求表 do
	-- 			if tp.道具列表[i].名称==需求表[n] then
	-- 			    道具表[#道具表+1]=tp.道具列表[i]
	-- 			    道具表[#道具表].序列=i
	-- 			end
	-- 		end
	-- 	end
	-- end
	-- for i=1,#道具表 do
	-- 	self.材料道具[i]=格子.创建(0,0,i,"材料道具")
	-- 	self.材料道具[i]:置物品(道具表[i])
	-- 	self.材料道具[i].序列=道具表[i].序列
	-- end
	-- self.材料选中=0
end

function 地煞星:刷新()
	local 格子 = tp._物品格子
	for i=1,24 do
		self.星符道具[i]=格子.创建(0,0,i,"星符道具")
		if self.数据.星符.待机[i]~=nil then
			self.星符道具[i]:置物品(tp.星符数据[self.数据.星符.待机[i]])
			self.星符道具[i].编号=self.数据.星符.待机[i]
			-- if self.数据.星符.参战~=nil and self.数据.星符.参战==self.数据.星符.待机[i] then
			-- 	self.选中=i
			-- 	self.星符道具[self.选中].确定=true
			-- end
		end
	end
	if self.选中~=0 and self.星符道具[self.选中]~=nil then
	    self.星符道具[self.选中].确定=true
	end
	local 临时记录=self.材料选中
	self:筛选道具(self.子页)
	if self.子页==3 then
		if self.小分页==1 then
			self:筛选道具(3.1)
		elseif self.小分页==2 then
		    self:筛选道具(3.2)
		end
	elseif self.子页==4 then
	    self:筛选道具(4)
	end
	if self.材料道具[临时记录]~=nil and self.材料道具[临时记录].物品~=nil then
		self.材料选中=临时记录
		self.材料道具[self.材料选中].确定=true
	end
end
--- or self.星卡背景:是否选中(x,y)
function 地煞星:检查点(x,y)
	if self.可视 and (self.主背景:是否选中(x,y) or self.星卡背景:是否选中(x,y) or self.培养背景:是否选中(x,y) or self.升级背景:是否选中(x,y) or self.重洗背景:是否选中(x,y) or self.炼星背景:是否选中(x,y))  then
		return true
	else
		return false
	end
end

function 地煞星:初始移动(x,y)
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

function 地煞星:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 地煞星
