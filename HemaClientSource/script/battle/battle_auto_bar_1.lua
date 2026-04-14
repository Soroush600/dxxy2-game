--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-12-13 16:54:47
--======================================================================--
local 场景类_战斗自动栏 = class()
local 状态 = "取消"
local 开启自动 = false
local format = string.format
local tp

function 场景类_战斗自动栏:初始化(根)
	self.ID = 102
	self.x = 350
	self.y = 230
	self.xx = 0
	self.yy = 0
	self.注释 = "战斗"
	self.可视 = false
	self.可视化 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	self.人物操作=""
	self.bb操作=""
	self.窗口时间 = 0
	local 资源 = 根.资源
	local 按钮 = 根._按钮
	local 自适应 = 根._dh自适应1
	self.资源组 = {
		[1] = 根.资源:载入('dhdh.wdf',"网易WDF动画",0x00000344),
		[2] = 按钮.创建(根.资源:载入('dhdh.wdf',"网易WDF动画",0x00000346),0,0,1),
		[3] = 按钮.创建(根.资源:载入('dhdh.wdf',"网易WDF动画",0x00000345),0,0,1),
		--[4] = 按钮.创建(自适应.创建(12,4,55,22,1,3),0,0,4,true,true,"助战"),
	}

	tp = 根
	self.第一次 = false

end

function 场景类_战斗自动栏:打开(sf)
	if self.可视化 then
		self.可视化 = false
	else
		self.可视化 = true
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
		if sf ~= false then
		  	状态 = "取消"
		else
		    状态 = "开启"
		end
	end
end

function 场景类_战斗自动栏:更新(dt,x,y)
end

function 场景类_战斗自动栏:取自动语句(类型)

 	if 类型==1 then --人物
     	local 编号=0
     	for n=1,#战斗类.战斗单位 do
         	if 战斗类.战斗单位[n].数据.类型=="角色" and 战斗类.战斗单位[n].数据.id==tp.队伍[1].数字id  then
            	编号=n
         	end
     	end
      	local 语句="攻击"
      	if 编号==0 then return 语句 end
     	if 战斗类.战斗单位[编号].数据.自动指令~=nil then
         	if 战斗类.战斗单位[编号].数据.自动指令.类型=="法术" then
             	语句=""..战斗类.战斗单位[编号].数据.自动指令.参数
            else
             	语句=""..战斗类.战斗单位[编号].数据.自动指令.类型
         	end
     	end
       	return 语句
   	elseif 类型==2 then --人物
    	local 编号=0
	    for n=1,#战斗类.战斗单位 do
	        if 战斗类.战斗单位[n].数据.类型=="bb" and 战斗类.战斗单位[n].数据.id==tp.队伍[1].数字id then
	            编号=n
	        end
	    end
      	if 编号==0 then return "" end
      	local 语句="攻击"
     	if 战斗类.战斗单位[编号].数据.自动指令~=nil then
         	if 战斗类.战斗单位[编号].数据.自动指令.类型=="法术" then
             	语句=""..战斗类.战斗单位[编号].数据.自动指令.参数
            else
             	语句=""..战斗类.战斗单位[编号].数据.自动指令.类型
         	end
     	end
       	return 语句
 	end
end

function 场景类_战斗自动栏:取自动状态()
	状态="开启"
  	for n=1,#战斗类.战斗单位 do
        if 战斗类.战斗单位[n].数据.自动战斗 and 战斗类.战斗单位[n].数据.类型=="角色" and 战斗类.战斗单位[n].数据.id==tp.队伍[1].数字id then
            状态="取消"
        end
    end
  	--if self.资源组[3].按钮文字~=状态 then
      	--self.资源组[3]:置文字(状态)
   -- end
 end
function 场景类_战斗自动栏:显示(dt,x,y)
	if  tp.战斗中 then
		self.人物操作=self:取自动语句(1)
		self.bb操作=self:取自动语句(2)
	end
	self:取自动状态()
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	tp.字体表.普通字体_:置颜色(白色)
	tp.字体表.普通字体_:显示(self.x+20,self.y+13,"自动还剩余  回合")
	tp.字体表.普通字体_:显示(self.x+20,self.y+32,"人  物")
	tp.字体表.普通字体_:显示(self.x+20,self.y+48,"召唤兽")
	tp.字体表.普通字体_:置颜色(红色)
	tp.字体表.普通字体_:显示(self.x+85,self.y+15,"∞")
	tp.字体表.普通字体_:置颜色(0xFFfeff72)
	tp.字体表.普通字体_:显示(self.x + 79,self.y + 32,self.人物操作)
	tp.字体表.普通字体_:显示(self.x + 79,self.y + 48,self.bb操作)
	tp.字体表.普通字体_:置颜色(白色)
	self.资源组[2]:更新1(x,y)
	self.资源组[3]:更新1(x,y)
	if self.鼠标 then
		if self.资源组[2]:事件判断() then
			if tp.战斗中 then
				发送数据(5507)
				战斗类.自动开关 = false
			else
				发送数据(124)
				战斗类.自动开关 = false
			end

		elseif self.资源组[3]:事件判断() then
          --发送数据(5507)
		end
	end
	self.资源组[2]:显示(self.x+31,self.y+66)
	self.资源组[3]:显示(self.x+93,self.y+66)
	if tp.按钮焦点 then
		self.焦点 = true
	end
	if 引擎.鼠标弹起(1)  and not tp.禁止关闭 and self.鼠标 then
		self:打开()
	end

	if self:检查点(x,y) and not self.资源组[2]:是否选中(x,y) and not self.资源组[3]:是否选中(x,y) then
	    if 引擎.鼠标按下(左键) then
	        self:初始移动(x,y)

	    end
	    if 引擎.鼠标按住(左键)  then
			self:开始移动(x,y)
	    end

	end



end

function 场景类_战斗自动栏:检查点(x,y)
	if self.资源组[1]:是否选中(x,y)  then
	  	self.鼠标=true
		return true
	end
end
function 场景类_战斗自动栏:初始移动(x,y)

	if not self.焦点 then
		tp.移动窗口 = true
	end
	if  self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 场景类_战斗自动栏:开始移动(x,y)
	if  self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_战斗自动栏