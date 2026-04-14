--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2022-10-28 14:01:36
-- 梦幻西游游戏资源破解 baidwwy@vip.qq.com(313738139) 老毕   和 C++PrimerPlus 717535046 这俩位大神破解所以资源
--======================================================================--
local ffi     = require("ffi")
local _bor    = bit.bor
local _lshift = bit.lshift
local _rshift = bit.rshift
local _band   = bit.band
local _copy   = ffi.copy
local _cast   = ffi.cast
local _new    = ffi.new
local _string = ffi.string

local function _修复图片(dst, src, slen)
    local s,d,dlen = 0,0,0
    -- 如果源数据不以 0xFF 开头, 直接复制源数据 (可能已是标准 JPEG)
    if slen > 0 and src[0] ~= 0xFF then
        _copy(dst, src, slen)
        return slen
    end
    while s<slen and src[s]==0xFF do
        dst[d]=0xFF;d=d+1;s=s+1
        if src[s]==0xD8 then
            dst[d]=src[s];
            d=d+1;s=s+1
        elseif src[s]==0xA0 then--删除FFA0
            d=d-1;s=s+1
        elseif src[s]==0xC0 or src[s]==0xC4 or src[s]==0xDB then
            dst[d]=src[s];
            d=d+1;s=s+1
            local len = _bor(_lshift(src[s], 8),src[s+1])--Intel顺序
            for i=1,len do
                dst[d]=src[s]
                d=d+1;s=s+1
            end
        elseif src[s]==0xDA then--00 09 为 00 0C  最后添加 00 3F 00
            dst[d]=0xDA;d=d+1
            dst[d]=0x00;d=d+1
            dst[d]=0x0C;d=d+1
            s=s+1
            local len = _bor(_lshift(src[s], 8),src[s+1])-2
            s=s+2
            for i=1,len do
                dst[d]=src[s]
                d=d+1;s=s+1
            end
            dst[d]=0x00;d=d+1
            dst[d]=0x3F;d=d+1
            dst[d]=0x00;d=d+1
            for i=1,slen-s do--循环处理0xFFDA到0xFFD9之间所有的0xFF替换为0xFF00
                if src[s] == 0xFF then
                    dst[d]=0xFF;d=d+1
                    dst[d]=0x00;d=d+1
                    s=s+1;dlen=dlen+1
                else
                    dst[d]=src[s];
                    d=d+1;s=s+1
                end
            end
            dst[d-2]=0xD9
            break
        end
    end
    return dlen+slen
end
local function _解压数据(ip,op)
    local t,o,i,m = 0,0,0,0
    local run = 1
    if ip[i]>17 then
        t=ip[i]-17;i=i+1
        if t<4 then
            repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
            t=ip[i];i=i+1
            run = 0
        else
            repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
            run = 2
        end

    end
    while true do
    ::continue::
        if run == 1 then
            t=ip[i];i=i+1
            if t<16 then
                if t==0 then
                    while ip[i]==0 do t=t+255;i=i+1 end
                    t=t+15+ip[i];i=i+1
                end
                t=t-1+4
                repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
                run = 2
            end
        end
        if run == 2 then--first_literal_run
            run = 1
            t=ip[i];i=i+1
            if t<16 then
                m=o-0x0801-_rshift(t, 2)-_lshift(ip[i], 2);i=i+1
                op[o]=op[m];o=o+1;m=m+1
                op[o]=op[m];o=o+1;m=m+1
                op[o]=op[m];o=o+1;
                t=_band(ip[-2],3)
                if t==0 then goto continue;end
                repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
                t=ip[i];i=i+1
            end
        else run = 1 end
        while true do
            if t>=64 then
                m=o-1-_band(_rshift(t,2),7)-_lshift(ip[i],3);i=i+1
                t=_rshift(t,5)+1
                repeat op[o]=op[m];o=o+1;m=m+1;t=t-1 until t==0
                goto match_done;
            elseif t>=32 then
                t=_band(t,31)
                if t==0 then
                    while ip[i]==0 do t=t+255;i=i+1 end
                    t=t+31+ip[i];i=i+1
                end
                m=o-1-_rshift(_bor(ip[i],_lshift(ip[i+1],8)),2);i=i+2--short

            elseif t>=16 then
                m=o-_lshift(_band(t,8),11)
                t=_band(t,7)
                if t==0 then
                    while ip[i]==0 do t=t+255;i=i+1 end
                    t=t+7+ip[i];i=i+1
                end
                m=m-_rshift(_bor(ip[i],_lshift(ip[i+1],8)),2);i=i+2--short
                if m==o then--结束
                    return o
                end
                m=m-0x4000
            else
                m=o-1-_rshift(t,2)-_lshift(ip[i],2);i=i+1
                op[o]=op[m];o=o+1;m=m+1
                op[o]=op[m];o=o+1;
                goto match_done;
            end
            t=t+2
            repeat op[o]=op[m];o=o+1;m=m+1;t=t-1 until t==0
            ::match_done::
            t=_band(ip[i-2],3)
            if t==0 then break end
            repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
            t=ip[i];i=i+1
        end
    end
end
--[[local function _解压数据(inp,out)
    local op = _cast('unsigned char*',out)
    local ip = _cast('unsigned char*',inp)
    local t,o,i,m = 0,0,0,0
    local run = 1
    if ip[i]>17 then
        t=ip[i]-17;i=i+1
        if t<4 then
            repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
            t=ip[i];i=i+1
            run = 0
        else
            repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
            run = 2
        end
    end
    while true do
    ::continue::
        if run == 1 then
            t=ip[i];i=i+1
            if t<16 then
                if t==0 then
                    while ip[i]==0 do t=t+255;i=i+1 end
                    t=t+15+ip[i];i=i+1
                end
                t=t-1+4
                repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
                run = 2
            end
        end
        if run == 2 then--first_literal_run
            run = 1
            t=ip[i];i=i+1
            if t<16 then
                m=o-0x0801-_rshift(t, 2)-_lshift(ip[i], 2);i=i+1
                op[o]=op[m];o=o+1;m=m+1
                op[o]=op[m];o=o+1;m=m+1
                op[o]=op[m];o=o+1;
                t=_band(ip[-2],3)
                if t==0 then goto continue;end
                repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
                t=ip[i];i=i+1
            end
        else run = 1 end
        while true do
            if t>=64 then
                m=o-1-_band(_rshift(t,2),7)-_lshift(ip[i],3);i=i+1
                t=_rshift(t,5)+1
                repeat op[o]=op[m];o=o+1;m=m+1;t=t-1 until t==0
                goto match_done;
            elseif t>=32 then
                t=_band(t,31)
                if t==0 then
                    while ip[i]==0 do t=t+255;i=i+1 end
                    t=t+31+ip[i];i=i+1
                end
                m=o-1-_rshift(_bor(ip[i],_lshift(ip[i+1],8)),2);i=i+2--short
            elseif t>=16 then
                m=o-_lshift(_band(t,8),11)
                t=_band(t,7)
                if t==0 then
                    while ip[i]==0 do t=t+255;i=i+1 end
                    t=t+7+ip[i];i=i+1
                end
                m=m-_rshift(_bor(ip[i],_lshift(ip[i+1],8)),2);i=i+2--short
                if m==o then--结束
                    return o
                end
                m=m-0x4000
            else
                m=o-1-_rshift(t,2)-_lshift(ip[i],2);i=i+1
                op[o]=op[m];o=o+1;m=m+1
                op[o]=op[m];o=o+1;
                goto match_done;
            end
            t=t+2
            repeat op[o]=op[m];o=o+1;m=m+1;t=t-1 until t==0
            ::match_done::
            t=_band(ip[i-2],3)
            if t==0 then break end
            repeat op[o]=ip[i];o=o+1;i=i+1;t=t-1 until t==0
            t=ip[i];i=i+1
        end
    end
end]]

local map = class()
local bs  = require("script/resources/backend_selector")
local wls = bs.getTextureClass()
local jls = bs.getSpriteClass()
local 文件  = require("script/resources/file_class")
local 空纹理 = wls():空白纹理(320,240)
local ceil  = math.ceil
local floor = math.floor
local insert = table.insert

-- gdxy_workflow DLL: 正确解析XPAM/0.1M两种MAP格式的JPEG瓦片
local _gdxy
local _utf8_to_ansi  -- UTF-8路径转GBK, 用于DLL的const char*参数
do
    local cdefOk = pcall(ffi.cdef, [[
        typedef void* GDXYWFHandle;
        typedef struct {
            char flag[5]; int32_t width; int32_t height;
            int32_t row_num; int32_t col_num; int32_t block_num;
            int32_t cell_row_num; int32_t cell_col_num;
            size_t mask_count; size_t block_count;
        } GDXYWFMapInfo;
        void* __stdcall LoadLibraryW(const wchar_t*);
        void* __stdcall GetProcAddress(void*, const char*);
        int __stdcall MultiByteToWideChar(unsigned int, unsigned long, const char*, int, wchar_t*, int);
        int __stdcall SetDllDirectoryW(const wchar_t*);
    ]])
    pcall(ffi.cdef, "int __stdcall WideCharToMultiByte(unsigned int, unsigned long, const wchar_t*, int, char*, int, const char*, int*);")
    local CP_UTF8 = 65001
    local CP_ACP  = 0
    local function utf8_to_wide(s)
        local len = ffi.C.MultiByteToWideChar(CP_UTF8, 0, s, #s, nil, 0)
        if len <= 0 then return nil end
        local buf = _new("wchar_t[?]", len + 1)
        ffi.C.MultiByteToWideChar(CP_UTF8, 0, s, #s, buf, len)
        buf[len] = 0
        return buf
    end
    _utf8_to_ansi = function(s)
        local wide = utf8_to_wide(s)
        if not wide then return s end
        local wlen = ffi.C.MultiByteToWideChar(CP_UTF8, 0, s, #s, nil, 0)
        local alen = ffi.C.WideCharToMultiByte(CP_ACP, 0, wide, wlen, nil, 0, nil, nil)
        if alen <= 0 then return s end
        local buf = _new("char[?]", alen + 1)
        ffi.C.WideCharToMultiByte(CP_ACP, 0, wide, wlen, buf, alen, nil, nil)
        buf[alen] = 0
        return _string(buf, alen)
    end
    local srcDir = love.filesystem.getSource():gsub("/","\\")
    local libDir = srcDir .. "\\Lib"
    local wideLibDir = utf8_to_wide(libDir)
    if wideLibDir then ffi.C.SetDllDirectoryW(wideLibDir) end
    local widePath = utf8_to_wide(libDir .. "\\gdxy_workflow.dll")
    local mod = widePath and ffi.C.LoadLibraryW(widePath) or nil
    if mod ~= nil then
        local function gpa(name)
            return ffi.C.GetProcAddress(mod, name)
        end
        _gdxy = {
            create      = _cast("void* (__cdecl *)(void)", gpa("gdxywf_create")),
            destroy     = _cast("void (__cdecl *)(void*)", gpa("gdxywf_destroy")),
            free_buffer = _cast("void (__cdecl *)(uint8_t*)", gpa("gdxywf_free_buffer")),
            map_open    = _cast("int (__cdecl *)(void*, const char*)", gpa("gdxywf_map_open")),
            map_get_info= _cast("int (__cdecl *)(void*, GDXYWFMapInfo*)", gpa("gdxywf_map_get_info")),
            map_get_block_jpeg = _cast("int (__cdecl *)(void*, int, int, uint8_t**, size_t*)", gpa("gdxywf_map_get_block_jpeg")),
        }
    end
end

function map:初始化(路径)
    self.int  = _new('uint32_t[1]')
    self.File = 文件(路径)
    self.File:读入数据(self.int)
    self.File:移动读写位置(0)
    self.Flag = _string(self.int,4)
    local head   = self.File:读入数据(_new("MAP_HEADER"))
    self.Height  = head.Height
    self.Width   = head.Width
    self.MapRowNum = ceil(head.Height/240)--行数
    self.MapColNum = ceil(head.Width/320)--列数
    self.MapNum    = self.MapRowNum*self.MapColNum
    self.MapList   = self.File:读入数据(_new("uint32_t[?]",self.MapNum))--图块偏移
    self.File:读入数据(self.int)--遮罩列表偏移
    local maskOffset = self.int[0]

    -- 用DLL打开map (XPAM/0.1M均支持)
    if _gdxy then
        local h = _gdxy.create()
        if h ~= nil then
            local winPath = _utf8_to_ansi(路径:gsub("/","\\"))
            if _gdxy.map_open(h, winPath) ~= 0 then
                self._gdxyHandle = ffi.gc(h, _gdxy.destroy)
            else
                _gdxy.destroy(h)
            end
        end
    end

    -- XPAM格式跳过HGPJ预览块 (如果无DLL则仍需手动构建头)
    if self.Flag == 'XPAM' then
        local blk = _new("BlockHead")
        self.File:读入数据(blk)  -- HGPJ BlockHead
        self.File:移动读写位置(blk.Size, self.File.SEEK_CUR) -- 跳过预览数据
    end

    self.File:移动读写位置(maskOffset)
    self.MaskNum = self.File:读入数据(self.int)[0]--遮罩数量
    if self.MaskNum>0 then
        self.MaskList = self.File:读入数据(_new("uint32_t[?]",self.MaskNum))--遮罩数据偏移
    end
    self.Block  = _new("BlockHead")
    self.MInfo  = _new("MaskInfo")
    self.Temp   = _new('unsigned char[1048576]')--1MB
    self.Temp2  = self.Temp+524288
    self.Mask   = _new('unsigned char[524288]')--0.5MB
    self.缓存   = {}
end

function map:取纹理(id)
    if id>=0 and id<self.MapNum then
        if not self.缓存[id] then
            -- DLL路径: gdxy_workflow直接返回标准JPEG
            if self._gdxyHandle then
                local repairs = (self.Flag == 'XPAM') and {0,1} or {1}
                for _, repair in ipairs(repairs) do
                    local out_data = _new("uint8_t*[1]")
                    local out_size = _new("size_t[1]")
                    if _gdxy.map_get_block_jpeg(self._gdxyHandle, id, repair, out_data, out_size) ~= 0 then
                        local sz = tonumber(out_size[0])
                        if sz > 0 then
                            local jpgStr = _string(out_data[0], sz)
                            _gdxy.free_buffer(out_data[0])
                            local ok, imgData = pcall(function()
                                local fd = love.filesystem.newFileData(jpgStr, "tile.jpg")
                                return love.image.newImageData(fd)
                            end)
                            if ok and imgData then
                                self.缓存[id] = wls(imgData)
                                break
                            end
                        else
                            _gdxy.free_buffer(out_data[0])
                        end
                    end
                end
            end
            -- 回退: 0.1M格式用原始_修复图片
            if not self.缓存[id] then
                self.File:移动读写位置(self.MapList[id])
                self.File:读入数据(self.int)--附近遮罩数量
                if self.int[0]>0 and self.Flag ~= 'XPAM' then
                    self.File:移动读写位置(self.int[0]*4,self.File.SEEK_CUR)
                end
                self.File:读入数据(self.Block)
                local blockSize = self.Block.Size
                if blockSize <= 0 or blockSize > 500000 then
                    self.缓存[id] = 空纹理
                    return 空纹理
                end
                local Flag = _string(self.Block.Flag,4)
                if Flag == 'GEPJ' then
                    self.File:读入数据(self.Temp2,blockSize)
                    self.Block.Size = _修复图片(self.Temp,self.Temp2,blockSize)
                else
                    self.File:读入数据(self.Temp,blockSize)
                end
                self.缓存[id] = wls(self.Temp,self.Block.Size)
            end
        end
        return self.缓存[id]
    end
    return 空纹理
end

function map:取障碍()
    if self.Flag=='0.1M' then
        local Clen = (self.MapColNum-1)*16 --定位下一行
        local Blen = self.MapColNum*192 --定位块起始
        local n,w,c,Flag = 0
        local cell = _new('unsigned char[192]')
        local t1,int   = self.Temp,self.int
        for h=0,self.MapRowNum-1 do
            for l=0,self.MapColNum-1 do
                self.File:移动读写位置(self.MapList[n]);n=n+1
                self.File:读入数据(int)--附近遮罩数量
                if int[0]>0 then --(MAPX只记录数量)
                    self.File:移动读写位置(int[0]*4,self.File.SEEK_CUR)
                end
                repeat
                    self.File:读入数据(self.Block)
                    Flag = _string(self.Block.Flag,4)
                    if Flag == 'LLEC' then
                        self.File:读入数据(cell,self.Block.Size)
                        w = h*Blen+l*16
                        c = 0
                        for hh=1,12 do
                            for ll=1,16 do
                                t1[w]=cell[c]
                                w=w+1;c=c+1
                            end
                            w=w+Clen
                        end
                        break
                    elseif Flag == "\0\0\0\0" then
                        break
                    else
                        self.File:移动读写位置(self.Block.Size,self.File.SEEK_CUR)
                    end
                until false
            end
        end
        return ffi.getptr(t1),self.MapNum*192
    end
end

function map:取遮罩(id)
    if id>=0 and id<self.MaskNum then
        self.File:移动读写位置(self.MaskList[id])
        local info = self.MInfo
        local mask = self.Mask
        self.File:读入数据(info)
        self.File:读入数据(mask,info.Size)
        local dedata = _cast('unsigned char*',mask+info.Size)
        if _解压数据(_cast('unsigned char*',mask),dedata) == floor((info.Width+3)/4)*info.Height then
            local mapid   = floor(info.X/320)+floor(info.Y/240)*self.MapColNum--底图ID
            local picx    = info.X%320--遮罩所在当前底图偏移
            local picy    = info.Y%240
            local pixy    = picy*320--像素行位置
            local mappic  = self:取纹理(mapid)
            local maskpic = wls():空白纹理(info.Width,info.Height)
            local mappix  = _cast('int*',mappic:锁定())
            local maskpix = _cast('int*',maskpic:锁定())
            local bitidx,alpha,d,m = 0,0,0,0
            for y=0,info.Height-1 do
                for x=0,info.Width-1 do
                    alpha      = _band(_rshift(dedata[d],bitidx),3)--取当前字节中值，2bit
                    maskpix[m] = _bor(_band(mappix[pixy + picx + x],16777215),_lshift(alpha==3 and 150 or alpha,24))
                    m = m+1;bitidx=bitidx+2--每两位代表一像素
                    if bitidx==8 then
                        bitidx = 0;d = d+1
                    end
                end
                picy=picy+1;pixy=pixy+320--下行像素位置
                if picy==240 then--下一块
                    picy=0;pixy=0
                    mappic:解锁()
                    mapid=mapid+self.MapColNum
                    if mapid<self.MapNum then
                        mappic  = self:取纹理(mapid)
                        mappix  = _cast('int*',mappic:锁定())
                    end
                end
                if bitidx~=0 then--因为数据是4对齐，这是判断是否多余，多余就跳过。
                    bitidx=0;d = d+1
                end
            end
            mappic:解锁();maskpic:解锁()
            return maskpic,info.X,info.Y,info.Width,info.Height,id
        end
    end
    return self.空纹理,0,0
end

function map:取附近遮罩(id)
    local r = {}
    if id<self.MapNum then
        self.File:移动读写位置(self.MapList[id])
        self.File:读入数据(self.int)--附近遮罩数量
        if self.int[0]>0 and self.Flag ~= 'XPAM' then
            local temp = _cast("uint32_t*",self.Temp)
            self.File:读入数据(temp,self.int[0]*4)
            for i=0,self.int[0]-1 do
                r[i+1] = temp[i]
            end
        end
    end
    return r
end

return map