-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-04-21 02:04:57
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-06 22:42:32
local 一键召唤 = class()
local insert = table.insert
local tp
local qmx = 引擎.取大话模型
local zts,zts1
local 颜色表 = 人物名称颜色表
function 一键召唤:初始化(根)
	self.ID = 50
	self.x = 160
	self.y = 160
	self.xx = 0
	self.yy = 0
	self.注释 = "一键召唤"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.选中人物 = 0
	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.普通字体
	--zts1 = tp.字体表.描边字体
end
function 一键召唤:打开(数据)
	if self.可视 then
		self.选中人物 = 0
		self.可视 = false
		self.资源组 = nil
		return
	else
		self.临时数据=数据
		insert(tp.窗口_,self)
		self:加载资源()
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
	    self.可视 = true
	end
end
function 一键召唤:加载资源()
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 资源 = tp.资源
	self.资源组 = {
		[1] = 资源:载入('hmui.wdf',"网易WDF动画",0x00000013),
		[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[3]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"召唤"),
		[4]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"下线"),
		[5]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"召唤"),
		[6]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"下线"),
		[7]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"召唤"),
		[8]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"下线"),
		[9]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"召唤"),
		[10]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"下线"),
		[11]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"召唤"),
		[12]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"下线"),
		[13]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"切换"),
		[14]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"切换"),
		[15]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"切换"),
		[16]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"切换"),
		[17]= 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true,"切换"),

		-- [3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"招募队友"),
		-- [4] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"移交队长"),
		-- [5] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"申请列表"),
		-- [6] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"解散队伍"),
		-- [7] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"请离队伍"),
		-- [8] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"加为好友"),
		--[9] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000010)
	}
	self.动画组 ={}
	for i=1,#self.临时数据 do
		local zy = qmx(self.临时数据[i].模型)
		self.动画组[i]=资源:载入(zy[5],"网易WDF动画",zy[1])
		self.动画组[i]:置方向(4)

	end
	for i=3,17 do
		self.资源组[i]:置偏移(3,-3)
	end

	-- for n=2,8 do
	-- 	self.资源组[n]:绑定窗口_(11)
	-- 	if n>2 then
	-- 	self.资源组[n]:置偏移(3,-3)
	-- 	end
	-- end
end

function 一键召唤:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)

	for i=1,#self.临时数据 do
		if self.动画组[i]~=nil then
		self.动画组[i]:更新(dt)
		self.动画组[i]:显示(self.x-26+i*95,self.y+165)
		zts:置颜色(颜色表[self.临时数据[i].转生+1])
		zts:显示(self.x-26+i*95-#self.临时数据[i].名称*7*0.5,self.y+186,self.临时数据[i].名称)
		--zts:显示(self.x-51+i*95,self.y+211,self.临时数据[i].转生.."转"..self.临时数据[i].等级.."级")
		if self.临时数据[i].飞升~= nil then
			zts:显示(self.x-51+i*95,self.y+211,"飞升"..self.临时数据[i].等级.."级")
		else
		    zts:显示(self.x-51+i*95,self.y+211,self.临时数据[i].转生.."转"..self.临时数据[i].等级.."级")
		end
		local 在队伍 = self.临时数据[i].在队伍 == true
		self.资源组[(i+1)*2-1]:置文字(在队伍 and "已在队" or "召唤")
		self.资源组[(i+1)*2]:置文字(在队伍 and "下线" or "离队")
		self.资源组[12+i]:置文字(在队伍 and "切换" or "待机")
		zts:置颜色(白色)
		self.资源组[(i+1)*2-1]:更新(x,y)
		self.资源组[(i+1)*2]:更新(x,y)
		self.资源组[12+i]:更新(x,y)
		self.资源组[(i+1)*2-1]:显示(self.x+i*95-55,self.y+30,nil,3)
		self.资源组[(i+1)*2]:显示(self.x+i*95-55,self.y+235,nil,3)
		--self.资源组[12+i]:显示(self.x+i*95-55,self.y+30,nil,3)
			if self.资源组[(i+1)*2-1]:事件判断() then
				发送数据(112,{召唤id=self.临时数据[i].id})
			elseif self.资源组[(i+1)*2]:事件判断() then
			    发送数据(113,{召唤id=self.临时数据[i].id})
			elseif self.资源组[12+i]:事件判断() then
			    if 在队伍 then
			    	发送数据(114,{召唤id=self.临时数据[i].id})
			    	self:打开()
			    	return
			    else
			    	tp.提示:写入("#Y/请先将该角色召唤入队。")
			    end
			end
		end
	end
end

function 一键召唤:刷新人物()
   for i=1,5 do
	 self.队伍格子[i]:置人物(nil)
	 self.队伍格子[i]:置人物(tp.队伍数据[i])
   end
end

function 一键召唤:刷新(a,b,c)
	if a ~= nil then
		self.队伍格子[a]:置人物(tp.队伍数据[a])
	end
	if b ~= nil then
		self.队伍格子[b]:置人物(tp.队伍数据[b])
	end
	if c ~= nil then
		for i=1,5 do
			self.队伍格子[i]:置人物(tp.队伍数据[i])
		end
	end
	self.选中人物=0
end

function 一键召唤:踢出队伍()
	if self.选中人物 == 0 then
		tp.提示:写入("#Y/请先选择要离队的队友。")
		return
	end
	发送数据(4007,{序列=self.选中人物})
	self.选中人物=0
end

function 一键召唤:检查点(x,y)
	if self.可视 and self.资源组[1] ~= nil and  self.资源组[1]:是否选中(x,y)  then
		return true
	else
		return false
	end
end

function 一键召唤:初始移动(x,y)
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

function 一键召唤:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 一键召唤
