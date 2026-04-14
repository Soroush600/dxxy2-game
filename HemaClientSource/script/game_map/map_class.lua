
local 地图类 = class()
local jl = require("script/game_map/gge_sprite_class")
local 路径类 = require("script/game_map/path_class")
local tp
function 生成XY(x,y)
  local f ={}
  f.x = tonumber(x) or 0
  f.y = tonumber(y) or 0
  setmetatable(f,{
  __add = function (a,b)
    return 生成XY(a.x + b.x,a.y + b.y)
  end,
  __sub = function (a,b)
    return 生成XY(a.x - b.x,a.y - b.y)
  end
  })
  return f
end
function 地图类:初始化(根)
 self.创建=false
 self.宽度 		= 800
 self.高度 		= 600
 self.地图单位={}
  self.mapzz = {}


self.增加 = {x=0,y=0,z=0}

 tp= 根

end

function 地图类:创建坐标()

 self.地图id={6001,6002,6003,4131,4132,4133,3131,3132,5135,5134,1125,1004,1005,1006,1007,1008,1090,5131,1501,1504,1505,1511,1506,1503,1507,1508,1509,1524,1532,1537,1126,1092,1142,1514,1174,1177,1178,1179,1180,1181,1182,1183,1186,1187,1188,1189,1190,1191,1192,1091,1111,1070,1135,1173,1131,1512,
1513,1146,1201,1202,1203,1204,1205,1110,1140,1122,1127,1128,1129,1130,1202,1001,1198,1002,1193,1116,1117,1118,1119,1120,1121,1505,1504,1112,1114,1117,1141,1147,1054,1043,1143,1137,1134,1144,1145,1123,1124,1123,1041,1042,1228,1229,1003,1235,1232,1242,1210,1211,1218,1221,1138,1139,1223,1216,}
 self.地图坐标={}
 for n=1,#self.地图id do
   if self.地图id[n]~=5135 and self.地图id[n]~=6001 and self.地图id[n]~=6002 and self.地图id[n]~=6003 then
     self.地图坐标[self.地图id[n]]=地图坐标类.创建(self.地图id[n])
     end
   end

end

local _lfs_ok, lfs = pcall(require, "lfs")
function 取当前目录(dirname)--全部目录
    if love and love.filesystem then
        return love.filesystem.getSource()
    end
    if _lfs_ok then return lfs.currentdir(dirname) end
    return "."
end

function 地图类:跳转地图(编号)

   self.重叠文字=文字类(文字目录,18)
 self.重叠文字:置颜色(黄色)
 玩家寻路表={}
	self.创建中=true
	self.npc={}
	self.npc选中=0
    self.传递数据=编号
  self.传递数据=self.传递数据


	 self.临时数据=self.传递数据
    if love and love.graphics then
        self.char = nil
        self.p = 0
    else
        self.char = ffi.new('char[2097152]')
        self.p = tonumber(ffi.cast("intptr_t",self.char))
    end
    self.临时文件=取当前目录()..[[\wdf\scene\]]..self.临时数据.编号..".map"--全局变量.游戏目录..[[/scene/]]
    if love and love.graphics then
        local MAP_parser = require("script/resources/MAP")
        local 精灵类 = require("script/resources/love_sprite_class")
        self.map = MAP_parser(self.临时文件)
        -- 属性别名: MAP.lua 使用英文名, glow 使用中文名
        self.map.宽度 = self.map.Width
        self.map.高度 = self.map.Height
        self.map.行数 = self.map.MapRowNum
        self.map.列数 = self.map.MapColNum
        self.map.遮罩数量 = self.map.MaskNum or 0
        -- 适配器: 取精灵(id) - 从纹理创建精灵
        function self.map:取精灵(id)
            return 精灵类(self:取纹理(id))
        end
        -- 适配器: 取遮罩信息(id) - 读取遮罩位置尺寸
        function self.map:取遮罩信息(id)
            if id >= 0 and id < self.MaskNum and self.MaskList then
                self.File:移动读写位置(self.MaskList[id])
                self.File:读入数据(self.MInfo)
                return self.MInfo
            end
            return {X=0, Y=0, Width=0, Height=0}
        end
        -- 适配器: 包装取遮罩, 返回精灵而非纹理
        local _raw取遮罩 = self.map.取遮罩
        function self.map:取遮罩(id)
            local tex, x, y, w, h = _raw取遮罩(self, id)
            if tex then return 精灵类(tex), x, y, w, h end
            return 精灵类(), 0, 0, 0, 0
        end
    else
        self.map = require("glow/map_class")(self.临时文件,self.p,2097152)
    end
	self.宽度 		= self.map.宽度
	self.高度 		= self.map.高度
	self.行数 		= self.map.行数
	self.列数 		= self.map.列数
	self.遮罩数量   = self.map.遮罩数量 -1 --从0开始
	self.地表组 	= {}
	self.创建=true
	--刷新坐标
	if self.传递数据.跳转数据~=nil then
     tp.屏幕.主角.xy.x,tp.屏幕.主角.xy.y=self.传递数据.x,self.传递数据.y
     tp.屏幕.主角:停止移动()
	   end
	self.地图名称=self.临时数据.名称
	self.地图编号=self.临时数据.编号



	local id = 0
	for h = 1 , self.行数  do
		self.地表组[h] = {}
		for l = 1 , self.列数  do
			self.地表组[h][l] =
			{
				xy = 生成XY((l-1)*320,(h-1)*240) ,
				id=id,
				遮罩	={}
			}
			id=id+1
		end
	end

	self.精灵 = self.map:取精灵(0)

	self.地表组[1][1].纹理 = self.精灵:取纹理()
	local 障碍宽度,障碍高度 = self.列数*16,self.行数*12
  self.寻路 = require("script/resources/astart_class")(障碍宽度,障碍高度,self.map:取障碍())
  self.路径类 = 路径类:创建(障碍宽度,障碍高度,self.map:取障碍())
  self.路径类:载入路径(障碍宽度,障碍高度,self.map:取障碍())

	for i=0,self.遮罩数量 do
		local v =  self.map:取遮罩信息(i)

		local h,l = math.ceil(v.Y/240),math.ceil(v.X/320)
		l = l<1 and 1  or l
		h = h<1 and 1  or h
  --if self.临时数据.编号  ==1091  or self.临时数据.编号  ==1070   then
    --else
		table.insert(self.地表组[h][l].遮罩,遮罩类(i,v))
--end
	end
	self.开始位置 	= 生成XY(1,1) --生成XY() 是GGE函数，生成的{x=0,y=0},而且重载了相加和相减
	self.结束位置 	= 生成XY(1,1)
	self.开始位置1 	= 生成XY(1,1)
	self.结束位置1 	= 生成XY(1,1)
	self.障碍精灵  	= require("script/resources/gge_sprite_class")(0,0,0,20,20):置颜色(ARGB(80,255,0,0))
  self.创建中=false
  self.地图单位={}
  self.单位选中=0
  --检查是否处于障碍位置
 self.地图单位={}
 yxjc=2
 tp.屏幕:同步坐标(dt,x,y)

 if tp.主界面~=nil and tp.主界面.界面数据[8]~=nil then
     tp.主界面.界面数据[8].本类开关=false
 	 end
 if tp.主界面~=nil and tp.主界面.界面数据[34]~=nil then
     tp.主界面.界面数据[34].本类开关=false
  end
 self.重叠数据={}
 self.选中数据={}
 self.重叠开关=false
 self.单位重叠=false
 self.名称重叠=false

  -- 引擎.截图("Dat/" .. 窗口标题.id .. ".jpg")
  -- self.过度精灵 = jl("Dat/" .. 窗口标题.id .. ".jpg")
  self.过度进度 = 255
  self.过度时间 = 3
  tp.隐藏UI = true
  tp.恢复UI = true
  collectgarbage("collect")
end
function 地图类:添加单位(数据)
 if 数据==nil then return 0 end
 for n, v in pairs(数据) do
     if 数据[n]~=nil then
          self:添加单位2(数据[n])
         end
   end
 end

function 地图类:添加单位1(数据)
   self:添加单位2(数据)
 end
function 地图类:移除单位(数据)
 self.移除序列=0
 for n, v in pairs(self.地图单位) do
     if self.地图单位[n]~=nil and (self.地图单位[n].id+0==数据 or self.地图单位[n].id..""==数据 ) then

      self.移除序列=n
    end
     end
 if self.移除序列~=0 then
     self.地图单位[self.移除序列]=nil
     end
 end
function 地图类:添加单位2(数据)
 self.临时编号=0
 if 数据.造型==nil then return 0 end
 for n, v in pairs(self.地图单位) do
     if self.地图单位[n]==nil and self.临时编号==0 then self.临时编号=n end
     end
 if self.临时编号==0 then
     self.临时编号=#self.地图单位+1
     end
  self.地图单位[self.临时编号]={}
  if 数据.武器==nil then
  	 if 数据.变异 then
         self.变异=true
        else
         self.变异=false
  	 	 end
     self.地图单位[self.临时编号].动画=引擎.场景.召唤兽动画类.创建(数据.造型,self.变异)
     self.地图单位[self.临时编号].动画:换方向(数据.方向)
    else
     self.地图单位[self.临时编号].动画=引擎.场景.角色动画类.创建(数据.造型,数据.染色,数据.武器.名称,数据.武器.等级,数据.武器.类别,数据.武器.强化,nil,nil)
     self.地图单位[self.临时编号].动画:换方向("静立",数据.方向)
     end
  self.地图单位[self.临时编号].名称=数据.名称
  self.地图单位[self.临时编号].包围盒=包围盒:创建(150,192,64,18)
  self.地图单位[self.临时编号].包围盒:置坐标(18,30)
  self.地图单位[self.临时编号].包围盒:更新宽高(string.len(数据.名称)*9,18)
  self.地图单位[self.临时编号].坐标=数据.坐标
  self.地图单位[self.临时编号].标识=数据.标识
  self.地图单位[self.临时编号].类型=数据.类型
  self.地图单位[self.临时编号].id=数据.id
   self.地图单位[self.临时编号].称谓=数据.称谓
    self.地图单位[self.临时编号].转生=数据.转生
     self.地图单位[self.临时编号].商铺=数据.商铺的名称
     self.地图单位[self.临时编号].图标=tp.资源:载入('gires3.wdf',"网易WDF动画",0x901111DB)



 end

function 地图类:添加npc(数据)

 if #数据~=0 then
     self.npc={}
     for n=1,#数据 do
          self.npc[n]={}
            local ls= 引擎.取模型(数据[n].动画)
            --print(数据[n].动画)
             self.npc[n].动画=引擎.场景.资源:载入(ls[3],"网易WDF动画",ls[1])
            self.npc[n].名称=数据[n].名称
            self.npc[n].包围盒=包围盒:创建(150,192,64,18)
            self.npc[n].包围盒:置坐标(18,30)
            self.npc[n].包围盒:更新宽高(string.len(数据[n].名称)*9,18)
            self.npc[n].x=数据[n].x
            self.npc[n].y=数据[n].y
            self.npc[n].动画:置方向(数据[n].方向)
            self.npc[n].称谓=数据[n].称谓
     	 end
     end
 end


function 地图类:重叠检测()


 if self.单位重叠 or self.名称重叠 then

   return false

   end
 return true
 end



function 地图类:更新(pos,dt)

  self.单位重叠=false
	if self.创建==false  then return 0 end

	local 主角位置  = 生成XY(math.ceil(pos.x/320), math.ceil(pos.y/240))


self.开始位置.x = 主角位置.x - 4
 self.结束位置.x = 主角位置.x + 4
  self.开始位置.y = 主角位置.y - 4
 self.结束位置.y = 主角位置.y + 4

  if self.结束位置.x > self.列数 then
    self.结束位置.x = self.列数
  end
  if self.开始位置.x < 1 then
    self.开始位置.x = 1
     self.结束位置.x =  self.结束位置.x + 1
  end
  if  self.结束位置.y > self.行数 then
     self.结束位置.y = self.行数
  end
  if self.开始位置.y < 1 then
    self.开始位置.y = 1
  end





 self.点击动作=false
 self.右键点击=false
 self.重叠数据={}
 self.起始xy={x=鼠标.x,y=鼠标.y}
 self.坐标重叠=nil






 end


function 地图类:显示(偏移)
-- if  全局变量.地图开关==false then return 0 end
   if self.创建==false  then return 0 end

  local id---
  local zz----
local maps = self.map

	for h = self.开始位置.y, self.结束位置.y do
		for  l = self.开始位置.x, self.结束位置.x  do
			if  self.地表组[h]~=nil and self.地表组[h][l]~=nil then
			   if  (not self.地表组[h][l].纹理)then
				   self.地表组[h][l].纹理 =self.map:取纹理(self.地表组[h][l].id)
			   end
			   self.精灵:置纹理(self.地表组[h][l].纹理)
			   self.精灵:显示(self.地表组[h][l].xy + 偏移)
      for i,v in ipairs(self.地表组[h][l].遮罩) do

         tp.屏幕:加入(v:载入(self.map))

         end
			 end
		end
	end



















		-- local 障碍宽度,障碍高度 = math.ceil(self.宽度/20)-1,math.ceil(self.高度/20)-1
		-- local 障碍位置  = 生成XY(math.ceil(tp.屏幕.主角.xy.x/20), math.ceil(tp.屏幕.主角.xy.y/20))
		-- if(障碍位置.x < 16)then
		-- 	self.开始位置1.x= 0
		-- 	self.结束位置1.x = 32
		-- elseif(障碍位置.x >= 障碍宽度- 16)then
		-- 	self.开始位置1.x = 障碍位置.x - 32
		-- 	self.结束位置1.x = 障碍宽度
		-- else
		-- 	 self.开始位置1.x = 障碍位置.x - 16
		-- 	 self.结束位置1.x = 障碍位置.x + 16
		-- end

		-- if(障碍位置.y < 12)then
		-- 	self.开始位置1.y = 0
		-- 	self.结束位置1.y = 24
		-- elseif(障碍位置.y >= 障碍高度-12 )then
		-- 	self.开始位置1.y = 障碍高度 - 24
		-- 	self.结束位置1.y = 障碍高度
		-- else
		-- 	self.开始位置1.y = 障碍位置.y - 12
		-- 	self.结束位置1.y = 障碍位置.y + 12
		-- end
 --传送圈类:显示()



end

return 地图类
