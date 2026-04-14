--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2024-03-18 22:43:34
--======================================================================--
local 自适应 = class()
-- 载入UI自适应区域
local 适应组 = {}
--适应组[1]
local floor = math.floor
local __jls = require("script/resources/gge_sprite_class")

function 自适应:加载(根)--37
	local 资源 = 根.资源
	 适应组[1] = {[0]=资源:载入('dhxui.wdf',"网易WDF动画",0x00000026).精灵} -- UI的背景底图
	 适应组[2] = {[0]=资源:载入('dhdkt.wdf',"网易WDF动画",0x00000020).精灵}--输入框
	 适应组[3] = {[0]=资源:载入('dhxui.wdf',"网易WDF动画",0x00000316).精灵}--小地图框
	 适应组[4] = {[0]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000228).精灵}
	 适应组[5] = {[0]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000229).精灵}
	 适应组[6] = {[0]=资源:载入('dhxui.wdf',"网易WDF动画",0x00000026).精灵} --
	 适应组[7] = {[0]=资源:载入('dhxui.wdf',"网易WDF动画",0x00000273).精灵}
	 适应组[8] = {[0]=资源:载入('dhxui.wdf',"网易WDF动画",0x00000273).精灵} --竖条划块
	 适应组[9] = {[0]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000347).精灵} --
	 适应组[10] = {[0]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000228).精灵} --
	 适应组[11] = {按钮=资源:载入('dhxui.wdf',"网易WDF动画",0x00000289)}--长按钮
	 适应组[12] = {按钮=资源:载入('dhxui.wdf',"网易WDF动画",0x00000124)}--短按钮
     适应组[13] = {按钮=资源:载入('dhxui.wdf',"网易WDF动画",0x00000117)}--小按钮
	 适应组[14] = {按钮=资源:载入('dhxui.wdf',"网易WDF动画",0x00000532)}--累充按钮
	 适应组[15] = {按钮=资源:载入('dhdh.wdf',"网易WDF动画",0x00000362)}
	 适应组[16] = {按钮=资源:载入('dhdh.wdf',"网易WDF动画",0x00000308)}
	 适应组[17] = {按钮=资源:载入('dhxui.wdf',"网易WDF动画",0x00000286)}--中按钮
	 适应组[18] = {[0]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000308).精灵}
	 --适应组[19] = {[0]=资源:载入('dhxui.wdf',"网易WDF动画",0x00000535).精灵}--点歌列表背景
	 适应组[37] = {[0]=资源:载入('dhdkt.wdf',"网易WDF动画",0X00000168).精灵}
	 适应组[72] = {[0]=资源:载入('dhdh.wdf',"网易WDF动画",0xF41D2923).精灵}--
	for n=11,17 do
		if 适应组[n] ~= nil then
			适应组[n][0] = 适应组[n].按钮.精灵.纹理
			for i=1,3 do
			    适应组[n].按钮.当前帧 = 适应组[n].按钮.当前帧 + 1
			    适应组[n].按钮:更新纹理()
			    适应组[n][i] = 适应组[n].按钮.精灵.纹理
			end
			适应组[n].按钮 = nil
			for i=1,4 do
				适应组[n][i-1] = __jls(适应组[n][i-1])
			end
		end
	end
	-- for n=29,30 do
	-- 	if 适应组[n] ~= nil then
	-- 		适应组[n][0] = 适应组[n].按钮.精灵.纹理
	-- 		for i=1,5 do
	-- 		    适应组[n].按钮.当前帧 = 适应组[n].按钮.当前帧 + 1
	-- 		    适应组[n].按钮:更新纹理()
	-- 		    适应组[n][i] = 适应组[n].按钮.精灵.纹理
	-- 		end
	-- 		适应组[n].按钮 = nil
	-- 		for i=1,5 do
	-- 			适应组[n][i-1] = __jls(适应组[n][i-1])
	-- 			if i-1 ~= 2 then
	-- 				适应组[n][i-1]._obj:SetTextureRect(0,0,26,适应组[n][i-1].高度-2)
	-- 			end
	-- 		end
	-- 	end
	-- end
	-- for n=31,32 do--########################################################?自己修改?##########################################
	-- 	if 适应组[n] ~= nil then
	-- 		适应组[n][0] = 适应组[n].按钮.精灵.纹理
	-- 		for i=1,3 do
	-- 		    适应组[n].按钮.当前帧 = 适应组[n].按钮.当前帧 + 1
	-- 		    适应组[n].按钮:更新纹理()
	-- 		    适应组[n][i] = 适应组[n].按钮.精灵.纹理
	-- 		end
	-- 		适应组[n].按钮 = nil
	-- 		for i=1,4 do
	-- 			适应组[n][i-1] = __jls(适应组[n][i-1])
	-- 		end
	-- 	end
	-- end
	-- if 适应组[33] ~= nil then
	-- 	适应组[33][0] = 适应组[33].按钮.精灵.纹理
	-- 	for i=1,3 do
	-- 	    适应组[33].按钮.当前帧 = 适应组[33].按钮.当前帧 + 1
	-- 	    适应组[33].按钮:更新纹理()
	-- 	    适应组[33][i] = 适应组[33].按钮.精灵.纹理
	-- 	end
	-- 	适应组[33].按钮 = nil
	-- 	for i=1,4 do
	-- 		适应组[33][i-1] = __jls(适应组[33][i-1])
	-- 	end
	-- end
	-- 开始处理图像
	local 九格组 = {1,3,9,6,37,18}
	local 横排组 = {2,4,5,10,11,12,14,13,15,16,17}
	local 竖排组 = {7,8}
	for i=1,#九格组 do
		-- 开始复制区域
		local 大小 = 70
		if 九格组[i] == 1 or 九格组[i] == 37  or 九格组[i] == 6 or 九格组[i] == 9 or 九格组[i] == 18 or 九格组[i] == 19  then
			大小 = 12
		end
		local 间宽 = 适应组[九格组[i]][0].宽度 - 大小
		local 间高 = 适应组[九格组[i]][0].高度 - 大小
		local 纹理 = 适应组[九格组[i]][0].纹理
		适应组[九格组[i]].左上 = {}
		适应组[九格组[i]].右上 = {}
		适应组[九格组[i]].左下 = {}
		适应组[九格组[i]].右下 = {}
		适应组[九格组[i]].左上[0] = 纹理:复制区域(0,0,1050,475)
		适应组[九格组[i]].左下[0] = 纹理:复制区域(0,间高,850,大小)
		适应组[九格组[i]].右上[0] = 纹理:复制区域(间宽,0,大小,475)
		适应组[九格组[i]].右下[0] = 纹理:复制区域(间宽,间高,大小,大小)
		适应组[九格组[i]].大小 = 大小
		适应组[九格组[i]][0] = nil
	end
	for i=1,#横排组 do
		local 间宽 = 适应组[横排组[i]][0].宽度 - 10
		local 间高 = 适应组[横排组[i]][0].高度
		local 纹理 = 适应组[横排组[i]][0].纹理
		适应组[横排组[i]].左边 = {}
		适应组[横排组[i]].中心 = {}
		适应组[横排组[i]].右边 = {}
		适应组[横排组[i]].左边[0] = 纹理:复制区域(0,0,600,间高)
		适应组[横排组[i]].右边[0] = 纹理:复制区域(间宽,0,10,间高)
		for n=1,#适应组[横排组[i]] do
			纹理 = 适应组[横排组[i]][0+n].纹理
			适应组[横排组[i]].左边[0+n] = 纹理:复制区域(0,0,600,间高)
			适应组[横排组[i]].右边[0+n] = 纹理:复制区域(间宽,0,10,间高)
			适应组[横排组[i]][0+n] = nil
		end
		适应组[横排组[i]][0] = nil
	end
	for i=1,#竖排组 do
		local 间宽 = 适应组[竖排组[i]][0].宽度
		local 间高 = 适应组[竖排组[i]][0].高度 - 37
		local 纹理 = 适应组[竖排组[i]][0].纹理
		适应组[竖排组[i]].上边 = {}
		适应组[竖排组[i]].中心 = {}
		适应组[竖排组[i]].下边 = {}
		适应组[竖排组[i]].上边[0] = 纹理:复制区域(0,0,间宽,360)
		适应组[竖排组[i]].下边[0] = 纹理:复制区域(0,间高,间宽,37)
		for n=1,#适应组[竖排组[i]] do
			纹理 = 适应组[竖排组[i]][0+n].纹理
			适应组[竖排组[i]].上边[0+n] = 纹理:复制区域(0,0,间宽,360)
			适应组[竖排组[i]].下边[0+n] = 纹理:复制区域(0,间高,间宽,37)
			适应组[竖排组[i]][0+n] = nil
		end
		适应组[竖排组[i]][0] = nil
	end
	collectgarbage("collect");
end
--按钮(自适应.创建(13,4,34,16,1,3),0,0,3,true,true,"名字"),
function 自适应:初始化(纹理号,数量,宽度,高度,适应方式,适应数量,jx,jy)
  --print(jx) -- 组,文件数量,宽度,高度（横适应，竖适应，九宫格）
	if 纹理号 == nil then
		return
	end
	self.x,self.y = 0,0
	self.纹理号 = 纹理号 self.当前帧 = 0 self.宽度 = 宽度 self.高度 = 高度 self.数量 = 数量
	local 精灵 = 适应组[纹理号]
	self.大小 = 精灵.大小
	--if 纹理号==6 then print(适应方式,88) end
	if 适应方式 == 1 then
		self.适应框组 = {}
		for i=1,数量-1 do
			self.适应框组[数量] = {}
		end
		self.适应框组[0] = {}
		self.适应框组[0][1] = __jls(精灵.左边[0],nil,nil,nil,nil,1)
		self.适应框组[0][1]._obj:SetTextureRect(0,0,self.宽度-10,self.高度)
		self.适应框组[0][2] = __jls(精灵.右边[0],nil,nil,nil,nil,1)
		self.适应框组[0][2]._obj:SetHotSpot(-self.宽度+10,0)
		if 数量 > 1 then
			for i=1,数量-1 do
				self.适应框组[0+i] = {}
				self.适应框组[0+i][1] = __jls(精灵.左边[0+i],nil,nil,nil,nil,1)
				self.适应框组[0+i][1]._obj:SetTextureRect(0,0,self.宽度-10,self.高度)
				self.适应框组[0+i][2] = __jls(精灵.右边[0+i],nil,nil,nil,nil,1)
				self.适应框组[0+i][2]._obj:SetHotSpot(-self.宽度+10,0)
			end
		end

	elseif 适应方式 == 3  then
		self.适应框组 = {}
		self.适应框组[1] = __jls(精灵.左上[0],nil,nil,nil,nil,1)
		self.适应框组[1]._obj:SetTextureRect(0,0,宽度-self.大小,高度-self.大小)
		self.适应框组[2] = __jls(精灵.左下[0],nil,nil,nil,nil,1)
		self.适应框组[2]._obj:SetTextureRect(0,0,宽度-self.大小,self.大小)
		self.适应框组[2]._obj:SetHotSpot(0,-高度+self.大小)
		self.适应框组[3] = __jls(精灵.右上[0],nil,nil,nil,nil,1)
		self.适应框组[3]._obj:SetTextureRect(0,0,self.大小,高度-self.大小)
		self.适应框组[3]._obj:SetHotSpot(-宽度+self.大小,0)
		self.适应框组[4] = __jls(精灵.右下[0],nil,nil,nil,nil,1)
		self.适应框组[4]._obj:SetHotSpot(-宽度+self.大小,-高度+self.大小)
 	elseif 适应方式 == 8  then
		self.适应框组 = {}
		self.适应框组[1] = __jls(精灵.左上[0],nil,nil,nil,nil,1)
		self.适应框组[1]._obj:SetTextureRect(0,0,宽度-self.大小,高度-self.大小)
		self.适应框组[2] = __jls(精灵.左下[0],nil,nil,nil,nil,1)
		self.适应框组[2]._obj:SetTextureRect(0,0,宽度-self.大小,self.大小)
		self.适应框组[2]._obj:SetHotSpot(0,-高度+self.大小)
		self.适应框组[3] = __jls(精灵.右上[0],nil,nil,nil,nil,1)
		self.适应框组[3]._obj:SetTextureRect(0,0,self.大小,高度-self.大小)
		self.适应框组[3]._obj:SetHotSpot(-宽度+self.大小,0)
		self.适应框组[4] = __jls(精灵.右下[0],nil,nil,nil,nil,1)
		self.适应框组[4]._obj:SetHotSpot(-宽度+self.大小,-高度+self.大小)



	elseif 适应方式 == 2 then
		self.适应框组 = {}
		for i=1,数量-1 do
			self.适应框组[数量] = {}
		end
		self.适应框组[0] = {}
		self.适应框组[0][1] = __jls(精灵.上边[0],nil,nil,nil,nil,1)
		self.适应框组[0][1]._obj:SetTextureRect(0,0,self.宽度,self.高度-37)
		self.适应框组[0][2] = __jls(精灵.下边[0],nil,nil,nil,nil,1)
		self.适应框组[0][2]._obj:SetHotSpot(0,-self.高度+37)
		if 数量 > 1 then
			for i=1,数量-1 do
				self.适应框组[0+i] = {}
				self.适应框组[0+i][1] = __jls(精灵.上边[0+i],nil,nil,nil,nil,1)
				self.适应框组[0+i][1]._obj:SetTextureRect(0,0,self.宽度,self.高度-37)
				self.适应框组[0+i][2] = __jls(精灵.下边[0+i],nil,nil,nil,nil,1)
				self.适应框组[0+i][2]._obj:SetHotSpot(0,-self.高度+37)
			end
		end
	end
	self.适应方式 = 适应方式
end

function 自适应:置宽高(宽度,高度) -- 组,文件数量,宽度,高度（横适应，竖适应，九宫格）
	self.宽度 = 宽度 self.高度 = 高度
	if self.适应方式 == 3 then
		self.适应框组[1]._obj:SetTextureRect(0,0,宽度-self.大小,高度-self.大小)
		self.适应框组[2]._obj:SetTextureRect(0,0,宽度-self.大小,self.大小)
		self.适应框组[2]._obj:SetHotSpot(0,-高度+self.大小)
		self.适应框组[3]._obj:SetTextureRect(0,0,self.大小,高度-self.大小)
		self.适应框组[3]._obj:SetHotSpot(-宽度+self.大小,0)
		self.适应框组[4]._obj:SetHotSpot(-宽度+self.大小,-高度+self.大小)
	elseif self.适应方式 == 1 then
		self.适应框组[0][1]._obj:SetTextureRect(0,0,宽度-10,高度)
		self.适应框组[0][2]._obj:SetHotSpot(-宽度+10,0)
		for i=1,self.数量-1 do
			self.适应框组[0+i][1]._obj:SetTextureRect(0,0,宽度-10,高度)
			self.适应框组[0+i][2]._obj:SetHotSpot(-宽度+10,0)
		end
	elseif self.适应方式 == 2 then
		self.适应框组[0][1]._obj:SetTextureRect(0,0,宽度,高度-37)
		self.适应框组[0][2]._obj:SetHotSpot(0,-高度+37)
		for i=1,self.数量-1 do
			self.适应框组[0+i][1]._obj:SetTextureRect(0,0,宽度,高度-37)
			self.适应框组[0+i][2]._obj:SetHotSpot(0,-高度+37)
		end
	end
end

function 自适应:置宽高1(宽度,高度)
	self.适应框组[0][1]._obj:SetTextureRect(0,0,宽度-10,高度)
	self.适应框组[0][2]._obj:SetHotSpot(-宽度+10,0)
	for i=1,self.数量-1 do
		self.适应框组[0+i][1]._obj:SetTextureRect(0,0,宽度-10,高度)
		self.适应框组[0+i][2]._obj:SetHotSpot(-宽度+10,0)
	end
end

function 自适应:置宽高3(宽度,高度)
	self.适应框组[1]._obj:SetTextureRect(0,0,宽度-self.大小,高度-self.大小)
	self.适应框组[2]._obj:SetTextureRect(0,0,宽度-self.大小,self.大小)
	self.适应框组[2]._obj:SetHotSpot(0,-高度+self.大小)
	self.适应框组[3]._obj:SetTextureRect(0,0,self.大小,高度-self.大小)
	self.适应框组[3]._obj:SetHotSpot(-宽度+self.大小,0)
	self.适应框组[4]._obj:SetHotSpot(-宽度+self.大小,-高度+self.大小)
end

function 自适应:置区域(x,y,w,h)
	self.宽度,self.高度 = w,h
	if self.适应方式 == 3 then
		self.适应框组[1]._obj:SetTextureRect(x,y,w,h)
		self.适应框组[2]._obj:SetTextureRect(x,y,w,h)
		self.适应框组[3]._obj:SetTextureRect(x,y,w,h)
		self.适应框组[4]._obj:SetTextureRect(x,y,w,h)
	elseif self.适应方式 == 1 or self.适应方式 == 2 then
		self.适应框组[self.当前帧][1]._obj:SetTextureRect(x,y,w,h)
		self.适应框组[self.当前帧][2]._obj:SetTextureRect(x,y,w,h)
	elseif self.适应方式 == 4 then
		for i=0,4 do

			适应组[self.纹理号][i]._obj:SetTextureRect(x,y,w,h)
		end
	end
end

function 自适应:是否选中(x,y)
if x==nil then
  x=0
end
if y==nil then
   y=0
end
	return x>=self.x and x<=self.x+self.宽度 and y>=self.y and y<=self.y+self.高度
end

function 自适应:更新纹理()
end

function 自适应:置颜色(v,i)
	if self.适应方式 == 3 then
		self.适应框组[1]._obj:SetColor(v,i or -1)
		self.适应框组[2]._obj:SetColor(v,i or -1)
		self.适应框组[3]._obj:SetColor(v,i or -1)
		self.适应框组[4]._obj:SetColor(v,i or -1)
	elseif self.适应方式 == 1 or self.适应方式 == 2 then
		self.适应框组[self.当前帧][1]._obj:SetColor(v,i or -1)
		self.适应框组[self.当前帧][2]._obj:SetColor(v,i or -1)
	elseif self.适应方式 == 4 then
		适应组[self.纹理号][self.当前帧]._obj:SetColor(v,i or -1)
	end
end

function 自适应:显示(x,y)
	if self.适应方式 == 3 then
		for i=1,4 do
			self.适应框组[i]._obj:SetPosition(x,y)
			self.适应框组[i]._obj:Render()
		end
	elseif self.适应方式 == 1 or self.适应方式 == 2 then
		for i=1,2 do
			self.适应框组[self.当前帧][i]._obj:SetPosition(x,y)
			self.适应框组[self.当前帧][i]._obj:Render()
		end
	elseif self.适应方式 == 4 then
		适应组[self.纹理号][self.当前帧]._obj:SetPosition(x,y)
		适应组[self.纹理号][self.当前帧]._obj:Render()

  elseif self.适应方式 == 8 then
		适应组[self.纹理号][self.当前帧]._obj:SetPosition(x,y)
		适应组[self.纹理号][self.当前帧]._obj:Render()

	end
	self.x,self.y=x,y
end

return 自适应