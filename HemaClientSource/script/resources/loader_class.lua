local 资源类_加载 = class()
local bs = require("script/resources/backend_selector")
local aaaa = bs.getTextureClass()
local aaab = bs.getSpriteClass()
local bbbb = require("script/resources/animation_resource")
local yq = 引擎
local _isLove = bs.isLoveBackend()

-- 音频: LOVE 模式用 love_audio_class，GGE 模式用 fmod_class
local aaac
if _isLove then
    aaac = require("script/resources/love_audio_class")
else
    aaac = require("script/resources/fmod_class")
end

local function 包装音乐对象(对象, 文件)
	if 对象 == nil then
		return nil
	end
	if 对象.文件 == nil then
		对象.文件 = 文件
	end
	if type(对象.置位置) ~= "function" then
		function 对象:置位置()
			return self
		end
	end
	return 对象
end

local function 创建音乐对象(文件)
	if _isLove then
		local love_audio = require("script/resources/love_audio_class")
		local obj = love_audio(文件)
		return 包装音乐对象(obj, 文件)
	end
	local 成功, 音效类 = pcall(require, "gge音效类")
	if 成功 and type(音效类) == "table" then
		local 音乐 = 音效类(文件)
		if 音乐 ~= nil and 音乐.isok ~= false then
			return 包装音乐对象(音乐, 文件)
		end
	end
	return 包装音乐对象(aaac(文件,2,nil,nil,0 or 0), 文件)
end

function 资源类_加载:初始化()
	self.wdf = {}
	self.记录={}
end

function 资源类_加载:打开()
	self.files = {

------------大话-------------------
"smap.wdf",
"xgwmx.wdf",--已整理
"Interface.wdf",--已整理
"dhdhss.wdf",--已整理
"dhdlxx.wdf",--已整理
"nidvd.wdf",--已整理
"dhdl.wdf",--登录ui
"dhsz.wdf",--已整理
"item.wdf",--已整理
"dhdh.wdf",--已整理
"dhdkt.wdf",--已整理
"dhbq.wdf",--已整理
"rwtx.wdf",   --已整理
"zhstx.wdf",   --已整理
"npctx.wdf",   --npc头像
"rwfsdh.wdf",  --人物法术动画
"rwfstb.wdf",   --人物法术图标
"zhsfstb.wdf",  --召唤兽法术图标
"rwmx.wdf",   --人物模型
"rwmxf.wdf",   --人物模型
"zhsmx.wdf",   --召唤兽模型
"npcmx.wdf",   --npc模型
"cestup.wdf",
"xjzy.wdf",
"xinbaobao.wdf",--新宝宝素材
"xnpc.wdf",------新NPC素材
"dhxui.wdf",-----新小地图
"xbbtx.wdf",-----新宝宝头像素材
"xnpctx.wdf",-----新npc对话素材
"xdt.wdf",   --小地图
"misc.wdf",
"hmui.wdf",
"mj.wdf",
"addon.wdf",
"smui.wdf",-----新小地图
"sm.wdf",-----新小地图
"effect.wd2",
"effect.wd1",
"maptx.wdf",
"qinling.wdf",
------测试素材文件--------
-- "登陆资源.wdf",
-- "wzife.wd2",
-- "ui.wdf",

	}



	local __wdf = require("script/resources/WDF")
	local format = string.format
	local a = wdf配置--"WDF/"
	self.id2file = {}
	for n=1,#self.files do
		self.wdf[self.files[n]] = __wdf(format("%s/%s",a,self.files[n]))
		self.记录[self.files[n]]={}
	end
end

function 资源类_加载:取偏移(file,id)
	return self.wdf[file]:读偏移(id)
end

function 资源类_加载:读数据(file,id)
	return self.wdf[file]:读数据(id)
end

function 资源类_加载:载入(文件,类型,文件号,音量,附加,fs,fs1)
	if 文件==nil or 文件=="" then
	    return self:载入未知WDF(nil,类型,文件号)
	end
	if 类型 == "网易WDF动画" then
		if 文件==nil then
		    print("注意WDF载入没有[ NIL值 ]文件")
		elseif 文件~=nil and self.wdf[文件]==nil then
			print(111)
		    print("注意WDF载入没有[ "..文件.." ]文件")
		elseif 文件~=nil and self.wdf[文件]~=nil and 文件号 ~= nil and self.wdf[文件]:读数据(文件号)==nil then
			print(文件,文件号)
			print("注意WDF载入[ "..文件.." ]文件没有[ "..tostring(文件号).." ]")
			return bbbb(self.wdf["rwfstb.wdf"]:读数据(0x00000001))
		end
		return bbbb(self.wdf[文件 or "rwfstb.wdf"]:读数据(文件号 or 0x00000001))
	elseif 类型 == "图片" then
		return aaab(aaaa(文件))
	elseif 类型 == "音乐" then
		return 创建音乐对象(文件)
	elseif 类型 == "网易WDF动画s" then
		return bbbb(文件)
	elseif 类型 == "网易锦衣动画" then
		return WAS动画类动画(self.wdf[文件]:取文件(文件号 or 0xEC4818D8))
	elseif 类型 == "网易假人动画" then
		if self.记录[文件][文件号] == nil then
	 		local 资源=bbbb(self.wdf[文件 or "cestup.wdf"]:读数据(文件号 or 0xFF997CF6))
			self.记录[文件][文件号] = DeepCopy(资源.was)
			return 资源
		else
		    return bbbb(nil,nil,DeepCopy(self.记录[文件][文件号]),2)
		end
	end
end

function DeepCopy(object)
    local lookup_table = {}
    local function _copy(object)
        if type(object) ~= "table" then
            return object
        elseif lookup_table[object] then
            return lookup_table[object]
        end
        local new_table = {}
        lookup_table[object] = new_table
        for key, value in pairs(object) do
            new_table[_copy(key)] = _copy(value)
        end
        return setmetatable(new_table, getmetatable(object))
    end
    return _copy(object)
end


function 资源类_加载:载入未知WDF(file1,类型,id)
	if id and tonumber(id) > 0 and file1 == nil then
		for i,o in pairs(self.files)  do
			if 读配置(wdf配置.."/ini/"..o..".ini","Resource",id)=="1" then
				local file = o
				if not self.wdf[file] then
					self:打开(file)
				end
				self.id2file[id] = file
				return self:载入(file,类型,到整数(id))
			end
		end
	end
	return self:载入("cestup.wdf",类型,0xFCD58523)
end

return 资源类_加载
