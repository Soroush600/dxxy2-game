-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2015-01-27 03:51:34
-- @最后修改来自: baidwwy
-- @Last Modified time: 2015-06-27 11:02:11
--<<=========================================================================================>>--
--音效类
local 成功, __ggeSound = pcall(require, "ggesound")
local Fmod类
if not 成功 then
	local 成功1, 模块1 = pcall(require, "script/resources/Fmod类")
	if 成功1 then
		Fmod类 = 模块1
	else
		local 成功2, 模块2 = pcall(require, "script/resources/Fmod类")
		if 成功2 then
			Fmod类 = 模块2
		end
	end
end
local _tostring = function (t) return "ggeSound",tostring(t.Sound) end
--<<=========================================================================================>>--

local GGE音效 = class()

function GGE音效:初始化(文件,大小,流)
	if type(文件) == "userdata" then
	    self.Sound = 文件
	elseif 成功 and __ggeSound ~= nil then
		self.Sound = __ggeSound(文件,流,大小 or 0)
	elseif Fmod类 ~= nil then
		self.Sound = Fmod类(文件,大小 or 0,流)
	else
		self.Sound = nil
	end

	self.isok = self.Sound ~= nil
	getmetatable(self).__tostring = _tostring
end
function GGE音效:销毁()
	if __gge.destroy then
	    print('销毁音效->'..tostring(self.Sound))
	end
end
function GGE音效:播放(重复)
	if(self.isok and self.Sound and type(self.Sound.播放) == "function")then return self.Sound:播放(重复) end
	if(self.isok and self.Sound and type(self.Sound.Play) == "function")then
		if type(self.Sound.IsPlaying) ~= "function" or not self.Sound:IsPlaying() then
			return self.Sound:Play(重复)
		end
	end
	return false
end
function GGE音效:播放_高级(音量,声道,音效,重复)
	if(self.isok and self.Sound and type(self.Sound.播放_高级) == "function")then return self.Sound:播放_高级(音量,声道,音效,重复 ) end
	if(self.isok and self.Sound and type(self.Sound.PlayEx) == "function")then return self.Sound:PlayEx(音量,声道,音效,重复 ) end
	return false
end
function GGE音效:是否播放()
	if(self.isok and self.Sound and type(self.Sound.是否播放) == "function")then return self.Sound:是否播放() end
	if(self.isok and self.Sound and type(self.Sound.IsPlaying) == "function")then return self.Sound:IsPlaying() end
	return false
end
function GGE音效:暂停()
	if(self.isok and self.Sound and type(self.Sound.暂停) == "function")then  self.Sound:暂停() end
	if(self.isok and self.Sound and type(self.Sound.Pause) == "function")then  self.Sound:Pause() end
end
function GGE音效:停止()
	if(self.isok and self.Sound and type(self.Sound.停止) == "function")then  self.Sound:停止() end
	if(self.isok and self.Sound and type(self.Sound.Stop) == "function")then  self.Sound:Stop() end
end
function GGE音效:恢复()
	if(self.isok and self.Sound and type(self.Sound.恢复) == "function")then  self.Sound:恢复() end
	if(self.isok and self.Sound and type(self.Sound.Resume) == "function")then  self.Sound:Resume() end
end
function GGE音效:声道(v)
	if(self.isok and self.Sound and type(self.Sound.声道) == "function")then  self.Sound:声道(v) end
	if(self.isok and self.Sound and type(self.Sound.SetPan) == "function")then  self.Sound:SetPan(v) end
end
function GGE音效:置音量(v)
	if(self.isok and self.Sound and type(self.Sound.置音量) == "function")then  self.Sound:置音量(v) end
	if(self.isok and self.Sound and type(self.Sound.SetVolume) == "function")then  self.Sound:SetVolume(v) end
end
-- function GGE音效:释放()
-- 	if(self.isok)then  self.Sound:Release() end
-- end

return GGE音效
