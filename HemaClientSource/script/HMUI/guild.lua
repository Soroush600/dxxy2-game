
local 帮派 = class()
local bwh = require("gge_bounding_box")
local bw1 = bwh(0,0,120,36)
local box = 引擎.画矩形
local tp,zts,帮派管理标题,帮派管理字体1,帮派管理字体2
local mousea = 引擎.鼠标弹起
local insert = table.insert
local ceil = math.ceil
local min = math.min
local bw = require("gge_bounding_box")(0,0,554,18)
local box = 引擎.画矩形
local mouseb = 引擎.鼠标弹起
local 帮派官职={"帮主","副帮主","左护法","右护法","长老","堂主","商人","帮众"}
local 官职={"帮主","副帮主","左护法","右护法","长老","堂主","商人"}

local function 深拷贝数据(数据, 已拷贝)
	if type(数据) ~= "table" then
		return 数据
	end
	已拷贝 = 已拷贝 or {}
	if 已拷贝[数据] ~= nil then
		return 已拷贝[数据]
	end
	local 副本 = {}
	已拷贝[数据] = 副本
	for k, v in pairs(数据) do
		副本[深拷贝数据(k, 已拷贝)] = 深拷贝数据(v, 已拷贝)
	end
	return setmetatable(副本, getmetatable(数据))
end

local function 单机整理帮派数据(数据, 当前名称)
	if not 单机模式 or type(数据) ~= "table" then
		return 数据
	end
	local 新数据 = 深拷贝数据(数据)
	新数据.成员数据 = 新数据.成员数据 or {}
	for i, v in pairs(新数据.成员数据) do
		if type(v) == "table" then
			新数据.成员数据[i].在线 = v.名称 == 当前名称
		end
	end
	return 新数据
end

function 帮派:初始化(根)
	self.ID = 43
	self.x = 80
	self.y = 45
	self.xx = 0
	self.yy = 0
	self.注释 = "帮派"
	self.可视 = false
	self.鼠标 = true
	self.焦点 = false
	self.状态=1
	self.子状态 =1
	self.可移动 = true
	self.窗口时间 = 0
	tp = 根
	zts=tp.字体表.普通字体
	zts1=tp.字体表.普通字体
	self.加入=0
	self.选中=0

end

function 帮派:打开(数据)
	if self.可视  then --and 开关 == nil
		self.窗口时间 = 0
		self.可视 = false
		self.加入= 0
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
	    self.状态=1
	    self.子状态 =1
		self.数据=单机整理帮派数据(数据[1], tp.队伍 and tp.队伍[1] and tp.队伍[1].名称 or "")
		self.选中=0
		self.加入= 0
		insert(tp.窗口_,self)
		self:加载数据()
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    窗口音效(self.可视)

	 end
end

function 帮派:加载数据()
	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	local 滑块 = tp._滑块
	local 小型选项栏 = tp._小型选项栏
	self.资源组={
	[1]=资源:载入("image/000/29.png","图片"),--底图
	[2]=资源:载入('hmui.wdf',"网易WDF动画",0x00000005),--底图
	[3]=资源:载入('hmui.wdf',"网易WDF动画",0x00000004),--底图
	[4]=按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
	[5] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000292),0,0,3,true,true,"帮派总览"),
	[6] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000292),0,0,3,true,true,"帮派成员"),
	[7] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000292),0,0,3,true,true,"帮派战报"),
	[8] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000365),0,0,3,true,true,"全部成员"),
	[9] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000365),0,0,3,true,true,"核心成员"),
	[10] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000365),0,0,3,true,true,"战队"),
	[11] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000365),0,0,3,true,true,"申请人"),
	[12] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"脱离帮派"),
	[13] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"临时好友"),
	[14] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"同意申请"),
	[15] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"拒绝申请"),
	[16] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"请离帮派"),
	-- [17] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"帮派仓库"),
	-- [18] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"赏功堂"),
	[23]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
	[24]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
	[25] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"更改宗旨"),
	[26] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x0000136),0,0,3,true,true,"任命官职"),

	}
	self.任命选项=小型选项栏.创建(自适应.创建(1,1,100,175,3,9),"任命官职选项")
	self.滑块=滑块.创建(自适应.创建(4,1,270,19,1,3,nil,18),1,14,276,2)
	self.资源组[5]:置偏移(5,7)
	self.资源组[6]:置偏移(5,7)
	self.资源组[7]:置偏移(5,7)
	self.资源组[8]:置偏移(1,1)
	self.资源组[9]:置偏移(1,1)
	self.资源组[10]:置偏移(20,1)
	self.资源组[11]:置偏移(10,1)
	self.资源组[12]:置偏移(5,-3)
	self.资源组[25]:置偏移(5,-3)
	self.资源组[26]:置偏移(5,-3)
	self.资源组[16]:置偏移(5,-3)
	-- self.资源组[17]:置偏移(5,-3)
	-- self.资源组[18]:置偏移(8,-3)


	for k=4,16 do
	self.资源组[k]:绑定窗口_(self.ID)
	end
	for k=23,26 do
	self.资源组[k]:绑定窗口_(self.ID)
	end


end
function 帮派:刷新数据(数据)
	self.数据=单机整理帮派数据(数据, tp.队伍 and tp.队伍[1] and tp.队伍[1].名称 or "")
end



function 帮派:显示(dt,x,y)
	self.焦点 = false
	self.资源组[self.状态]:显示(self.x,self.y)
	self.资源组[4]:更新(x,y)
	self.资源组[5]:更新(x,y,self.状态 ~=1)
	self.资源组[6]:更新(x,y,self.状态 ~=2)
	self.资源组[7]:更新(x,y,self.状态 ~=3)
 --    self.资源组[17]:更新(x,y)
	-- self.资源组[18]:更新(x,y)






	if self.状态==1 then
		self.资源组[4]:显示(self.x+611,self.y+1)
		self.资源组[5]:显示(self.x+31,self.y+33,nil,3,nil,self.状态==1,2)
		self.资源组[6]:显示(self.x+37+97,self.y+33,nil,3,nil,self.状态==2,2)
		self.资源组[7]:显示(self.x+37+200,self.y+33,nil,3,nil,self.状态==3,2)
		-- self.资源组[17]:显示(self.x+518,self.y+437,nil,3)
		-- self.资源组[18]:显示(self.x+518,self.y+400,nil,3)
		zts:置颜色(白色)
		zts:显示(self.x+520,self.y+169,self.数据.帮派名称)
		zts:显示(self.x+520,self.y+252,self.数据.帮派规模)
		zts:显示(self.x+520,self.y+331,self.数据.帮派资金.当前)
		zts:显示(self.x+520,self.y+293,self.数据.成员数量.当前)
		zts:显示(self.x+520,self.y+210,self.数据.现任帮主.名称)
		zts:显示(self.x+37,self.y+370,self.数据.帮派宗旨)
		--print(x-self.x,y-self.y)
	elseif self.状态==2 then
		self.资源组[4]:显示(self.x+611,self.y-1)
		self.资源组[5]:显示(self.x+37,self.y+29,nil,3,nil,self.状态==1,2)
		self.资源组[6]:显示(self.x+37+103,self.y+29,nil,3,nil,self.状态==2,2)
		self.资源组[7]:显示(self.x+37+206,self.y+29,nil,3,nil,self.状态==3,2)
		local 帮派成员=self.数据.成员数据
		self.资源组[8]:更新(x,y,self.子状态 ~=1)--全部成员
		self.资源组[9]:更新(x,y,self.子状态 ~=2)--核心成员
		self.资源组[10]:更新(x,y,self.子状态 ~=3)--离线人员
		self.资源组[11]:更新(x,y,self.子状态 ~=4)--申请人
		self.资源组[12]:更新(x,y)
		self.资源组[23]:更新(x,y,self.加入 > 0)
		self.资源组[24]:更新(x,y,self.加入 < 16)--#帮派成员 - 16)
		self.资源组[8]:显示(self.x+36,self.y+82,nil,3,nil,self.子状态 ==1,2)
		self.资源组[9]:显示(self.x+36+92,self.y+82,nil,3,nil,self.子状态 ==2,2)
		self.资源组[10]:显示(self.x+36+92*2,self.y+82,nil,3,nil,self.子状态 ==3,2)
		self.资源组[11]:显示(self.x+36+92*3,self.y+82,nil,3,nil,self.子状态 ==4,2)
		self.资源组[12]:显示(self.x+420,self.y+446,nil,3)--脱离帮派
		self.资源组[23]:显示(self.x+601,self.y+127)--上翻
		self.资源组[24]:显示(self.x+601,self.y+424)--下翻

		if self.资源组[8]:事件判断() then
			self.子状态=1
			self.选中=0
			self.加入=0
		elseif self.资源组[9]:事件判断() then
			self.子状态=2
			self.选中=0
			self.加入=0
		elseif self.资源组[10]:事件判断() then
			self.子状态=3
			self.选中=0
			self.加入=0
		elseif self.资源组[11]:事件判断() then
			self.子状态=4
			self.选中=0
			self.加入=0
		elseif self.资源组[12]:事件判断() then--脱离帮派
			发送数据(6107)
			self:打开()
			return
		end

-- ----------------------------------------------------------------------------------
        local 在线成员={}
		local 离线成员={}
	       for i,v in pairs(帮派成员) do
	 	   if 帮派成员[i].在线 then
		   在线成员[#在线成员+1]=帮派成员[i]
	 	   end
	 	   if 帮派成员[i].在线==false then
		    离线成员[#离线成员+1]=帮派成员[i]
		   end
        end
		local 显示成员=在线成员 or 离线成员
		for q=1,#离线成员 do
			显示成员[#显示成员+1]=离线成员[q]
		end
		if self.子状态==1 then
		    local 显示刷新=1
		    for i=1,15 do
		    	if 显示成员[i+self.加入]~=nil and 显示刷新<=16 and 显示成员[i+self.加入].在线 or 显示成员[i+self.加入]~=nil and 显示刷新<=16 and 显示成员[i+self.加入].在线==false then--
		    		bw:置坐标(self.x+42,self.y+129+(i-1)*20)
		    		if self.选中~=self.加入+i then
						if bw:检查点(x,y) then
							box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,0xff498885)
							if mouseb(0) and self.鼠标 and not tp.消息栏焦点 then
								self.选中=i+self.加入
							end
							self.焦点=true
						end
				    else
					local ys = 0xff5e5d5a
						if bw:检查点(x,y) then
							ys = 0xff498885
							self.焦点=true
						end
						box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,ys)
					end
					    zts:置颜色(0xffcbb55b)
						zts:显示(self.x+48,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].名称)
						if 显示成员[i+self.加入].职务~="龙战堂堂主"and 显示成员[i+self.加入].职务~="虎栖堂堂主"  then
							zts:显示(self.x+172,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
						else
						  zts:显示(self.x+150,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
	                    end
						zts:显示(self.x+234,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].种族)
						zts:显示(self.x+278,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].等级)
						zts:显示(self.x+340,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].成就)
						zts:显示(self.x+418,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].贡献)
						zts:显示(self.x+473,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].战功)
					    --zts:显示(self.x+550,self.y+131+(显示刷新-1)*20,"在线")
                    if 显示成员[i+self.加入].在线==true then
	                    zts:置颜色(0xffcbb55b)
						zts:显示(self.x+48,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].名称)
						if 显示成员[i+self.加入].职务~="龙战堂堂主"and 显示成员[i+self.加入].职务~="虎栖堂堂主"  then
							zts:显示(self.x+172,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
						else
						  zts:显示(self.x+150,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
	                    end
						zts:显示(self.x+234,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].种族)
						zts:显示(self.x+278,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].等级)
						zts:显示(self.x+340,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].成就)
						zts:显示(self.x+418,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].贡献)
						zts:显示(self.x+473,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].战功)
					    zts:显示(self.x+550,self.y+131+(显示刷新-1)*20,"在线")
					else
						zts1:置颜色(白色)
						zts:显示(self.x+48,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].名称)
						if 显示成员[i+self.加入].职务~="龙战堂堂主"and 显示成员[i+self.加入].职务~="虎栖堂堂主"  then
						  zts:显示(self.x+172,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
						else
						  zts:显示(self.x+150,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
	                    end
						zts:显示(self.x+234,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].种族)
						zts:显示(self.x+278,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].等级)
						zts:显示(self.x+340,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].成就)
						zts:显示(self.x+418,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].贡献)
						zts:显示(self.x+473,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].战功)
					    zts:显示(self.x+550,self.y+131+(显示刷新-1)*20,"离线")

					end
					显示刷新=显示刷新+1
                end

			end

		    if self.资源组[23]:事件判断() then--上翻
		    	if self.加入 >0 then
				self.加入 = self.加入 -1
			    end
		    elseif self.资源组[24]:事件判断() then--下翻
				if self.加入 < 15 then
				self.加入 = self.加入 + 1
			    end
			end
			local 我的职位=""
			for i,v in pairs(帮派成员) do
				if 帮派成员[i].名称==tp.队伍[1].名称 then
				    我的职位=帮派成员[i].职务
				end
			end

			if 我的职位=="帮主" or 我的职位=="副帮主" then
				 self.资源组[25]:更新(x,y)
				  self.资源组[26]:更新(x,y)
			    self.资源组[26]:显示(self.x+213,self.y+446,nil,3)--任命官职
			    self.资源组[25] :显示(self.x+213,self.y+476,nil,3)--更改宗旨   帮主才有这个功能
			end

			if 我的职位=="帮主" then
				 self.资源组[16]:更新(x,y)
			    self.资源组[16]:显示(self.x+318,self.y+446,nil,3)--请离帮派
			end
			if self.资源组[26]:事件判断() then--任命官职
			      self.任命选项:打开(帮派官职)

            elseif  self.资源组[16]:事件判断() then
			    if self.选中==0 or 显示成员[self.选中]==nil then
				    tp.提示:写入("请先选择一个成员")
				    return
				elseif 显示成员[self.选中].名称==tp.队伍[1].名称 then
				    return
				end
				发送数据(6106,{玩家id=显示成员[self.选中].id,})
                    tp.提示:写入("#Y踢出成功!重新打开帮派界面刷新")
            elseif  self.资源组[25]:事件判断() then
                   tp.窗口.帮派修正宗旨:打开()
               -- 发送数据(6105,{文本="dwqwwddgegghbr测试是否通过 通过了......."})----------------------------

			end

			if self.资源组[13] ~= nil then
				self.资源组[13]:更新(x,y)
				self.资源组[13]:显示(self.x+108,self.y+446,nil,3)
				if self.资源组[13]:事件判断() then
					if self.选中==0 or 显示成员[self.选中]==nil then
						tp.提示:写入("#Y/请先选择一个成员。")
					elseif 显示成员[self.选中].名称==tp.队伍[1].名称 then
						tp.提示:写入("#Y/当前角色不能把自己加为好友。")
					else
						发送数据(21,{id=显示成员[self.选中].id,名称=显示成员[self.选中].名称,等级=显示成员[self.选中].等级,种族=显示成员[self.选中].种族})
					end
				end
			end
			self.任命选项:显示(self.x+216,self.y+280,x,y,self.鼠标)
			if self.任命选项:事件判断() then
				if self.选中==0 or 显示成员[self.选中]==nil then
					tp.提示:写入("#Y/请先选择要任命的成员。")
				elseif self.选中~=nil and 显示成员[self.选中]~=nil and 显示成员[self.选中].名称~=nil then
				    if 显示成员[self.选中].名称==tp.队伍[1].名称 then
					    tp.提示:写入("你不可以任免自己的职位")
					    return
					end
					发送数据(6114,{玩家id=显示成员[self.选中].id,事件=self.任命选项.弹出事件})
					self.任命选项.弹出事件 = nil
				end
			end


		elseif self.子状态==2 then
		    local 显示刷新=1
		    local 核心成员={}
		    for i,v in pairs(帮派成员) do
		    	for k=1, #官职 do
		    		if 帮派成员[i].职务==官职[k] then   --local 官职
		    	    核心成员[#核心成员+1]=帮派成员[i]
		    	end
		    	end

		    end
		    local 在线核心={}
			local 离线核心={}
		    for i,v in pairs(核心成员) do
				if 核心成员[i].在线 then
				    在线核心[#在线核心+1]=核心成员[i]
				end
				if 核心成员[i].在线==false then
				    离线核心[#离线核心+1]=核心成员[i]
				end
			end

			local 显示核心=在线核心
			for q=1,#离线核心 do
				显示核心[#显示核心+1]=离线核心[q]
			end
			local 显示刷新=1
			for i=1,16 do
				if 显示核心[i+self.加入]~=nil and 显示刷新<=16 and 显示核心[i+self.加入].在线 then
					bw:置坐标(self.x+42,self.y+129+(i-1)*20)
		    		if self.选中~=self.加入+i then
						if bw:检查点(x,y) then
							box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,0xff498885)
							if mouseb(0) and self.鼠标 and not tp.消息栏焦点 then
								self.选中=i+self.加入
							end
							self.焦点=true
						end
					else
						local ys = 0xff5e5d5a
						if bw:检查点(x,y) then
							ys = 0xff498885
							self.焦点=true
						end
						box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,ys)
					end
					zts:置颜色(0xffcbb55b)
					zts:显示(self.x+48,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].名称)
					if 显示成员[i+self.加入].职务~="龙战堂堂主"and 显示成员[i+self.加入].职务~="虎栖堂堂主"  then

						zts:显示(self.x+172,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
					 else
					  zts:显示(self.x+150,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
					end
					zts:显示(self.x+234,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].种族)
					zts:显示(self.x+278,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].等级)
					zts:显示(self.x+340,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].成就)
					zts:显示(self.x+418,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].贡献)
					zts:显示(self.x+473,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].战功)
					zts:显示(self.x+550,self.y+131+(显示刷新-1)*20,"在线")
					显示刷新=显示刷新+1
				end
				if 显示核心[i+self.加入]~=nil and 显示刷新<=16 and 显示核心[i+self.加入].在线==false and self.普通显示==false then
				    bw:置坐标(self.x+42,self.y+129+(i-1)*20)
		    		if self.选中~=self.加入+i then
						if bw:检查点(x,y) then
							box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,0xff498885)
							if mouseb(0) and self.鼠标 and not tp.消息栏焦点 then
								self.选中=i+self.加入
							end
								self.焦点=true
				         end
					else
						local ys = 0xff5e5d5a
							if bw:检查点(x,y) then
								ys = 0xff498885
								self.焦点=true
							end
							box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,ys)
					end

				    zts:置颜色(白色)
				    zts:显示(self.x+48,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].名称)
				    if 显示成员[i+self.加入].职务~="龙战堂堂主"and 显示成员[i+self.加入].职务~="虎栖堂堂主"  then

						zts:显示(self.x+172,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
					 else
					  zts:显示(self.x+150,self.y+131+(显示刷新-1)*20,显示成员[i+self.加入].职务)
					end
				    zts:显示(self.x+234,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].种族)
				    zts:显示(self.x+278,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].等级)
					zts:显示(self.x+340,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].成就)
					zts:显示(self.x+418,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].贡献)
					zts:显示(self.x+473,self.y+131+(显示刷新-1)*20,显示核心[i+self.加入].战功)
					zts:显示(self.x+550,self.y+131+(显示刷新-1)*20,"离线")
				    显示刷新=显示刷新+1
			    end
		    end
		elseif self.子状态==3 then
			local 显示成员 = {}
			for i,v in pairs(帮派成员) do
				if 帮派成员[i].在线==false then
					显示成员[#显示成员+1]=帮派成员[i]
				end
			end
			for i = 1, 15 do
				local 条目 = 显示成员[i + self.加入]
				if 条目 ~= nil then
					bw:置坐标(self.x+42,self.y+129+(i-1)*20)
					if self.选中~=self.加入+i then
						if bw:检查点(x,y) then
							box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,0xff498885)
							if mouseb(0) and self.鼠标 and not tp.消息栏焦点 then
								self.选中=i+self.加入
							end
							self.焦点=true
						end
					else
						local ys = 0xff5e5d5a
						if bw:检查点(x,y) then
							ys = 0xff498885
							self.焦点=true
						end
						box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,ys)
					end
					zts:置颜色(白色)
					zts:显示(self.x+48,self.y+131+(i-1)*20,tostring(条目.名称 or ""))
					zts:显示(self.x+172,self.y+131+(i-1)*20,tostring(条目.职务 or "帮众"))
					zts:显示(self.x+234,self.y+131+(i-1)*20,tostring(条目.种族 or "人"))
					zts:显示(self.x+278,self.y+131+(i-1)*20,tostring(条目.等级 or 0))
					zts:显示(self.x+340,self.y+131+(i-1)*20,tostring(条目.成就 or 0))
					zts:显示(self.x+418,self.y+131+(i-1)*20,tostring(条目.贡献 or 0))
					zts:显示(self.x+473,self.y+131+(i-1)*20,tostring(条目.战功 or 0))
					zts:显示(self.x+550,self.y+131+(i-1)*20,"离线")
				end
			end
			if self.资源组[23]:事件判断() then
				if self.加入 > 0 then
					self.加入 = self.加入 - 1
				end
			elseif self.资源组[24]:事件判断() then
				if self.加入 < math.max(#显示成员 - 15, 0) then
					self.加入 = self.加入 + 1
				end
			end
		elseif self.子状态==4 then
			local 申请数据 = type(self.数据.申请数据) == "table" and self.数据.申请数据 or {}
			for i = 1, 15 do
				local 条目 = 申请数据[i + self.加入]
				if 条目 ~= nil then
					bw:置坐标(self.x+42,self.y+129+(i-1)*20)
					if self.选中~=self.加入+i then
						if bw:检查点(x,y) then
							box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,0xff498885)
							if mouseb(0) and self.鼠标 and not tp.消息栏焦点 then
								self.选中=i+self.加入
							end
							self.焦点=true
						end
					else
						local ys = 0xff5e5d5a
						if bw:检查点(x,y) then
							ys = 0xff498885
							self.焦点=true
						end
						box(self.x+42-8,self.y+132+(i-1)*20-4,self.x+42+554,self.y+129+(i-1)*20+17,ys)
					end
					zts:置颜色(白色)
					zts:显示(self.x+48,self.y+131+(i-1)*20,tostring(条目.名称 or ""))
					zts:显示(self.x+172,self.y+131+(i-1)*20,"申请人")
					zts:显示(self.x+234,self.y+131+(i-1)*20,tostring(条目.种族 or "人"))
					zts:显示(self.x+278,self.y+131+(i-1)*20,tostring(条目.等级 or 0))
					zts:显示(self.x+340,self.y+131+(i-1)*20,tostring(条目.成就 or 0))
					zts:显示(self.x+418,self.y+131+(i-1)*20,tostring(条目.贡献 or 0))
					zts:显示(self.x+473,self.y+131+(i-1)*20,tostring(条目.战功 or 0))
					zts:显示(self.x+550,self.y+131+(i-1)*20,"待审")
				end
			end
			if self.资源组[23]:事件判断() then
				if self.加入 > 0 then
					self.加入 = self.加入 - 1
				end
			elseif self.资源组[24]:事件判断() then
				if self.加入 < math.max(#申请数据 - 15, 0) then
					self.加入 = self.加入 + 1
				end
			end
			local 我的职位=""
			for i,v in pairs(帮派成员) do
				if 帮派成员[i].名称==tp.队伍[1].名称 then
				    我的职位=帮派成员[i].职务
				end
			end
			if 我的职位=="帮主" or 我的职位=="副帮主" then
				self.资源组[14]:更新(x,y)
				self.资源组[15]:更新(x,y)
				self.资源组[14]:显示(self.x+213,self.y+446,nil,3)
				self.资源组[15]:显示(self.x+318,self.y+446,nil,3)
				if self.资源组[14]:事件判断() then
					if self.选中==0 or 申请数据[self.选中]==nil then
						tp.提示:写入("#Y/请先选择一个申请人。")
					else
						发送数据(6112,{玩家id=申请数据[self.选中].id})
					end
				elseif self.资源组[15]:事件判断() then
					if self.选中==0 or 申请数据[self.选中]==nil then
						tp.提示:写入("#Y/请先选择一个申请人。")
					else
						发送数据(6113,{玩家id=申请数据[self.选中].id})
					end
				end
			end
		end
	elseif self.状态==3 then
		self.资源组[4]:显示(self.x+611,self.y-1)
		self.资源组[5]:显示(self.x+37,self.y+29,nil,3,nil,self.状态==1,2)
		self.资源组[6]:显示(self.x+37+103,self.y+29,nil,3,nil,self.状态==2,2)
		self.资源组[7]:显示(self.x+37+206,self.y+29,nil,3,nil,self.状态==3,2)
	end

	if self.资源组[4]:事件判断() then
		self:打开()
		return
	elseif self.资源组[5]:事件判断() then
		self.状态=1
	elseif self.资源组[6]:事件判断() then
		self.状态=2
		self.子状态 =1
	elseif self.资源组[7]:事件判断() then
		self.状态=3
	end
end









function 帮派:检查点(x,y)
	local 控件 = self.资源组 ~= nil and self.资源组[self.状态] or nil
	if 控件 == nil then
		return false
	end
	if type(控件.是否选中) == "function" then
		return 控件:是否选中(x,y)
	elseif type(控件.检查点) == "function" then
		return 控件:检查点(x,y)
	end
	return false
end

function 帮派:初始移动(x,y)
	tp.运行时间 = tp.运行时间 + 1
	if not tp.消息栏焦点 then
  		self.窗口时间 = tp.运行时间
 	end
	if not self.焦点 then
		tp.移动窗口 = true
	end
	if self.鼠标 and  not self.焦点 then
		self.xx = x - self.x
		self.yy = y - self.y
	end
end

function 帮派:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 帮派

