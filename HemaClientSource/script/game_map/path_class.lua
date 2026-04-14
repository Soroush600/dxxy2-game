-- @作者: 9527
-- @邮箱:  952714444@qq.com
-- @创建时间:   2018-03-03 02:34:19
-- @最后修改来自: 9527
-- @Last Modified time: 2021-05-07 04:16:27
-- @作者: 9527
-- @邮箱:  952714444@qq.com
-- @创建时间:   2018-03-03 02:34:19
-- @最后修改来自: 9527
-- @Last Modified time: 2018-08-04 14:30:43
local 路径类 = class()
local 成功, Astart类 = pcall(require, "Astart类")
if not 成功 then
    Astart类 = require("script/resources/astart_class")
end

function 路径类:初始化()

end

function 路径类:载入路径(w,h,buf,len)
    self.l_A = Astart类(w,h,buf,len)
    self.l_路径 = {}
end

function 路径类:检查点(x,y)
    return self.l_A:检查点(x,y)
end
function 路径类:取路径()
    return self.l_路径
end

function 路径类:寻路1(xy,txy)

  return self.l_A:取路径( math.floor(xy.x/20), math.floor(xy.y/20), math.floor(txy.x/20), math.floor(txy.y/20))

 end
function 路径类:寻路(xy,txy,飞行器)
    xy=require("gge_coordinate_class")(xy.x,xy.y)
    txy=require("gge_coordinate_class")(txy.x,txy.y)
    local x,y       = self:坐标算格子(xy)
    local tx,ty     = self:坐标算格子(txy)

    if self:判断直线障碍(xy,txy) and (飞行器==""  or 飞行器==nil) then


        if not self:检查点(tx,ty) then--目标是障碍
            tx,ty = self:坐标算格子(self:最近坐标(txy) or xy)
        end
        if not self:检查点(x,y) then--卡障碍
            x,y = self:坐标算格子(self:最近坐标(xy))
        end
        self.l_路径 = self.l_A:取路径(x,y,tx,ty)
    else
        self.l_路径 = {require("gge_coordinate_class")(txy.x/20,txy.y/20)}
    end

    return self.l_路径
end

-- function 路径类:寻路(xy,txy,s)
--     local x,y       = xy.x,xy.y
--     local tx,ty     = txy.x,txy.y
--     if self:判断直线障碍(xy,txy) then
--         if not self:检查点(tx,ty) then
--             tx, ty = self:坐标算格子(self:最近坐标(txy) or xy)
--         end
--         if not self:检查点(x,y) then
--             x,y = self:坐标算格子(self:最近坐标(xy))
--         end
--         self.l_路径 = self.l_A:取路径(x,y,tx,ty)
--         self:下一点(self.l_路径[1])
--         if #self.l_路径 == 0 then
--             if not self:检查点(tx,ty) then
--                 tx, ty = self:坐标算格子(self:最近坐标(txy) or xy)
--             end
--             if not self:检查点(x,y) then
--                 x,y = self:坐标算格子(self:最近坐标(xy))
--             end
--             self.l_路径 = self.l_A:取路径(x,y,tx,ty)
--             if #self.l_路径 > 1 then
--                 self.l_路径 = self:寻路1(self.l_路径)
--             end
--         end
--         return self.l_路径
--     else
--         return {xys(txy.x,txy.y)}
--     end
-- end
function 路径类:下一点(xy)
    if xy then
        local 坐标,位置 = self.l_路径[1],#self.l_路径
        for i,v in ipairs(self.l_路径) do
            if self:判断直线障碍(xy,self:格子算坐标(v)) then
                位置 = i
                break
            else
                坐标 = v
            end
        end
        for i=1,位置 do
            table.remove(self.l_路径, 1)
        end
        坐标 = self:格子算坐标(坐标)
        坐标.请求 = true
        return 坐标
    end
    return #self.l_路径>0
end
function 路径类:判断直线障碍(xy,txy)
    local 距离 = xy:取距离(txy)-10
    local 孤度 = xy:取弧度(txy)

    local 坐标
    repeat
        坐标 = xy:取距离坐标(距离,孤度)
        if not self:检查点(self:坐标算格子(坐标))then
            return true
        end
        距离 = 距离 -10
    until 距离<0
    return false
end
function 路径类:最近坐标(xy)--最近可以行走的坐标
    local 距离 = 20
    local 坐标
    repeat
        for i=0,6,0.5 do
            坐标 = xy:取距离坐标(距离,i)
            if self:检查点(self:坐标算格子(坐标))then
                return 坐标
            end
        end
        距离 = 距离+20
    until 距离>500
end
function 路径类:坐标算格子(x,y)

    if type(x) == 'table' then
        y,x = x.y,x.x
    else
       if x==nil or y==nil then return {x=1,y=1} end
    end
    local rx,ry = x/20,y/20
    return math.floor(x/20),math.floor(y/20)
end
function 路径类:格子算坐标(x,y)
    if type(x) == 'table' then
        y,x = x.y,x.x
    end
    local rx,ry = x*20,y*20
    return require("gge_coordinate_class")(rx,ry)
end
return 路径类










-- local 超级寻路 = class()
-- local floor = math.floor
-- local remove = table.remove
-- local jls = 取两点距离
-- local zbs = 取距离坐标
-- local hds = 取两点孤度
-- local ax1 = require("astart_class")
-- local xys = 生成XY

-- function 超级寻路:初始化(v,w,h,buf,len)
--     self.l_A = ax1(w,h,buf,len)
--     self.l_路径 = {}
--     self.l_宽度 = w
--     self.l_高度 = h
-- end

-- function 超级寻路:检查点(x,y)
--     return self.l_A:检查点(x,y)
-- end

-- function 超级寻路:寻路(xy,txy,s)
--     local x,y       = xy.x,xy.y
--     local tx,ty     = txy.x,txy.y
--     if self:判断直线障碍(xy,txy) then
--         if not self:检查点(tx,ty) then
--             tx, ty = self:坐标算格子(self:最近坐标(txy) or xy)
--         end
--         if not self:检查点(x,y) then
--             x,y = self:坐标算格子(self:最近坐标(xy))
--         end
--         self.l_路径 = self.l_A:取路径(x,y,tx,ty)
--         self:下一点(self.l_路径[1])
--         if #self.l_路径 == 0 then
--             if not self:检查点(tx,ty) then
--                 tx, ty = self:坐标算格子(self:最近坐标(txy) or xy)
--             end
--             if not self:检查点(x,y) then
--                 x,y = self:坐标算格子(self:最近坐标(xy))
--             end
--             self.l_路径 = self.l_A:取路径(x,y,tx,ty)
--             if #self.l_路径 > 1 then
--                 self.l_路径 = self:寻路1(self.l_路径)
--             end
--         end
--         return self.l_路径
--     else
--         return {xys(txy.x,txy.y)}
--     end
-- end

-- function 超级寻路:寻路1(xy,xy1)
--     local xn = #xy
--     if self:判断直线障碍(xy[1],xy[xn]) then
--         remove(xy, 1)
--         return self:并行下一点(xy)
--     else
--         return {xy[xn]}
--     end
-- end

-- function 超级寻路:并行下一点(xy)
--     local 位置 = #xy
--     if 位置 > 1 then
--         local 最后 = xy[位置]
--         for i=2,#xy do
--             if self:判断直线障碍(xy[1],xy[i]) then
--                 位置 = i
--                 break
--             end
--         end
--         for i=1,位置 do
--             remove(xy, 1)
--         end
--         if #xy == 0 then
--             xy = 最后
--         end
--         return xy
--     end
-- end

-- function 超级寻路:下一点(xy)
--     if #self.l_路径 > 1 then
--         local 位置 = #self.l_路径
--         local 最后 = self.l_路径[位置]
--         for i=2,#self.l_路径 do
--             if self:判断直线障碍(self.l_路径[1],self.l_路径[i]) then
--                 位置 = i
--                 break
--             end
--         end
--         for i=1,位置  do
--             remove(self.l_路径, 1)
--         end
--         if #self.l_路径 == 0 then
--             self.l_路径 = 最后
--         end
--     end
-- end

-- function 超级寻路:判断直线障碍(xy,txy,v)
--     local 距离 = jls(xy,txy) - 1.5
--     local 孤度 = hds(xy,txy)
--     local 坐标
--     repeat
--         坐标 = zbs(xy,距离,孤度)
--         if not self:检查点(坐标.x,坐标.y) then
--             return true
--         end
--         距离 = 距离 - 0.5
--     until 距离 < 0
-- end


-- function 超级寻路:最近坐标(xy)--最近可以行走的坐标
--     local 距离 = 1
--     local 坐标
--     repeat
--         for i=0,6,0.5 do
--             坐标 = zbs(xy,距离,i)
--             if self:检查点(self:坐标算格子(坐标))then
--                 return 坐标
--             end
--         end 距离 = 距离 + 1
--     until 距离 > 300
-- end

-- function 超级寻路:坐标算格子(x,y)
--     y,x = x.y,x.x
--     return x,y
-- end

-- return 超级寻路
