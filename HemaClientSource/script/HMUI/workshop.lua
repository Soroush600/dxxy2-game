-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-05-19 23:13:17
-- @最后修改来自: baidwwy
-- @Last Modified time: 2023-10-24 20:46:40
local 作坊 = class()
local insert = table.insert
local mousea = 引擎.鼠标弹起
local mouseb = 引擎.鼠标按住
local qz=math.floor
local 次数表={1,50,99}
local ceil = math.ceil
local zts
local zts3
local zts2
local tp
local 已出套装 = {"燃灯","毗卢","铁衣","金麟","天荒","灵台","容止","惊鸿","寒鸦","残梦","狂阳","龙殇","太皓","洞天","破军","须弥","霄汉","雅声","白骨","孤鸿","六合","腾蛇","六芒","通天","罗刹","于归","赤练","兰心","战魂","紫阳","凤鸣","普贤","秋桑","玄武","红泪","天竺","云涛","青鸾","寒隐","重楼","半夏","灭神","锁云","梵音","焚影","广寒","知秋","火鳞","瑶宫"}
local 装备部位 = {"披风","帽子","武器","衣服","挂坠","鞋子","面具","项链","左戒指","右戒指","腰带","护符"}
local 套装等级 = {"把玩","贴身","珍藏","无价","传世"}
local 套装消耗 = {200000,400000,800000,1600000,1800000}
local 套装拆分消耗 = {500000,800000,1200000,1800000,2400000}
local 玉符消耗 = {0,100000,200000,300000,500000}
local 玉符消耗2 = {0,2,4,6,10}
local 套装炼化消耗1 = {1.5,3,4.5,6,9}
local 套装炼化消耗2 = {2,2,3,4,5}




local jsq = 0
local 套装库 = Q_套装属性库
local bw = require("gge_bounding_box")(0,0,125,16)
local bw2 = require("gge_bounding_box")(0,0,125,14)
local box = 引擎.画矩形
--1披风 2帽子 3武器 4衣服 5挂坠 6鞋子 7面具 8项链 9左戒指// 10右戒指 11腰带 12护符
function 作坊:初始化(根)
	self.ID = 15
	self.x = 175
	self.y = 54
	self.xx = 0
	self.yy = 0
	self.注释 = "作坊"
	self.可视 = false
	self.保留属性=0
	self.鼠标 = true
	self.临时数据={}
	self.焦点 = false
	self.可移动 = true
	self.神笔 = false
	self.窗口时间 = 0
	self.下拉=false
	self.下拉开始=27
	self.下拉结束=32
	self.下拉开始2=36
	self.下拉结束2=41
	self.状态=1
	self.道具栏状态=1
	self.培养次数=1
	self.价值=0
	self.银子消耗=0
	self.体力消耗=0
	self.子状态=1
	self.状态1子状态=1
	self.状态2子状态=1
	self.状态3子状态=1
	self.选中作坊=0
	self.名称组={"步摇坊(帽子)","湛卢坊(武器)","七巧坊(衣服)","生莲坊(鞋子)","同心坊(项链)","炼器坊"}
	self.名称组2={"步摇坊","湛卢坊","七巧坊","生莲坊","同心坊","炼器坊"}
	self.名称组3={"帽子","武器","衣服","鞋子","项链","武器、神兵、仙器"}
	self.名称组4={"公式查询","炼化","追加","11级装备生产锻造","12级装备生产锻造","13级装备生产锻造","14级装备生产锻造","15级装备生产锻造","16级装备生产锻造"}
	self.名称组5={"公式查询","孔明灯合成","--召唤兽装饰品","彩晶石培养","装饰品培养","--不可培养配饰","升级","修复耐久","属性重练","--可培养配饰","升级","修复耐久","属性重练","培养","转化","--附身符","洗练","提升品质","炼化","1-3级护身符升级","4-5级护身符升级","6-7级护身符升级","修复耐久",}
	self.名称组6={"公式查询","开光","炼器","神兵改造"}
	self.套装列表={}
	for i=1,#已出套装 do
		self.套装列表[i]={名称=已出套装[i],开关=false}
		self.套装列表[i].部位={}
		for n=1,#套装库[已出套装[i]].部位 do
			self.套装列表[i].部位[n]=套装库[已出套装[i]].部位[n]
		end
	end
	self.套装开始=1
	self.套装选中=0
	self.部位选中=0
	self.玉符选中=0
	self.装备选中=0
	self.合成数量=0
	-- 258-165 347 437   302-240 391
	--218-163 308 398 263-238 353-238
	self.玉符坐标组2={[1]={x=218,y=163},[2]={x=308,y=163},[3]={x=398,y=163},[4]={x=263,y=238},[5]={x=353,y=238}}
	self.玉符坐标组={[1]={x=258,y=165},[2]={x=347,y=165},[3]={x=437,y=165},[4]={x=302,y=240},[5]={x=391,y=240}}
	--table.print(self.套装列表)
	-- self.装备={}
	-- self.材料1={}
	tp = 根
	--zts1 = tp.字体表.大话字体2
	zts = tp.字体表.普通字体
	zts2 = tp.字体表.普通字体__
	zts3 = tp.字体表.大话字体7
	--zts=require("gge_text_class").创建("wdf/font/fzlbjw.ttf", 20,true,false,true)
	--self.丰富文本 = 根._丰富文本(180,400)

end

function 作坊:应用单机待跳转()
	if self.待单机跳转 == nil then
		return
	end
	local 跳转 = self.待单机跳转
	self.待单机跳转 = nil
	self.状态 = 跳转.状态 or self.状态
	self.子状态 = 跳转.子状态 or self.子状态
	self.状态1子状态 = 跳转.状态1子状态 or self.状态1子状态
	self.状态2子状态 = 跳转.状态2子状态 or self.状态2子状态
	self.状态3子状态 = 跳转.状态3子状态 or self.状态3子状态
	self.开始 = 1
	self.结束 = 24
	self:按钮内容识别()
end

function 作坊:打开()
	if self.可视 then
		if tp.窗口.炼化通知.可视 then
			return
		end
		self.道具栏状态 =1
		self.开始=1
		self.窗口时间 = 0
		self.可视 = false
		窗口音效(self.可视)
		self.资源组 = nil
		return
	else
		insert(tp.窗口_,self)
		self:加载数据()
		self.道具栏状态 =1
		self.状态=1
		self.开始 = 1
		self.结束 = 24
		for q=1,120 do
			self.物品[q]:置物品(tp.道具列表[q])
		end
		local sb = 0
		local sb2 = 0
		for k,v in pairs(tp.道具列表) do
			if v.总类==2 and sb<18 then
				sb=sb+1
			    self.装备[sb]:置物品(v)
			    self.装备[sb].格子=k
			end
			if v.总类==2 and v.套装~=nil and sb2<20 then
			    sb2=sb2+1
				self.套装[sb2]:置物品(v)
			    self.套装[sb2].格子=k
			end
		end
		tp.运行时间 = tp.运行时间 + 1
	    self.窗口时间 = tp.运行时间
	    self.可视 = true
	    self:应用单机待跳转()
	    窗口音效(self.可视)
	end
end

function 作坊:加载数据()

	local 资源 = tp.资源
	local 按钮 = tp._按钮
	local 自适应 = tp._dh自适应1
	self.资源组={
		[1]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000238),--底图
		[2]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000230),--炼化装备
		[3]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000231),--炼化配饰
		[4]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000232),--炼器
		[5]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000234),--套装合成合成
		[6]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000236),--套装合成洗炼
		[7]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000235),--套装合成套装升级
		[8]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000237),--套装合成玉符升级
		[9]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000233),--套装合成拆解转移
		[10] = 按钮(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000112),0,0,3,true,true),--关闭
		[11] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000259),0,0,3,true,true),--炼化装备
		[12] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000260),0,0,3,true,true),--炼化配饰
		[13] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000261),0,0,3,true,true),--炼器
		[14] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000262),0,0,3,true,true),--套装
		[15] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000265),0,0,3,true,true),--套装合成
		[16] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000267),0,0,3,true,true),--套装洗练
		[17] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000266),0,0,3,true,true),--套装升级
		[18] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000263),0,0,3,true,true),--套装玉符
		[19] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000264),0,0,3,true,true),--套装拆解
		[20] = 自适应.创建(4,1,155,19,1,3,nil,18),
		[21] = 自适应.创建(5,1,155,19,1,3,nil,18),
		[22] = 按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下拉
		[23]=资源:载入('dhdh.wdf',"网易WDF动画",0x00000269),--下拉面板
		[24]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x287AF2DA),0,0,3,true,true),--上返
		[25]=按钮(资源:载入('dhdl.wdf',"网易WDF动画",0x03539D9C),0,0,3,true,true),--下翻
		[26]=自适应.创建(7,1,18,48,2,3,nil,18),--滑条
		[27]=按钮类.创建("image/001/0015.png",3,"公式查询",3,nil,"白色2",13,nil,90),
		[28]=按钮类.创建("image/001/0015.png",3,"炼化",3,nil,"白色2",13,nil,90),
		[29]=按钮类.创建("image/001/0015.png",3,"追加",3,nil,"白色2",13,nil,90),
		[30]=按钮类.创建("image/001/0015.png",3,"11级装备生产锻造",3,nil,"白色2",13,nil,90),
		[31]=按钮类.创建("image/001/0015.png",3,"12级装备生产锻造",3,nil,"白色2",13,nil,90),
		[32]=按钮类.创建("image/001/0015.png",3,"13级装备生产锻造",3,nil,"白色2",13,nil,90),
		[33]=按钮类.创建("image/001/0015.png",3,"14级装备生产锻造",3,nil,"白色2",13,nil,90),
		[34]=按钮类.创建("image/001/0015.png",3,"15级装备生产锻造",3,nil,"白色2",13,nil,90),
		[35]=按钮类.创建("image/001/0015.png",3,"16级装备生产锻造",3,nil,"白色2",13,nil,90),
		[36]=按钮类.创建("image/001/0015.png",3,"公式查询",3,nil,"白色2",14,nil,90),
		[37]=按钮类.创建("image/001/0015.png",3,"孔明灯合成",3,nil,"白色2",14,nil,90),
		[38]=按钮类.创建("image/001/0015.png",3,"-召唤兽饰品-",3,nil,"白色2",14,nil,90),
		[39]=按钮类.创建("image/001/0015.png",3,"彩晶石培养",3,nil,"白色2",14,nil,90),
		[40]=按钮类.创建("image/001/0015.png",3,"装饰品培养",3,nil,"白色2",14,nil,90),
		[41]=按钮类.创建("image/001/0015.png",3,"-不可培养配饰-",3,nil,"白色2",14,nil,90),
		[42]=按钮类.创建("image/001/0015.png",3,"升级",3,nil,"白色2",14,nil,90),
		[43]=按钮类.创建("image/001/0015.png",3,"耐久修复",3,nil,"白色2",14,nil,90),
		[44]=按钮类.创建("image/001/0015.png",3,"属性重铸",3,nil,"白色2",14,nil,90),
		[45]=按钮类.创建("image/001/0015.png",3,"-可培养配饰-",3,nil,"白色2",14,nil,90),
		[46]=按钮类.创建("image/001/0015.png",3,"升级",3,nil,"白色2",14,nil,90),
		[47]=按钮类.创建("image/001/0015.png",3,"耐久修复",3,nil,"白色2",14,nil,90),
		[48]=按钮类.创建("image/001/0015.png",3,"属性重铸",3,nil,"白色2",14,nil,90),
		[49]=按钮类.创建("image/001/0015.png",3,"培养",3,nil,"白色2",14,nil,90),
		[50]=按钮类.创建("image/001/0015.png",3,"转化",3,nil,"白色2",14,nil,90),
		[51]=按钮类.创建("image/001/0015.png",3,"-护身符-",3,nil,"白色2",14,nil,90),
		[52]=按钮类.创建("image/001/0015.png",3,"洗练",3,nil,"白色2",14,nil,90),
		[53]=按钮类.创建("image/001/0015.png",3,"提升品质",3,nil,"白色2",14,nil,90),
		[54]=按钮类.创建("image/001/0015.png",3,"炼化",3,nil,"白色2",14,nil,90),
		[55]=按钮类.创建("image/001/0015.png",3,"1-3级护身符升级",3,nil,"白色2",14,nil,90),
		[56]=按钮类.创建("image/001/0015.png",3,"4-5级护身符升级",3,nil,"白色2",14,nil,90),
		[57]=按钮类.创建("image/001/0015.png",3,"6-7级护身符升级",3,nil,"白色2",14,nil,90),
		[58]=按钮类.创建("image/001/0015.png",3,"耐久修复",3,nil,"白色2",14,nil,90),
		[60] = 自适应.创建(4,1,130,19,1,3,nil,16),
		[61] = 按钮(自适应.创建(12,4,60,26,1,3),0,0,3,true,true," ？"),
		[62] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩
		[63] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩--1
		[64] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩--50
		[65] = 按钮(资源:载入('dhdh.wdf',"网易WDF动画",0x00000278),0,0,3,true,true),--方框打钩--99
		[66] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
		[67] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
		[68] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),
		[69] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),

		[70] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000257),
		[71] = 资源:载入('dhdh.wdf',"网易WDF动画",0x00000258),
		[72] = 自适应.创建(4,1,125,19,1,3,nil,18),
		[73] = 资源:载入('hmui.wdf',"网易WDF动画",0x00000112),

		[74] = 按钮.创建(资源:载入('hmui.wdf',"网易WDF动画",0x00000113),0,0,1,true,true),
		[75] = 按钮.创建(资源:载入('hmui.wdf',"网易WDF动画",0x00000114),0,0,1,true,true),
		[76] = 按钮.创建(资源:载入('hmui.wdf',"网易WDF动画",0x00000115),0,0,1,true,true),
		[77] = 按钮.创建(资源:载入('hmui.wdf',"网易WDF动画",0x00000116),0,0,1,true,true),
		[78] = 按钮.创建(资源:载入('hmui.wdf',"网易WDF动画",0x00000117),0,0,1,true,true),

		[79] = 资源:载入('item.wdf',"网易WDF动画",0x00001818),
		[80] = 资源:载入('item.wdf',"网易WDF动画",0x00001820),
		[81] = 资源:载入('item.wdf',"网易WDF动画",0x00001822),
		[82] = 资源:载入('item.wdf',"网易WDF动画",0x00001824),
		[83] = 资源:载入('item.wdf',"网易WDF动画",0x00001826),
		[84] = 资源:载入('hmui.wdf',"网易WDF动画",0x00000111),
		[85] = 图像类("image/000/6.png"),
		[86] = 自适应.创建(5,1,125,19,1,3,nil,18),
		[87] = 按钮.创建(资源:载入('dhdkt.wdf',"网易WDF动画",0x00000149),0,0,3,true,true),

	}
	self.资源组[61]:置偏移(6,-3)
	local 格子 = tp._物品格子
	self.格子 = {}
	for n=1,6 do
	self.格子[n] = 格子.创建(0,0,n,"作坊材料_物品")
	end
	self.装备={}
	self.套装={}
	self.物品 = {}
	for i=1,120 do
		self.物品[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	for i=1,18 do
		self.装备[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	for i=1,21 do
		self.套装[i] = 格子.创建(0,0,i,"道具行囊_物品")
	end
	for i=10,19 do
		self.资源组[i]:绑定窗口_(15)
	end
	for i=27,58 do
		self.资源组[i]:绑定窗口_(15)
	end
	for i=61,69 do
		self.资源组[i]:绑定窗口_(15)
	end
	self.资源组[22]:绑定窗口_(15)
	self.资源组[24]:绑定窗口_(15)
	self.资源组[25]:绑定窗口_(15)
	-- self.资源组[61]:绑定窗口_(15)
	-- self.资源组[62]:绑定窗口_(15)
	--self.资源组[i]:绑定窗口_(15)
	-- self:切换状态()
end
function 作坊:刷新数据(数据)
	self.临时数据=数据
	self.按钮组={}
	local 按钮名称 = ""
	for i=1,5 do
		if self.临时数据.作坊[i].开关 then
		按钮名称=self.名称组[i].."  "..self.临时数据.作坊[i].熟练
		self.按钮组[#self.按钮组+1]=按钮类.创建("image/001/0015.png",3,按钮名称,3,nil,"白色2",14,nil,150)
		self.按钮组[#self.按钮组].分组=i
		self.按钮组[#self.按钮组]:绑定窗口_(15)
		end
	end
	if #self.按钮组>0 then
	    self.选中作坊=1
	end
	self:应用单机待跳转()
end
function 作坊:刷新套装属性(属性)
self.套装[self.装备选中].物品.套装属性={}
self.套装[self.装备选中].物品.套装属性=属性
end
function 作坊:刷新道具资源(限制)
	if self.状态==4 and self.子状态==2 then
		-- for q=1,96 do
		-- 	self.物品[q]:置物品(tp.道具列表[q])
		-- 	local sb = 0
		-- 	local sb2 = 0
		-- 	for i=1,18 do
		-- 		self.装备[i]:置物品()
		-- 	end
		-- 	for i=1,20 do
		-- 		self.套装[i]:置物品()
		-- 	end
		-- 	for k,v in pairs(tp.道具列表) do
		-- 		if v.总类==2 and sb<18 then
		-- 			sb=sb+1
		-- 		    self.装备[sb]:置物品(v)
		-- 		    self.装备[sb].格子=k
		-- 		end
		-- 		if v.总类==2 and v.套装~=nil and sb2<20 then
		-- 		    sb2=sb2+1
		-- 			self.套装[sb2]:置物品(v)
		-- 		    self.套装[sb2].格子=k
		-- 		end
		-- 	end
		-- end
	else
		for q=1,120 do
			if self.格子[1]~=nil and self.格子[1].物品~=nil and self.格子[1].物品.记录编号==q then
			elseif self.格子[2]~=nil and self.格子[2].物品~=nil and self.格子[2].物品.记录编号==q then
			elseif self.格子[3]~=nil and self.格子[3].物品~=nil and self.格子[3].物品.记录编号==q then
			elseif self.格子[4]~=nil and self.格子[4].物品~=nil and self.格子[4].物品.记录编号==q then
			elseif self.格子[5]~=nil and self.格子[5].物品~=nil and self.格子[5].物品.记录编号==q then
			elseif self.格子[6]~=nil and self.格子[6].物品~=nil and self.格子[6].物品.记录编号==q then
			else
			    self.物品[q]:置物品(tp.道具列表[q])
			end
		end
		local sb = 0
		local sb2 = 0
		for i=1,18 do
			self.装备[i]:置物品()
		end
		for i=1,20 do
			self.套装[i]:置物品()
		end
		for k,v in pairs(tp.道具列表) do
			if v.总类==2 and sb<18 then
				sb=sb+1
			    self.装备[sb]:置物品(v)
			    self.装备[sb].格子=k
			end
			if v.总类==2 and v.套装~=nil and sb2<20 then
			    sb2=sb2+1
				self.套装[sb2]:置物品(v)
			    self.套装[sb2].格子=k
			end
		end
	end

	-- if self.状态==4 then
	--     --do
	-- end


	self:按钮内容识别()
end
function 作坊:清空合成数据()
	self.玉符选中=0
	self.装备选中=0
end
function 作坊:切换状态()
	for q=1,6 do
		self.格子[q]:置物品()
	end
	self.价值=0
    self.下拉=false
	self:刷新道具资源()
	self.银子消耗=0
	self.状态1子状态=1
	self.状态2子状态=1
	self.状态3子状态=1
	self.神笔 = false
	self.培养次数=1
	if self.状态==4 then
		   self.道具栏状态 =1
		   self.开始=1
		if self.子状态==1 then
		    self.资源组[61]:置文字("合成")
		elseif self.子状态==2 then
		    self.资源组[61]:置文字("洗练")
		elseif self.子状态==4 then
		    self.资源组[61]:置文字("升级")
		elseif self.子状态==5 then
		    self.资源组[61]:置文字("拆除")
		end

		self.资源组[61]:置偏移(3,-3)
	end

	--self.资源组[61]:置文字("打造")

end
function 作坊:切换子状态()
	-- for q=1,6 do
	-- 	self.格子[q]:置物品()
	-- end
	-- self.价值=0
	-- self.下拉=false
	-- self.银子消耗=0
	-- self.神笔 = false
	-- self.培养次数=1

end
function 作坊:材料需求显示()
	if self.状态==1 then
	    if self.状态1子状态==1 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316,self.y+116,"?")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"?")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+248,self.y+180,"?")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316,self.y+180,"?")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"?")
			end

		    zts2:置颜色(白色)
		elseif self.状态1子状态==2 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
		    zts2:显示(self.x+308,self.y+105,"内丹\n精华\n...")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+371,self.y+114,"血玲珑\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"九彩\n云龙\n珠")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+308,self.y+169,"九彩\n云龙\n珠")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+377,self.y+169,"九彩\n云龙\n珠")
			end
		    zts2:置颜色(白色)
		elseif self.状态1子状态==3 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"10级\n\n宝石")
			end
			if self.格子[3].物品==nil then
			zts2:显示(self.x+377,self.y+105,"内丹\n精华\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+247,self.y+179,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+247+68,self.y+179,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+247+68*2,self.y+179,"--")
			end

		    zts2:置颜色(白色)
		elseif self.状态1子状态==4 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"千年\n\n寒铁")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+371,self.y+114,"血玲珑\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"巫族\n\n材料")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+247+68,self.y+179,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+247+68*2,self.y+179,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态1子状态==5 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"天外\n\n飞石")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+371,self.y+114,"血玲珑\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"巫族\n\n材料")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+247+68,self.y+179,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+247+68*2,self.y+179,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态1子状态==6 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"盘古\n\n精铁")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+371,self.y+114,"血玲珑\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"巫族\n\n材料")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+247+68,self.y+179,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+247+68*2,self.y+179,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态1子状态==7 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"补天\n\n神石")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+371,self.y+114,"血玲珑\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"巫族\n\n材料")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+247+68,self.y+179,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+247+68*2,self.y+179,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态1子状态==8 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"六魂\n\n之玉")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+371,self.y+114,"血玲珑\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"巫族\n\n材料")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+247+68,self.y+179,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+247+68*2,self.y+179,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态1子状态==9 then
			zts2:置颜色(0xFF666666)
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"无量\n\n琉璃")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+371,self.y+114,"血玲珑\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"巫族\n\n材料")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+247+68,self.y+179,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+247+68*2,self.y+179,"--")
			end
		    zts2:置颜色(白色)
	    end
	elseif  self.状态==2 then
	    if self.状态2子状态==1 then
			zts2:置颜色(0xFF666666)

			if self.格子[1].物品==nil then
			zts2:显示(self.x+243,self.y+105,"装备\n\n佩饰")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316,self.y+116,"?")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"?")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+248,self.y+180,"?")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316,self.y+180,"?")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"?")
			end

		    zts2:置颜色(白色)
		elseif self.状态2子状态==2 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"需补充\n次数的\n孔明灯")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-13,self.y+116,"孔明灯")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116,"孔明灯")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+248-13,self.y+180,"孔明灯")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-13,self.y+180,"孔明灯")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384-13,self.y+180,"孔明灯")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==4 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"需培养\n的彩晶\n石")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-13,self.y+116-9,"彩晶石\n或\n装饰品")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116-9,"彩晶石\n或\n装饰品")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+248-13,self.y+180-9,"彩晶石\n或\n装饰品")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-13,self.y+180-9,"彩晶石\n或\n装饰品")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384-13,self.y+180-9,"彩晶石\n或\n装饰品")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==5 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"需培养\n的装饰\n品")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-13,self.y+116-9,"彩晶石\n或\n装饰品")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116-9,"彩晶石\n或\n装饰品")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+248-13,self.y+180-9,"彩晶石\n或\n装饰品")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-13,self.y+180-9,"彩晶石\n或\n装饰品")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384-13,self.y+180-9,"彩晶石\n或\n装饰品")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==7 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243,self.y+105,"不可\n培养\n佩饰")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-7,self.y+105,"不可\n培养\n佩饰")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"--")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==8 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243,self.y+105,"不可\n培养\n佩饰")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-4,self.y+116,"--")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"--")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==9 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243,self.y+105,"不可\n培养\n佩饰")
			end
			if self.格子[2].物品==nil then
		    zts2:显示(self.x+308,self.y+105," \n内丹\n...")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116,"血玲珑")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"九彩\n云龙\n珠")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+308,self.y+169,"九彩\n云龙\n珠")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+377,self.y+169,"九彩\n云龙\n珠")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==11 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"可培养\n\n 佩饰")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"补天\n\n神石")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"--")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==12 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"可培养\n\n 佩饰")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-4,self.y+116,"--")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"--")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==13 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"可培养\n\n 佩饰")
			end
			if self.格子[2].物品==nil then
		    zts2:显示(self.x+308,self.y+105," \n内丹\n...")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116,"血玲珑")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"九彩\n云龙\n珠")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+308,self.y+169,"九彩\n云龙\n珠")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+377,self.y+169,"九彩\n云龙\n珠")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==14 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"可培养\n\n 佩饰")
			end
			if self.格子[2].物品==nil then
		    zts2:显示(self.x+308-4,self.y+105," \n炼妖石\n...")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+105," \n炼妖石\n...")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243-7,self.y+169," \n炼妖石\n...")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+308-4,self.y+169," \n炼妖石\n...")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384-13,self.y+169," \n炼妖石\n...")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==15 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"可培养\n\n 佩饰")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-7,self.y+105,"九彩\n云龙\n 珠 ")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"--")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==17 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"\n护身符")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-10,self.y+105,"补天/\n\n护身符 ")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"--")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==18 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"\n护身符")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-10,self.y+105,"其他\n一级\n护身符 ")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"--")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==19 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"\n护身符")
			end
			if self.格子[2].物品==nil then
		    zts2:显示(self.x+308,self.y+105," \n内丹\n...")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116,"血玲珑")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+169,"九彩\n云龙\n珠")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+308,self.y+169,"九彩\n云龙\n珠")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+377,self.y+169,"九彩\n云龙\n珠")
			end
		    zts2:置颜色(白色)
		elseif self.状态2子状态==20 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"\n护身符")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"补天\n\n神石")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116,"血玲珑")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(黄色)
		elseif self.状态2子状态==21 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"\n护身符")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"六魂\n\n之玉")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116,"血玲珑")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(黄色)
		elseif self.状态2子状态==22 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"\n护身符")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+308,self.y+105,"无量\n\n琉璃")
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384-13,self.y+116,"血玲珑")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(黄色)
		elseif self.状态2子状态==23 then
			zts2:置颜色(0xFF666666)
			if self.格子[1].物品==nil then
			zts2:显示(self.x+243-7,self.y+105,"\n护身符")
			end
			if self.格子[2].物品==nil then
			zts2:显示(self.x+316-4,self.y+116,"--")--316-116--384-116--248-180
			end
			if self.格子[3].物品==nil then
		    zts2:显示(self.x+384,self.y+116,"--")
			end
			if self.格子[4].物品==nil then
		    zts2:显示(self.x+243,self.y+180,"--")
			end
			if self.格子[5].物品==nil then
		    zts2:显示(self.x+316-4,self.y+180,"--")
			end
			if self.格子[6].物品==nil then
		    zts2:显示(self.x+384,self.y+180,"--")
			end
		    zts2:置颜色(白色)

		end
	end
end
function 作坊:状态1显示(dt,x,y)
	self.资源组[2]:显示(self.x,self.y)
	if self.选中作坊~=0 then
		self.资源组[21]:显示(self.x+26,self.y+68+self.选中作坊*20)
	end
	for i=1,#self.按钮组 do
		if self.按钮组[i]:是否选中(x,y) then
		self.资源组[20]:显示(self.x+26,self.y+68+i*20)
		end
		self.按钮组[i]:更新(dt)
		self.按钮组[i]:显示(self.x+27,self.y+70+i*20)
		if  self.按钮组[i]:取是否单击() then
		    self.选中作坊=i
		end
	end
	if self.选中作坊~=0 then
		if self.按钮组[self.选中作坊]~=nil then
			local 编号 = self.按钮组[self.选中作坊].分组
		    if self.临时数据.作坊主[编号].id~=0 then
		        zts:显示(self.x+88,self.y+311,self.临时数据.作坊主[编号].名称)--88-311--343--374--407--439--471
		    end
		    zts:显示(self.x+88,self.y+343,self.临时数据.作坊[编号].段位)
		    zts:显示(self.x+88,self.y+374,self.临时数据.作坊[编号].等级)
		    local 组合名称 = self:可生产(self.临时数据.作坊[编号].段位,self.临时数据.作坊[编号].等级)..self.名称组3[编号]
		    zts:显示(self.x+88,self.y+407,组合名称)
		    zts:显示(self.x+88,self.y+439,self.临时数据.作坊[编号].熟练)
		    zts:显示(self.x+88,self.y+471,"0/8600")--成就
		    if self.格子[1].物品==nil then
				zts2:置颜色(0xFF666666)
			    zts2:显示(self.x+243,self.y+105,"装备\n\n"..self.名称组3[编号])
			    zts2:置颜色(白色)
		    end
			self:材料需求显示(x,y)
		end
	end
	银两显示(zts,tp.金钱,self.x+253,self.y+228)--249-270   416-228   416-249 429-271
	zts:显示(self.x+253,self.y+249,tp.队伍[1].体力.."/"..tp.队伍[1].最大体力)
	zts:显示(self.x+253,self.y+270,"0/4000")
	银两显示(zts,self.银子消耗,self.x+416,self.y+228)
	zts:显示(self.x+416,self.y+249,"0")
	zts:显示(self.x+429,self.y+271,"0")
	zts2:显示(self.x+347,self.y+71,self.名称组4[self.状态1子状态])
	self.资源组[22]:更新(x,y)
	self.资源组[22]:显示(self.x+480,self.y+68)
	if self.资源组[22]:事件判断() then
	    if self.下拉 then
	        self.下拉=false
	    else
	    	self.下拉=true
	    end
	end
	if self.资源组[61]:取文字()=="炼化" then
	    self.资源组[62]:更新(x,y)
	    self.资源组[62]:显示(self.x+425,self.y+170,true,nil,nil,self.保留属性 ==1,2)
	    zts3:显示(self.x+440,self.y+168,"保留属性")
	end


		if  self.资源组[61]:事件判断()  then
		    if self.资源组[61]:取文字()=="打造"  then
		    	if self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[3].物品~=nil then
		    		发送数据(4503,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,材料2=self.格子[3].物品.记录编号,作坊=1})
		    	else
		    		tp.常规提示:打开("#Y/请先放入打造所需装备和材料。")
		    	end
		    elseif self.资源组[61]:取文字()=="重炼"  then
		    	if self.格子[1].物品~=nil and self.格子[2].物品~=nil  then
		    		if self.格子[1].物品.等级<=10 then
		    		    tp.提示:写入("#Y/只有高级装备才可以在此重炼。")
		    		elseif self.格子[1].物品.等级>16 then
		    		    tp.提示:写入("#Y/只有高级装备才可以在此重炼。")
		    		else
		    		发送数据(4511,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,作坊=1})
		    		end
		    	else
		    		tp.常规提示:打开("#Y/请先放入重炼所需装备和材料。")
		    	end
		    elseif self.资源组[61]:取文字()=="炼化"  then
	       		if self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[3].物品~=nil and self.格子[4].物品~=nil and self.格子[5].物品~=nil and self.格子[6].物品~=nil then
				   	if self.格子[1].物品.等级<=10 then
						tp.提示:写入("#Y/10级以上的装备才可以在此炼化。")
				   	elseif self.格子[1].物品.等级<=16 then
						if tp.窗口.炼化通知.开关 then
						else
						发送数据(4501,{装备格子=self.格子[1].物品.记录编号,保留属性=self.保留属性,材料1=self.格子[2].物品.记录编号,材料2=self.格子[3].物品.记录编号,材料3=self.格子[4].物品.记录编号,材料4=self.格子[5].物品.记录编号,材料5=self.格子[6].物品.记录编号,作坊=1})
				   		end
				   	else
				   		tp.提示:写入("#Y/16级以上的装备无法在此炼化。")
				   	end
	       		else
	       			tp.常规提示:打开("#Y/请先放入炼化所需装备和全部材料。")
	       		end



		    end

		elseif self.资源组[62]:事件判断() then
			if self.保留属性==0 then
				self.保留属性=1
			else
				self.保留属性=0
			end
		end
end
function 作坊:状态1物品显示(dt,x,y)
	if self.价值>0 then
	    zts2:显示(self.x+465,self.y+192,self.价值)
	end
	local oo = 0
	for i=1,2 do
		for k=1,3 do
			oo = oo + 1
			self.格子[oo]:置坐标(k * 67 + self.x+161,i * 65 + self.y+32)
			self.格子[oo]:显示(dt,x,y,self.鼠标,1,nil,nil,1)
			if self.格子[oo].焦点 and not tp.消息栏焦点 then
				if self.格子[oo].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.格子[oo].物品)
				end
				self.焦点 = true
			end
			if self.格子[oo].焦点 and self.格子[oo].物品 ~= nil  then
				if mousea(1) then
					if self.物品[self.格子[oo].物品.记录编号].物品~=nil and self.物品[self.格子[oo].物品.记录编号].物品.数量~=nil then
					    self.物品[self.格子[oo].物品.记录编号].物品.数量=self.物品[self.格子[oo].物品.记录编号].物品.数量+1
					else
					self.物品[self.格子[oo].物品.记录编号]:置物品(tp.道具列表[self.格子[oo].物品.记录编号])
					end
					self:设置格子(nil,oo)

				end
			end
		end
	end
	local o = self.开始 - 1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 33 + self.x+174,h * 51 + 245 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
				end
				self.焦点 = true
			end
			if tp.场景.地图.抓取物品 == nil and self.物品[o].焦点 and self.物品[o].物品 ~= nil  then
			 	if mousea(1) then
			 		if  self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类 < 13 and self.物品[o].物品.等级 < 17 then
			 			--if self.选中作坊~=0 then
							self:设置格子(o,1)
			 			--end
			 		elseif  self.物品[o].物品.名称=="内丹精华" or self.物品[o].物品.名称=="千年寒铁" or self.物品[o].物品.名称=="天外飞石"or self.物品[o].物品.名称=="盘古精铁" or self.物品[o].物品.名称=="补天神石"or self.物品[o].物品.名称=="六魂之玉" or self.物品[o].物品.名称=="无量琉璃" then
			 		    self:设置格子(o,2)
					elseif self.物品[o].物品.名称=="血玲珑" then
						self:设置格子(o,3)
					elseif self.物品[o].物品.名称=="九彩云龙珠" then
						if self.格子[4].物品==nil then
						   self:设置格子(o,4)
						elseif self.格子[5].物品==nil then
							self:设置格子(o,5)
						elseif self.格子[6].物品==nil then
							self:设置格子(o,6)
						end
			 		end
				end
			end
	 	end
	end
end
function 作坊:可生产(段位,等级)
	if 段位==0 then
	    return "1级"
	elseif 段位==1 then
	    if 等级<16 then
	        return "1~2级"
	    else
	       return "1~3级"
	    end
	elseif 段位==2 then
	    if 等级<32 then
	        return "1~4级"
	    else
	       return "1~5级"
	    end
	elseif 段位==3 then
	    if 等级<48 then
	        return "1~6级"
	    else
	       return "1~7级"
	    end
	elseif 段位==4 then
	    if 等级<64 then
	        return "1~8级"
	    else
	       return "1~9级"
	    end
	elseif 段位==5 then
	    if 等级<80 then
	        return "1~10级"
	    else
	       return "1~11级"
	    end
	elseif 段位==6 then
	    if 等级<96 then
	        return "1~12级"
	    else
	       return "1~13级"
	    end
	elseif 段位==7 then
	    if 等级<126 then
	        return "1~14级"
	    else
	       return "1~16级"
	    end
	end
end
function 作坊:按钮内容识别(x,y)
	if self.状态==1 then
		if self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[3].物品~=nil and self.格子[4].物品~=nil and self.格子[5].物品~=nil and self.格子[6].物品~=nil then
		    if self.格子[2].物品.名称~="千年寒铁" and self.格子[2].物品.名称~="天外飞石"and self.格子[2].物品.名称~="盘古精铁"and self.格子[2].物品.名称~="补天神石"and self.格子[2].物品.名称~="六魂之玉"and self.格子[2].物品.名称~="无量琉璃" then
			    self.资源组[61]:置文字("炼化")
			    self.资源组[61]:置偏移(3,-3)
			    self.状态1子状态=2
			else
				self.资源组[61]:置文字("打造")
				if self.格子[1].物品.等级==10 then
				self.状态1子状态=4
				elseif self.格子[1].物品.等级==11 then
				self.状态1子状态=5
				elseif self.格子[1].物品.等级==12 then
				self.状态1子状态=6
				elseif self.格子[1].物品.等级==13 then
				self.状态1子状态=7
				elseif self.格子[1].物品.等级==14 then
				self.状态1子状态=8
				elseif self.格子[1].物品.等级==15 then
				self.状态1子状态=9
				end
		    end
		elseif self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[3].物品~=nil then
		    if self.格子[2].物品.名称=="千年寒铁" or self.格子[2].物品.名称=="天外飞石"or self.格子[2].物品.名称=="盘古精铁"or self.格子[2].物品.名称=="补天神石"or self.格子[2].物品.名称=="六魂之玉"or self.格子[2].物品.名称=="无量琉璃" then
		    self.资源组[61]:置文字("打造")
		    self.资源组[61]:置偏移(3,-3)
				if self.格子[1].物品.等级==10 then
				self.状态1子状态=4
				elseif self.格子[1].物品.等级==11 then
				self.状态1子状态=5
				elseif self.格子[1].物品.等级==12 then
				self.状态1子状态=6
				elseif self.格子[1].物品.等级==13 then
				self.状态1子状态=7
				elseif self.格子[1].物品.等级==14 then
				self.状态1子状态=8
				elseif self.格子[1].物品.等级==15 then
				self.状态1子状态=9
				end
			else
			self.资源组[61]:置文字(" ？")
			self.状态1子状态=1
	    	self.资源组[61]:置偏移(6,-3)
		    end
		-----------------
		-----------------
		elseif self.格子[1].物品~=nil and self.格子[2].物品~=nil  then
		    if self.格子[2].物品.名称=="千年寒铁" or self.格子[2].物品.名称=="天外飞石"or self.格子[2].物品.名称=="盘古精铁"or self.格子[2].物品.名称=="补天神石"or self.格子[2].物品.名称=="六魂之玉"or self.格子[2].物品.名称=="无量琉璃" then

		  	self.资源组[61]:置文字("重炼")
		    self.资源组[61]:置偏移(3,-3)

		    else
			self.资源组[61]:置文字(" ？")
			self.状态1子状态=1
	    	self.资源组[61]:置偏移(6,-3)
		    end
		else
			self.资源组[61]:置文字(" ？")
			self.状态1子状态=1
	    	self.资源组[61]:置偏移(6,-3)
		end
		self.价值=0
		-- if self.格子[3].物品~=nil and self.格子[3].物品.名称=="血玲珑" then
		--     self.价值=self.价值+125
		-- end
		if self.格子[4].物品~=nil and self.格子[4].物品.名称=="九彩云龙珠" then
		    self.价值=self.价值+self.格子[4].物品.价值
		end
		if self.格子[5].物品~=nil and self.格子[5].物品.名称=="九彩云龙珠" then
		    self.价值=self.价值+self.格子[5].物品.价值
		end
		if self.格子[6].物品~=nil and self.格子[6].物品.名称=="九彩云龙珠" then
		    self.价值=self.价值+self.格子[6].物品.价值
		end
		self.银子消耗=0
		if self.资源组[61]:取文字()=="打造" then
			if self.格子[1].物品.等级<=10 then
				self.银子消耗=50000
			else
			    self.银子消耗 =1*2^(self.格子[1].物品.等级-10)*50000
			end
		elseif self.资源组[61]:取文字()=="炼化" then
			if self.格子[1].物品.等级<=13 then
			    self.银子消耗=20000
			else
			    self.银子消耗=50000
			end
		    if self.保留属性==1 then
		    self.银子消耗=500000
		    end
		elseif self.资源组[61]:取文字()=="重炼" then
			if self.格子[1].物品.等级<=13 then
			    self.银子消耗=20000
			else
			    self.银子消耗=50000
			end
		end
	elseif self.状态==2 then
		if self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[3].物品~=nil and self.格子[4].物品~=nil and self.格子[5].物品~=nil and self.格子[6].物品~=nil then
			if self.格子[1].物品.默契值~=nil and self.格子[3].物品.名称=="血玲珑" then
				self.资源组[61]:置文字("重炼")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=13
			elseif self.格子[2].物品.默契值~=nil and self.格子[1].物品.默契值~=nil then
				self.资源组[61]:置文字("培养")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=14
				self.培养次数=1
			elseif (self.格子[2].物品.护符~=nil or self.格子[2].物品.名称=="护身符精华") and self.格子[1].物品.护符~=nil then
				self.资源组[61]:置文字("培养")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=14
				self.培养次数=1
			elseif self.格子[1].物品.品质~=nil and self.格子[3].物品.名称=="血玲珑" and self.格子[4].物品.名称=="九彩云龙珠" then
				self.资源组[61]:置文字("炼化")
				self.资源组[61]:置偏移(3,-3)
				--self.状态2子状态=14
				--self.培养次数=1
			elseif self.格子[2].物品.名称=="佩饰精华" or self.格子[2].物品.名称=="佩饰礼盒" then
				self.资源组[61]:置文字("培养")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=14
			elseif  self.格子[1].物品.名称=="孔明灯" and  self.格子[2].物品.名称=="孔明灯" then
				self.资源组[61]:置文字("合成")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=2
			elseif  self.格子[1].物品.名称=="高级孔明灯" and  self.格子[2].物品.名称=="高级孔明灯" then
				self.资源组[61]:置文字("合成")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=2
			end
		elseif self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[3].物品~=nil then
			if self.格子[1].物品.品质~=nil and self.格子[3].物品.名称=="血玲珑"then
				self.资源组[61]:置文字("升级")
				self.资源组[61]:置偏移(3,-3)
			elseif self.格子[1].物品.品质~=nil and self.格子[3].物品.名称=="内丹精华"  then
				self.资源组[61]:置文字("洗练")
				self.资源组[61]:置偏移(3,-3)
			elseif self.格子[1].物品.品质~=nil and self.格子[3].物品.总类==1 and self.格子[3].物品.分类==6  then
				self.资源组[61]:置文字("洗练")
				self.资源组[61]:置偏移(3,-3)



			end



		elseif self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[2].物品.默契值~=nil then
				self.资源组[61]:置文字("培养")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=14
				self.培养次数=1
		elseif self.格子[1].物品~=nil and self.格子[2].物品~=nil and (self.格子[2].物品.名称=="佩饰精华" or self.格子[2].物品.名称=="佩饰礼盒"  ) then
				self.资源组[61]:置文字("培养")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=14
		elseif self.格子[1].物品~=nil and self.格子[2].物品~=nil  and self.格子[2].物品.名称=="补天神石" and self.格子[1].物品.护符==nil then
				self.资源组[61]:置文字("升级")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=11
		elseif self.格子[1].物品~=nil and self.格子[1].物品.名称=="孔明灯" and self.格子[2].物品~=nil  and self.格子[2].物品.名称=="孔明灯"  then
				self.资源组[61]:置文字("合成")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=2
		elseif self.格子[1].物品~=nil and self.格子[1].物品.名称=="高级孔明灯" and self.格子[2].物品~=nil  and self.格子[2].物品.名称=="高级孔明灯"  then
				self.资源组[61]:置文字("合成")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=2
		elseif self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[1].物品.护符~=nil and (self.格子[2].物品.护符~=nil or self.格子[2].物品.名称=="护身符精华")  then
				self.资源组[61]:置文字("培养")
				self.资源组[61]:置偏移(3,-3)
				self.状态2子状态=14
				self.培养次数=1






		else
			self.资源组[61]:置文字(" ？")
			self.状态2子状态=1
	    	self.资源组[61]:置偏移(6,-3)
		end
		self.银子消耗=0
		if self.资源组[61]:取文字()=="重炼" then
		    self.银子消耗=20000
		    if self.保留属性==1 then
		    self.银子消耗=150000
		    end
		elseif self.资源组[61]:取文字()=="培养" then
		    self.银子消耗=20000*self.培养次数
		    if self.格子[1].物品~=nil and self.格子[1].物品.品质~=nil  then
		        self.银子消耗=200000*self.培养次数
		    end
		elseif self.资源组[61]:取文字()=="升级" then
		    self.银子消耗=400000*self.格子[1].物品.等级
		elseif self.资源组[61]:取文字()=="炼化" then
			self.银子消耗=20000







		end
	elseif self.状态==3 then
		if self.格子[1].物品~=nil and self.格子[2].物品~=nil then
		    if self.格子[1].物品.分类==3 and self.格子[2].物品.名称=="九玄仙玉" then
				self.资源组[61]:置文字("开光")
				self.资源组[61]:置偏移(3,-3)
				self.状态3子状态=2
		    elseif self.格子[2].物品.名称=="落魂砂" then
				self.资源组[61]:置文字("炼器")
				self.资源组[61]:置偏移(3,-3)
				self.状态3子状态=3
			elseif self.格子[2].物品.名称=="神兵石"  or self.格子[2].物品.名称=="神兵精华"  then
				self.资源组[61]:置文字("改造")
				self.资源组[61]:置偏移(3,-3)
				self.状态3子状态=3
			else
			self.资源组[61]:置文字(" ？")
	    	self.资源组[61]:置偏移(6,-3)
	    	self.状态3子状态=1
		    end
		else
			self.资源组[61]:置文字(" ？")
	    	self.资源组[61]:置偏移(6,-3)
	    	self.状态3子状态=1
		end
		self.银子消耗=0
		if self.资源组[61]:取文字()=="开光" then
		    self.银子消耗=0
		elseif self.资源组[61]:取文字()=="炼器" then
			if self.格子[3].物品~=nil and self.格子[3].物品.名称=="神功笔录" then
			    self.银子消耗=500000
			else
				self.银子消耗=100000
			end
		elseif self.资源组[61]:取文字()=="改造" then
			local xh = {20,40,80,160,640,1460}
			self.银子消耗=xh[self.格子[1].物品.阶数]*10000

		end
	elseif self.状态==4 then


	end
end
function 作坊:状态2物品显示(dt,x,y)
	if self.价值>0 then
	    zts2:显示(self.x+465,self.y+192,self.价值)
	end
	local oo = 0
	for i=1,2 do
		for k=1,3 do
			oo = oo + 1
			self.格子[oo]:置坐标(k * 67 + self.x+161,i * 65 + self.y+32)
			self.格子[oo]:显示(dt,x,y,self.鼠标,1,nil,nil,1)
			if self.格子[oo].焦点 and not tp.消息栏焦点 then
				if self.格子[oo].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.格子[oo].物品)
				end
				self.焦点 = true
			end
			if self.格子[oo].焦点 and self.格子[oo].物品 ~= nil  then
				if mousea(1) then
					if self.物品[self.格子[oo].物品.记录编号].物品~=nil and self.物品[self.格子[oo].物品.记录编号].物品.数量~=nil then
					    self.物品[self.格子[oo].物品.记录编号].物品.数量=self.物品[self.格子[oo].物品.记录编号].物品.数量+1
					else
					self.物品[self.格子[oo].物品.记录编号]:置物品(tp.道具列表[self.格子[oo].物品.记录编号])
					end
					self:设置格子(nil,oo)

				end
			end
		end
	end
	local o = self.开始 - 1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 33 + self.x+174,h * 51 + 245 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.物品[o].物品)
				end
				self.焦点 = true
			end
			if tp.场景.地图.抓取物品 == nil and self.物品[o].焦点 and self.物品[o].物品 ~= nil  then
			 	if mousea(1) then
			 		if  self.物品[o].物品.总类 == 2 and self.物品[o].物品.默契值~=nil and self.格子[1].物品~=nil then
						self:设置格子(o,2)
			 		elseif  self.物品[o].物品.总类 == 2 and self.物品[o].物品.分类~=2 and self.物品[o].物品.分类~=3 and self.物品[o].物品.分类~=4 and self.物品[o].物品.分类~=6 and self.物品[o].物品.分类~=8 and self.物品[o].物品.分类~=11 then
						self:设置格子(o,1)
					elseif self.物品[o].物品.护符 ~=nil then
						if self.格子[1].物品~=nil and self.格子[1].物品.护符 ~=nil then
						    self:设置格子(o,2)
						else
							self:设置格子(o,1)
						end
					elseif self.物品[o].物品.名称 == "护身符精华"then
						self:设置格子(o,2)
			 		elseif self.物品[o].物品.名称 == "孔明灯" or self.物品[o].物品.名称 == "高级孔明灯"  then
			 			for i=1,6 do
			 				if self.格子[i].物品==nil then
			 				    self:设置格子(o,i)
			 				    break
			 				end
			 			end
			 		elseif  self.物品[o].物品.名称=="内丹精华" or  self.物品[o].物品.名称=="补天神石" or self.物品[o].物品.名称=="佩饰精华"or self.物品[o].物品.名称=="佩饰礼盒" then
						if self.格子[1].物品~=nil and self.格子[1].物品.护符 ~=nil and self.格子[2].物品~=nil  then
						    self:设置格子(o,3)
						else
							self:设置格子(o,2)
						end
					elseif  self.物品[o].物品.名称=="六魂之玉" then
			 		    self:设置格子(o,2)
			 		elseif  self.物品[o].物品.名称=="无量琉璃" then
			 		    self:设置格子(o,2)
					elseif self.物品[o].物品.名称=="血玲珑" then
						self:设置格子(o,3)
					elseif self.物品[o].物品.名称=="九彩云龙珠" then
						if self.格子[4].物品==nil then
						   self:设置格子(o,4)
						elseif self.格子[5].物品==nil then
							self:设置格子(o,5)
						elseif self.格子[6].物品==nil then
							self:设置格子(o,6)
						end
			 		end
				end
			end
	 	end
	end
end
function 作坊:状态2显示(dt,x,y)
	self.资源组[3]:显示(self.x,self.y)
	zts:显示(self.x+88,self.y+311,"--")--88-311--343--374--407--439--471
	zts:显示(self.x+88,self.y+343,"--")
	zts:显示(self.x+88,self.y+374,"--")
	zts:显示(self.x+88,self.y+407,"--")
	zts:显示(self.x+88,self.y+439,"--")
	zts:显示(self.x+88,self.y+471,"--/--")--成就
	银两显示(zts,tp.金钱,self.x+253,self.y+228)--249-270   416-228   416-249 429-271
	zts:显示(self.x+253,self.y+249,tp.队伍[1].体力.."/"..tp.队伍[1].最大体力)
	zts:显示(self.x+253,self.y+270,"0/4000")
	银两显示(zts,self.银子消耗,self.x+416,self.y+228)
	zts:显示(self.x+416,self.y+249,"0")
	zts:显示(self.x+429,self.y+271,"0")
	zts2:显示(self.x+347,self.y+71,self.名称组5[self.状态2子状态])
	self:材料需求显示(x,y)
	self.资源组[22]:更新(x,y)
	self.资源组[22]:显示(self.x+480,self.y+68)
	if self.资源组[22]:事件判断() then
	    if self.下拉 then
	        self.下拉=false
	    else
	    	self.下拉=true
	    end
	end
	if self.资源组[61]:取文字()=="重炼" then
	    self.资源组[62]:更新(x,y)
	    self.资源组[62]:显示(self.x+425,self.y+170,true,nil,nil,self.保留属性 ==1,2)
	    zts3:显示(self.x+440,self.y+168,"保留属性")
	elseif self.资源组[61]:取文字()=="培养" then
		if self.下拉==false and self.格子[2].物品~=nil and (self.格子[2].物品.名称=="佩饰精华" or self.格子[2].物品.名称=="佩饰礼盒"or self.格子[2].物品.名称=="护身符精华")then
		   	for i=1,3 do
		    	self.资源组[62+i]:更新(x,y)
		    	self.资源组[62+i]:显示(self.x+433,self.y+80+i*15,true,nil,nil,self.培养次数 ==次数表[i],2)--次数表
		    	if self.资源组[62+i]:事件判断() then
		    	    self.培养次数 =次数表[i]
		    	end
		    	zts2:显示(self.x+453,self.y+80+i*15,次数表[i].."次")
		    end
		end
	end
	if  self.资源组[61]:事件判断()  then
		if tp.金钱>=self.银子消耗 then
		    if self.资源组[61]:取文字()=="重炼"  then
	       		if self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[3].物品~=nil and self.格子[4].物品~=nil and self.格子[5].物品~=nil and self.格子[6].物品~=nil then
				   	if self.格子[1].物品.默契值~=nil then
						if tp.窗口.炼化通知.开关 then
						else
						发送数据(4508,{装备格子=self.格子[1].物品.记录编号,保留属性=self.保留属性,材料1=self.格子[2].物品.记录编号,材料2=self.格子[3].物品.记录编号,材料3=self.格子[4].物品.记录编号,材料4=self.格子[5].物品.记录编号,材料5=self.格子[6].物品.记录编号,作坊=7})
				   		end
				   	end
	       		end
		    elseif self.资源组[61]:取文字()=="炼化"  then
	       		if self.格子[1].物品~=nil and self.格子[2].物品~=nil and self.格子[3].物品~=nil and self.格子[4].物品~=nil and self.格子[5].物品~=nil and self.格子[6].物品~=nil then
				   	if self.格子[1].物品.品质~=nil then
						if tp.窗口.炼化通知.开关 then
						else
						发送数据(4519,{装备格子=self.格子[1].物品.记录编号,保留属性=self.保留属性,材料1=self.格子[2].物品.记录编号,材料2=self.格子[3].物品.记录编号,材料3=self.格子[4].物品.记录编号,材料4=self.格子[5].物品.记录编号,材料5=self.格子[6].物品.记录编号})
				   		end
				   	end
	       		end
	       	elseif self.资源组[61]:取文字()=="培养"  then
	       		if self.格子[1].物品~=nil and self.格子[2].物品~=nil then
	       			if self.格子[1].物品.佩饰~=nil then
		       			if self.格子[1].物品.默契值<self.格子[1].物品.默契值上限 then
			       		    发送数据(4509,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,次数=self.培养次数})
		       			else
							tp.提示:写入("#Y/默契值已经满了")
		       			end
		       		elseif self.格子[1].物品.护符~=nil then
		       			if self.格子[1].物品.品质<1000 then
			       		    发送数据(4517,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,次数=self.培养次数})
		       			else
							tp.提示:写入("#Y/当前品质已满，无需继续炼化。")
		       			end
	       			end
	       		end
		    elseif self.资源组[61]:取文字()=="合成"  then
		    	if self.格子[1].物品~=nil and self.格子[2].物品~=nil  then
		    		local 材料1 = nil
		    		local 材料2 = nil
		    		local 材料3 = nil
		    		local 材料4 = nil
		    		local 材料5 = nil
		    		if self.格子[3].物品~=nil then
		    		    材料2=self.格子[3].物品.记录编号
		    		end
		    		if self.格子[4].物品~=nil then
		    		    材料3=self.格子[4].物品.记录编号
		    		end
		    		if self.格子[5].物品~=nil then
		    		    材料4=self.格子[5].物品.记录编号
		    		end
		    		if self.格子[6].物品~=nil then
		    		    材料5=self.格子[6].物品.记录编号
		    		end
					发送数据(4515,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,材料2=材料2,材料3=材料3,材料4=材料4,材料5=材料5})
		    	end
	       	elseif self.资源组[61]:取文字()=="升级"  then
	       		if self.格子[1].物品~=nil and self.格子[1].物品.佩饰~=nil then
	       		    发送数据(4510,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号})
	       		elseif self.格子[1].物品~=nil and self.格子[1].物品.护符~=nil then
	       		    发送数据(4518,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,材料2=self.格子[3].物品.记录编号})
	       		end
	       	elseif self.资源组[61]:取文字()=="洗练"  then
				发送数据(4516,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,材料2=self.格子[3].物品.记录编号})

		    end
		else
			tp.提示:写入("#Y/银两不足")
		end
	elseif self.资源组[62]:事件判断() then
		if self.保留属性==0 then
			self.保留属性=1
		else
			self.保留属性=0
		end
	end
end
function 作坊:状态3物品显示(dt,x,y)
	local oo = 0
	for i=1,2 do
		for k=1,3 do
			oo = oo + 1
			if oo==3 then
				self.格子[oo]:置坐标(k * 67 + self.x+161,i * 65 + self.y+64)
			else
				self.格子[oo]:置坐标(k * 67 + self.x+161,i * 65 + self.y+32)
			end

			self.格子[oo]:显示(dt,x,y,self.鼠标,1,nil,nil,1)
			if self.格子[oo].焦点 and not tp.消息栏焦点 then
				if self.格子[oo].物品 ~= nil then
					tp.提示:道具行囊(x,y,self.格子[oo].物品)
				end
				self.焦点 = true
			end
			if self.格子[oo].焦点 and self.格子[oo].物品 ~= nil  then
				if mousea(1) then
					if self.物品[self.格子[oo].物品.记录编号].物品~=nil and self.物品[self.格子[oo].物品.记录编号].物品.数量~=nil then
					    self.物品[self.格子[oo].物品.记录编号].物品.数量=self.物品[self.格子[oo].物品.记录编号].物品.数量+1
					else
					self.物品[self.格子[oo].物品.记录编号]:置物品(tp.道具列表[self.格子[oo].物品.记录编号])
					end
					self:设置格子(nil,oo)

				end
			end
		end
	end
	local o = self.开始 - 1
	for h=1,4 do
		for l=1,6 do
			o = o + 1
			self.物品[o]:置坐标(l * 51 - 33 + self.x+174,h * 51 + 245 + self.y)
			self.物品[o]:显示(dt,x,y,self.鼠标)
			if self.物品[o].焦点 and not tp.消息栏焦点 then
				if self.物品[o].物品 ~= nil then
				tp.提示:道具行囊(x,y,self.物品[o].物品)
				end
				self.焦点 = true
			end
			if tp.场景.地图.抓取物品 == nil and self.物品[o].焦点 and self.物品[o].物品 ~= nil  then
			 	if mousea(1) then
			 		if self.物品[o].物品.总类==2 and self.物品[o].物品.等级>=11 then
			 		    self:设置格子(o,1)
			 		elseif self.物品[o].物品.名称=="九玄仙玉" or self.物品[o].物品.名称=="落魂砂"or self.物品[o].物品.名称=="神兵石" or self.物品[o].物品.名称=="神兵精华" then
			 		    self:设置格子(o,2)

			 		elseif self.物品[o].物品.名称=="神功笔录" then
			 		    self:设置格子(o,3)
			 		end
				end
			end
	 	end
	end
end
function 作坊:状态3显示(dt,x,y)
	self.资源组[4]:显示(self.x,self.y)
	zts:显示(self.x+88,self.y+311,"--")--88-311--343--374--407--439--471
	zts:显示(self.x+88,self.y+343,"--")
	zts:显示(self.x+88,self.y+374,"--")
	zts:显示(self.x+88,self.y+407,"--")
	zts:显示(self.x+88,self.y+439,"--")
	zts:显示(self.x+88,self.y+471,"--/--")--成就
	银两显示(zts,tp.金钱,self.x+253,self.y+228)--249-270   416-228   416-249 429-271
	zts:显示(self.x+253,self.y+249,tp.队伍[1].体力.."/"..tp.队伍[1].最大体力)
	银两显示(zts,self.银子消耗,self.x+416,self.y+228)
	zts:显示(self.x+253,self.y+270,"0/4000")
	zts:显示(self.x+416,self.y+249,"0")
	zts:显示(self.x+429,self.y+271,"0")
	zts2:显示(self.x+347,self.y+71,self.名称组6[self.状态3子状态])
	self:材料需求显示(x,y)
	self.资源组[22]:更新(x,y)
	self.资源组[22]:显示(self.x+480,self.y+68)
	if self.资源组[22]:事件判断() then
	    if self.下拉 then
	        self.下拉=false
	    else
	    	self.下拉=true
	    end
	elseif  self.资源组[61]:事件判断()  then
		if tp.金钱>=self.银子消耗 then
		    if self.资源组[61]:取文字()=="开光"  then
		    	if self.格子[2].物品~=nil and self.物品[self.格子[2].物品.记录编号].物品~=nil then
		    		self.物品[self.格子[2].物品.记录编号].物品.数量=self.物品[self.格子[2].物品.记录编号].物品.数量-1
		    		if self.物品[self.格子[2].物品.记录编号].物品.数量<=0 then
		    		    self.物品[self.格子[2].物品.记录编号]:置物品()
		    		end
					发送数据(4512,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,作坊=7,限制=2})
		    	else
		    		if self.格子[1].物品~=nil and self.格子[2].物品~=nil then
		    		    发送数据(4512,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,作坊=7,限制=1})
		    		end

		    	end

	       	elseif self.资源组[61]:取文字()=="炼器"  then
	       		if self.格子[3].物品~=nil then

					发送数据(4513,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,材料2=self.格子[3].物品.记录编号,作坊=7})
	       		else
	       			发送数据(4513,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,作坊=7})
	       		end
			elseif self.资源组[61]:取文字()=="改造"  then
				if self.格子[1].物品~=nil and self.格子[1].物品.神兵==nil then
				    tp.提示:写入("#Y/当前材料不符，请重新选择。")
				else
					发送数据(4514,{装备格子=self.格子[1].物品.记录编号,材料1=self.格子[2].物品.记录编号,作坊=7})
				end
		    end
		else
			tp.提示:写入("#Y/银两不足")
		end
	end
end

function 作坊:显示(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	if self.状态==1 then
		self:状态1显示(dt,x,y)
		self:状态1物品显示(dt,x,y)
		if self.下拉 then
			self.资源组[24]:更新(x,y)
			self.资源组[25]:更新(x,y)
			self.资源组[23]:显示(self.x+345,self.y+89)
			self.资源组[24]:显示(self.x+480,self.y+88)--480-88188
			self.资源组[25]:显示(self.x+480,self.y+188)
			self.资源组[26]:显示(self.x+480,self.y+109+(self.下拉开始-27)*10)
			if self.资源组[23]:是否选中(x,y) then
				if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
					if self.下拉开始>27 then
					    self.下拉开始=self.下拉开始-1
					    self.下拉结束=self.下拉结束-1
					end
				elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
					if self.下拉结束<35 then
					    self.下拉开始=self.下拉开始+1
					    self.下拉结束=self.下拉结束+1
					end
				end
			end
			if self.资源组[24]:事件判断() then
				if self.下拉开始>27 then
				    self.下拉开始=self.下拉开始-1
				    self.下拉结束=self.下拉结束-1
				end

			elseif self.资源组[25]:事件判断() then
				if self.下拉结束<35 then
				    self.下拉开始=self.下拉开始+1
				    self.下拉结束=self.下拉结束+1
				end
			end
			for i=self.下拉开始,self.下拉结束 do
				if self.资源组[i]:是否选中(x,y) then
					self.资源组[60]:显示(self.x+348,self.y+91+(i-self.下拉开始)*18)
				end
				self.资源组[i]:更新(dt)
				self.资源组[i]:显示(self.x+350,self.y+95+(i-self.下拉开始)*18)
				if self.资源组[i]:取是否单击() then
				    self.状态1子状态=i-26
				    self.下拉=false
				    self:切换子状态()
				end
			end
		else
		self.资源组[61]:更新(x,y)
		self.资源组[61]:显示(self.x+428,self.y+141,nil,3)
		end
	elseif self.状态==2 then
		--self.资源组[3]:显示(self.x,self.y)
		self:状态2显示(dt,x,y)
		self:状态2物品显示(dt,x,y)
			if self.下拉 then
				self.资源组[24]:更新(x,y)
				self.资源组[25]:更新(x,y)
				self.资源组[23]:显示(self.x+345,self.y+89)
				self.资源组[24]:显示(self.x+480,self.y+88)--480-88188
				self.资源组[25]:显示(self.x+480,self.y+188)
				self.资源组[26]:显示(self.x+480,self.y+109+(self.下拉开始2-36)*1.8)
				if self.资源组[23]:是否选中(x,y) then
					if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
						if self.下拉开始2>36 then
						    self.下拉开始2=self.下拉开始2-1
						    self.下拉结束2=self.下拉结束2-1
						end
					elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
						if self.下拉结束2<58 then
						    self.下拉开始2=self.下拉开始2+1
						    self.下拉结束2=self.下拉结束2+1
						end
					end
				end
				if self.资源组[24]:事件判断() then
					if self.下拉开始2>36 then
					    self.下拉开始2=self.下拉开始2-1
					    self.下拉结束2=self.下拉结束2-1
					end

				elseif self.资源组[25]:事件判断() then
					if self.下拉结束2<58 then
					    self.下拉开始2=self.下拉开始2+1
					    self.下拉结束2=self.下拉结束2+1
					end
				end
				for i=self.下拉开始2,self.下拉结束2 do
					if self.资源组[i]:是否选中(x,y) then
						self.资源组[60]:显示(self.x+348,self.y+91+(i-self.下拉开始2)*18)
					end
					self.资源组[i]:更新(dt)
					self.资源组[i]:显示(self.x+350,self.y+95+(i-self.下拉开始2)*18)
					if self.资源组[i]:取是否单击() then
						if i==38 or i==41 or i==45 or i==51 then
						else
						 self.状态2子状态=i-35
					    self.下拉=false
					    self:切换子状态()
						end

					end
				end
			else
			self.资源组[61]:更新(x,y)
			self.资源组[61]:显示(self.x+428,self.y+141,nil,3)
			end
	elseif self.状态==3 then
		self:状态3显示(dt,x,y)
		self:状态3物品显示(dt,x,y)
			if self.下拉 then
				self.资源组[24]:更新(x,y)
				self.资源组[25]:更新(x,y)
				self.资源组[23]:显示(self.x+345,self.y+89)
				self.资源组[24]:显示(self.x+480,self.y+88)--480-88188
				self.资源组[25]:显示(self.x+480,self.y+188)
				self.资源组[26]:显示(self.x+480,self.y+109+(self.下拉开始2-36)*1.8)
				if self.资源组[23]:是否选中(x,y) then
					if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
						if self.下拉开始2>36 then
						    self.下拉开始2=self.下拉开始2-1
						    self.下拉结束2=self.下拉结束2-1
						end
					elseif  引擎.取鼠标滚轮() <0  then--鼠标下滚动
						if self.下拉结束2<58 then
						    self.下拉开始2=self.下拉开始2+1
						    self.下拉结束2=self.下拉结束2+1
						end
					end
				end
				if self.资源组[24]:事件判断() then
					if self.下拉开始2>36 then
					    self.下拉开始2=self.下拉开始2-1
					    self.下拉结束2=self.下拉结束2-1
					end

				elseif self.资源组[25]:事件判断() then
					if self.下拉结束2<58 then
					    self.下拉开始2=self.下拉开始2+1
					    self.下拉结束2=self.下拉结束2+1
					end
				end
				for i=self.下拉开始2,self.下拉结束2 do
					if self.资源组[i]:是否选中(x,y) then
						self.资源组[60]:显示(self.x+348,self.y+91+(i-self.下拉开始2)*18)
					end
					self.资源组[i]:更新(dt)
					self.资源组[i]:显示(self.x+350,self.y+95+(i-self.下拉开始2)*18)
					if self.资源组[i]:取是否单击() then
						if i==38 or i==41 or i==45 or i==51 then
						else
						 self.状态3子状态=i-35
					    self.下拉=false
					    self:切换子状态()
						end

					end
				end
			else
			self.资源组[61]:更新(x,y)
			self.资源组[61]:显示(self.x+428,self.y+141,nil,3)
			end
	elseif self.状态==4 then
		if self.子状态==1 then
			self.资源组[5]:显示(self.x,self.y)--218-163 308 398 263-238 353-238
			self.资源组[61]:更新(x,y)
			self.资源组[61]:显示(self.x+79,self.y+462,nil,3)
			for i=1,5 do
				self.资源组[73]:显示(self.x+self.玉符坐标组2[i].x,self.y+self.玉符坐标组2[i].y)
				self.资源组[73+i]:显示(self.x+self.玉符坐标组2[i].x,self.y+self.玉符坐标组2[i].y)
			end
			local byy = 0
			local kas = self.套装开始-1
			for i=1,11 do--#
				kas=kas+1
				if self.套装列表[kas]~=nil then
					if 104+byy+i*17<=305 then
						bw:置坐标(self.x+33,self.y+102+byy+i*17)
						if bw:检查点(x,y)  then
						    self.资源组[72]:显示(self.x+33,self.y+102+byy+i*17)
						    if mousea(0) then
	 					    	if self.套装列表[kas].开关==false then
						    	    self.套装列表[kas].开关=true
						    	    for i=1,#self.套装列表 do
						    	    	if kas~=i then
						    	    	    self.套装列表[i].开关=false
						    	    	end
						    	    end
						    	else
									self.套装列表[kas].开关=false
						    	end
						    end
						end
						zts:显示(self.x+45,self.y+104+byy+i*17,self.套装列表[kas].名称)
						if self.套装列表[kas].开关==true then
							self.资源组[71]:显示(self.x+33,self.y+106+byy+i*17)
							byy=byy+5
							for n=1,#self.套装列表[kas].部位 do
								if 104+byy+i*17<=305-30 then
									byy=byy+15
									if self.部位选中==self.套装列表[kas].部位[n] then
									    box(self.x+33,self.y+104+byy+i*17,self.x+33+125,self.y+104+byy+i*17+14,0xFF6b797b)
									end
									bw2:置坐标(self.x+50,self.y+104+byy+i*17)--
									if bw2:检查点(x,y)  then
										box(self.x+33,self.y+104+byy+i*17,self.x+33+125,self.y+104+byy+i*17+14,0xFF498e81)
										if mousea(0) then
											self.套装选中=self.套装列表[kas].名称
											self.部位选中=self.套装列表[kas].部位[n]
										end
									end
									zts2:显示(self.x+50,self.y+104+byy+i*17,装备部位[self.套装列表[kas].部位[n]])
								end
							end
						else
							self.资源组[70]:显示(self.x+33,self.y+106+byy+i*17)
						end
					end
				end
			end
			if tp.队伍[1].玉符列表[self.套装选中]~=nil and tp.队伍[1].玉符列表[self.套装选中][self.部位选中]~=nil then

				for i=1,5 do
					zts:显示(self.x+self.玉符坐标组[i].x,self.y+self.玉符坐标组[i].y,tp.队伍[1].积分组[套装等级[i]] or 0)
					self.资源组[73+i]:更新(x,y)
					if self.资源组[73+i]:事件判断() then
					    self.玉符选中=i
					end
				end
			end
			local o = self.开始 - 1
			for h=1,3 do
				for l=1,6 do
					o = o + 1
					if self.装备[o]~=nil then
						if o==self.装备选中 then
							self.装备[o]:置坐标(self.x+119,self.y+350)
						else
							self.装备[o]:置坐标(l * 51 - 34 + self.x+174,h * 51 + 245+45 + self.y)
						end
						self.装备[o]:显示(dt,x,y,self.鼠标)
						if self.装备[o].焦点 and not tp.消息栏焦点 then
							if self.装备[o].物品 ~= nil then
							tp.提示:道具行囊(x,y,self.装备[o].物品)
							end
							self.焦点 = true
						end
						if tp.场景.地图.抓取物品 == nil and self.装备[o].焦点 and self.装备[o].物品 ~= nil  then
							if mousea(0) then
								if self.装备选中==o then
								    self.装备选中=0
								else
									self.装备选中=o
								end
							end
						end
					end
			 	end
			end
			if self.玉符选中~=0 then
			    self.资源组[78+self.玉符选中]:显示(self.x+44,self.y+352)
			    银两显示(zts,套装消耗[self.玉符选中],self.x+106,self.y+421)
			    if self.资源组[78+self.玉符选中]:是否选中(x,y) then
			    	if mousea(0) then
			    	    self.玉符选中=0
			    	end
			    end

			end






			-- if 引擎.鼠标弹起(左键) then
			-- 	table.print(tp.队伍[1].玉符列表)

			-- end
			self.资源组[24]:更新(x,y)
			self.资源组[25]:更新(x,y)
			self.资源组[24]:显示(self.x+162,self.y+120)
			self.资源组[25]:显示(self.x+162,self.y+292)
			if self.资源组[24]:事件判断() then
				if self.套装开始>1 then
				    self.套装开始=self.套装开始-1
				end
			elseif self.资源组[25]:事件判断() then
				if self.套装开始<#self.套装列表 then
				    self.套装开始=self.套装开始+1
				end
			elseif self.资源组[61]:事件判断() then
			    if self.玉符选中~=0 and self.套装选中~=0 and self.部位选中~=0 and self.装备选中~=0 then
			        发送数据(4520,{玉符=self.玉符选中,套装=self.套装选中,部位=self.部位选中,格子=self.装备[self.装备选中].格子})
			    else
			    	tp.常规提示:打开("#Y/请先选中玉符、套装、部位和装备。")
			    end
			end
		elseif self.子状态==2 then
			self.资源组[6]:显示(self.x,self.y)
			self.资源组[84]:显示(self.x+249,self.y+341)
			self.资源组[84]:显示(self.x+249,self.y+368)
			self.资源组[84]:显示(self.x+249,self.y+395)
			self.资源组[61]:更新(x,y)
			self.资源组[61]:显示(self.x+314,self.y+436,nil,3)
			local o = self.开始 - 1
			for h=1,7 do
				for l=1,3 do
					o = o + 1
					if o==self.装备选中 then
						self.套装[o]:置坐标(self.x+119+200+1,self.y+350-162+1)
					else
						self.套装[o]:置坐标(self.x+l*51-18,self.y+h*51+68+5)
					end
					self.套装[o]:显示(dt,x,y,self.鼠标)
					if self.套装[o].焦点 and not tp.消息栏焦点 then
						if self.套装[o].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.套装[o].物品)
						end
						self.焦点 = true
					end
					if tp.场景.地图.抓取物品 == nil and self.套装[o].焦点 and self.套装[o].物品 ~= nil  then
						if mousea(0) then
							if self.装备选中==o then
							    self.装备选中=0
							else
								self.装备选中=o
							end
						end
					end
			 	end
			end
			if self.套装[self.装备选中]~= nil and self.套装[self.装备选中].物品~=nil then
				local dj = self.套装[self.装备选中].物品.套装.等级
				zts2:置颜色(红色):显示(self.x+275,self.y+466,"消耗:"..套装炼化消耗1[dj].."万银子，九玄玉符*"..套装炼化消耗2[dj])
				zts2:置颜色(白色)
				if self.套装[self.装备选中].物品.套装属性~=nil then
				    for i=1,#self.套装[self.装备选中].物品.套装属性 do
				    	zts2:显示(self.x+268,self.y+268+i*27,self.套装[self.装备选中].物品.套装属性[i].类型)
						if 取数值类型(self.套装[self.装备选中].物品.套装属性[i].类型) then
						zts2:显示(self.x+394,self.y+268+i*27,"+"..self.套装[self.装备选中].物品.套装属性[i].数值)
						else
						zts2:显示(self.x+394,self.y+268+i*27,"+"..self.套装[self.装备选中].物品.套装属性[i].数值.."%")
						end
				    end
				end

			end
			--print(x-self.x,y-self.y)


			if self.资源组[61]:事件判断() then
			    if self.装备选中~=0 then
			    	local 重复 = false
					if self.套装[self.装备选中].物品.套装属性~=nil then
						for i=1,#self.套装[self.装备选中].物品.套装属性 do
							for n=1,#self.套装[self.装备选中].物品.套装属性 do
								if i~=n and self.套装[self.装备选中].物品.套装属性[i].类型==self.套装[self.装备选中].物品.套装属性[n].类型 then
								   self.cf=1
								   重复=true
								end
							end
						end
					end
					if 重复==true then
						local 事件 = function()
						发送数据(4521,{格子=self.套装[self.装备选中].格子})
						return
						end
						tp.窗口.文本栏:载入("检测到有重复属性，确定要继续洗练么？#55",nil,true,事件)
					else
						发送数据(4521,{格子=self.套装[self.装备选中].格子})
					end

			    end
			end
			---
		elseif self.子状态==3 then
			self.资源组[7]:显示(self.x,self.y)
		elseif self.子状态==4 then
			self.资源组[8]:显示(self.x,self.y)
			self.资源组[85]:显示(self.x+322,self.y+386)
			self.资源组[61]:更新(x,y)
			self.资源组[61]:显示(self.x+344,self.y+447,nil,3)
			for i=1,5 do
				self.资源组[73]:显示(self.x+self.玉符坐标组2[i].x,self.y+self.玉符坐标组2[i].y)
				self.资源组[73+i]:显示(self.x+self.玉符坐标组2[i].x,self.y+self.玉符坐标组2[i].y)
				zts:显示(self.x+self.玉符坐标组[i].x,self.y+self.玉符坐标组[i].y,tp.队伍[1].积分组[套装等级[i]] or 0)
				self.资源组[73+i]:更新(x,y)
				if self.资源组[73+i]:是否选中(x,y) then
					if mousea(0) then--0左键1右键
						jsq=0
						if i~=1 then
							if self.玉符选中~=i then
							    self.玉符选中=i
							    self.合成数量=1
							elseif self.玉符选中==i then
								if self.合成数量<qz((tp.队伍[1].积分组[套装等级[self.玉符选中-1]] or 0)/玉符消耗2[self.玉符选中]) then
								    self.合成数量=self.合成数量+1
								end


							end
						end
					elseif mousea(1) then
						jsq=0
					    if i~=1 and self.玉符选中==i  then
					        if self.合成数量>1 then
					            self.合成数量=self.合成数量-1
					        end
					    end
					elseif mouseb(0) then
						jsq=jsq+1
					    if self.玉符选中==i and jsq>30 then
							if self.合成数量<qz((tp.队伍[1].积分组[套装等级[self.玉符选中-1]] or 0)/玉符消耗2[self.玉符选中]) then
							    self.合成数量=self.合成数量+1
							end
					    end
					elseif mouseb(1) then
						jsq=jsq+1
						if self.玉符选中==i and jsq>30 then
							if self.合成数量>1 then
							    self.合成数量=self.合成数量-1
							end
					    end
					end
				end
			end
			if self.玉符选中~=0 then
				zts:显示(self.x+256,self.y+369,套装等级[self.玉符选中])
			   	zts:显示(self.x+256,self.y+396,self.合成数量)
			   	zts:显示(self.x+321,self.y+393,"需要"..玉符消耗2[self.玉符选中]*self.合成数量.."个"..套装等级[self.玉符选中-1].."玉符")
			   	self.资源组[78+self.玉符选中]:显示(self.x+146,self.y+365)
			   	银两显示(zts,玉符消耗[self.玉符选中]*self.合成数量,self.x+211,self.y+439)
			   	if self.资源组[61]:事件判断() then
			   	    发送数据(118,{玉符=self.玉符选中,数量=self.合成数量})
			   	end
			elseif self.资源组[61]:事件判断() then
				tp.常规提示:打开("#Y/请先选中要合成的玉符。")
			end
			银两显示(zts,tp.金钱,self.x+211,self.y+465)
		elseif self.子状态==5 then
			self.资源组[9]:显示(self.x,self.y)
			self.资源组[61]:更新(x,y)
			self.资源组[61]:显示(self.x+317,self.y+445,nil,3)
			local o = self.开始 - 1
			for h=1,3 do
				for l=1,3 do
					o = o + 1
					if o==self.装备选中 then
						self.套装[o]:置坐标(self.x+261,self.y+212)
					else
						self.套装[o]:置坐标(self.x+l*51-17,self.y+h*51+72)
					end
					self.套装[o]:显示(dt,x,y,self.鼠标)
					if self.套装[o].焦点 and not tp.消息栏焦点 then
						if self.套装[o].物品 ~= nil then
						tp.提示:道具行囊(x,y,self.套装[o].物品)
						end
						self.焦点 = true
					end
					if tp.场景.地图.抓取物品 == nil and self.套装[o].焦点 and self.套装[o].物品 ~= nil  then
						if mousea(0) then
							if self.装备选中==o then
							    self.装备选中=0
							else
								self.装备选中=o
							end
						end
					end
			 	end
			end
			if self.装备选中~=0 and self.套装[self.装备选中].物品~=nil then
				local djj = self.套装[self.装备选中].物品.套装.等级
				银两显示(zts,套装拆分消耗[djj],self.x+335,self.y+325)
			end



			银两显示(zts,tp.金钱,self.x+335,self.y+350)
			if self.资源组[61]:事件判断() then
			    if self.装备选中~=0 then
			        发送数据(4522,{格子=self.套装[self.装备选中].格子})
			    else
			    	tp.常规提示:打开("#Y/请先选中要拆分的套装装备。")
			    end
			end
		end
		self.资源组[15]:更新(x,y,self.子状态 ~=1)
		self.资源组[16]:更新(x,y,self.子状态 ~=2)
		self.资源组[17]:更新(x,y,self.子状态 ~=3)
		self.资源组[18]:更新(x,y,self.子状态 ~=4)
		self.资源组[19]:更新(x,y,self.子状态 ~=5)
		self.资源组[15]:显示(self.x+26,self.y+63,true,nil,nil,self.子状态 ==1,2)
		self.资源组[16]:显示(self.x+119,self.y+63,true,nil,nil,self.子状态 ==2,2)
		self.资源组[17]:显示(self.x+212,self.y+63,true,nil,nil,self.子状态 ==3,2)
		self.资源组[18]:显示(self.x+305,self.y+63,true,nil,nil,self.子状态 ==4,2)
		self.资源组[19]:显示(self.x+398,self.y+63,true,nil,nil,self.子状态 ==5,2)
		if self.资源组[15]:事件判断() then
		    self.子状态=1
		    self.装备选中=0
		    self.玉符选中=0
		    self:切换状态()
		elseif self.资源组[16]:事件判断() then
		    self.子状态=2
		    self.装备选中=0
		    self.玉符选中=0
		    self:切换状态()
		elseif self.资源组[17]:事件判断() then
		    -- self.子状态=3
		    -- self.装备选中=0
		    -- self.玉符选中=0
		    -- self:切换状态()
		elseif self.资源组[18]:事件判断() then
		    self.子状态=4
		    self.装备选中=0
		    self.玉符选中=0
		    self:切换状态()
		elseif  self.资源组[19]:事件判断() then
		    self.子状态=5
		    self.装备选中=0
		    self.玉符选中=0
		    self:切换状态()
		end
	end
	self.资源组[10]:更新(x,y)
	self.资源组[11]:更新(x,y,self.状态 ~=1)
	self.资源组[12]:更新(x,y,self.状态 ~=2)
	self.资源组[13]:更新(x,y,self.状态 ~=3)
	self.资源组[14]:更新(x,y,self.状态 ~=4)
	self.资源组[10]:显示(self.x+511,self.y-1)
	self.资源组[11]:显示(self.x+30,self.y+19,true,nil,nil,self.状态 ==1,2)
	self.资源组[12]:显示(self.x+128,self.y+21,true,nil,nil,self.状态 ==2,2)
	self.资源组[13]:显示(self.x+225,self.y+21,true,nil,nil,self.状态 ==3,2)
	self.资源组[14]:显示(self.x+323,self.y+21,true,nil,nil,self.状态 ==4,2)

	if self.状态~=4 then
		self.资源组[66]:更新(x,y)
		self.资源组[67]:更新(x,y)
		self.资源组[68]:更新(x,y)
		self.资源组[69]:更新(x,y)
		self.资源组[87]:更新(x,y)
		self.资源组[66]:显示(self.x+500,self.y+295,true,nil,nil,self.道具栏状态 ==1,2)
		if tp.队伍[1].转生==1 then
		    self.资源组[67]:显示(self.x+500,self.y+330,true,nil,nil,self.道具栏状态 ==2,2)
		elseif tp.队伍[1].转生==2 then
			self.资源组[67]:显示(self.x+500,self.y+330,true,nil,nil,self.道具栏状态 ==2,2)
			self.资源组[68]:显示(self.x+500,self.y+365,true,nil,nil,self.道具栏状态 ==3,2)
		elseif tp.队伍[1].转生==3 then
			self.资源组[67]:显示(self.x+500,self.y+330,true,nil,nil,self.道具栏状态 ==2,2)
			self.资源组[68]:显示(self.x+500,self.y+365,true,nil,nil,self.道具栏状态 ==3,2)
			self.资源组[69]:显示(self.x+500,self.y+400,true,nil,nil,self.道具栏状态 ==4,2)
			self.资源组[87]:显示(self.x+500,self.y+435,true,nil,nil,self.道具栏状态 ==5,2)
		end
	end




	if self.资源组[66]:事件判断() then
		if self.道具栏状态~=1 then
		   self.道具栏状态 =1
		   self.开始=1
		end
	elseif  self.资源组[67]:事件判断() then
		if self.道具栏状态~=2 then
		   self.道具栏状态 =2
		   self.开始=25
		end
	elseif  self.资源组[68]:事件判断() then
		if self.道具栏状态~=3 then
		   self.道具栏状态 =3
		   self.开始=49
		end
	elseif  self.资源组[69]:事件判断() then
		if self.道具栏状态~=4 then
		   self.道具栏状态 =4
		   self.开始=73
		end
	elseif  self.资源组[87]:事件判断() then
		if self.道具栏状态~=5 then
		   self.道具栏状态 =5
		   self.开始=97
		end
	end




	if self.资源组[11]:事件判断() then
	    self.状态=1
	    self:切换状态()
	elseif self.资源组[12]:事件判断() then
	    self.状态=2
	    self:切换状态()
	elseif self.资源组[13]:事件判断() then
	    self.状态=3
	    self:切换状态()
	elseif self.资源组[14]:事件判断() then
	    self.状态=4
	    self:切换状态()
	elseif  self.资源组[10]:事件判断() then
	   self:打开()
	   return
	end
end
function 作坊:刷新格子(事件,数值,属性,次数,附加属性)
	if 事件=="佩饰培养" then
	    self.格子[1].物品.默契值=数值
	    for i=1,#属性 do
	    	if self.格子[1].物品.附加属性[i].类型==属性[i].类型 then
	    	    self.格子[1].物品.附加属性[i].数值=属性[i].数值
	    	end
	    end
	    if self.格子[2].物品~=nil then
	        if self.格子[2].物品.总类==2 then
	        	self.格子[2]:置物品()
	        else
	       		if self.物品[self.格子[2].物品.记录编号].物品~=nil then
	       		    self.物品[self.格子[2].物品.记录编号].物品.数量=self.物品[self.格子[2].物品.记录编号].物品.数量-次数
	       		    if self.物品[self.格子[2].物品.记录编号].物品.数量<=0 then
	       		        self.格子[2]:置物品()
	       		    end
	       		end
	        end
	    end
	elseif 事件=="护符培养" then
	    self.格子[1].物品.品质=数值
	    for i=1,#附加属性 do
	    	if self.格子[1].物品.附加属性[i].类型==附加属性[i].类型 then
	    	    self.格子[1].物品.附加属性[i].数值=附加属性[i].数值
	    	end
	    end
	    for i=1,#属性 do
	    	if self.格子[1].物品.基础属性[i].类型==属性[i].类型 then
	    	    self.格子[1].物品.基础属性[i].数值=属性[i].数值
	    	end
	    end
	    if self.格子[2].物品~=nil then
	        if self.格子[2].物品.总类==2 then
	        	self.格子[2]:置物品()
	        else
	       		if self.物品[self.格子[2].物品.记录编号].物品~=nil then
	       		    self.物品[self.格子[2].物品.记录编号].物品.数量=self.物品[self.格子[2].物品.记录编号].物品.数量-次数
	       		    if self.物品[self.格子[2].物品.记录编号].物品.数量<=0 then
	       		        self.格子[2]:置物品()
	       		    end
	       		end
	        end
	    end

	end



end
function 作坊:清空格子2()
	for i=1,6 do
	self.格子[i]:置物品()
	end
	self.价值=0
	self.银子消耗=0
	self.价值=0
    self.下拉=false
	self.银子消耗=0
	self.神笔 = false
end
function 作坊:清空格子()
	for i=1,5 do
	self.格子[i]:置物品()
	end
	if self.状态==1 then
	    self.状态1子状态=1
	end
	self.价值=0
	self.银子消耗=0
	self.价值=0
    self.下拉=false
	--self:刷新道具资源()
	self.银子消耗=0
	self.神笔 = false
end
function 作坊:设置格子(物品编号,格子)
	if 格子==1 and 物品编号~=nil then
		if self.格子[格子].物品==nil then
		    self.格子[格子]:置物品(tp.道具列表[物品编号])
			self.格子[格子].物品.记录编号=物品编号
			self.物品[物品编号]:置物品()
		else
			self.物品[self.格子[格子].物品.记录编号]:置物品(tp.道具列表[self.格子[格子].物品.记录编号])
			self.格子[格子]:置物品(tp.道具列表[物品编号])
			self.格子[格子].物品.记录编号=物品编号
			self.物品[物品编号]:置物品()
		end
	elseif 格子>1 and 物品编号~=nil then
		if self.物品[物品编号].物品.总类==2  then
			if self.格子[格子].物品==nil then
			    self.格子[格子]:置物品(tp.道具列表[物品编号])
				self.格子[格子].物品.记录编号=物品编号
				self.物品[物品编号]:置物品()
			else
				self.物品[self.格子[格子].物品.记录编号]:置物品(tp.道具列表[self.格子[格子].物品.记录编号])
				self.格子[格子]:置物品(tp.道具列表[物品编号])
				self.格子[格子].物品.记录编号=物品编号
				self.物品[物品编号]:置物品()
			end
		else
			if self.格子[格子].物品==nil then
			    self.格子[格子]:置物品(tp.道具列表[物品编号])
				self.格子[格子].物品.记录编号=物品编号
				if self.物品[物品编号].物品.数量~=nil then
					self.物品[物品编号].物品.数量=self.物品[物品编号].物品.数量-1
					if self.物品[物品编号].物品.数量<=0 then
					    self.物品[物品编号]:置物品()
					end
				else
				    self.物品[物品编号]:置物品()
				end

			else
				self.物品[self.格子[格子].物品.记录编号]:置物品(tp.道具列表[self.格子[格子].物品.记录编号])
				self.格子[格子]:置物品(tp.道具列表[物品编号])
				self.格子[格子].物品.记录编号=物品编号
				if self.物品[物品编号].物品~=nil and self.物品[物品编号].物品.数量~=nil then
					self.物品[物品编号].物品.数量=self.物品[物品编号].物品.数量-1
					if self.物品[物品编号].物品.数量<=0 then
					    self.物品[物品编号]:置物品()
					end
				else
				    self.物品[物品编号]:置物品()
				end
			end
		end
	else
	self.格子[格子]:置物品()
	end
	self:按钮内容识别(x,y)
end

function 作坊:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 作坊:初始移动(x,y)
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

function 作坊:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end


return 作坊

