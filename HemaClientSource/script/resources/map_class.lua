--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-04-04 15:16:03
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local 地图类 = class()
local Mask = class()

local ceil = math.ceil
local sort = table.sort
local tp,tps,hc
local h,l

local bs  = require("script/resources/backend_selector")
local hm = 取画面坐标
local  jl = bs.getSpriteClass()
local map = require("script/resources/MAP")
local _lj = require("script/resources/path_class")
local dtx = require("script/data_center/effect")
local 地表纹理 = jl()
local jl1 = bs.getSpriteClass()
local function 是否室内小地图(id)
    return id == 1015
        or id == 1016
        or id == 1017
        or id == 1018
        or id == 1019
        or id == 1020
        or id == 1021
        or id == 1027
        or id == 1028
        or id == 1029
        or id == 1030
        or id == 1070
        or id == 1092
        or id == 1209
        or id == 1210
        or id == 1211
        or id == 1212
        or id == 1236
        or id == 1140
        or id == 1174
        or id == 1301
        or id == 1208
        or id == 1465
        or id == 1473
        or id == 1529
        or id == 1537
        or id == 1538
        or id == 1635
end
local function 是否保留地图纹理(id)
    return 是否室内小地图(id)
        or id == 1091
        or id == 1131
        or id == 1136
        or id == 1140
        or id == 1175
        or id == 1197
        or id == 1201
        or id == 1293
        or id == 1294
        or id == 1296
        or id == 1301
        or id == 1402
        or id == 1473
        or id == 1616
        or id == 3187
        or id == 3243
        or id == 3244
        or id == 3245
        or id == 3246
        or id == 3247
        or id == 3248
        or id == 3249
        or id == 5037
end
local function 安全置变换矩阵(...)
    if 引擎 ~= nil and type(引擎.置变换矩阵) == "function" then
        引擎.置变换矩阵(...)
    end
end

function Mask:初始化(id,zz,mp,fit)
    self.img,self.x,self.y = mp:取遮罩(zz)
    self.zz = jl(self.img)
    self.飞行层级 = 0
    if fit ~= nil then
        self.zz:置颜色(ARGB(fit,255,255,255))
    end
    self.坐标 ={x = self.x + self.zz.宽度,y = self.y + self.zz.高度-25}
end

function Mask:显示(dt,x,y,偏移)
    --引擎.置变换矩阵(引擎.宽度2, 引擎.高度2,0,0,0,tp.飞行高度,tp.飞行高度)
    self.zz:显示(self.x + 偏移.x,self.y + 偏移.y)
    --引擎.置变换矩阵(0,0,0,0,0,0,0)
end

local function 排序(a,b)
    if a.坐标.y == b.坐标.y then
        return false
    end
    return b.坐标.y > a.坐标.y
end

function 地图类:初始化(根,根1)
    self.云雾背景 = jl1(0,0,0,全局游戏宽度,全局游戏高度)
    self.云雾背景:置颜色(0x4FEDF2F5)
    tp = 根
    tps = 根1--显示
    self.移动xy={}
    self.移动xy.x,self.移动xy.y=tp.角色坐标.x,tp.角色坐标.y
    self.飞行= false
    self.飞行标准=0.9
    self.char = ffi.new('char[2097152]')
    self.p = tonumber(ffi.cast("intptr_t",self.char))
    self.类型 = false
    self.云雾={}
    for i=1,5 do
        self.云雾[i]=tp.资源:载入('dhdh.wdf',"网易WDF动画",0xAE969347)
    end
    self.夜景=false
    self.场景人物排序 = true
    self.切图保护帧数 = 0
end

function 地图类:刷新场景人物()
    self.场景人物 = {}
    insert(self.场景人物, self.人物)
    if self.假人 ~= nil and self.假人[tp.当前地图] ~= nil then
        for i=1,#self.假人[tp.当前地图] do
            if self.假人[tp.当前地图][i] ~= nil then
                insert(self.场景人物, self.假人[tp.当前地图][i])
            end
        end
    end
    self.场景人物排序 = true
end

function 地图类:取地图数据(文件)

end

function 地图类:预载当前视野(扩展范围,中心x,中心y)
    if self.列数 == nil or self.行数 == nil or self.map == nil then
        return
    end
    扩展范围 = 扩展范围 or 7
    中心x = 中心x or tp.角色坐标.x
    中心y = 中心y or tp.角色坐标.y
    local 主角位置1 = ceil(中心x / 320)
    local 主角位置2 = ceil(中心y / 240)
    local 开始位置1 = 主角位置1 - 扩展范围
    local 结束位置1 = 主角位置1 + 扩展范围
    local 开始位置2 = 主角位置2 - 扩展范围
    local 结束位置2 = 主角位置2 + 扩展范围
    if 结束位置1 > self.列数 then
        结束位置1 = self.列数
    end
    if 开始位置1 < 1 then
        开始位置1 = 1
    end
    if 结束位置2 > self.行数 then
        结束位置2 = self.行数
    end
    if 开始位置2 < 1 then
        开始位置2 = 1
    end
    for h = 开始位置2, 结束位置2 do
        for l = 开始位置1, 结束位置1 do
            local id = ((h - 1) * self.列数 + l) - 1
            if self.db[id] == nil then
                self.db[id] = {(l - 1) * 320, (h - 1) * 240}
                self.map:取纹理(id)
            end
        end
    end
    self.预载中心x = 主角位置1
    self.预载中心y = 主角位置2
end

function 地图类:加载(文件,类型,透明度)
    if 文件==wdf配置.."/"..[[scene/6293.map]] then
        文件=wdf配置.."/"..[[scene/11931.map]]
    end
    self.类型=类型
    self.blend=200
    hc = tp.当前地图
    self.mapzz = {}
    self.db = {}
    self.纹理回收计时 = 0
    self.预载中心x = -99999
    self.预载中心y = -99999
    local _useLuaMap = 类型 or (love and love.graphics)
    if _useLuaMap then
        self.map = map(文件)
        self.宽度,self.高度,self.行数,self.列数 = self.map.Width,self.map.Height,self.map.MapRowNum,self.map.MapColNum
    else
        self.map = require("script/resources/GLOW/map_class")(文件,self.p,2097152)
        self.宽度 = self.map.宽度
        self.高度 = self.map.高度
        self.行数 = self.map.行数
        self.列数 = self.map.列数
    end
    -- 获取地图宽高
   --print(self.宽度, self.高度, 文件, 'hhhhh')
    if hc==1004 or hc==1005 or hc==1006 or hc==1007 or hc==1008 or hc==1090
    or hc==1009 or hc==6004 or hc==6005 or hc==6006 or hc==6007 or hc==6007
    or hc==6008 or hc==6009 or hc==6090 or hc==1140 or hc==1236 or hc==1201
    or hc==1091 or hc==1174  then
    self.blend=300
    end
    self.寻路 = _lj.创建(hc,self.列数*16,self.行数*12,self.map:取障碍())
    self.移动xy.x,self.移动xy.y=tp.角色坐标.x,tp.角色坐标.y
        self.传送tx = {}
            ------------------------------地图上所有特效的代码。
        self.特效cw = 取传特效表(tp.当前地图)
    if #self.特效cw > 0 then
                    for nw=1,#self.特效cw do
                            if self.特效cw[nw]~=nil then
                                  self.传送tx[nw] = dtx(self.特效cw[nw].x,self.特效cw[nw].y,self.特效cw[nw].切换,self.特效cw[nw].资源)
                            end
                    end
         end
    if 是否室内小地图(hc) and self.map ~= nil and self.map.数量 ~= nil then
        for i = 0, self.map.数量 - 1 do
            self.map:取纹理(i)
        end
    end
    self:预载当前视野(7)
    self.切图保护帧数 = 18
         ---------------
    全局临时路径=文件
    collectgarbage("collect")
end

function 地图类:重新加载(文件)

    if 文件==wdf配置.."/"..[[scene/6293.map]] then
        文件=wdf配置.."/"..[[scene/11931.map]]
    end
    self.blend=200
    hc = tp.当前地图
    self.mapzz = {}
    self.db = {}
    self.纹理回收计时 = 0
    self.预载中心x = -99999
    self.预载中心y = -99999
    local _useLuaMap = self.类型 or (love and love.graphics)
    if _useLuaMap then
        self.map = map(文件)--关联主显位置的地图文件
        self.宽度,self.高度,self.行数,self.列数 = self.map.Width,self.map.Height,self.map.MapRowNum,self.map.MapColNum
    else
        self.map = require("script/resources/GLOW/map_class")(文件,self.p,2097152)
        self.宽度 = self.map.宽度
        self.高度 = self.map.高度
        self.行数 = self.map.行数
        self.列数 = self.map.列数
    end
    if hc==1004 or hc==1005 or hc==1006 or hc==1007 or hc==1008 or hc==1090
    or hc==1009 or hc==6004 or hc==6005 or hc==6006 or hc==6007 or hc==6007
    or hc==6008 or hc==6009 or hc==6090 or hc==1140 or hc==1236 or hc==1201
    or hc==1091 or hc==1174  then
    self.blend=300
    end
    self.寻路 = _lj.创建(hc,self.列数*16,self.行数*12,self.map:取障碍())
    self.移动xy.x,self.移动xy.y=tp.角色坐标.x,tp.角色坐标.y
    self.传送tx = {}
            --------------------------------
        self.特效cw = 取传特效表(tp.当前地图)
        if #self.特效cw > 0 then
            for nw=1,#self.特效cw do
                if self.特效cw[nw]~=nil then
                    self.传送tx[nw] = dtx(self.特效cw[nw].x,self.特效cw[nw].y,self.特效cw[nw].切换,self.特效cw[nw].资源)
                end
            end
        end
    if 是否室内小地图(hc) and self.map ~= nil and self.map.数量 ~= nil then
        for i = 0, self.map.数量 - 1 do
            self.map:取纹理(i)
        end
    end
    self:预载当前视野(7)
    self.切图保护帧数 = 18
        --------------------------
    全局临时路径=文件
     collectgarbage("collect")
    self.场景人物排序 = true
end

function 地图类:刷新屏幕坐标(pos)
    if not self.屏幕 then
        self.屏幕 = 生成XY(pos.x,pos.y)
    else
        self.屏幕.x = pos.x
        self.屏幕.y = pos.y
    end
    tps.屏幕坐标 =取画面坐标(self.屏幕.x,self.屏幕.y,self.宽度,self.高度)
end

function 地图类:飞行坐骑(开关)
    if 开关 and tp.飞行高度 >= 1 then
        self.飞行 = true
        tp.场景.人物.飞行层级 = 2
        self.飘云点={x={(0-取随机数(0,600)),(0-取随机数(0,600)),(0-取随机数(0,600)),(0-取随机数(0,600)),(0-取随机数(0,600))},y={(取随机数(150,全局游戏高度-150)),(取随机数(150,全局游戏高度-150)),(取随机数(150,全局游戏高度-150)),(取随机数(150,全局游戏高度-150)),(取随机数(150,全局游戏高度-150))}}
    elseif not 开关 and tp.飞行高度 <= self.飞行标准 then
        self.飞行 = false
        tp.场景.人物.飞行层级 = 1
    end
end


function 地图类:显示(pos,偏移,xx,yy,dt,pys1)
    if (self.切图保护帧数 or 0) > 0 then
        self.切图保护帧数 = self.切图保护帧数 - 1
    end
    local mp = {}
    local 主角位置1 = ceil(pos.x/320)
    local 主角位置2 = ceil(pos.y/240)
    local 开始位置1 = 主角位置1 - 4
    local 结束位置1 = 主角位置1 + 4
    local 开始位置2 = 主角位置2 - 4
    local 结束位置2 = 主角位置2 + 4
    if self.列数==nil then
        if 全局临时路径~=nil then
            self:重新加载(全局临时路径)
        end
        return
    end
    if self.预载中心x ~= 主角位置1 or self.预载中心y ~= 主角位置2 then
        self:预载当前视野(7,pos.x,pos.y)
    end
    if 结束位置1 > self.列数 then
        结束位置1 = self.列数
    end
    if 开始位置1 < 1 then
        开始位置1 = 1
        结束位置1 = 结束位置1 + 1
    end
    if 结束位置2 > self.行数 then
        结束位置2 = self.行数
    end
    if 开始位置2 < 1 then
        开始位置2 = 1
    end

    -- local id
    -- local zz
    --低配模式 = 读配置("./config.ini","mhxy","低配模式")+0
        for h = 开始位置2, 结束位置2 do
            for  l = 开始位置1, 结束位置1 do
                id = ((h-1)*self.列数+l)-1
                if 低配模式==0  then
                    if  tp.当前地图~=1473 and tp.当前地图~=1190 and tp.当前地图~=1126  and tp.当前地图~=1091  and tp.当前地图~=1140
                     and tp.当前地图~=1635 and tp.当前地图~=1208 and tp.当前地图~=1465 and tp.当前地图~=1477
                     and tp.当前地图~=1349 and tp.当前地图~=1537 and tp.当前地图~=1538 and tp.当前地图~=1529 and tp.当前地图~=1209
                     and tp.当前地图~=1210 and tp.当前地图~=1211 and tp.当前地图~=1212 and tp.当前地图~=1015 and tp.当前地图~=1016
                     and tp.当前地图~=1017 and tp.当前地图~=1018 and tp.当前地图~=1019 and tp.当前地图~=1020 and tp.当前地图~=1021
                     and tp.当前地图~=1027 and tp.当前地图~=1028 and tp.当前地图~=1029 and tp.当前地图~=1030
                     and tp.当前地图~=3243 and tp.当前地图~=3244 and tp.当前地图~=3245 and tp.当前地图~=3246 and tp.当前地图~=3247
                     and tp.当前地图~=3248 and tp.当前地图~=3249 and tp.当前地图~=1301 and tp.当前地图~=1236
                      and (tp.当前地图<1177 or tp.当前地图>1192 )then
                        zz = self.map:取附近遮罩(id)
                        for i=1,#zz do
                            if self.mapzz[zz[i]] == nil then
                                self.mapzz[zz[i]] = 1
                                table.insert(tps.场景人物,Mask(i,zz[i],self.map,self.blend))
                                break
                            end
                        end
                    end
                end
                if self.db[id] == nil then
                    self.db[id] = {(l-1)*320,(h-1)*240}
                    self.map:取纹理(id)
                end
            end
        end


    if self.飞行 and tp.飞行高度 > self.飞行标准 then
        tp.飞行高度 = tp.飞行高度  - dt*0.15--0.0025
    elseif not self.飞行 and tp.飞行高度 < 1 then
        tp.飞行高度 = tp.飞行高度  + dt*0.15--0.0025
    end
    if not self.飞行 and tp.飞行高度>0.99 and tp.飞行高度<1 then
        tp.场景.人物:置模型()
    end
    安全置变换矩阵(引擎.宽度2, 引擎.高度2,0,0,0,tp.飞行高度,tp.飞行高度)

    for h = 开始位置2, 结束位置2 do
        for  l = 开始位置1, 结束位置1 do
            id = ((h-1)*self.列数+l)-1
            if self.db[id] ~= nil then
                地表纹理:置纹理(self.map.缓存[id])
                if 偏移 == nil or 偏移.x == nil or self.db[id] == nil or self.db[id][1] == nil or self.db[id][2] == nil then
                    if 偏移 == nil or 偏移.x == nil then
                        tp.窗口.消息框:添加文本("请截图给管理员,谢谢[ 偏移 ]地图问题","xt")
                    else
                        tp.窗口.消息框:添加文本("请截图给管理员,谢谢[ db ]地图问题","xt")
                    end
                else
                    if  ceil(self.db[id][1]/320) <=结束位置1-1 and ceil(self.db[id][2]/240) <=结束位置2-1 then
                        地表纹理:显示(self.db[id][1]+偏移.x,self.db[id][2]+偏移.y,nil,nil,飞行标准)
                    else
                        ----黑屏卡死在下面加地图编号
                        if (self.切图保护帧数 or 0) <= 0 and hc~=nil and not 是否保留地图纹理(hc) and (hc<1177 or hc>1192) then
                            地表纹理:释放()
                            self.db[id] = nil
                            self.map.缓存[id] = nil
                            local 当前时间 = os.clock()
                            if self.纹理回收计时 == nil or 当前时间 - self.纹理回收计时 >= 0.15 then
                                collectgarbage("step", 32)
                                self.纹理回收计时 = 当前时间
                            end
                        end
                    end
                end
            end
        end
    end

    if not tp.战斗中 and not tp.战斗状态 then
        if self.传送tx~=nil then
            for n=1,#self.传送tx do
                if self.特效cw[n]~=nil and self.特效cw[n].资源是否最上面 ~= 1 then
                    self.传送tx[n]:显示(dt,xx,yy,偏移)
                end
            end
        end
        local cs
        tp.选中假人 = false
        tp.文本回调 = false
        if tp.窗口.快捷技能栏:检查点(xx,yy) or tp.窗口.底图框:检查点(xx,yy) or tp.窗口.人物框:检查点(xx,yy) or tp.窗口.时辰:检查点(xx,yy) or tp.窗口.任务追踪栏:检查点(xx,yy)  then
            tp.禁止通行 = true
        end
        if tps.传送~=nil and #tps.传送~=nil then
            for n=1,#tps.传送 do
                tps.传送[n]:显示(dt,xx,yy,偏移)
            end
        end
        local rw = tps.场景人物
        if self.场景人物排序 then
            table.sort(rw,排序)
            self.场景人物排序 = false
        end
        local 飞行玩家={}
        for n=1,#rw do
            if self.飞行 then
                if rw[n].类型=="主角" then
                    self.主角=n
                elseif rw[n].类型=="玩家" and rw[n].飞行 then
                    飞行玩家[#飞行玩家+1]=n
                else
                    rw[n]:显示(dt,xx,yy,偏移)
                end
            else
                rw[n]:显示(dt,xx,yy,偏移)
            end
        end
        if self.飞行 then
            self.云雾背景:显示(-100,-100)
            for i=1,5 do
                self.云雾[i]:更新(dt)
                self.云雾[i]:显示(self.飘云点.x[i],self.飘云点.y[i])
                self.飘云点.x[i]=self.飘云点.x[i]+3
                if self.飘云点.x[i]>=全局游戏宽度 then
                    self.飘云点.x[i]=(0-取随机数(0,600))
                    self.飘云点.y[i]=(取随机数(150,全局游戏高度-150))
                end
            end
            for i=1,#飞行玩家 do
                if rw[飞行玩家[i]]~=nil and rw[飞行玩家[i]].类型 == "玩家" then
                    rw[飞行玩家[i]]:显示(dt,xx,yy,偏移)
                end
            end
            if rw[self.主角]~=nil and rw[self.主角].类型 == "主角" then
                rw[self.主角]:显示(dt,xx,yy,偏移)
            end
        end
        tps.屏幕坐标 = hm(tp.角色坐标.x,tp.角色坐标.y,self.宽度,self.高度)
    end
    安全置变换矩阵(0,0,0,0,0,0,0)
end
return 地图类;
