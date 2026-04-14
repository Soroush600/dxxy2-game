-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-10-31 16:43:25
-- @最后修改来自: baidwwy
-- @Last Modified time: 2022-01-06 18:38:57
local 自动日常 = class()
local tp

function 自动日常:初始化(根)
	tp=根
	self.延时=0
end
function 自动日常:开启(事件)
	if 事件.小鬼==true then
	    --do
	end
end
function 自动日常:运行(事件)
	self.延时=self.延时+1
	if 事件.小鬼.开关==true then
		if 事件.小鬼.进度==0 then--传送到npc
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8002,{任务="小鬼"})
		    end
		elseif 事件.小鬼.进度==1  then--点击npc
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8003,{任务="小鬼"})
		    end
		elseif 事件.小鬼.进度==2  then--点击对话选项
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8004,{任务="小鬼"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.小鬼.进度==3  then--传送到怪物
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8005,{任务="小鬼"})
		    end
		elseif 事件.小鬼.进度==4  then--获取怪物对话
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8006,{任务="小鬼"})
		    end
		elseif 事件.小鬼.进度==5  then--获取怪物对话
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8007,{任务="小鬼"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.小鬼.进度==6  then--循环计算
		    if self.延时>120 then
		        self.延时=0
		        发送数据(8008,{任务="小鬼"})
		    end
		end
	elseif 事件.鬼王.开关==true  then
		if 事件.鬼王.进度==0 then--传送到npc
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8002,{任务="鬼王"})
		    end
		elseif 事件.鬼王.进度==1 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8003,{任务="鬼王"})
		    end
		elseif 事件.鬼王.进度==2 then
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8004,{任务="鬼王"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.鬼王.进度==3 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8005,{任务="鬼王"})
		    end
		elseif 事件.鬼王.进度==4  then--获取怪物对话
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8006,{任务="鬼王"})
		    end
		elseif 事件.鬼王.进度==5  then--获取怪物对话
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8007,{任务="鬼王"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.鬼王.进度==6  then--循环计算
		    if self.延时>120 then
		        self.延时=0
		        发送数据(8008,{任务="鬼王"})
		    end
		end
	elseif 事件.修罗.开关==true  then
		if 事件.修罗.进度==0 then--传送到npc
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8002,{任务="修罗"})
		    end
		elseif 事件.修罗.进度==1 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8003,{任务="修罗"})
		    end
		elseif 事件.修罗.进度==2 then
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8004,{任务="修罗"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.修罗.进度==3 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8005,{任务="修罗"})
		    end
		elseif 事件.修罗.进度==4  then--获取怪物对话
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8006,{任务="修罗"})
		    end
		elseif 事件.修罗.进度==5  then--获取怪物对话
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8007,{任务="修罗"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.修罗.进度==6  then--循环计算
		    if self.延时>120 then
		        self.延时=0
		        发送数据(8008,{任务="修罗"})
		    end
		end
	elseif 事件.天庭.开关==true  then
		if 事件.天庭.进度==0 then--传送到npc
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8002,{任务="天庭"})
		    end
		elseif 事件.天庭.进度==1 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8003,{任务="天庭"})
		    end
		elseif 事件.天庭.进度==2 then
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8004,{任务="天庭"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.天庭.进度==3 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8005,{任务="天庭"})
		    end
		elseif 事件.天庭.进度==4 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8006,{任务="天庭"})
		    end
		elseif 事件.天庭.进度==5  then--获取怪物对话
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8007,{任务="天庭"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.天庭.进度==6  then--循环计算
		    if self.延时>120 then
		        self.延时=0
		        发送数据(8008,{任务="天庭"})
		    end
		end
	elseif 事件.降魔.开关==true  then
		if 事件.降魔.进度==0 then--传送到npc
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8002,{任务="降魔"})
		    end
		elseif 事件.降魔.进度==1 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8003,{任务="降魔"})
		    end
		elseif 事件.降魔.进度==2 then
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8004,{任务="降魔"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.降魔.进度==3 then
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8005,{任务="降魔"})
		    end
		elseif 事件.降魔.进度==4  then--获取怪物对话
		    if self.延时>60 then
		        self.延时=0
		        发送数据(8006,{任务="降魔"})
		    end
		elseif 事件.降魔.进度==5  then--获取怪物对话
		    if self.延时>30 then
		        self.延时=0
		        发送数据(8007,{任务="降魔"})
		        if tp.窗口.对话栏.可视 then
		            tp.窗口.对话栏:打开()
		        end
		    end
		elseif 事件.降魔.进度==6  then--循环计算
		    if self.延时>120 then
		        self.延时=0
		        发送数据(8008,{任务="降魔"})
		    end
		end













	end
end

return 自动日常