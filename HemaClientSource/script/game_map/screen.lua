-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-07 03:52:29
-- @最后修改来自: baidwwy
-- @Last Modified time: 2021-08-04 07:45:55

local 屏幕 = class()





function 屏幕:初始化(根)
	self.xy = 生成XY()
	self.显示表 = {}
	self.移动xy={x=0,y=0}
	self.移动距离=50
	self.移动速度=0.5
	self.移动开关=false
	self.主角坐标 = 生成XY(200,300)
end

function 屏幕:加入(obj)

	table.insert(self.显示表,obj)
end

function 屏幕:同步坐标(dt,x,y)
 self.移动xy.x,self.移动xy.y=tp.角色坐标.x,tp.角色坐标.y

 self.xy = 取画面坐标(self.移动xy.x,self.移动xy.y,tp.场景.地图.宽度,tp.场景.地图.高度)

 end

function 屏幕:显示(dt,x,y)
		-- if  yxjc==2 and ((取两点距离(self.移动xy,self.主角.xy) >  self.移动距离) or self.移动开关)then

  --    self.移动开关=true
  --    if 取两点距离(self.移动xy,self.主角.xy)<=50 then
  --        self.移动速度=1
  --      elseif 取两点距离(self.移动xy,self.主角.xy)>50 and 取两点距离(self.移动xy,self.主角.xy)<=100  then
  --        self.移动速度=2
  --      elseif 取两点距离(self.移动xy,self.主角.xy)>100 and 取两点距离(self.移动xy,self.主角.xy)<=150  then
  --        self.移动速度=3

  --       else
  --        self.移动速度=4

  --    	 end
   --  self.移动xy=取移动坐标 (self.移动xy,self.主角.xy,4)
    --  if 取两点距离(self.移动xy,self.主角.xy) <=  20 then
    --      self.移动开关=false
    --  	 end
  	 -- end

	tp.场景.地图2:更新(self.移动xy,dt)
	self.xy = 取画面坐标(tp.角色坐标.x,tp.角色坐标.y,tp.场景.地图.宽度,tp.场景.地图.高度)


	tp.场景.地图2:显示(self.xy)
-- if 引擎.按键弹起(KEY.A) then
--     table.print(self.显示表)
--     table.print(self.xy)
--     table.print(self.移动xy)
--     table.print(self.主角.xy)
-- end
	for i,v in ipairs(self.显示表) do

		v:显示(self.xy)
      -- v:置颜色(-256)
	end

	self.显示表 = {}
end

return 屏幕

