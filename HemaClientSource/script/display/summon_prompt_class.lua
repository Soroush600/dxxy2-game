-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-25 05:25:14
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-09-29 23:33:06
local 召唤兽提示类 = class()
local insert = table.insert
local tp
local qmx = 引擎.取大话模型
local qjn = 引擎.取大话技能
local zts
function 召唤兽提示类:初始化(根)
	self.ID = 9999
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "召唤兽提示类"
	self.可视 = false
	self.模型=""
	self.认证码=""
	self.技能={}
	self.鼠标 = true
	self.焦点 = false
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应
	self.资源组={
	[1]=资源:载入('dhxui.wdf',"网易WDF动画",0x00000414),--底图
	--[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	}
	--self.显示文本=根._丰富文本(250,250)
	zts=tp.字体表.普通字体




end

function 召唤兽提示类:取饰品是否分体(模型)
	if 模型=="年" or 模型=="浪淘沙"  or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" then--写整体的
	   return false
	end

	return true
end

function 召唤兽提示类:取是否有饰品模型(模型)
	if 模型=="年" or 模型=="浪淘沙"  or 模型=="颜如玉" or 模型=="范式之魂" or 模型=="垂云叟" or 模型=="五叶" or 模型=="孟极" or 模型=="龙兔" or 模型=="水月镜花" or 模型=="北冥龙君" or 模型=="哥俩好" or 模型=="吉祥果" or 模型=="泥石怪" or 模型=="天龙女" or 模型=="冰雪魔" or 模型=="画皮娘子" or 模型=="剑精灵" or 模型=="拨浪鼓" or 模型=="海螺姑娘" or 模型=="冲冲虫" or 模型=="猴精" or 模型=="孔雀明王" or 模型=="俏魁娘" or 模型=="符咒女娲" or 模型=="蝴蝶仙子" or 模型=="龙马" or 模型=="赭炎" or 模型=="猪怪" or 模型=="金不换" or 模型=="孟极" or 模型=="狮虎兽"  or 模型=="冥灵妃子" or 模型=="黄金兽" or 模型=="水晶蚌" or 模型=="冥雷" or 模型=="凤凰" or 模型=="西域响马" then--写有饰品模型的
	   return true
	end

	return false
end


function 召唤兽提示类:显示(dt,x,y,数据)
	self.x,self.y=x+50,y
	if self.y+410>全局游戏高度 then
	    self.y=全局游戏高度-410
	end
	if self.模型~=数据.模型 then
		--print(666)
		self.资源组[2]=nil
		self.资源组[3]=nil
		self.模型=数据.模型
		--table.print(数据)
		local zy = qmx(数据.模型)
		local m = qmx(数据.模型)
		if 数据.化形~=nil then
		    zy = qmx(数据.化形)
		end
		if 数据.饰品~=nil then
		    if self:取是否有饰品模型(self.模型) then
		        if self:取饰品是否分体(self.模型) then
					m = qmx("配饰"..数据.模型)
	    			self.资源组[3]=tp.资源:载入(m[5],"网易WDF动画",m[1])
		        else
		        	zy = qmx("配饰"..数据.模型)
		        end
		    end
		end
	    self.资源组[2]=tp.资源:载入(zy[5],"网易WDF动画",zy[1])

 		if 数据.染色方案~=nil then
 			if 数据.化形~=nil and 数据.饰品==nil then
 			elseif 数据.饰品~=nil then
 				if 数据.模型=="孟极" then
 				else
 					if 数据.染色组~=nil then
			 			--self.资源组[3]:置染色(数据.染色方案,数据.染色组[1],数据.染色组[2],数据.染色组[3])
			 			if self.资源组[3]~=nil then
			 		    	self.资源组[3]:置染色(数据.染色方案,数据.染色组[1],数据.染色组[2],数据.染色组[3])
			 			end
 					end
 				end
 			else
	 		    self.资源组[2]:置染色(数据.染色方案,数据.染色组[1],数据.染色组[2],数据.染色组[3])
	 			if self.资源组[3]~=nil then
	 		    	self.资源组[3]:置染色(数据.染色方案,数据.染色组[1],数据.染色组[2],数据.染色组[3])
	 			end
 			end
 		end












	end
	if self.认证码~=数据.认证码 then
		self.认证码=数据.认证码
		self.技能={}
		for i=1,数据.技能格子 do
			if 数据.技能[i]~=nil then
				local jnzy = qjn(数据.技能[i])
			    self.技能[#self.技能+1]={}
			    self.技能[#self.技能].名称=数据.技能[i]
			    self.技能[#self.技能].图标=tp.资源:载入(jnzy[6],"网易WDF动画",jnzy[4])
			else
				if i~=9 then
			    self.技能[#self.技能+1]={}
			    self.技能[#self.技能].名称="未开启"
			    self.技能[#self.技能].图标=tp.资源:载入('dhdkt.wdf',"网易WDF动画",0x00000155)
				end
			end
		end
	end
	self.资源组[1]:显示(self.x,self.y)
	if self.资源组[2]~=nil then
		self.资源组[2]:更新(dt)
	   self.资源组[2]:显示(self.x+100,self.y+170)
		if self.资源组[3]~=nil then
			self.资源组[3]:更新(dt)
		   self.资源组[3]:显示(self.x+100,self.y+170)
		end
	end
	local 附加 = 0
	local 附加x = 0
	zts:显示(self.x+150,self.y+15,数据.名称)
	zts:显示(self.x+232,self.y+45,"("..数据.初血..")")
	zts:显示(self.x+358,self.y+45,"("..数据.初攻..")")
	zts:显示(self.x+232,self.y+60,"("..数据.初法..")")
	zts:显示(self.x+358,self.y+60,"("..数据.初敏..")")
	zts:置颜色(0xFFef6051)
	if 数据.点化~=nil then
	zts:显示(self.x+222,self.y+15,"点化"..数据.等级.."级")
	else
	zts:显示(self.x+222,self.y+15,数据.转生.."转"..数据.等级.."级")
	end

	zts:置颜色(0xFFfbffc1)
	zts:显示(self.x+150,self.y+30,"成长率 "..数据.成长)
	if 数据.龙之骨~=nil then
		附加x=50
	   zts:显示(self.x+250,self.y+30,"龙之骨X"..数据.龙之骨.次数)
	end
	if 数据.龙涎丸~=nil then
	   zts:显示(self.x+250+附加x,self.y+30,"龙涎丸X"..数据.龙涎丸)
	end

	zts:置颜色(0xFF7dde8c)
	zts:显示(self.x+150,self.y+45,"气血 "..数据.最大气血)
	zts:显示(self.x+280,self.y+45,"攻击 "..数据.伤害)
	zts:显示(self.x+150,self.y+60,"法力 "..数据.最大魔法)
	zts:显示(self.x+280,self.y+60,"速度 "..数据.速度)
	zts:置颜色(0xFFd8ab6c)
	zts:显示(self.x+150,self.y+75,"内丹 ")
	if 数据.内丹[1]~=nil then
		if 数据.内丹[1].点化~=nil then
	    zts:显示(self.x+206,self.y+75,数据.内丹[1].技能.." ".."点化"..数据.内丹[1].等级.."级")
		else
	    zts:显示(self.x+206,self.y+75,数据.内丹[1].技能.." "..数据.内丹[1].转生.."转"..数据.内丹[1].等级.."级")
		end
	end
	if 数据.内丹[2]~=nil then
		附加=附加+15
		if 数据.内丹[2].点化~=nil then
	    zts:显示(self.x+206,self.y+90,数据.内丹[2].技能.." ".."点化"..数据.内丹[2].等级.."级")
		else
	    zts:显示(self.x+206,self.y+90,数据.内丹[2].技能.." "..数据.内丹[2].转生.."转"..数据.内丹[2].等级.."级")
		end
	end
	if 数据.内丹[3]~=nil then
		if 数据.内丹[3].点化~=nil then
	    zts:显示(self.x+206,self.y+90+附加,数据.内丹[3].技能.." ".."点化"..数据.内丹[3].等级.."级")
		else
	    zts:显示(self.x+206,self.y+90+附加,数据.内丹[3].技能.." "..数据.内丹[3].转生.."转"..数据.内丹[3].等级.."级")
		end
		附加=附加+15
	end
	附加=附加+30
	zts:置颜色(0xFFffff00)
	--zts:显示(self.x+150,self.y+90+附加,"灵犀等级: 0")
	local 格子 = 8
	if 数据.类型>5 then
	    格子=9
	end
	--zts:显示(self.x+150,self.y+90+附加,"开启技能: "..数据.已开格子.."/"..格子)
	zts:置颜色(0xFFacdbee)
	附加=附加+15
	zts:显示(self.x+150,self.y+90+附加,"炼妖次数 "..(数据.炼妖次数 or 0))
	if 数据.天生抗性[1]~=nil then
	    zts:显示(self.x+150,self.y+105+附加,数据.天生抗性[1].类型..": "..数据.天生抗性[1].数值)
		附加=附加+15
	end
	if 数据.天生抗性[2]~=nil then
	    zts:显示(self.x+150,self.y+105+附加,数据.天生抗性[2].类型..": "..数据.天生抗性[2].数值)
		附加=附加+15
	end
	if 数据.天生抗性[3]~=nil then
	    zts:显示(self.x+150,self.y+105+附加,数据.天生抗性[3].类型..": "..数据.天生抗性[3].数值)
		附加=附加+15
	end
	if 数据.炼妖属性~=nil then
		if 数据.炼妖属性[1]~=nil then
		    zts:显示(self.x+150,self.y+105+附加,数据.炼妖属性[1].类型..": "..数据.炼妖属性[1].数值)
			--附加=附加+15
		end
		if 数据.炼妖属性[2]~=nil then
		    zts:显示(self.x+250,self.y+105+附加,数据.炼妖属性[2].类型..": "..数据.炼妖属性[2].数值)
			附加=附加+15
		end
		if 数据.炼妖属性[3]~=nil then
		    zts:显示(self.x+150,self.y+105+附加,数据.炼妖属性[3].类型..": "..数据.炼妖属性[3].数值)
			--附加=附加+15
		end
		if 数据.炼妖属性[4]~=nil then
		    zts:显示(self.x+250,self.y+105+附加,数据.炼妖属性[4].类型..": "..数据.炼妖属性[4].数值)
			附加=附加+15
		end
		if 数据.炼妖属性[5]~=nil then
		    zts:显示(self.x+150,self.y+105+附加,数据.炼妖属性[5].类型..": "..数据.炼妖属性[5].数值)
			--附加=附加+15
		end
		if 数据.炼妖属性[6]~=nil then
		    zts:显示(self.x+250,self.y+105+附加,数据.炼妖属性[6].类型..": "..数据.炼妖属性[6].数值)
			附加=附加+15
		end
		if 数据.炼妖属性[7]~=nil then
		    zts:显示(self.x+150,self.y+105+附加,数据.炼妖属性[7].类型..": "..数据.炼妖属性[7].数值)
			--附加=附加+15
		end
		if 数据.炼妖属性[8]~=nil then
		    zts:显示(self.x+250,self.y+105+附加,数据.炼妖属性[8].类型..": "..数据.炼妖属性[8].数值)
			附加=附加+15
		end
		if 数据.炼妖属性[9]~=nil then
		    zts:显示(self.x+150,self.y+105+附加,数据.炼妖属性[9].类型..": "..数据.炼妖属性[9].数值)
			--附加=附加+15
		end
		if 数据.炼妖属性[10]~=nil then
		    zts:显示(self.x+250,self.y+105+附加,数据.炼妖属性[10].类型..": "..数据.炼妖属性[10].数值)
			附加=附加+15
		end
		if 数据.炼妖属性[11]~=nil then
		    zts:显示(self.x+150,self.y+105+附加,数据.炼妖属性[11].类型..": "..数据.炼妖属性[11].数值)
			附加=附加+15
		end
	end




	zts:置颜色(0xFFffff00)
	--zts:显示(self.x+150,self.y+105+附加+5,"装备: ")
	-- if 数据.类型>5 then
	-- 	zts:显示(self.x+150,self.y+120+附加+12,"觉醒技能: " )
	-- 	zts:置颜色(白色)
	-- 	zts:显示(self.x+217,self.y+120+附加+12,(数据.神兽技能 or"未觉醒") )
	-- end
	zts:置颜色(0xFFa49bc8)

	zts:显示(self.x+150,self.y+371,"金: "..数据.金.." 木: "..数据.木.." 水: "..数据.水.." 火: "..数据.火.." 土: "..数据.土)
	zts:置颜色(0xFFBBA54B)
	zts:显示(self.x+35,self.y+200,"技能")
	for i=1,#self.技能 do
	zts:显示(self.x+37,self.y+200+i*20,self.技能[i].名称)
	self.技能[i].图标:置拉伸(self.x+10,self.y+199+i*20,self.x+10+20,self.y+199+i*20+20)
	self.技能[i].图标:显示(self.x+10,self.y+199+i*20,self.技能[i].名称)

	end






	zts:置颜色(白色)



	--self.显示文本:显示(self.x+150,self.y+15)

	--self.资源组[2]:显示(self.x+361,self.y-1)--x=地图宽度-25
	--print(self.x,self.y)
	--print(x-self.x,y-self.y)
end




return 召唤兽提示类