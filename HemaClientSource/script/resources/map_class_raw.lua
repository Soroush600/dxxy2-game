local __map = require "glow.map"
local MAP类 = class()
local ffi     = require("ffi")
function MAP类:初始化(文件,指针,长度)
    self.map = __map()
    self.map:SetL(__gge.state)
    self.p = 指针
    if self.map:OpenFile(文件,指针,长度) then
        local head  = self.map:GetHeaderInfo()
        self.宽度 = head.Width
        self.高度 = head.Height
        self.行数 = head.MapRowNum
        self.列数 = head.MapColNum
        self.数量 = head.MapNum --地图块数量
        self.遮罩数量 = head.MaskNum
    else
        error("打开失败->"..文件)
    end
    self.缓存 = {}
    self.遮罩 = {}

end

function MAP类:取纹理(id)
    -- assert(id>=0 and id<self.数量, "地图id错误")
    if not self.缓存[id] then
        self.缓存[id] =  require ("gge纹理类")(self.map:GetPic(id))
    end
    return self.缓存[id]
end
function MAP类:取精灵(id)
    local 纹理 =  self:取纹理(id)
    local 精灵 = require("script/resources/gge_sprite_class")(纹理)

    return 精灵
end
function MAP类:取附近遮罩(id)
    return self.map:GetMaskID(id),1
end


function MAP类:取遮罩(id)
    assert(id>=0 and id<self.遮罩数量, "遮罩id错误")
    if not self.遮罩[id] then
        self.遮罩[id] =  require ("gge纹理类")(self.map:GetMask(id))
    end
    local Rece=self:取遮罩信息(id)
    return self.遮罩[id],Rece.X,Rece.Y,Rece.Width,Rece.Height
end

function MAP类:取障碍()
    return self.p,self.map:GetCell()
end
function MAP类:取遮罩信息(id)
    return self.map:GetMaskInfo(id)
end
function MAP类:切割遮罩(id)--按20宽度切割成精灵
    local 数据 = self:取遮罩(id)
    local r,精灵 = {}
    for x=0,数据.W,20 do
        if x<数据.W then
            if x+20>数据.W then
                精灵 = require("script/resources/gge_sprite_class")(数据.T,x,0,数据.W-x,数据.H)
                精灵.排序点 = 数据.Y+数据.T.排序点[x]
            else
                精灵 = require("script/resources/gge_sprite_class")(数据.T,x,0,20,数据.H)
                精灵.排序点 = 数据.Y+数据.T.排序点[x+10]
            end
            精灵.X=数据.X+x
            精灵.Y=数据.Y
            --精灵.id=id
            table.insert(r, 精灵)
        end
    end
    return r
end
return MAP类