local 场景类_玩法介绍 = class()

local floor = math.floor
local min = math.min
local tp,zts1,zts2
local xxx = 0
local yyy = 0
local 日常任务={"宠物玩法介绍","赞助榜介绍","初出江湖","钟馗抓鬼","师门任务","宝藏山寻宝","幻域迷宫","镖王活动","皇宫飞贼","押镖任务","官职任务","平定安邦","科举活动","帮派青龙","帮派玄武","藏宝图","封妖任务","妖王活动"}
local 怪物掉落={"鸿钧","魔祖","天罡星","七十二地煞星","巡山小妖甲","巡山小妖乙","吞天蟒","蝴蝶精","波多野结衣","苍井空","天海翼","及时雨宋江","行者武松","豹子头林冲","钢铁侠","绿巨人","黑寡妇","蚩尤","凤祖","麒麟","祖龙","修炼果专属怪","魔兽真经专属怪","神兽真经专属怪"}
local 进阶大神={"雪人新春活动","游泳比赛","门派闯关","首席帮派争霸赛","门派首席","比武大会","世界挑战","游戏赞助","坐骑任务","勇闯通天塔","武神进阶","进阶召唤兽","法宝任务","挑战大雁塔","生死劫挑战"}
local 副本任务={"乌鸡国","车迟斗法","水陆大会","通天河"}
local 文本介绍=""
local max = 1
local insert = table.insert
local mouseb = 引擎.鼠标弹起
local 按钮
function 场景类_玩法介绍:初始化(根)
	self.ID = 100
	self.x = 全局游戏宽度/2-660/2+200
	self.y = 全局游戏高度/2-452/2-8
	self.xx = 0
	self.yy = 0
	self.注释 = "玩法介绍"
	self.可视 = false
	self.鼠标 = false
	self.焦点 = false
	self.可移动 = true
	local 资源 = 根.资源
	local 自适应 = 根._自适应
	按钮 = 根._按钮
	self.窗口时间 = 0
	tp = 根
	zts = tp.字体表.普通字体
	zta = tp.字体表.普通字体
	zts1 = tp.字体表.描边字体
	zts2 = tp.字体表.普通字体__
	self.丰富文本说明 = 根._丰富文本(250,370)
	self.丰富文本说明1 = 根._丰富文本(250,40)
	self.介绍加入=0
end

function 场景类_玩法介绍:打开(数据)
	if self.可视 then
		self.可视 = false
		self.资源组 = nil
	else
		insert(tp.窗口_,self)
		self.资源组 = {
			[1] = pwd("4"),
			[2] = 按钮.创建(pwd("11"),0,0,4,true,true,"充值网站"),
			[3] = 按钮.创建(pwd("11"),0,0,4,true,true,"CDK使用"),
			[4] = 按钮.创建(pwd("11"),0,0,4,true,true,"累充领取"),
			[5] = 按钮.创建(pwd("11"),0,0,4,true,true,"月卡领取"),
			[6] = 按钮.创建(pwd("11"),0,0,4,true,true,"每日首充"),
		}
		self.丰富文本说明:清空()
		self.丰富文本说明1:清空()
		if self.数据.总类=="日常任务" then
		    玩法介绍=读入文件([[任务攻略\]]..日常任务[self.数据.分类]..".txt")
		elseif self.数据.总类=="怪物掉落" then
			玩法介绍=读入文件([[任务攻略\]]..怪物掉落[self.数据.分类]..".txt")
		elseif self.数据.总类=="进阶大神" then
			玩法介绍=读入文件([[任务攻略\]]..进阶大神[self.数据.分类]..".txt")
		elseif self.数据.总类=="副本任务" then
			玩法介绍=读入文件([[任务攻略\]]..副本任务[self.数据.分类]..".txt")
		end
		self.丰富文本说明:置默认颜色(黑色)
		self.丰富文本说明:添加文本(玩法介绍)
		self.丰富文本说明.滚动值 = self.丰富文本说明.行数量
		self.丰富文本说明:滚动(self.丰富文本说明.滚动值)
		self.丰富文本说明:滚动(-23)
		self.丰富文本说明1:添加文本("#23#23#23#23#23#23#23#23#23#23#23")
		tp.运行时间 = tp.运行时间 + 1
		self.窗口时间 = tp.运行时间
		self.可视 = true
	end
end

function 场景类_玩法介绍:显示(dt,x,y)
	self.丰富文本说明:更新(dt,x,y)
	self.焦点 = false
	self.资源组[1]:显示(self.x,self.y)
	if self.数据.总类 == "进阶大神" and self.数据.分类 == 8 then
		self.资源组[2]:更新(x,y)
		self.资源组[3]:更新(x,y)
		self.资源组[4]:更新(x,y)
		self.资源组[5]:更新(x,y)
		self.资源组[6]:更新(x,y)
		self.资源组[2]:显示(self.x+25,self.y+455)
		self.资源组[3]:显示(self.x+105,self.y+455)
		self.资源组[4]:显示(self.x+185,self.y+455)

		if 服务器名称数据 == "Ben"  then
		else
		self.资源组[5]:显示(self.x+20,self.y+5)
		end

		if 服务器名称数据 == "Ben"  then
		else
		self.资源组[6]:显示(self.x+185,self.y+5)
	    end
		if self.资源组[2]:事件判断() then
			if 服务器名称数据 == "追忆年华"  then
				引擎.运行("https://www.baidu.com/?tn=21002492_21_hao_pg",1)
			elseif 服务器名称数据 == "相遇长安"  then
				引擎.运行("https://7mj.co/u4R8",1)
			elseif 服务器名称数据 == "放弃治疗"  then
				引擎.运行("https://7mj.co/uUF9",1)
			elseif 服务器名称数据 == "虎虎生威"  then
				引擎.运行("https://7mj.co/WkPj",1)
			elseif 服务器名称数据 == "虎年大吉"  then
				引擎.运行("https://7mj.co/LsPm",1)
			elseif 服务器名称数据 == "龙腾虎跃"  then
				引擎.运行("https://7mj.co/QsgU",1)
			elseif 服务器名称数据 == "Ben" then
				引擎.运行("https://ka.b8ka.com/liebiao/4D6039559837E2E2",1)  --https://w.url.cn/s/A9yzBy8
			elseif 服务器名称数据 == "梦幻西游"  then
				引擎.运行("https://w.url.cn/s/A9yzBy8",1)
			elseif 服务器名称数据 == "大吉大利"  then
				引擎.运行("https://2sc.co/xTCM",1)
			end
		elseif self.资源组[3]:事件判断() then
			local 累计 = 0
			if tp ~= nil and tp.队伍 ~= nil and tp.队伍[1] ~= nil then
				累计 = tonumber(tp.队伍[1].累计充值 or 0) or 0
			end
			tp.窗口.充值界面:打开(累计)
			self:打开()
			return

		elseif self.资源组[4]:事件判断() then
			发送数据(3795)
			self:打开()
			return

		elseif self.资源组[5]:事件判断() then
			tp.窗口.月卡:打开()
			发送数据(104.2)
			return
		elseif self.资源组[6]:事件判断() then
			local 累计 = 0
			if tp ~= nil and tp.队伍 ~= nil and tp.队伍[1] ~= nil then
				累计 = tonumber(tp.队伍[1].累计充值 or 0) or 0
			end
			tp.窗口.充值界面:打开(累计)
			return

		end
	end
	if 引擎.取鼠标滚轮() >0 then--鼠标上滚动
		if self.丰富文本说明.滚动值 < #self.丰富文本说明.显示表 -23 then
			self.丰富文本说明:滚动(1)
			self.介绍加入=self.介绍加入-1
		end
	elseif 引擎.取鼠标滚轮() <0  then--鼠标下滚动
		if self.丰富文本说明.滚动值 > 0 then
			self.丰富文本说明:滚动(-1)
			self.介绍加入=self.介绍加入+1
		end
	end
	self.丰富文本说明:显示(self.x+15,self.y+75)
	self.丰富文本说明1:显示(self.x+30,self.y+35)
end

function 场景类_玩法介绍:检查点(x,y)
	if self.资源组 ~= nil and self.资源组[1]:是否选中(x,y)  then
		return true
	end
end

function 场景类_玩法介绍:初始移动(x,y)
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

function 场景类_玩法介绍:开始移动(x,y)
	if self.鼠标 then
		self.x = x - self.xx
		self.y = y - self.yy
	end
end

return 场景类_玩法介绍
