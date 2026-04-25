--======================================================================--
-- @作者: GGE研究群: 342119466
-- @创建时间:   2018-03-03 02:34:19
-- @Last Modified time: 2023-08-26 22:48:09
--======================================================================--
local 系统类_物品格子 = class()
local tp,zt
local mouse = 引擎.鼠标弹起
local 套装图标 = Q_套装资源数据
local 套装技能 = Q_套装属性库
local wps = 引擎.取大话物品

local function 确保根对象()
	if tp == nil then
		tp = rawget(_G, "tp")
	end
	if zt == nil and tp ~= nil and tp.字体表 ~= nil then
		zt = tp.字体表.道具数量
	end
	return tp ~= nil
end
function 系统类_物品格子:初始化(x,y,ID,注释,遮挡)
	self.ID = ID
	self.注释 = 注释
	self.物品 = nil
	self.事件 = false
	self.焦点 = false
	self.右键 = false
	self.遮挡 = 遮挡
	self.确定 = false
end

function 系统类_物品格子:置根(根)
	tp = 根
	zt = tp.字体表.道具数量
end

function 系统类_物品格子:置物品(物品)
	if not 确保根对象() then
		self.物品 = nil
		return
	end
	self.选中=nil
	if 物品 ~= nil then
		if type(物品) == "table" and 物品.名称~=nil and 物品.名称~=0 then
			local item = tp._物品.创建()
			item:置对象(物品.名称,物品.套装)
			self.物品= item



			for n, v in pairs(物品) do
              self.物品[n]=v
		  	end


			if 物品.名称=="九彩云龙珠" then
			    if self.物品.价值~=nil then
					if self.物品.价值+0>=165 then
						self.物品.小模型资源=0x00003929
						self.物品.大模型资源=0x00003930
			        elseif self.物品.价值+0>=150 then
						self.物品.小模型资源=0x00003924
						self.物品.大模型资源=0x00003925
			       end
			    end
			elseif 物品.名称=="落魂砂" then
			    if self.物品.价值~=nil then
					if self.物品.价值+0>=150 then
						self.物品.小模型资源=0x00001794
						self.物品.大模型资源=0x00001795
			        elseif self.物品.价值+0>=125 then
						self.物品.小模型资源=0x00003818
						self.物品.大模型资源=0x00003819
			        elseif self.物品.价值+0>=100 then
						self.物品.小模型资源=0x00003820
						self.物品.大模型资源=0x00003821
			       end
			    end
			end

			if self.物品.小模型 == nil and not self.物品.商品展示 then
              self.物品.小模型 = tp.资源:载入( self.物品.资源,"网易WDF动画",self.物品.小模型资源)
            elseif self.物品.商品展示==true then
              self.物品.小模型 = tp.资源:载入( self.物品.资源,"网易WDF动画",self.物品.大模型资源)
			end

			if self.物品.大模型 == nil  then
			   self.物品.大模型 = tp.资源:载入( self.物品.资源,"网易WDF动画",self.物品.大模型资源)
			end
			if self.物品.兑换~=nil then
				local dhzy = wps(self.物品.兑换)
				self.物品.兑换资源=dhzy[11]
				self.物品.兑换模型资源=dhzy[12]
			     self.物品.兑换模型 = tp.资源:载入( self.物品.兑换资源,"网易WDF动画",self.物品.兑换模型资源)
			end
			if self.物品.套装~=nil then
				self.物品.套装技能={}
				for i=1,#套装技能[self.物品.套装.名称].技能生效 do
					local sx = 套装技能[self.物品.套装.名称].技能生效[i]
					local jn = 套装技能[self.物品.套装.名称].技能[i]
					self.物品.套装技能[i]={生效件数=sx,技能=jn}
				end
			end
		else
		    local item = tp._物品.创建()
			item:置对象(物品)
			self.物品= item
			if 物品=="九彩云龙珠" then
			    if self.物品.价值~=nil then
					if self.物品.价值+0>=165 then
						self.物品.小模型资源=0x00003929
						self.物品.大模型资源=0x00003930
			        elseif self.物品.价值+0>=150 then
						self.物品.小模型资源=0x00003924
						self.物品.大模型资源=0x00003925
			       end
			    end
			elseif 物品=="落魂砂" then
			    if self.物品.价值~=nil then
					if self.物品.价值+0>=150 then
						self.物品.小模型资源=0x00001794
						self.物品.大模型资源=0x00001795
			        elseif self.物品.价值+0>=125 then
						self.物品.小模型资源=0x00003818
						self.物品.大模型资源=0x00003819
			        elseif self.物品.价值+0>=100 then
						self.物品.小模型资源=0x00003820
						self.物品.大模型资源=0x00003821
			       end
			    end
			end
			if self.物品.小模型 == nil and not self.物品.商品展示 then
              self.物品.小模型 = tp.资源:载入( self.物品.资源,"网易WDF动画",self.物品.小模型资源)
            elseif self.物品.商品展示==true then
              self.物品.小模型 = tp.资源:载入( self.物品.资源,"网易WDF动画",self.物品.大模型资源)
			end

			if self.物品.大模型 == nil  then
			   self.物品.大模型 = tp.资源:载入( self.物品.资源,"网易WDF动画",self.物品.大模型资源)
			end
			if self.物品.兑换~=nil then
				local dhzy = wps(self.物品.兑换)
				self.物品.兑换资源=dhzy[11]
				self.物品.兑换模型资源=dhzy[12]
			     self.物品.兑换模型 = tp.资源:载入( self.物品.兑换资源,"网易WDF动画",self.物品.兑换模型资源)
			end
			if self.物品.套装~=nil then
				self.物品.套装技能={}
				for i=1,#套装技能[self.物品.套装.名称].技能生效 do
					local sx = 套装技能[self.物品.套装.名称].技能生效[i]
					local jn = 套装技能[self.物品.套装.名称].技能[i]
					self.物品.套装技能[i]={生效件数=sx,技能=jn}
				end
			end
		end
	else
		self.物品 = nil
	end
	if self.物品~=nil then
		if self.物品.回合~=nil then
			self:置灰色()
		end
	end
end

function 系统类_物品格子:置灰色()
	if self.物品~=nil and self.物品.小模型~=nil then
		self.物品.小模型:灰度级()
		self.物品.小模型:置灰亮()
	end
end

function 系统类_物品格子:显示(dt,x,y,条件,数量显示,xx,yy,abs,战斗)
	if not 确保根对象() then
		self.事件 = false
		self.焦点 = false
		self.右键 = false
		return
	end
	self.事件 = false
	self.焦点 = false
	self.右键 = false
	if self.物品 ~= nil then
		if self.遮挡 ~= nil then
			self.遮挡:显示(self.x-1+(xx or 0),self.y+4+(yy or 0))
		end
		self.物品.小模型:显示(self.x-1,self.y+2)
		if self.物品.可叠加 and 数量显示 == nil  then
			zt:置颜色(4294967295)
			zt:显示(self.x + 3,self.y + 3,self.物品.数量)
		end
		if self.物品.总类==7 and 数量显示~=nil and self.物品.商品展示==nil then
			zt:置颜色(4294967295)
			if self.物品.等级~=nil then
			zt:显示(self.x + 3,self.y + 3,self.物品.等级.."级")
			end

		end
	end
	if not tp.消息栏焦点  then
		if self.物品 and self.物品.商品展示==true then
			if x>=self.x and x<=self.x+120 and y>=self.y and y<=self.y+120 and 条件 then
				tp.禁止关闭 = true
				if mouse(0) then
					self.事件 = true
				elseif mouse(1) then
					self.右键 = true
				end
				if self.格子显示 == nil then
					if self.物品 and self.物品.大模型 == nil then
						self.物品.大模型 = tp.资源:载入(self.物品.资源,"网易WDF动画",self.物品.大模型资源)
					end
					if abs == nil then
						if self.物品~=nil then
						   if tp.物品格子焦点_ and tp.物品格子焦点_.显示 then
							   tp.物品格子焦点_:显示(self.x+1,self.y+1)
						   end
						   tp.按钮焦点 = true
						end
					end
				end
				tp.按钮焦点 = true
				self.焦点 = true
			end
		else
			if x>=self.x and x<=self.x+50 and y>=self.y and y<=self.y+50 and 条件 then
				tp.禁止关闭 = true
				if mouse(0) then
					self.事件 = true
				elseif mouse(1) then
					self.右键 = true
				end
				if self.格子显示 == nil then
					if self.物品 and self.物品.大模型 == nil then
						self.物品.大模型 = tp.资源:载入(self.物品.资源,"网易WDF动画",self.物品.大模型资源)
					end
					if abs == nil then
						if self.物品~=nil then
						   if tp.物品格子焦点_ and tp.物品格子焦点_.显示 then
							   tp.物品格子焦点_:显示(self.x+1,self.y+1)
						   end
						   tp.按钮焦点 = true
						end
					end
				end
				--tp.按钮焦点 = true
				self.焦点 = true
			end
		end
	elseif 战斗~=nil then
		if self.物品  then
			if x>=self.x and x<=self.x+50 and y>=self.y and y<=self.y+50  then
				tp.禁止关闭 = true
				if mouse(0) then
					self.事件 = true
				elseif mouse(1) then
					self.右键 = true
				end
				if self.格子显示 == nil then
					if self.物品 and self.物品.大模型 == nil then
						self.物品.大模型 = tp.资源:载入(self.物品.资源,"网易WDF动画",self.物品.大模型资源)
					end
					if abs == nil then
						if self.物品~=nil then
						   if tp.物品格子焦点_ and tp.物品格子焦点_.显示 then
							   tp.物品格子焦点_:显示(self.x+1,self.y+1)
						   end
						   --tp.按钮焦点 = true
						end
					end
				end
				--tp.按钮焦点 = true
				self.焦点 = true
			end
		end
	end
	if self.确定 or self.选中 then
		tp.物品格子确定_:显示(self.x,self.y)
	end
end

function 系统类_物品格子:置坐标(x,y)
	self.x,self.y = x,y
end

return 系统类_物品格子