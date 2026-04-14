-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2020-06-07 15:48:23
-- @最后修改来自: baidwwy
-- @Last Modified time: 2020-06-07 16:34:34

local ResourceCache = class()


function ResourceCache:初始化()
	self.res = {}
end

function ResourceCache:addCache(p,res)
	self.res[p] = res
end

function ResourceCache:getCache(p)
	return self.res[p]
end

return ResourceCache