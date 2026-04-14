local 场景类_帮派申请类 = class()
local insert = table.insert
local tp
local mousea = 引擎.鼠标按住
local mouseb = 引擎.鼠标弹起
local bw = require("gge_bounding_box")(0,0,340,20)
local box = 引擎.画矩形

function 场景类_帮派申请类:初始化(根)
	self.ID = 51
	self.x = 0
	self.y = 0
	self.xx = 0
	self.yy = 0
	self.注释 = "帮派申请类"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.本类进程 = 1
	tp = 根
	zts = tp.字体表.普通字体
	zts2 = tp.字体表.普通字体__
	zts1 = tp.字体表.普通字体
	self.窗口时间 = 0
	self.加入 = 0
	self.选中 = 0
	self.丰富文本 =  require("script/system_class/rich_text")(300,105)
end

function 场景类_帮派申请类:打开(数据)

	if self.可视 then
		self.可视 = false
		self.帮派数据 = nil
		self.加入 = 0
		self.选中 = 0
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		local 资源 = tp.资源
		local 按钮 = tp._按钮
		local 自适应 = tp._dh自适应1
		self.资源组 = {

			[1] = 资源:载入('hmui.wdf',"网易WDF动画",0x00000009), --申请面板
			[2] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
			[3] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000136),0,0,3,true,true,"申请加入"),--
			[4] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上滚动
			[5] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下滚动

		}
		self.资源组[3]:置偏移(5,-3)
		for n=2,5 do
		    self.资源组[n]:绑定窗口_(51)
		end
	    tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    self.帮派数据 = 数据

	end
end

function 场景类_帮派申请类:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x+120,self.y+100)
	local 帮派总数 = #self.帮派数据
	self.资源组[2]:更新(x,y)
	self.资源组[3]:更新(x,y)
	self.资源组[4]:更新(x,y,self.加入 > 0)
	self.资源组[5]:更新(x,y,self.加入 < 帮派总数 - 10)
    self.资源组[2]:显示(self.x+530,self.y+100)
	self.资源组[3]:显示(self.x+375,self.y+590,nil,3)
	self.资源组[4]:显示(self.x+503,self.y+177)
	self.资源组[5]:显示(self.x+503,self.y+388)
	-- tp.画线:置区域(0,0,15,90)--滑块虚线
	-- tp.画线:显示(self.x+405,self.y+175)
	-- if 帮派总数 > 5 then
	-- 	self.资源组[6]:置高度(math.min(math.floor(90/(帮派总数-5)),80))
	-- 	self.加入 = math.min(math.ceil((帮派总数-5)*self.资源组[6]:取百分比()),帮派总数-5)
	-- end
	for i =1 ,10 do
		if self.帮派数据[i+self.加入] ~= nil then
			bw:置坐标(self.x+155,self.y+158+i*22)
			if self.选中 ~= self.加入 + i then
				if bw:检查点(x,y) then  --375 110
					box(self.x + 150,self.y + 155 + i * 22,self.x + 505,self.y + 178 + i * 22,-9670988)--0x6e7783---3551379
					if mouseb(0) then
						self.选中 = self.加入 + i
						self.丰富文本:清空()
						self.丰富文本:添加文本(self.帮派数据[self.选中].公告)
					end
				end
			else
				box(self.x + 150,self.y + 155 + i * 22,self.x + 505,self.y + 178 + i * 22,-9670988)---9670988
			end
			zts:置颜色(绿色)
			zts:显示(self.x+155,self.y+158+i*22,self.帮派数据[i+self.加入].帮派名称)
			zts:显示(self.x+295,self.y+158+i*22,self.帮派数据[i+self.加入].帮派等级)
			zts:显示(self.x+360,self.y+158+i*22,self.帮派数据[i+self.加入].帮派人数.当前.."/"..self.帮派数据[i+self.加入].帮派人数.上限)
			zts:显示(self.x+453,self.y+158+i*22,self.帮派数据[i+self.加入].现任帮主.名称)
		end
	end
	zts:置颜色(0xffcbb55b):显示(self.x+335,self.y+413,"1")
	if self.选中 ~= 0 then
	zts:置颜色(0xffcbb55b)
	zts:显示(self.x+155,self.y+460,self.帮派数据[self.选中].帮派宗旨)
	end
	if self.资源组[3]:事件判断() then
	   if self.选中 == 0 then
	   	   tp.提示:写入("#Y/请先选择要申请的帮派。")
	   	   return
	   end
       发送数据(6103,{帮派序号=self.帮派数据[self.选中].编号})
	end

	-- if 帮派总数 >5 then
	-- 	self.资源组[6]:显示(self.x+402,self.y+173,x,y,self.鼠标)
	-- end
	-- if self.资源组[6].接触 then
	-- 	self.焦点 = true
	-- end
	if self.资源组[2]:事件判断() then
		self:打开()
		return 0
	-- elseif self.资源组[3]:事件判断() then
	-- 	if self.选中 == 0 then
	-- 		tp.提示:写入("#Y/请选择你要申请的帮派!")
	-- 	else
	-- 		发送数据(6103,{帮派序号=self.选中})
	-- 	end
	elseif self.资源组[4]:事件判断() then
		if self.加入 >0 then
			self.加入 = self.加入 -1
		end
	elseif self.资源组[5]:事件判断() then
		if 帮派总数 > 10 and self.加入 < 帮派总数-10 then
			self.加入 = self.加入 + 1
		end
	end

end

function 场景类_帮派申请类:检查点(x,y)
	if self.可视 and self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 场景类_帮派申请类:初始移动(x,y)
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

function 场景类_帮派申请类:开始移动(x,y)
	if self.可视 and self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_帮派申请类
