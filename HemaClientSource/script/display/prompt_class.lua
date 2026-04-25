--======================================================================--
--======================================================================--
local 系统类_提示框 = class()
local floor = math.floor
local format = string.format
local remove = table.remove
local insert = table.insert
local jls = nil
local min = math.min
local line = math.modf
local mod = math.fmod
local gxs = 引擎.取物品功效
local qwp = 引擎.取物品
local tp
local ARGB = ARGB
local pairs = pairs
local ff
local 五行_ = {"金","木","水","火","土"}
local 套装品质 = {"把玩","贴身","珍藏","无价","传世"}
local function 取拥有人文本(道具)
  if type(道具) ~= "table" then
    return ""
  end
  return tostring(道具.拥有人 or "")
end
local function 取编号文本(道具)
  if type(道具) ~= "table" then
    return ""
  end
  return tostring(道具.ph or "")
end
local function 取灵气文本(道具)
  if type(道具) ~= "table" then
    return "0"
  end
  return tostring(tonumber(道具.灵气 or 0) or 0)
end
function 系统类_提示框:初始化(根)
	ff = 根._丰富文本
	self.介绍文本 = ff(200,480,根.字体表.普通字体)
	self.介绍文本:置行距(2)
	self.道具文本 = ff(187,480,根.字体表.普通字体_)
	self.道具文本2 = ff(187,480,根.字体表.普通字体_)

	:添加元素("f",0xFFFF6EC7)

	self.文本 = {}
	self.寄存内容 = {}
	self.寄存内容2 = {}
	self.寄存高度 = {}
	self.最高 = 0
	jls = 根.大话提示框
	tp = 根
    self.道具文本:添加元素("cy",tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000158))
    self.道具文本:添加元素("zy",tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000159))
    self.道具文本:添加元素("kq",tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000160))
    self.道具文本:添加元素("lx",tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000161))
    self.道具文本:添加元素("my",tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000162))
    self.道具文本:添加元素("fr",tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000163))
    self.道具文本:添加元素("hs",tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000164))
    self.道具文本:添加元素("ll",tp.资源:载入('hmui.wdf',"网易WDF动画",0x00000165))
end
function 提示(a)
  tp.提示:写入(a)
end
function 系统类_提示框:显示()
	if #self.文本 == 0 then
		return false
	end
	for n=1,#self.文本 do
		if self.文本[n] ~= nil then
			self.文本[n].tiem = self.文本[n].tiem - 1
			if self.文本[n].tiem <= 0 then
				table.remove(self.文本, n)
			end
		end
	end
	for n=1,#self.文本 do
		if self.文本[n] ~= nil then
			local h=self.文本[n].h
			jls:置宽高(self.文本[n].ffs.显示表.宽度+20,h+16)
			jls:显示(self.文本[n].x,self.文本[n].y)
			self.文本[n].ffs:显示(self.文本[n].x+6.5,self.文本[n].y+6.5)
		end
	end
end
function 系统类_提示框:写入(txt)
  提示音效()
	local yy = 60
	local x = 0
	if #self.文本 > 8 then
		remove(self.文本, 1)
	end
	local txts = {
		x = 310,
		y = 300,
		tiem = 150+#self.文本*7,
		ffs =  ff(380,300)
	}
	local ab = txts.ffs:添加文本(txt)
	txts.h = ab-6
	if #self.文本 > 0 then
		local cs = 1
		local zgd = 300
		for i=1,#self.文本 do
			zgd = zgd - self.文本[i].h - 18
		end
		while true do
			self.文本[cs].y = zgd
			zgd = zgd + self.文本[cs].h +18
			cs = cs + 1
			if cs > #self.文本 then
				break
			end
		end
	end
	insert(self.文本,txts)
end

function 系统类_提示框:战斗提示(x,y,text,f)
	local x = x+25
	local y = y-10
	local w = floor(tp.字体表.普通字体:取宽度(text))-1
	local h = 12
	if x + w >= 全局游戏宽度-20 then
		x = 全局游戏宽度-20-w
		if f then
			x = x - (w/1.3)
		end
	end
	if y+30 >= 600 then
		y = 600-h-18
	end
	if y <= 2 then
		y = 2
	end
	jls:置宽高(w+15,h+16)
	jls:显示(x,y)
	tp.字体表.普通字体:置颜色(-256):显示(x + 7,y + 7,text)
end
function 系统类_提示框:其他提示(x,y,f)
	local x = x+25
	local y = y-10
	local w = 105
	local h = 27
	if f ~= nil and f.性别 ~= nil then
		h = 43
	end
	if x + w >= 全局游戏宽度-20 then
		x = 全局游戏宽度-20-w
		if f then
			x = x - (w/1.8)
		end
	end
	jls:置宽高(w+15,h+16)
	jls:显示(x,y)
	local zt = tp.字体表.普通字体
	zt:置颜色(-256)
	if h == 43 then
		zt:显示(x + 7,y + 7,format("气血:%d/%d",f.气血,f.最大气血))
		zt:显示(x + 7,y + 23,format("魔法:%d/%d",f.魔法,f.最大魔法))
		zt:显示(x + 7,y + 39,format("愤怒:%d/150",f.愤怒))
	else
		zt:显示(x + 7,y + 7,format("气血:%d/%d",f.气血,f.最大气血))
		zt:显示(x + 7,y + 23,format("魔法:%d/%d",f.魔法,f.最大魔法))
	end
end
function 系统类_提示框:自定义(x,y,txt)
	local x = x + 25
	local y = y
	self.介绍文本:清空()
	self.介绍文本:添加文本(txt)
	local w = self.介绍文本.显示表.宽度
	local h = self.介绍文本.显示表.高度
	if x + w >= 全局游戏宽度-20 then
		x = 全局游戏宽度-20 - w
	end
	if y + h >= 600 then
		y = y - h - 30
	end
	self.寄存内容 = {}
	self.寄存内容[1] = {}
	self.寄存内容[1].内容 = self.介绍文本
	self.寄存内容[1].x = x + 6
	self.寄存内容[1].y = y + 6

	self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w,[4]=h}
	self.寄存内容.开启提示 = true
end


local function 取目标数量(技能名称,熟练度)
	local 临时人数 = 1
  if 技能名称=="离魂咒" then
    if 熟练度<=328 then
      临时人数=2
    elseif 熟练度<=3098 then
      临时人数=3
    elseif 熟练度<=9886 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="百日眠" then
    if 熟练度<=226 then
      临时人数=3
    elseif 熟练度<=1638 then
      临时人数=4
    elseif 熟练度<=5215 then
      临时人数=5
    elseif 熟练度<=11864 then
      临时人数=6
    else
      临时人数=7
    end
  elseif 技能名称=="馋言相加" then
    if 熟练度<=1362 then
      临时人数=2
    elseif 熟练度<=9866 then
      临时人数=3
    else
      临时人数=4
    end
  elseif 技能名称=="失心狂乱" then
    if 熟练度<=973 then
      临时人数=3
    elseif 熟练度<=7074 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="天罗地网" then
    if 熟练度<=328 then
      临时人数=2
    elseif 熟练度<=3098 then
      临时人数=3
    elseif 熟练度<=9886 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="四面楚歌" then
    if 熟练度<=226 then
      临时人数=3
    elseif 熟练度<=1638 then
      临时人数=4
    elseif 熟练度<=5215 then
      临时人数=5
    elseif 熟练度<=11864 then
      临时人数=6
    else
      临时人数=7
    end
  elseif 技能名称=="断肠烈散" then
    if 熟练度<=328 then
      临时人数=2
    elseif 熟练度<=3098 then
      临时人数=3
    elseif 熟练度<=9886 then
      临时人数=4
    else
      临时人数=5
    end  elseif 技能名称=="万毒攻心" then
    if 熟练度<=226 then
      临时人数=3
    elseif 熟练度<=1638 then
      临时人数=4
    elseif 熟练度<=5215 then
      临时人数=5
    elseif 熟练度<=11864 then
      临时人数=6
    else
      临时人数=7
    end
  elseif 技能名称=="三味真火" then
    if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="九阴纯火" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="太乙生风" then
    if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="袖里乾坤" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="九龙冰封" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="龙啸九天" then
    if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="雷神怒击" then
    if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="天诛地灭" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end

  -------------------------------------
  elseif 技能名称=="狮王之怒" then
    if 熟练度<=214 then
      临时人数=2
    elseif 熟练度<=2155 then
      临时人数=3
    elseif 熟练度<=8324 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="魔神附身" then
    if 熟练度<=226 then
      临时人数=3
    elseif 熟练度<=1638 then
      临时人数=4
    elseif 熟练度<=5215 then
      临时人数=5
    elseif 熟练度<=11864 then
      临时人数=6
    else
      临时人数=7
    end
  -------------------------------------
  elseif 技能名称=="魔音摄心" then
    if 熟练度<=214 then
      临时人数=2
    elseif 熟练度<=2155 then
      临时人数=3
    elseif 熟练度<=8324 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="阎罗追命" then
    if 熟练度<=226 then
      临时人数=3
    elseif 熟练度<=1638 then
      临时人数=4
    elseif 熟练度<=5215 then
      临时人数=5
    elseif 熟练度<=11864 then
      临时人数=6
    else
      临时人数=7
    end

  -------------------------------------
  elseif 技能名称=="楚楚可怜" then
    if 熟练度<=214 then
      临时人数=2
    elseif 熟练度<=2155 then
      临时人数=3
    elseif 熟练度<=8324 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="含情脉脉" then
    if 熟练度<=226 then
      临时人数=3
    elseif 熟练度<=1638 then
      临时人数=4
    elseif 熟练度<=5215 then
      临时人数=5
    elseif 熟练度<=11864 then
      临时人数=6
    else
      临时人数=7
    end
  -------------------------------------
  elseif 技能名称=="魔神飞舞" then
    if 熟练度<=214 then
      临时人数=2
    elseif 熟练度<=2155 then
      临时人数=3
    elseif 熟练度<=8324 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="乾坤借速" then
    if 熟练度<=226 then
      临时人数=3
    elseif 熟练度<=1638 then
      临时人数=4
    elseif 熟练度<=5215 then
      临时人数=5
    elseif 熟练度<=11864 then
      临时人数=6
    else
      临时人数=7
    end
  -------------------------------------
  elseif 技能名称=="冥烟销骨" then
   if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="血海深仇" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end
  -------------------------------------
  elseif 技能名称=="乱魂钉" then
   if 熟练度<=428 then
      临时人数=2
    elseif 熟练度<=3098 then
      临时人数=3
    elseif 熟练度<=9886 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="孟婆汤" then
   if 熟练度<=226 then
      临时人数=3
    elseif 熟练度<=1638 then
      临时人数=4
    elseif 熟练度<=5215 then
      临时人数=5
    elseif 熟练度<=11864 then
      临时人数=6
    else
      临时人数=7
    end
  -------------------------------------
  elseif 技能名称=="啮骨抽髓" then
    if 熟练度<=5200 then
      临时人数=2
    elseif 熟练度<=6800 then
      临时人数=3
    else
      临时人数=4
    end
  elseif 技能名称=="吸星大法" then
    if 熟练度<=2200 then
      临时人数=3
    elseif 熟练度<=6800 then
      临时人数=4
    else
      临时人数=5
    end
  -------------------------------------
  elseif 技能名称=="一曲销魂"   then
   if 熟练度<=3200 then
      临时人数=2
    elseif 熟练度<=4600 then
      临时人数=3
    elseif 熟练度<=9600 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="倩女幽魂" then
   if 熟练度<=2200 then
      临时人数=3
    elseif 熟练度<=4600 then
      临时人数=4
    elseif 熟练度<=9600 then
      临时人数=5
    elseif 熟练度<=12000 then
      临时人数=6
    else
      临时人数=7
    end
  -------------------------------------
  elseif 技能名称=="列缺霹雳" then
    if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="震天动地" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end
  -------------------------------------
  elseif 技能名称=="润物无声" then
    if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="泽被万物" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end
  -------------------------------------
  elseif 技能名称=="洪波涌起" then
    if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="沧海横流" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end
  -------------------------------------
  elseif 技能名称=="扶摇而上" then
    if 熟练度<=720 then
      临时人数=2
    elseif 熟练度<=5215 then
      临时人数=3
    elseif 熟练度<=16610 then
      临时人数=4
    else
      临时人数=5
    end
  elseif 技能名称=="飞举九天" then
    if 熟练度<=558 then
      临时人数=3
    elseif 熟练度<=5621 then
      临时人数=4
    else
      临时人数=5
    end
	elseif 技能名称=="春回大地" then
		临时人数=10
	elseif 技能名称=="绝境逢生" then
		临时人数=10
	elseif 技能名称=="泽披天下" or 技能名称=="炊金镶玉"  or 技能名称=="枯木逢春"  or 技能名称=="西天净土"  or 技能名称=="如人饮水"  or 技能名称=="烽火燎原"  then
		临时人数=10
	elseif 技能名称=="春意盎然" or 技能名称=="妙手回春"  then
		临时人数=3
	elseif 技能名称=="气贯长虹" or 技能名称=="慧眼菩提"  or 技能名称=="神迟魂钝" or 技能名称=="红衰翠减" then
		临时人数=2
	else
		临时人数=1
	end
 return 临时人数
end

local function 取回合数(名称,熟练度)
  local 回合=1
 ----------------//睡//------------------
  if 名称=="催眠咒" then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="瞌睡咒" then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="离魂咒" then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="迷魂醉" then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    else
      回合=7
    end
  elseif 名称=="百日眠" then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    else
      回合=7
    end
  ----------------//混//------------------
  elseif 名称=="反间之计" then
    if 熟练度<1200 then
      回合=2
    elseif 熟练度<11000 then
      回合=3
    else
      回合=4
    end
  elseif 名称=="情真意切" then
    if 熟练度<1200 then
      回合=2
    elseif 熟练度<11000 then
      回合=3
    else
      回合=4
    end
  elseif 名称=="馋言相加" then
    if 熟练度<1200 then
      回合=2
    elseif 熟练度<11000 then
      回合=3
    else
      回合=4
    end
  elseif 名称=="借刀杀人" then
    if 熟练度<1200 then
      回合=3
    elseif 熟练度<6000 then
      回合=4
    elseif 熟练度<8600 then
      回合=5
    else
      回合=6
    end
  elseif 名称=="失心狂乱" then
    if 熟练度<1200 then
      回合=3
    elseif 熟练度<6000 then
      回合=4
    elseif 熟练度<8600 then
      回合=5
    else
      回合=6
    end
  ----------------//冰//------------------
  elseif 名称=="作茧自缚" then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="金蛇缠丝" then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="天罗地网" then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="作壁上观" then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    else
      回合=7
    end
  elseif 名称=="四面楚歌" then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    else
      回合=7
    end
  ----------------//毒//------------------
  elseif 名称=="蛇蝎美人" then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="追魂迷香"then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="断肠烈散"then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="鹤顶红粉"then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    else
      回合=7
    end
  elseif 名称=="万毒攻心"then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    else
      回合=7
    end
  ----------------//魔王//------------------
  elseif 名称=="妖之魔力"  then
    if 熟练度<80 then
      回合=3
    elseif 熟练度<700 then
      回合=4
    elseif 熟练度<2000 then
      回合=5
    elseif 熟练度<5000 then
      回合=6
    elseif 熟练度<10000 then
      回合=7
    elseif 熟练度<15000 then
      回合=8
    elseif 熟练度<23000 then
      回合=9
    else
      回合=10
    end
  elseif 名称=="力神复苏"  then
    if 熟练度<80 then
      回合=3
    elseif 熟练度<700 then
      回合=4
    elseif 熟练度<2000 then
      回合=5
    elseif 熟练度<5000 then
      回合=6
    elseif 熟练度<10000 then
      回合=7
    elseif 熟练度<15000 then
      回合=8
    elseif 熟练度<18000 then
      回合=9
    elseif 熟练度<23000 then
      回合=10
    else
      回合=11
    end
  elseif 名称=="狮王之怒"  then
    if 熟练度<1200 then
      回合=2
    elseif 熟练度<3000 then
      回合=3
    elseif 熟练度<6800 then
      回合=4
    elseif 熟练度<12000 then
      回合=5
    elseif 熟练度<19000 then
      回合=6
    else
      回合=7
    end
  elseif 名称=="兽王神力"  then
    if 熟练度<1200 then
      回合=3
    elseif 熟练度<3000 then
      回合=4
    elseif 熟练度<6800 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    elseif 熟练度<18000 then
      回合=7
    else
      回合=8
    end
  elseif 名称=="魔神附身"  then
    if 熟练度<1200 then
      回合=3
    elseif 熟练度<3000 then
      回合=4
    elseif 熟练度<6800 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    elseif 熟练度<18000 then
      回合=7
    else
      回合=8
    end
  ----------------//盘丝//------------------
  elseif 名称=="红袖添香"  then
    if 熟练度<80 then
      回合=3
    elseif 熟练度<700 then
      回合=4
    elseif 熟练度<2000 then
      回合=5
    elseif 熟练度<5000 then
      回合=6
    elseif 熟练度<10000 then
      回合=7
    elseif 熟练度<15000 then
      回合=8
    elseif 熟练度<23000 then
      回合=9
    else
      回合=10
    end
  elseif 名称=="莲步轻舞"  then
    if 熟练度<80 then
      回合=3
    elseif 熟练度<700 then
      回合=4
    elseif 熟练度<2000 then
      回合=5
    elseif 熟练度<5000 then
      回合=6
    elseif 熟练度<10000 then
      回合=7
    elseif 熟练度<15000 then
      回合=8
    elseif 熟练度<18000 then
      回合=9
    else
      回合=10
    end
  elseif 名称=="楚楚可怜"  then
    if 熟练度<1200 then
      回合=2
    elseif 熟练度<3000 then
      回合=3
    elseif 熟练度<6800 then
      回合=4
    elseif 熟练度<12000 then
      回合=5
    elseif 熟练度<19000 then
      回合=6
    else
      回合=7
    end
  elseif 名称=="魔神护体"  then
    if 熟练度<1200 then
      回合=3
    elseif 熟练度<3000 then
      回合=4
    elseif 熟练度<6800 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    elseif 熟练度<18000 then
      回合=7
    else
      回合=8
    end
  elseif 名称=="如虎添翼"  then
    回合=3
  elseif 名称=="含情脉脉"  then
    if 熟练度<1200 then
      回合=3
    elseif 熟练度<3000 then
      回合=4
    elseif 熟练度<6800 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    elseif 熟练度<18000 then
      回合=7
    else
      回合=8
    end

  ----------------//狮驼//------------------
  elseif 名称=="魔之飞步"  then
    if 熟练度<80 then
      回合=3
    elseif 熟练度<700 then
      回合=4
    elseif 熟练度<2000 then
      回合=5
    elseif 熟练度<5000 then
      回合=6
    elseif 熟练度<10000 then
      回合=7
    elseif 熟练度<15000 then
      回合=8
    elseif 熟练度<23000 then
      回合=9
    else
      回合=10
    end
  elseif 名称=="急速之魔"  then
    if 熟练度<80 then
      回合=3
    elseif 熟练度<700 then
      回合=4
    elseif 熟练度<2000 then
      回合=5
    elseif 熟练度<5000 then
      回合=6
    elseif 熟练度<10000 then
      回合=7
    elseif 熟练度<15000 then
      回合=8
    elseif 熟练度<18000 then
      回合=9
    elseif 熟练度<23000 then
      回合=10
    else
      回合=11
    end
  elseif 名称=="魔神飞舞"  then
    if 熟练度<1200 then
      回合=2
    elseif 熟练度<3000 then
      回合=3
    elseif 熟练度<6800 then
      回合=4
    elseif 熟练度<12000 then
      回合=5
    elseif 熟练度<19000 then
      回合=6
    else
      回合=7
    end
  elseif 名称=="天外飞魔"  then
    if 熟练度<1200 then
      回合=3
    elseif 熟练度<3000 then
      回合=4
    elseif 熟练度<6800 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    elseif 熟练度<18000 then
      回合=7
    else
      回合=8
    end
  elseif 名称=="乾坤借速"  then
    if 熟练度<1200 then
      回合=3
    elseif 熟练度<3000 then
      回合=4
    elseif 熟练度<6800 then
      回合=5
    elseif 熟练度<12000 then
      回合=6
    elseif 熟练度<18000 then
      回合=7
    else
      回合=8
    end

  ----------------//魅惑//------------------
  elseif 名称=="幽怜魅影我"  then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    elseif 熟练度<14300 then
      回合=5
    else
      回合=6
    end
  elseif 名称=="幽怜魅影敌"  then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    elseif 熟练度<14300 then
      回合=5
    else
      回合=6
    end
  elseif 名称=="醉生梦死我"  then
    if 熟练度<2300 then
      回合=4
    elseif 熟练度<5800 then
      回合=5
    elseif 熟练度<9600 then
      回合=6
    elseif 熟练度<14300 then
      回合=7
    else
      回合=8
    end
  elseif 名称=="醉生梦死敌"  then
    if 熟练度<2300 then
      回合=4
    elseif 熟练度<5800 then
      回合=5
    elseif 熟练度<9600 then
      回合=6
    elseif 熟练度<14300 then
      回合=7
    else
      回合=8
    end
  elseif 名称=="一曲销魂我"  then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    elseif 熟练度<14300 then
      回合=5
    else
      回合=6
    end
  elseif 名称=="一曲销魂敌"  then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    elseif 熟练度<14300 then
      回合=5
    else
      回合=6
    end
  elseif 名称=="秦丝冰雾我"  then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    elseif 熟练度<14300 then
      回合=6
    elseif 熟练度<18300 then
      回合=7
    else
      回合=8
    end
  elseif 名称=="秦丝冰雾敌"  then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    elseif 熟练度<14300 then
      回合=6
    elseif 熟练度<18300 then
      回合=7
    else
      回合=8
    end
  elseif 名称=="倩女幽魂我"  then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    elseif 熟练度<14300 then
      回合=5
    elseif 熟练度<18300 then
      回合=6
    else
      回合=7
    end
  elseif 名称=="倩女幽魂敌"  then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    elseif 熟练度<9600 then
      回合=4
    elseif 熟练度<14300 then
      回合=5
    elseif 熟练度<18300 then
      回合=6
    else
      回合=7
    end
  ----------------//遗忘//------------------
  elseif 名称=="麻沸散"  then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    else
      回合=4
    end
  elseif 名称=="鬼失惊"  then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    else
      回合=5
    end
  elseif 名称=="乱魂钉"  then
    if 熟练度<2300 then
      回合=2
    elseif 熟练度<5800 then
      回合=3
    else
      回合=4
    end
  elseif 名称=="失心疯"  then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    else
      回合=6
    end
  elseif 名称=="孟婆汤"  then
    if 熟练度<2300 then
      回合=3
    elseif 熟练度<5800 then
      回合=4
    elseif 熟练度<9600 then
      回合=5
    else
      回合=6
    end
  end
  return 回合
end
function 系统类_提示框:技能(x,y,skill,冷却,ps,tb)
	local x = x + 30
	local y = y
	local w = 300
	local t=取回合数(skill.名称,skill.熟练度)
	local m = 取目标数量(skill.名称,skill.熟练度)
	local x = 1
	self.介绍文本:清空()
	self.介绍文本:添加文本("")
	self.介绍文本:添加文本("")
	self.介绍文本:添加文本(skill.说明)
	if tb~=nil then
		if tb==1 then
		self.介绍文本:添加文本("#W/【熟练度】"..skill.熟练度.."/#W/"..skill.熟练度上限)
		elseif tb==2 then
		self.介绍文本:添加文本("#W/【熟练度】"..skill.熟练度)
		end
	end
	if skill.消耗 ~= nil then
		if tp.队伍[1].魔法<skill.消耗 then
		self.介绍文本:添加文本("【消耗MP】#R/"..skill.消耗)
		else
		self.介绍文本:添加文本("【消耗MP】"..skill.消耗)
		end
	end
	--if skill.学会  then
		if skill.介绍3=="" then
      local 震慑 = {"夺命勾魂","追神摄魄","魔音摄心","销魂蚀骨","阎罗追命"}
      local 介绍 = "#G/"..skill.介绍1.."#R/"..m.."#G/"..skill.介绍2
      for i=1,#震慑 do
        if skill.名称==震慑[i] then
          local a = {15,20,20,25,25}
          local b = {0.3,0.4,0.4,0.5,0.5}
          local hp = floor(a[i]+skill.熟练度^0.35*b[i])
          local mp = floor(a[i]+5+skill.熟练度^0.35*(b[i]+0.1))
          介绍="#G/减少敌人HP当前#R/"..hp.."%#G/和MP当前#R/"..mp.."%#G，使用效果为#R/"..m.."#G人。"
          break
        end
      end
			self.介绍文本:添加文本(介绍)
		else
      local 介绍 ="#G/"..skill.介绍1.."#R/"..m.."#G/"..skill.介绍2.."#R/"..t.."#G/"..skill.介绍3
      local 牛法 = {"妖之魔力","力神复苏","狮王之怒","兽王神力","魔神附身"}
      local 盘法 = {"红袖添香","莲步轻舞","楚楚可怜","魔神护体","含情脉脉"}
      local 魅惑 = {"幽怜魅影","醉生梦死","一曲销魂","秦丝冰雾","倩女幽魂"}
      for i=1,#牛法 do
        if skill.名称==牛法[i] then
          local a = {15,20,20,25,25}
          local b = {1,1.3,1.3,1.645,1.645}
          local c = {5,10,10,15,15}
          local ap = floor(a[i]+skill.熟练度^0.35*b[i])
          介绍="#G/增加AP#R/"..ap.."%#G/，命中#R/"..c[i].."%#G/，使用效果#R/"..m.."#G/人，持续效果#R/"..t.."#G/个回合。"
          break
        end
      end
      for i=1,#盘法 do
        if skill.名称==盘法[i] then
          local a = {15,20,20,25,25}
          local b = {0.3,0.4,0.4,0.5,0.5}
          local c = {5,8,8,12,12}
          local pf = floor(a[i]+skill.熟练度^0.35*b[i])
          介绍="#G/增加物理吸收和仙族四系法术抗性#R/"..pf.."%#G/，增加人族法术抗性#R/"..c[i].."%#G/，使用范围#R/"..m.."#G/人，持续效果#R/"..t.."#G/个回合。"
          break
        end
      end
      for i=1,#魅惑 do
        if skill.名称==魅惑[i] then
          local a = {15,20,20,25,25}
          local b = {0.3,0.4,0.4,0.5,0.5}
          local aa = {2000,4000,4000,10000,8000}
          local bb = {0.24,0.48,0.48,0.88,0.8}
          local z = {8,12,10,15,13}
          local y = {5,8,8,12,12}
          local h = floor(a[i]+skill.熟练度^0.35*b[i])
          local d = floor(aa[i]+skill.熟练度*bb[i])
          local j = "#R/"..z[i].."%#G/抗震慑，#R/"..y[i].."%#G/抗遗忘，#R/"..floor(d/2).."#G/抗三尸，#R/"..d.."#G/抗毒伤害，对敌方使用时降低对应抗性，效果减半，目标人数"
          介绍="#G/"..skill.介绍1..j.."#R/"..m.."#G/"..skill.介绍2.."#R/"..t.."#G/"..skill.介绍3
          break
        end
      end
			self.介绍文本:添加文本(介绍)
		end

	--end
	local h = self.介绍文本.显示表.高度-10
	if x + w >= 全局游戏宽度-20 then
		x = 全局游戏宽度-20 - w
	end
	if y + h >= 600 then
		y = y - h - 30
	end
	self.寄存内容 = {}
	self.寄存内容[1] = {}
	self.寄存内容[1].内容 = self.介绍文本
	self.寄存内容[1].x = x + 19
	self.寄存内容[1].y = y - 5
	if tb~=nil then
	   self.寄存内容[1].图标 = 1
	end
	self.寄存内容[2] = {}
	tp.字体表.人物字体_:置阴影颜色(nil)
	self.寄存内容[2].文字 = tp.字体表.提示字体
	self.寄存内容[2].颜色 = 0xFFF8FC70

	self.寄存内容[2].文本 = skill.名称
	if tb~=nil then
	   self.寄存内容[2].图标 = tp.资源:载入(skill.资源地址,"网易WDF动画",skill.资源序号)
	end
	self.寄存内容[2].坐标 = {[1]=x+15,[2] =y+15}
	self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w+15,[4]=h+12}
	self.寄存内容.开启提示 = true
end
local function 是否法宝技能(名称)
  if 名称=="银索金铃" or 名称=="将军令" or  名称=="大势锤" or  名称=="七宝玲珑塔" or  名称=="黑龙珠" or
     名称=="幽冥鬼手" or  名称=="大手印" or  名称=="绝情鞭" or  名称=="情网" or  名称=="宝莲灯" or
      名称=="金箍儿" or  名称=="番天印" or  名称=="锦斓袈裟" or  名称=="白骨爪" or  名称=="化蝶"  then
    return true
  end
  return false
end
function 系统类_提示框:套装技能(x,y,skill)
  if 是否法宝技能(skill.名称)==true then
      self:法宝技能(x,y,skill)
    return
  end
  local x = x + 30
  local y = y
  local w = 300
  --local t=取回合数(skill.名称,skill.熟练度)
 -- local m = 取目标数量(skill.名称,skill.熟练度)
  local x = 1
  self.介绍文本:清空()
  self.介绍文本:添加文本("")
  self.介绍文本:添加文本("")
  self.介绍文本:添加文本(skill.说明)
  if skill.消耗 ~= nil then
    if tp.队伍[1].魔法<skill.消耗 then
    self.介绍文本:添加文本("【消耗MP】#R/"..skill.消耗)
    else
    self.介绍文本:添加文本("【消耗MP】"..skill.消耗)
    end
  end
  local h = self.介绍文本.显示表.高度-10
  if x + w >= 全局游戏宽度-20 then
    x = 全局游戏宽度-20 - w
  end
  if y + h >= 600 then
    y = y - h - 30
  end
  self.寄存内容 = {}
  self.寄存内容[1] = {}
  self.寄存内容[1].内容 = self.介绍文本
  self.寄存内容[1].x = x + 89
  self.寄存内容[1].y = y - 5
  self.寄存内容[2] = {}
  tp.字体表.人物字体_:置阴影颜色(nil)
  self.寄存内容[2].文字 = tp.字体表.提示字体
  self.寄存内容[2].颜色 = 0xFFF8FC70
  self.寄存内容[2].文本 = skill.名称
  self.寄存内容[2].图标 = tp.资源:载入(skill.资源地址,"网易WDF动画",skill.资源序号)
  self.寄存内容[2].坐标 = {[1]=x+15,[2] =y+15}
  self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w+15,[4]=h+12}
  self.寄存内容.开启提示 = true
end
local function 取法宝技能说明(名称,等级)
  内容=""
  local 回合 = 0
  local 目标 = 0
  local 效果 = 0
  local 几率 = 0
  if 名称=="白骨爪" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    几率=20+floor(等级*4)*0.1
    内容=format("在%s回合内每回合使对手法力流失14339，使用成功率%s。可作用于1个目标。",回合,几率.."%")
  elseif 名称=="化蝶" then
    效果=15+floor(等级*3)*0.1
    内容=format("有的%s几率对对手造成施法者当前血量%s的伤害，使用后施法者当前血量变成1点。","100%",效果.."%")
  elseif 名称=="锦斓袈裟" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    效果=15+floor(等级*3)*0.1
    内容=format("在%s回合内将遭受的法力伤害的%s转化为气血伤害。法宝主人进场自带该状态，对己方主动释放可作用于1个目标。",回合,效果.."%")
  elseif 名称=="番天印" then
    效果=15.5+floor(等级*3)*0.1
    内容=format("%s解除己方遗忘异常状态。",效果.."%")
  elseif 名称=="金箍儿" then
    回合=1+floor(等级/50)
    if 回合>5 then
       回合=5
    end
    效果=15.5+floor(等级*3)*0.1
    内容=format("使对手%s回合内无法使用出法宝以外的其它法术，对同等级对手使用成功率%s，对敌方主动释放可作用于1个目标。",回合,效果.."%")
  elseif 名称=="宝莲灯" then
    效果=15.5+floor(等级*3)*0.1
    内容=format("%s解除己方混乱异常状态，对己方主动释放可作用于1个目标。",效果.."%")
  elseif 名称=="情网" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    效果=12+floor(等级*3.4)*0.1
    内容=format("使对手%s回合内无法进行主动物理攻击，对同等级对手使用成功率%s，对敌方主动释放可作用于1个目标。",回合,效果.."%")
  elseif 名称=="绝情鞭" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    内容=format("%s回合内按照自身的物理攻击直接给予对手法力伤害",回合)
  elseif 名称=="大手印" then
    效果=15.5+floor(等级*3)*0.1
    内容=format("75.5解除双方封印异常状态，对己方主动释放可作用于1个目标。",效果.."%")
  elseif 名称=="幽冥鬼手" then
    回合=1+floor(等级/50)
    if 回合>5 then
       回合=5
    end
    效果=(43+floor(等级*0.35))
    内容=format("在%s回合内物理攻击用内力震荡其他对手造成%s的隔山打牛伤害，伤害可作用于随机1个敌方目标。",回合,效果.."%")
  elseif 名称=="黑龙珠" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    效果=16+floor(等级*0.2)

    内容=format("在%s回合内将遭受的%s气血伤害转化为法力伤害返还给对手，自己伤害减少，对己方主动释放可作用于1个目标。",回合,效果.."%")
  elseif 名称=="七宝玲珑塔" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    效果=16+floor(等级*0.2)
    内容=format("在%s回合内将遭受的%s法力伤害转化为气血伤害返还给对手，自己伤害减少，对己方主动释放可作用于1个目标。",回合,效果.."%")
  elseif 名称=="大势锤" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    内容=format("在%s回合内忽视对手物理吸收进行攻击，对己方主动释放可作用于1个目标。",回合)
  elseif 名称=="将军令" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    效果=5.3+floor(等级*0.2)
    内容=format("在%s回合内将遭受的%s伤害转移给对方成员，自己伤害减少。对己方主动释放可作用于1个目标。",回合,效果.."%")
  elseif 名称=="银索金铃" then
    回合=1+floor(等级/30)
    if 回合>5 then
       回合=5
    end
    效果=15+floor(等级*0.3)
    内容=format("在%s回合内将遭受的%s气血伤害转化为法力伤害，法宝主人进场自带该状态，对双方主动释放可作用于1个目标。",回合,效果.."%")
  end

  return 内容
end
function 系统类_提示框:法宝技能(x,y,skill)
  local x = x + 30
  local y = y
  local w = 300
  local x = 1
  self.介绍文本:清空()
  self.介绍文本:添加文本("")
  self.介绍文本:添加文本("")
  self.介绍文本:添加文本(取法宝技能说明(skill.名称,skill.熟练度))
  self.介绍文本:添加文本("【消耗怨气】"..skill.熟练度+150)

  local h = self.介绍文本.显示表.高度-10
  if x + w >= 全局游戏宽度-20 then
    x = 全局游戏宽度-20 - w
  end
  if y + h >= 600 then
    y = y - h - 30
  end
  self.寄存内容 = {}
  self.寄存内容[1] = {}
  self.寄存内容[1].内容 = self.介绍文本
  self.寄存内容[1].x = x + 89
  self.寄存内容[1].y = y - 5
  self.寄存内容[2] = {}
  tp.字体表.人物字体_:置阴影颜色(nil)
  self.寄存内容[2].文字 = tp.字体表.提示字体
  self.寄存内容[2].颜色 = 0xFFF8FC70
  self.寄存内容[2].文本 = skill.名称
  self.寄存内容[2].图标 = tp.资源:载入(skill.资源地址,"网易WDF动画",skill.资源序号)
  self.寄存内容[2].坐标 = {[1]=x+15,[2] =y+15}
  self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w+15,[4]=h+12}
  self.寄存内容.开启提示 = true
end
function 系统类_提示框:宠物技能(x,y,skill)
	local x = x + 30
	local y = y
	local w = 300
	self.介绍文本:清空()
	self.介绍文本:添加文本("")
	self.介绍文本:添加文本("")
	self.介绍文本:添加文本(skill.说明)
	--self.介绍文本:添加文本("【消耗MP】"..skill.消耗)
	if skill.冷却~=nil then
	    self.介绍文本:添加文本("#R【剩余冷却回合】"..skill.冷却)
	end
	local h = self.介绍文本.显示表.高度-10
	if x + w >= 全局游戏宽度-20 then
		x = 全局游戏宽度-20 - w
	end
	if y + h >= 600 then
		y = y - h - 30
	end
	self.寄存内容 = {}
	self.寄存内容[1] = {}
	self.寄存内容[1].内容 = self.介绍文本
	self.寄存内容[1].x = x + 19
	self.寄存内容[1].y = y - 5
	self.寄存内容[1].图标 = 1
	self.寄存内容[2] = {}
	tp.字体表.人物字体_:置阴影颜色(nil)
	self.寄存内容[2].文字 = tp.字体表.提示字体
	self.寄存内容[2].颜色 = 0xFFF8FC70

	self.寄存内容[2].文本 = skill.名称
	   self.寄存内容[2].图标 = tp.资源:载入(skill.资源地址,"网易WDF动画",skill.资源序号)
	self.寄存内容[2].坐标 = {[1]=x+15,[2] =y+15}
	self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w+15,[4]=h+12}
	self.寄存内容.开启提示 = true
end
local function 装备等级装换(等级)
	local dj = "一级"
	if 等级==1 then
		dj = "一级"
	elseif 等级==2 then
		dj = "二级"
	elseif 等级==3 then
		dj = "三级"
	elseif 等级==4 then
		dj = "四级"
	elseif 等级==5 then
		dj = "五级"
	elseif 等级==6 then
		dj = "六级"
	elseif 等级==7 then
		dj = "七级"
	elseif 等级==8 then
		dj = "八级"
	elseif 等级==9 then
		dj = "九级"
	elseif 等级==10 then
		dj = "十级"
	elseif 等级==11 then
		dj = "十一级"
	elseif 等级==12 then
		dj = "十二级"
	elseif 等级==13 then
		dj = "十三级"
	elseif 等级==14 then
		dj = "十四级"
	elseif 等级==15 then
		dj = "十五级"
	elseif 等级==16 then
		dj = "十六级"
	elseif 等级==17 then
		dj = "十七级"
	end
	return dj
end

local function 装备部位装换(分类)
	--1披风 2帽子 3武器 4衣服 5挂坠 6鞋子 7面具 8项链 9戒指 10腰带 11护符
	local dj = "武器"
	if 分类==1 then
		dj = "披风"
	elseif 分类==2 then
		dj = "帽子"
	elseif 分类==3 then
		dj = "武器"
	elseif 分类==4 then
		dj = "衣服"
	elseif 分类==5 then
		dj = "挂件"
	elseif 分类==6 then
		dj = "鞋子"
	elseif 分类==7 then
		dj = "面具"
	elseif 分类==8 then
		dj = "项链"
	elseif 分类==9 then
		dj = "戒指"
	elseif 分类==10 then
		dj = "腰带"
	elseif 分类==11 then
		dj = "护符"
	end
	return dj
end

local function 装备角色装换(角色)
	local dj = ""
	for i=1,#角色 do
		if i<#角色 then
		dj=dj..角色[i].."、"
		else
		dj=dj..角色[i]
		end
	end
	return dj
end

function 系统类_提示框:商城提示(x,y,名称,介绍,动画,备注,神兽)
	local x = x + 30
	local y = y
	local w = 300
	local h = 18
    self.道具文本:清空()
    self.道具文本:添加文本(介绍)
    if 备注~=nil then
     	self.道具文本:添加文本("#Y/"..备注)
    end

    self.寄存内容 = {}
	self.寄存内容[1] = {}
	self.寄存内容[1].内容 = 动画
	self.寄存内容[1].x = x+3
	self.寄存内容[1].y = y+5
	--print(神兽)
	if 神兽 then
      	self.寄存内容[1].y =self.寄存内容[1].y +110
      	self.寄存内容[1].x =self.寄存内容[1].x +50
	end
	self.寄存内容[2] = {}
	self.寄存内容[2].内容 = self.道具文本
	self.寄存内容[2].x = x + 128
	self.寄存内容[2].y = y + 35

	self.寄存内容[3] = {}
	self.寄存内容[3].文字 = tp.字体表.道具字体
	self.寄存内容[3].颜色 = -256
	self.寄存内容[3].文本 = 名称
	self.寄存内容[3].坐标 = {[1]=x+128.8,[2] =y+4}

	h = self.道具文本.显示表.高度+30
	if h < 130 then
		h = 130
	end
	if x + w >= 980 then
		x = 980 - w
	end
	if y + h > 600 then
		y = y-h-- - h +100
		self.寄存内容[2].y=y+35
		self.寄存内容[1].y=y+110
		self.寄存内容[3].坐标 = {[1]=x+128.8,[2] =y+4}
	   -- h=h-300
	end
	self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w,[4]=h}
	self.寄存内容.开启提示 = true
 end

local function 取变身卡属性类型(类型)
	if 类型=="气血"or 类型=="法力"or 类型=="速度"or 类型=="力量" then
	 return true
	end
	return false
end
local function 取炼妖石属性(名称)
  --local 类型 = ""
  local 属性表={武帝袍="物理吸收",盘古石="抗仙法",云罗帐="抗封印",雪蟾蜍="抗中毒",灵犀角="抗混乱",五溪散="抗昏睡",烈焰砂="抗火",霄汉鼎="抗风",沧海珠="抗水",蓝田玉="抗雷",辟邪珠="抗鬼火",忆梦符="抗遗忘"}

  return 属性表[名称]
end
local function 取宝石图标(名称)
  local 图标组={
        赤焰石="cy",
        紫烟石="zy",
        孔雀石="kq",
        落星石="lx",
        沐阳石="my",
        芙蓉石="fr",
        寒山石="hs",
        琉璃石="ll",
      }

  return 图标组[名称]
end
local function 取特技说明(名称)
  内容=""

  if 名称=="无级别" then
    内容=":#DZ/无等级、无转生需求"
  elseif 名称=="无属性" then
    内容=":#DZ/无属性需求"
  elseif 名称=="简易" then
    内容=":#DZ/降低属性需求20%"
  elseif 名称=="低级精准" then
    内容=":#DZ/命中率增加15%"
  elseif 名称=="高级精准" then
    内容=":#DZ/命中率增加30%"
  elseif 名称=="低级精气" then
    内容=":#DZ/师门法术5%不消耗魔法"
  elseif 名称=="高级精气" then
    内容=":#DZ/师门法术10%不消耗魔法"
  elseif 名称=="正骨(混)" then
    内容=":#DZ/每500点根骨提供1%忽视抗混"
  elseif 名称=="寒骨(封)" then
    内容=":#DZ/每500点根骨提供1%忽视抗封印"
  elseif 名称=="黯骨(睡)" then
    内容=":#DZ/每500点根骨提供1%忽视抗睡"
  elseif 名称=="魂骨(忘)" then
    内容=":#DZ/每500点根骨提供1%忽视抗遗忘"
  elseif 名称=="炼骨(毒)" then
    内容=":#DZ/每100点根骨提供1%强毒伤害"
  elseif 名称=="圣灵(混)" then
    内容=":#DZ/每300点灵性提供1%忽视抗混"
  elseif 名称=="晶灵(封)" then
    内容=":#DZ/每300点灵性提供1%忽视抗冰"
  elseif 名称=="通灵(睡)" then
    内容=":#DZ/每300点灵性提供1%忽视抗睡"
  elseif 名称=="释灵(忘)" then
    内容=":#DZ/每300点灵性提供1%忽视抗遗忘"
  elseif 名称=="韵灵(毒)" then
    内容=":#DZ/每100点灵性提供1%强毒伤害"
  elseif 名称=="血骤(雷)" then
    内容=":#DZ/每100点根骨提供1%忽视抗雷"
  elseif 名称=="血炽(火)" then
    内容=":#DZ/每100点根骨提供1%忽视抗火"
  elseif 名称=="血行(风)" then
    内容=":#DZ/每100点根骨提供1%忽视抗风"
  elseif 名称=="血盈(水)" then
    内容=":#DZ/每100点根骨提供1%忽视抗水"
  elseif 名称=="血冥(鬼火)" then
    内容=":#DZ/每200点根骨提供1%忽视抗鬼火"
  elseif 名称=="强化上善若水" then
    内容=":#DZ/上善若水装备效果增加10%"
  elseif 名称=="强化尘埃落定" then
    内容=":#DZ/尘埃落定装备效果增加10%"
  elseif 名称=="强化明珠有泪" then
    内容=":#DZ/明珠有泪装备效果增加10%"
  elseif 名称=="强化灵犀一点" then
    内容=":#DZ/灵犀一点装备效果增加10%"
  elseif 名称=="强化化血成碧" then
    内容=":#DZ/化血成碧装备效果增加10%"
  elseif 名称=="强化美人迟暮" then
    内容=":#DZ/美人迟暮装备效果增加10%"
  elseif 名称=="强化曼陀罗" then
    内容=":#DZ/曼陀罗魔法伤害增加5%"
  elseif 名称=="强化返生香" then
    内容=":#DZ/返生香复活概率增加5%"
  elseif 名称=="强化正气凛然" then
    内容=":#DZ/正气凛然触发概率增加5%"
  elseif 名称=="低级召唤兽支援" then
    内容=":#DZ/出手时较低概率召唤支援召唤兽"
  elseif 名称=="高级召唤兽支援" then
    内容=":#DZ/出手时较高概率召唤支援召唤兽"
  elseif 名称=="经验加成" then
    内容=":#DZ/加成基础经验10%（分为0~89级、90~119级、120~139级3个等级段）"
  elseif 名称=="镇妖" then
    内容=":#DZ/增加摄妖香有效时间半小时"
  elseif 名称=="神农" then
    内容=":#DZ/战斗内使用百分比药品的效果增加10%"
  elseif 名称=="福报因果" then
    内容=":#DZ/对他人使用百分比药品时，自身获得他人数值效果的20%"
  elseif 名称=="怨而不宣" then
    内容=":#DZ/减少怨气消耗20%"
  elseif 名称=="宿怨" then
    内容=":#DZ/每回合自动恢复怨气20点"
  elseif 名称=="怨气冲天" then
    内容=":#DZ/怨气上限提高100点"
  elseif 名称=="符文精通" then
    内容=":#DZ/增加符文持续时间20分钟"
  elseif 名称=="变身精通" then
    内容=":#DZ/增加变身卡持续时间2小时"
  elseif 名称=="御兽精通" then
    内容=":#DZ/增加20%成功捕捉几率"
  elseif 名称=="炼化精通" then
    内容=":#DZ/炼化时增加12点价值"
  elseif 名称=="曼陀罗" then
    内容=":#DZ/毒法术附带气血伤害15%的魔法伤害"
  elseif 名称=="救命毫毛" then
    内容=":#DZ/被物理攻击时一定几率触发物理伤害减半效果"
  elseif 名称=="返生香" then
    内容=":#DZ/一定几率触发复活效果（效果同复生符文），整场战斗最多2次。"
  elseif 名称=="落井下石" then
    内容=":#DZ/减少对方单人300点怨气"
  elseif 名称=="一锤定音" then
    内容=":#DZ/减少被连击几率15%"
  elseif 名称=="正气凛然" then
    内容=":#DZ/物理攻击时获得一定的浩然内丹效果"
  elseif 名称=="天牢地网" then
    内容=":#DZ/（PVP）对方逃跑的原始成功率降低为10%"
  elseif 名称=="我自岿然" then
    内容=":#DZ/物理和师门法术造成的反震效果减半"
  elseif 名称=="七上八下" then
    内容=":#DZ/仙法、鬼火伤害在一定范围内波动"
  elseif 名称=="金钟罩" then
    内容=":#DZ/防御时受到的物理伤害下降"
  elseif 名称=="软猬甲" then
    内容=":#DZ/防御时受到的师门法术伤害下降"
  elseif 名称=="祥瑞御免" then
    内容=":#DZ/防御时受到的物理和师门法术均下降"
  else
    内容=":#DZ/这是一个未知的神秘特技！"
  end

  return 内容
end
function 系统类_提示框:道具行囊(x,y,item,jd,对比,item2,q)-------道具栏边框
  local 耐久度标记 = false
  if item == nil then
    return
  end
  local function 安全取预览模型(数据)
    if type(数据) ~= "table" then
      return nil
    end
    if 数据.大模型 ~= nil and type(数据.大模型.显示) == "function" then
      return 数据.大模型
    end
    if tp and tp.资源 and 数据.资源 ~= nil and 数据.大模型资源 ~= nil then
      local ok, mdl = pcall(function()
        return tp.资源:载入(数据.资源,"网易WDF动画",数据.大模型资源)
      end)
      if ok and mdl and type(mdl.显示) == "function" then
        数据.大模型 = mdl
      end
    end
    if 数据.大模型 ~= nil and type(数据.大模型.显示) == "function" then
      return 数据.大模型
    end
    if 数据.小模型 ~= nil and type(数据.小模型.显示) == "function" then
      return 数据.小模型
    end
    return nil
  end
  item.名称 = tostring(item.名称 or "未知物品")
  item.介绍 = tostring(item.介绍 or "暂无说明")
  local 预览模型 = 安全取预览模型(item)
  local 对比预览模型 = 安全取预览模型(item2)
  if item.名称=="撕天裂地爪" or item.名称=="撕天裂地灯" then
      item.名称="撕天裂地"
  elseif item.名称=="任我行单人" then
    item.名称="任我行·单人"
  elseif item.名称=="任我行组队" then
    item.名称="任我行·组队"
  elseif item.名称=="天书幻色丹天" then
    item.名称="天书幻色丹·天"
  elseif item.名称=="化形丹神" then
    item.名称="化形丹·神"
  elseif item.名称=="神秘蛋啊" then
    item.名称="神秘蛋"
  end
  local x = x + 30
  local y = y
  local w = 290
  local h = 18
  local h2 = 18
  local zf = "#W/"
  if jd == nil then
    zf = "#Y/"
  end
  self.道具文本:清空()
  self.道具文本:添加文本("")
  if item.名称~="九彩云龙珠" and item.名称~="落魂砂"  then
      self.道具文本:添加文本(item.介绍)
  end
  if q then
    item.大模型 = tp.资源:载入(item.资源,"网易WDF动画",item.大模型资源)
    预览模型 = 安全取预览模型(item)
  end
  local zls = item.总类
  -- if zls==2 and item.新手装备~=nil then
  --   self.道具文本:清空()
  --   self.道具文本:添加文本("")
  --   self.道具文本:添加文本(item.介绍.."(143级以后失效)")
  -- end


  if zls == 1 then
    if item.分类==1 then--材料
    elseif item.分类==2 then--道具
      if item.名称=="帮派成就册" then
        self.道具文本:添加文本("#YY/帮派成就:"..item.参数.."点")
      elseif item.名称=="八荒遗风" then
        if item.灵气~=nil then
            self.道具文本:添加文本("#Y/"..item.灵气.."点灵气,"..item.阶数.."阶,编号 "..取编号文本(item))
        end
      elseif item.名称=="游侠锦囊" then
            self.道具文本:添加文本("#Y/需要"..item.转生.."转,"..item.等级.."级以上才能打开 ")
      elseif item.名称=="藏宝图" or item.名称=="高级藏宝图" or item.名称=="超级藏宝图"  then
        if item.商店展示==nil and item.商品展示==nil then
            self.道具文本:添加文本("#Y/宝藏大概藏在"..取地图名称(item.地图).."的("..item.坐标.x..","..item.坐标.y..")附近")
        end
      elseif item.名称=="奇异石" then
        if item.参数~=nil then
            self.道具文本:添加文本("#Y/等级:"..item.参数)
        end
      elseif item.名称=="银票" then
        if item.参数~=nil then
            self.道具文本:添加文本("#Y/"..item.参数.."两银子")
        end
      elseif item.名称=="封印卡" then
        if item.参数~=nil then
            self.道具文本:添加文本("#Y/召唤兽:"..item.参数)
        end
      elseif item.名称=="特技符" then
        if item.参数~=nil then
          self.道具文本:添加文本("")
            self.道具文本:添加文本("#Y/特技:"..item.参数)
        end
      elseif item.子类==99 then
          if item.地图~=nil then
              self.道具文本:添加文本("#Y/记录坐标是"..取地图名称(item.地图).."("..item.x..","..item.y..")")
          end
          self.道具文本:添加文本("#G/还可以使用"..(tonumber(item.次数 or 0) or 0).."次")
      elseif item.子类==2 then--礼盒
        if item.等级~=nil then
          self.道具文本:添加文本("#Y/等级:"..item.等级.."级")
        end

      elseif item.子类==98 then
        if item.地图~=nil then
            for i=1,#item.地图 do
              self.道具文本:添加文本("#G/"..取地图名称(item.地图[i].编号).."("..item.地图[i].x..","..item.地图[i].y..")")
            end
        end
        self.道具文本:添加文本("#Y/还可以使用#R/"..(tonumber(item.次数 or 0) or 0).."#Y/次")
      end
    elseif item.分类==6 then--八荒
      if item.名称~="盘古石"  and item.名称~="卧龙丹" then
        if item.参数~=nil then
          self.道具文本:添加文本("#Y/"..取炼妖石属性(item.名称).." +"..item.参数.."%")
        end

      elseif item.名称=="盘古石"then
        if item.参数~=nil then
          self.道具文本:添加文本("#Y/"..取炼妖石属性(item.名称).." +"..(item.参数-2)*0.5 .."%")
        end
      end
    end
    if item.名称=="九彩云龙珠" or item.名称=="落魂砂"  then
      if item.价值~=nil then
        self.道具文本:添加文本(item.介绍.."价值"..item.价值.."。")
      end
    end
  elseif zls == 2 then
    if item.商品展示==true or item.商店展示==true then
      self.道具文本:添加文本("#W/【等级】"..装备等级装换(item.等级))
      self.道具文本:添加文本("#W/【装备部位】"..装备部位装换(item.分类))
      self.道具文本:添加文本("#YY/购买后生成属性")
    else
      if item.套装~=nil then
          self.道具文本:添加文本("#W/【品质】"..套装品质[item.套装.等级])
      end
      if item.等级<17 then
        self.道具文本:添加文本("#W/【等级】"..装备等级装换(item.等级))
      end

      if item.分类==9 then
        if item.左右==1 then
           self.道具文本:添加文本("#W/【装备部位】左"..装备部位装换(item.分类))
        else
          self.道具文本:添加文本("#W/【装备部位】右"..装备部位装换(item.分类))
        end
      else
        self.道具文本:添加文本("#W/【装备部位】"..装备部位装换(item.分类))
      end
      item.等级要求 = item.等级要求 or {转=0,等级=tonumber(item.等级 or item.级别限制 or 0) or 0}
      if item.等级要求.转 == nil then item.等级要求.转 = 0 end
      if item.等级要求.等级 == nil then item.等级要求.等级 = tonumber(item.等级 or item.级别限制 or 0) or 0 end
      item.基础属性 = item.基础属性 or {}
      item.附加属性 = item.附加属性 or {}
      item.属性要求 = item.属性要求 or {类型 = "力量", 数值 = 0}
      item.默契值 = tonumber(item.默契值 or 0) or 0
      item.默契值上限 = tonumber(item.默契值上限 or 0) or 0
      item.耐久 = tonumber(item.耐久 or 0) or 0
      if item.属性要求.类型 == nil then item.属性要求.类型 = "力量" end
      if item.属性要求.数值 == nil then item.属性要求.数值 = 0 end
      if item2~=nil then
        item2.等级要求 = item2.等级要求 or {转=0,等级=tonumber(item2.等级 or item2.级别限制 or 0) or 0}
        if item2.等级要求.转 == nil then item2.等级要求.转 = 0 end
        if item2.等级要求.等级 == nil then item2.等级要求.等级 = tonumber(item2.等级 or item2.级别限制 or 0) or 0 end
        item2.基础属性 = item2.基础属性 or {}
        item2.附加属性 = item2.附加属性 or {}
        item2.属性要求 = item2.属性要求 or {类型 = "力量", 数值 = 0}
        item2.默契值 = tonumber(item2.默契值 or 0) or 0
        item2.默契值上限 = tonumber(item2.默契值上限 or 0) or 0
        item2.耐久 = tonumber(item2.耐久 or 0) or 0
        if item2.属性要求.类型 == nil then item2.属性要求.类型 = "力量" end
        if item2.属性要求.数值 == nil then item2.属性要求.数值 = 0 end
      end
      local Q_仙器等级要求={[1]={0,60},[2]={0,100},[3]={1,120},[4]={2,140},[5]={3,60},[6]={3,160},}
      if item.仙器~=nil then
          item.等级要求.等级=Q_仙器等级要求[item.阶数][2]
          item.等级要求.转=Q_仙器等级要求[item.阶数][1]
      end
      if item2~=nil and item2.仙器~=nil then
          item2.等级要求.等级=Q_仙器等级要求[item2.阶数][2]
          item2.等级要求.转=Q_仙器等级要求[item2.阶数][1]
      end





      -- 1披风 2帽子 3武器 4衣服 5挂坠 6鞋子 7面具 8项链 9戒指 10腰带 11护符
      if item.分类==1 then--1披风
        if item.性别==0 then
        self.道具文本:添加文本("#W/【装备角色】女")
        else
        self.道具文本:添加文本("#W/【装备角色】男")
        end
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        self.道具文本:添加文本("#YY/"..item.属性要求.类型.."要求 "..item.属性要求.数值)
        if item.等级要求.转>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
        else
          if item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          end
        end
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#YY/默契值 "..item.默契值.."/"..item.默契值上限)
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        for i=1,#item.附加属性 do
          if 取数值类型(item.附加属性[i].类型)  then
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
          else
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#QL/培养 0")
      elseif item.分类==2 then--2帽子
        --------------------仙器神兵---------------------
        if item.等级==18 then
        self.道具文本:添加文本("#W/【阶数】"..item.阶数)
        elseif item.等级==17 then
        self.道具文本:添加文本("#W/【力量要求】"..item.属性要求.数值)
        end
        -----------------性别-----------------
        if item.性别==0 then
        self.道具文本:添加文本("#W/【装备角色】女")
        else
        self.道具文本:添加文本("#W/【装备角色】男")
        end
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        ------------------等级-----------------------
        if item.等级要求.转==0 then
          if item.等级要求.等级<100 and item.等级要求.等级>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          elseif item.等级要求.等级<180 and item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级或3转")
          end
        else
          if item.等级要求.转==3 and item.等级要求.等级==180 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级或飞升")
          else
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
          end
        end
        --------------------非仙器属性要求--------------------------
        if item.等级==17 then
        else
          if item.属性要求.数值>0 then
            self.道具文本:添加文本("#YY/"..item.属性要求.类型.."要求 "..item.属性要求.数值)
          end
        end
        -------------------------属性-------------------------------
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            elseif item.等级==16 and #item.基础属性 >= 5 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值)----------16装备蓝字
            elseif item.等级==16 and #item.基础属性 < 5 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..string.format("%.1f",item.基础属性[i].数值).."%")
            elseif item.等级==16 and #item.基础属性 >= 5 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值.."%")----------16装备蓝字
            elseif item.等级==16 and #item.基础属性 < 5 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
            end
          end
        end
        if item.附加属性~=nil then
            for i=1,#item.附加属性 do
              if 取数值类型(item.附加属性[i].类型)  then
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
              elseif item.等级==16 and #item.基础属性 >= 5 and i==#item.基础属性 then
                self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
                self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值.."%")----------16装备蓝字
              elseif item.等级==16 and #item.基础属性 < 5 and i==#item.基础属性 then
                self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.附加属性[i].数值)
                self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
              else
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
              end
            end
            --self.道具文本:添加文本(" ")
        end
        -------------------------结尾-------------------------------
        if item.等级==17 then
        self.道具文本:添加文本("#YY/灵气 "..取灵气文本(item).."/".. 300)
        self.道具文本:添加文本("#YY/等级 "..item.阶数)
        self.道具文本:添加文本("#R/拥有人:"..取拥有人文本(item))
        elseif item.等级<16 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        elseif item.等级==18 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.阶数*1000)
        end
      elseif item.分类==3 then--3武器
        if item.等级==18 then
            self.道具文本:添加文本("#W/【阶数】"..item.阶数)
        end
        self.道具文本:添加文本("#W/【装备角色】"..装备角色装换(item.角色限制))
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        if item.等级要求.转==0 then
          if item.等级要求.等级<100 and item.等级要求.等级>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          elseif item.等级要求.等级<180 and item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级或3转")
          end
        else
          if item.等级要求.转==3 and item.等级要求.等级==180 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级或飞升")
          else
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
          end
        end
        if item.属性要求.数值>0 then
          self.道具文本:添加文本("#YY/"..item.属性要求.类型.."要求 "..item.属性要求.数值)
        end
        if item.等级<=16 then------------------16级或以下装备(包括16级)
          for i=1,#item.基础属性 do
            if 取数值类型(item.基础属性[i].类型) then
              if item.基础属性[i].数值<0 then
                if i==#item.基础属性 and #item.基础属性 >= 4 and item.基础属性[#item.基础属性].类型 ~= "基础攻击" then
                  耐久度标记 = true
                  self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
                  self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." "..item.基础属性[#item.基础属性].数值)----------16装备蓝字
                else
                  self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
                end
              else
                if i==#item.基础属性 and #item.基础属性 >= 4 and item.基础属性[#item.基础属性].类型 ~= "基础攻击" then
                  耐久度标记 = true
                  self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
                  self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值)
                else
                  self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
                end
              end
            else
                if i==#item.基础属性 and #item.基础属性 >= 4 and item.基础属性[#item.基础属性].类型 ~= "基础攻击" then
                  耐久度标记 = true
                  self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
                  self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..string.format("%.1f",item.基础属性[#item.基础属性].数值).."%")
                else
                  self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
                end
            end
          end
        elseif item.等级==17 then
          for i=1,#item.基础属性 do
            if 取数值类型(item.基础属性[i].类型)  then
              if item.基础属性[i].数值<0 then
              self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
              else
              self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
              end
            else
              self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
            end
          end
        else
          for i=1,#item.基础属性 do
            if 取数值类型(item.基础属性[i].类型)  then
              if item.基础属性[i].数值<0 then
              self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
              else
              self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
              end
            else
              self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
            end
          end
        end
        if item.附加属性~=nil then
            for i=1,#item.附加属性 do
              if 取数值类型(item.附加属性[i].类型)  then
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
              else
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
              end
            end
            self.道具文本:添加文本(" ")
        end
        if item.等级==17 then
        self.道具文本:添加文本("#YY/灵气 "..取灵气文本(item).."/".. 300)
        self.道具文本:添加文本("#YY/等级 "..item.阶数)
        self.道具文本:添加文本("#R/拥有人:"..取拥有人文本(item))
        elseif item.等级==18 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.阶数*1000)
        -- self.道具文本:添加文本(" ")
        -- self.道具文本:添加文本("#YY/编号为 "..item.ph)
        elseif 耐久度标记==false then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        end
      elseif item.分类==4 then--4衣服
        if item.等级==18 then
        self.道具文本:添加文本("#W/【阶数】"..item.阶数)
        elseif item.等级==17 then
        self.道具文本:添加文本("#W/【力量要求】"..item.属性要求.数值)
        end
        if item.性别==0 then
        self.道具文本:添加文本("#W/【装备角色】女")
        else
        self.道具文本:添加文本("#W/【装备角色】男")
        end
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        if item.等级要求.转==0 then
          if item.等级要求.等级<100 and item.等级要求.等级>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          elseif item.等级要求.等级<180 and item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级或3转")
          end
        else
          if item.等级要求.转==3 and item.等级要求.等级==180 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级或飞升")
          else
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
          end
        end
        --------------------非仙器属性要求--------------------------
        if item.等级==17 then
        else
          if item.属性要求.数值>0 then
            self.道具文本:添加文本("#YY/"..item.属性要求.类型.."要求 "..item.属性要求.数值)
          end
        end
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            elseif item.等级==16 and i==#item.基础属性 and #item.基础属性 >= 7 and item.基础属性[#item.基础属性].类型 ~= "防御值" then
              self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
              self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值)----------16装备蓝字
            elseif item.等级==16 and i==#item.基础属性 and #item.基础属性 < 7 and item.基础属性[#item.基础属性].类型 == "防御值" then
              self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
            elseif item.等级==16 and i==#item.基础属性 and #item.基础属性 >= 7 and item.基础属性[#item.基础属性].类型 ~= "防御值" then
              self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
              self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值.."%")----------16装备蓝字
            elseif item.等级==16 and i==#item.基础属性 and #item.基础属性 < 7 and item.基础属性[#item.基础属性].类型 == "防御值" then
              self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
            end
          end
        end
        if item.附加属性~=nil then
            for i=1,#item.附加属性 do
              if 取数值类型(item.附加属性[i].类型)  then
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
              elseif item.等级==16 and i==#item.基础属性 and #item.基础属性 >= 7 and item.基础属性[#item.基础属性].类型 ~= "防御值" then
                self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
                self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值.."%")----------16装备蓝字
              else
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
              end
            end
            self.道具文本:添加文本(" ")
        end
        if item.等级==17 then
        self.道具文本:添加文本("#YY/灵气 "..取灵气文本(item).."/".. 300)
        self.道具文本:添加文本("#YY/等级 "..item.阶数)
        self.道具文本:添加文本("#R/拥有人:"..取拥有人文本(item))
        elseif item.等级<16 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        elseif item.等级==18 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.阶数*1000)
        end
      elseif item.分类==5 then--5挂坠
        self.道具文本:添加文本("#W/【装备角色】全部")
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        if item.等级要求.转>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
        else
          if item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          end
        end

        self.道具文本:添加文本("#YY/"..item.属性要求.类型.."要求 "..item.属性要求.数值)
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
          else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#YY/默契值 "..item.默契值.."/"..item.默契值上限)
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        for i=1,#item.附加属性 do
          if 取数值类型(item.附加属性[i].类型)  then
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
          else
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#QL/培养 0")
      elseif item.分类==6 then--6鞋子
        if item.等级==18 then
        self.道具文本:添加文本("#W/【阶数】"..item.阶数)
        elseif item.等级==17 then
           self.道具文本:添加文本("#W/【力量要求】无")
        end
        self.道具文本:添加文本("#W/【装备角色】所有")
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        if item.等级要求.转==0 then
          if item.等级要求.等级<100 and item.等级要求.等级>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          elseif item.等级要求.等级<180 and item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级或3转")
          end
        else
          if item.等级要求.转==3 and item.等级要求.等级==180 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级或飞升")
          else
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
          end
        end
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            elseif item.等级==16 and #item.基础属性 >= 4 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值)----------16装备蓝字
            elseif item.等级==16 and #item.基础属性 < 4 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..string.format("%.1f",item.基础属性[i].数值).."%")
            elseif item.等级==16 and #item.基础属性 >= 4 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值.."%")----------16装备蓝字
            elseif item.等级==16 and #item.基础属性 < 4 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..string.format("%.1f",item.基础属性[i].数值).."%")
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
            end
          end
        end
        if item.附加属性~=nil then
            for i=1,#item.附加属性 do
              if 取数值类型(item.附加属性[i].类型)  then
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
              elseif item.等级==16 and #item.基础属性 >= 4 and i==#item.基础属性 then
                self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
                self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值.."%")----------16装备蓝字
              elseif item.等级==16 and #item.基础属性 < 4 and i==#item.基础属性 then
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
                self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
              else
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
              end
            end
            self.道具文本:添加文本(" ")
        end
        if item.等级==17 then
        self.道具文本:添加文本("#YY/灵气 "..取灵气文本(item).."/".. 300)
        self.道具文本:添加文本("#YY/等级 "..item.阶数)
        self.道具文本:添加文本("#R/拥有人:"..取拥有人文本(item))
        elseif item.等级<16 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        elseif item.等级==18 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.阶数*1000)
        end
      elseif item.分类==7 then--7面具
        if item.性别==0 then
        self.道具文本:添加文本("#W/【装备角色】女")
        else
        self.道具文本:添加文本("#W/【装备角色】男")
        end
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        if item.等级要求.转>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
        else
          if item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          end
        end
        self.道具文本:添加文本("#YY/"..item.属性要求.类型.."要求 "..item.属性要求.数值)
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#YY/默契值 "..item.默契值.."/"..item.默契值上限)
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        for i=1,#item.附加属性 do
          if 取数值类型(item.附加属性[i].类型)  then
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
          else
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#QL/培养 0")
      elseif item.分类==8 then--8项链
        if item.等级==18 then
          self.道具文本:添加文本("#W/【阶数】"..item.阶数)
        elseif item.等级==17 then
           self.道具文本:添加文本("#W/【力量要求】无")
        end
        self.道具文本:添加文本("#W/【装备角色】所有")
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        if item.等级要求.转==0 then
          if item.等级要求.等级<100 and item.等级要求.等级>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          elseif item.等级要求.等级<180 and item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级或3转")
          end
        else
          if item.等级要求.转==3 and item.等级要求.等级==180 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级或飞升")
          else
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
          end
        end
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            elseif item.等级==16 and #item.基础属性 >= 5 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值)----------16装备蓝字
            elseif item.等级==16 and #item.基础属性 < 5 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..string.format("%.1f",item.基础属性[i].数值).."%")
            elseif item.等级==16 and #item.基础属性 >= 5 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值.."%")----------16装备蓝字
            elseif item.等级==16 and #item.基础属性 < 5 and i==#item.基础属性 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..string.format("%.1f",item.基础属性[i].数值).."%")
            self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
            end
          end
        end
        if item.附加属性~=nil then
            for i=1,#item.附加属性 do
              if 取数值类型(item.附加属性[i].类型)  then
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
              elseif item.等级==16 and #item.基础属性 >= 5 and i==#item.基础属性 then
                self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
                self.道具文本:添加文本("#QL/"..item.基础属性[#item.基础属性].类型.." +"..item.基础属性[#item.基础属性].数值.."%")----------16装备蓝字
              elseif item.等级==16 and #item.基础属性 < 5 and i==#item.基础属性 then
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
                self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
              else
                self.道具文本:添加文本("#QL/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
              end
            end
            self.道具文本:添加文本(" ")
        end
        if item.等级==17 then
        self.道具文本:添加文本("#YY/灵气 "..取灵气文本(item).."/".. 300)
        self.道具文本:添加文本("#YY/等级 "..item.阶数)
        self.道具文本:添加文本("#R/拥有人:"..取拥有人文本(item))
        elseif item.等级<16 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        elseif item.等级==18 then
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.阶数*1000)
        end
      elseif item.分类==9 then--9戒指
        if item.性别要求==2 then
        self.道具文本:添加文本("#W/【装备角色】全部")
        elseif item.性别要求==0 then
        self.道具文本:添加文本("#W/【装备角色】女性角色")
        elseif item.性别要求==1 then
        self.道具文本:添加文本("#W/【装备角色】男性角色")
        end
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        if item.等级要求.转>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
        else
          if item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          end
        end
        self.道具文本:添加文本("#YY/"..item.属性要求.类型.."要求 "..item.属性要求.数值)
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#YY/默契值 "..item.默契值.."/"..item.默契值上限)
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        for i=1,#item.附加属性 do
          if 取数值类型(item.附加属性[i].类型)  then
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
          else
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#QL/培养 0")
        -- self.道具文本:添加文本("#GG/"..item.基础属性3.类型.." +"..item.基础属性3.数值)
        -- self.道具文本:添加文本("#GG/"..item.基础属性4.类型.." +"..item.基础属性4.数值)
      elseif item.分类==10 then--10腰带
        if item.性别==0 then
        self.道具文本:添加文本("#W/【装备角色】女")
        elseif item.性别==1 then
        self.道具文本:添加文本("#W/【装备角色】男")
        else
        self.道具文本:添加文本("#W/【装备角色】全部")
        end
        self.道具文本:添加文本("#YY/"..item.属性要求.类型.."要求 "..item.属性要求.数值)
        if item.套装~=nil then
          self.道具文本:添加文本("#YY/原物品 "..item.名称)
        end
        if item.等级要求.转>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
        else
          if item.等级要求.等级>0 then
            self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          end
        end
        for i=1,#item.基础属性 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#YY/默契值 "..item.默契值.."/"..item.默契值上限)
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/"..item.等级*100)
        for i=1,#item.附加属性 do
          if 取数值类型(item.附加属性[i].类型)  then
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
          else
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#QL/培养 0")
      elseif item.分类==11 then--11护符
        self.道具文本:添加文本("#W/【装备角色】全部")
        -- if item.套装~=nil then
        --   self.道具文本:添加文本("#YY/原物品 "..item.名称)
        -- end
        if item.等级要求.转>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.转.."转"..item.等级要求.等级.."级")
        else
          if item.等级要求.等级>0 then
          self.道具文本:添加文本("#YY/等级要求 "..item.等级要求.等级.."级")
          end
        end
        self.道具文本:添加文本("#YY/功绩要求 6800")
        for i=1,2 do
          if 取数值类型(item.基础属性[i].类型)  then
            if item.基础属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." "..item.基础属性[i].数值)
            else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..item.基础属性[i].数值)
            end
          else
            self.道具文本:添加文本("#YY/"..item.基础属性[i].类型.." +"..string.format("%.1f",item.基础属性[i].数值).."%")
          end
        end
        self.道具文本:添加文本("#YY/品质 "..item.品质.."/".. 1000 )
        self.道具文本:添加文本("#YY/耐久 "..item.耐久.."/".. item.等级*1000 )
        for i=1,#item.附加属性 do
          if 取数值类型(item.附加属性[i].类型)  then
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..item.附加属性[i].数值)
          else
            self.道具文本:添加文本("#GG/"..item.附加属性[i].类型.." +"..string.format("%.1f",item.附加属性[i].数值).."%")
          end
        end



        self.道具文本:添加文本("#QL/培养 0")
      end
      local 属性颜色 = "#GG/"
      if item.等级==18 then
        属性颜色 = "#QL/"
      elseif item.等级==17 then
        属性颜色 = "#CE/"
      end

      if item.炼化属性~=nil then
          for i=1,#item.炼化属性 do
            if 取数值类型(item.炼化属性[i].类型)  then
              self.道具文本:添加文本(属性颜色..item.炼化属性[i].类型.." +"..item.炼化属性[i].数值)
            else
              self.道具文本:添加文本(属性颜色..item.炼化属性[i].类型.." +"..string.format("%.1f",item.炼化属性[i].数值).."%")
            end
          end
          self.道具文本:添加文本(" ")
      end
      if item.宝石镶嵌~=nil then
        for i=1,#item.宝石镶嵌 do
          local tb = 取宝石图标(item.宝石镶嵌[i].名称)
          if  取数值类型(item.宝石镶嵌[i].属性) then
            self.道具文本:添加文本("#"..tb.."#BS/"..item.宝石镶嵌[i].等级.." "..item.宝石镶嵌[i].属性.." +"..item.宝石镶嵌[i].数值)
          else
            self.道具文本:添加文本("#"..tb.."#BS/"..item.宝石镶嵌[i].等级.." "..item.宝石镶嵌[i].属性.." +"..item.宝石镶嵌[i].数值.."%")
          end

        end

      end


      if item.开光~=nil then
          self.道具文本:添加文本("#YY/【炼器】 #QL/开光次数"..item.开光)
      end
      if item.炼器属性~=nil then
          self.道具文本:添加文本("#DZ/【炼器属性】")
          for i=1,#item.炼器属性 do
            if 取数值类型(item.炼器属性[i].类型)  then
              self.道具文本:添加文本("#GG/"..item.炼器属性[i].类型.." +"..item.炼器属性[i].数值)
            else
              self.道具文本:添加文本("#GG/"..item.炼器属性[i].类型.." +"..string.format("%.1f",item.炼器属性[i].数值).."%")
            end
          end
      end
      if item.套装~=nil then
        if item.套装.件数==nil then
            item.套装.件数=0
        end

        if item.套装属性~=nil  then
          self.道具文本:添加文本("#QL/【套装属性】")
          for i=1,#item.套装属性 do
            if 取数值类型(item.套装属性[i].类型)  then
              self.道具文本:添加文本("#GG/"..item.套装属性[i].类型.." +"..item.套装属性[i].数值)
            else
              self.道具文本:添加文本("#GG/"..item.套装属性[i].类型.." +"..string.format("%.1f",item.套装属性[i].数值).."%")
            end
          end
        end


        self.道具文本:添加文本("#GG/套装品质: "..套装品质[item.套装.等级])
        for i=1,#item.套装技能 do
          local tzys = "#C/"
          if item.套装.件数>=item.套装技能[i].生效件数 then
              tzys = "#GG/"
          end
          self.道具文本:添加文本(tzys.."["..item.套装.件数.."/"..item.套装技能[i].生效件数.."]"..item.套装技能[i].技能)
        end
      end
        if item.特技~=nil then
          if #item.特技>1 then
            self.道具文本:添加文本("#DZ/特技")
          end
          for i=1,#item.特技 do
            self.道具文本:添加文本("#DZ/"..item.特技[i]..取特技说明(item.特技[i]))
          end
        end
      if item.等级==18  then
        if item.分类==3 then
           self.道具文本:添加文本(" ")
        end
        self.道具文本:添加文本("#YY/编号为 "..取编号文本(item))
      end
    end
  elseif zls==99 then
    if item.等级~=nil and item.上限等级 then
      self.道具文本:添加文本("#Y/【等级】"..item.等级.."/"..item.上限等级)
    end
    if item.等级~=nil and item.神力 then
      local 上限=item.等级*200
      self.道具文本:添加文本("#Y/【神力】"..item.神力.."/"..上限)
    end
    if item.等级~=nil and item.战力 then
      local 上限=item.等级*100
      self.道具文本:添加文本("#Y/【战力】"..item.战力.."/"..上限)
    end
    if item.资质~=nil then
      self.道具文本:添加文本("#W/【神通】资质："..item.资质.."/".."100")
    end
    if item.神通~=nil then
      for i=1,#item.神通 do
        for k,v in pairs(item.神通[i]) do
          if k=="加强三尸虫" or k=="附加攻击" or k=="附加魔法" or k=="附加速度" or k=="敏捷" then
            self.道具文本:添加文本("#G/"..k.." +"..v)
          else
            if k~="四抗上限" and k~="抗遗忘上限" and k~="抗混乱上限" and k~="抗封印上限" and k~="抗昏睡上限" then
              self.道具文本:添加文本("#G/"..k.." +"..GetPreciseDecimal(v,2).."%")
            else
              self.道具文本:添加文本("#G/"..k.." +"..GetPreciseDecimal(v,2).."%")
              if k=="四抗上限" then
                self.道具文本:添加文本("#G/四抗 -"..GetPreciseDecimal(v,2).."%")
              elseif k=="抗遗忘上限" then
                self.道具文本:添加文本("#G/抗遗忘 -"..GetPreciseDecimal(v,2).."%")
              elseif k=="抗混乱上限" then
                self.道具文本:添加文本("#G/抗混乱 -"..GetPreciseDecimal(v,2).."%")
              elseif k=="抗封印上限" then
                self.道具文本:添加文本("#G/抗封印 -"..GetPreciseDecimal(v,2).."%")
              elseif k=="抗昏睡上限" then
                self.道具文本:添加文本("#G/抗昏睡 -"..GetPreciseDecimal(v,2).."%")
              end
            end
          end
        end
      end
    end
    if item.五行~=nil then
      self.道具文本:添加文本("")
      self.道具文本:添加文本("#W/【五行】")
      for k,v in pairs(item.五行) do
        self.道具文本:添加文本("#Y/"..k.." "..v.."/".."100")
      end
    end
    if item.星阵=="无" then
      self.道具文本:添加文本("#QL/无星阵,五行暂不生效")
    else
      if item.星阵之力~=nil then
        self.道具文本:添加文本("#QL/五行加成星阵之力 +"..GetPreciseDecimal(item.星阵之力,1).."%")
      end
      if item.星阵~=nil then
        self.道具文本:添加文本("")
        self.道具文本:添加文本("#QL/星阵")
        self.道具文本:添加文本("#QL/"..item.星阵.名称.."("..item.星阵.五行..")")
        self.道具文本:添加文本("#W/战斗中")
        if type(item.星阵.文本)=="string" then
          self.道具文本:添加文本("#G/"..item.星阵.文本)
        elseif type(item.星阵.文本)=="table" then
          for i=1,#item.星阵.文本 do
            self.道具文本:添加文本(item.星阵.文本[i])
          end
        end
      end
    end

  elseif zls == 3 then
    if item.分类==1 then--内丹-
      if item.参数~=nil then
          self.道具文本:添加文本("【提示】#LL/直接使用此内丹可以将其转化成可叠加的内丹精华用于作坊炼化。")
          self.道具文本:添加文本("#Y/"..item.参数.技能..取内丹介绍(item.参数.技能))
          if item.参数.点化==nil then
          self.道具文本:添加文本("#Y/技能等级:#G/"..item.参数.转生.."#Y/转#G/"..item.参数.等级.."#Y/级")
          else
          self.道具文本:添加文本("#Y/技能等级:#G/点化#G/"..item.参数.等级.."#Y/级")
          end
      end
    elseif item.分类==2 then--亲密丹-2
      if item.参数~=nil then
          self.道具文本:添加文本("#Y/+ "..item.参数.."亲密度")
      end
    elseif item.分类==3 then--测试技能
      if item.参数~=nil then
          self.道具文本:添加文本("#Y/【技能】 "..item.参数)
      end
    elseif item.分类==4 then--变色丹
      if item.参数~=nil then
          self.道具文本:添加文本("#Y/【种类】 "..item.参数)
      end

    end
  elseif zls == 5 then
    --table.print(item)
    self.道具文本:添加文本("【等级】"..item.等级)
    self.道具文本:添加文本("【亲和力】"..item.亲和力)
    self.道具文本:添加文本("【种类】"..item.种类)
    for i=1,#item.属性 do
      if 取变身卡属性类型(item.属性[i].类型) then
        if item.属性[i].数值<0 then
            self.道具文本:添加文本("#YY/"..item.属性[i].类型..": "..item.属性[i].数值.."%")
        else
          self.道具文本:添加文本("#YY/"..item.属性[i].类型..": +"..item.属性[i].数值.."%")
        end
      else
        if item.属性[i].数值<0 then
            self.道具文本:添加文本("#GG/"..item.属性[i].类型..": "..item.属性[i].数值.."%")
        else
          self.道具文本:添加文本("#GG/"..item.属性[i].类型..": +"..item.属性[i].数值.."%")
        end

      end
    end
    self.道具文本:添加文本("#LL/持续时间: 360分钟")
    self.道具文本:添加文本("")
    local 五行组 = "#YY/"



    for i=1,5 do
      if item.五行[五行_[i]]~=0 then
          五行组=五行组..五行_[i]..": "..item.五行[五行_[i]].." "
      end
    end
    self.道具文本:添加文本(五行组)
  elseif zls == 7 then
    if item.数值==nil then
      if item.等级~=nil then
        self.道具文本:添加文本("#YY/等级 "..item.等级..", 购买后随机生成")
      end

    else
      if  取数值类型(item.属性) then
        if item.数值<=0 then
          self.道具文本:添加文本("#YY/等级 "..item.等级..", "..item.属性.." "..item.数值..", 价值"..item.价值)
        else
          self.道具文本:添加文本("#YY/等级 "..item.等级..", "..item.属性.." +"..item.数值..", 价值"..item.价值)
        end
      else
        self.道具文本:添加文本("#YY/等级 "..item.等级..", "..item.属性.." +"..item.数值.."%, 价值"..item.价值)
      end
    end
  elseif zls == 12 then
    local yj = "#YY/"
    for i=1,#item.基础属性 do
      yj=yj..item.基础属性[i].类型.."+"..item.基础属性[i].数值.."  "
    end
    self.道具文本:添加文本(yj)

  end
  if item2~=nil then
      self.道具文本2:清空()
      self.道具文本2:添加文本("")
      self.道具文本2:添加文本(item2.介绍)
      if item2.等级<17 then
        self.道具文本2:添加文本("#W/【等级】"..装备等级装换(item2.等级))
      end

      if item2.分类==9 then
        if item2.左右==1 then
           self.道具文本2:添加文本("#W/【装备部位】左"..装备部位装换(item2.分类))
        else
          self.道具文本2:添加文本("#W/【装备部位】右"..装备部位装换(item2.分类))
        end
      else
        self.道具文本2:添加文本("#W/【装备部位】"..装备部位装换(item2.分类))
      end
      -- 1披风 2帽子 3武器 4衣服 5挂坠 6鞋子 7面具 8项链 9戒指 10腰带 11护符
      if item2.分类==1 then--1披风
        if item2.性别==0 then
        self.道具文本2:添加文本("#W/【装备角色】女")
        else
        self.道具文本2:添加文本("#W/【装备角色】男")
        end
        self.道具文本2:添加文本("#YY/"..item2.属性要求.类型.."要求 "..item2.属性要求.数值)
        if item2.等级要求.转>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
        else
          if item2.等级要求.等级>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          end
        end
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#YY/默契值 "..item2.默契值.."/"..item2.默契值上限)
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        for i=1,#item2.附加属性 do
          if 取数值类型(item2.附加属性[i].类型)  then
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..item2.附加属性[i].数值)
          else
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..string.format("%.1f",item2.附加属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#QL/培养 0")
      elseif item2.分类==2 then--2帽子
        --------------------仙器神兵---------------------
        if item2.等级==18 then
        self.道具文本2:添加文本("#W/【阶数】"..item2.阶数)
        elseif item2.等级==17 then
        self.道具文本2:添加文本("#W/【力量要求】"..item2.属性要求.数值)
        end
        -----------------性别-----------------
        if item2.性别==0 then
        self.道具文本2:添加文本("#W/【装备角色】女")
        else
        self.道具文本2:添加文本("#W/【装备角色】男")
        end
        ------------------等级-----------------------
        if item2.等级要求.转==0 then
          if item2.等级要求.等级<100 and item2.等级要求.等级>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          elseif item2.等级要求.等级<180 and item2.等级要求.等级>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级或3转")
          end
        else
          if item2.等级要求.转==3 and item2.等级要求.等级==180 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级或飞升")
          else
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
          end
        end
        --------------------非仙器属性要求--------------------------
        if item2.等级==17 then
        else
          if item2.属性要求.数值>0 then
            self.道具文本2:添加文本("#YY/"..item2.属性要求.类型.."要求 "..item2.属性要求.数值)
          end
        end
        -------------------------属性-------------------------------
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..string.format("%.1f",item2.基础属性[i].数值).."%")
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
            end
          end
        end
        -------------------------结尾-------------------------------
        if item2.等级==17 then
        self.道具文本2:添加文本("#YY/灵气 "..取灵气文本(item2).."/".. 300)
        self.道具文本2:添加文本("#YY/等级 "..item2.阶数)
        self.道具文本2:添加文本("#R/拥有人:"..取拥有人文本(item2))
        elseif item2.等级==18 then
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.阶数*1000)
        else
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        end
      elseif item2.分类==3 then--3武器
        if item2.等级==18 then
            self.道具文本2:添加文本("#W/【阶数】"..item2.阶数)
        end
        self.道具文本2:添加文本("#W/【装备角色】"..装备角色装换(item2.角色限制))
        if item2.等级要求.等级>0 and item2.等级要求.等级<100 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
        elseif item2.等级要求.等级>=100  then
          if item2.等级要求.转>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
          else
              self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级或3转")
          end
        end
        if item2.属性要求.数值>0 then
          self.道具文本2:添加文本("#YY/"..item2.属性要求.类型.."要求 "..item2.属性要求.数值)
        end
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
          end
        end
        if item2.等级==17 then
        self.道具文本2:添加文本("#YY/灵气 "..取灵气文本(item2).."/".. 300)
        self.道具文本2:添加文本("#YY/等级 "..item2.阶数)
        self.道具文本2:添加文本("#R/拥有人:"..取拥有人文本(item2))
        elseif item2.等级==18 then
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.阶数*1000)
          else
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        end
      elseif item2.分类==4 then--4衣服
        if item2.等级==18 then
        self.道具文本2:添加文本("#W/【阶数】"..item2.阶数)
        elseif item2.等级==17 then
        self.道具文本2:添加文本("#W/【力量要求】"..item2.属性要求.数值)
        end
        if item2.性别==0 then
        self.道具文本2:添加文本("#W/【装备角色】女")
        else
        self.道具文本2:添加文本("#W/【装备角色】男")
        end
        if item2.等级要求.转>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
        else
          if item2.等级要求.等级>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          end
        end
        if item2.属性要求.数值>0 then
        self.道具文本2:添加文本("#YY/"..item2.属性要求.类型.."要求 "..item2.属性要求.数值)
        end
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..string.format("%.1f",item2.基础属性[i].数值).."%")
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
            end
          end
        end
        if item2.等级==17 then
        self.道具文本2:添加文本("#YY/灵气 "..取灵气文本(item2).."/".. 300)
        self.道具文本2:添加文本("#YY/等级 "..item2.阶数)
        self.道具文本2:添加文本("#R/拥有人:"..取拥有人文本(item2))
        elseif item2.等级==18 then
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.阶数*1000)
        else
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)

        end
      elseif item2.分类==5 then--5挂坠
        self.道具文本2:添加文本("#W/【装备角色】全部")
        if item2.等级要求.转>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
        else
          if item2.等级要求.等级>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          end
        end
        self.道具文本2:添加文本("#YY/"..item2.属性要求.类型.."要求 "..item2.属性要求.数值)
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
          else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#YY/默契值 "..item2.默契值.."/"..item2.默契值上限)
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        for i=1,#item2.附加属性 do
          if 取数值类型(item2.附加属性[i].类型)  then
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..item2.附加属性[i].数值)
          else
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..string.format("%.1f",item2.附加属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#QL/培养 0")
      elseif item2.分类==6 then--6鞋子
        if item2.等级==18 then
        self.道具文本2:添加文本("#W/【阶数】"..item2.阶数)
        elseif item2.等级==17 then
           self.道具文本2:添加文本("#W/【力量要求】无")
        end
        self.道具文本2:添加文本("#W/【装备角色】所有")
        if item2.等级要求.转==0 then
          if item2.等级要求.等级<100 and item2.等级要求.等级>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          elseif item2.等级要求.等级<180 and item2.等级要求.等级>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级或3转")
          end
        else
          if item2.等级要求.转==3 and item2.等级要求.等级==180 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级或飞升")
          else
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
          end
        end
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..string.format("%.1f",item2.基础属性[i].数值).."%")
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
            end
          end
        end
        if item2.等级==17 then
        self.道具文本2:添加文本("#YY/灵气 "..取灵气文本(item2).."/".. 300)
        self.道具文本2:添加文本("#YY/等级 "..item2.阶数)
        self.道具文本2:添加文本("#R/拥有人:"..取拥有人文本(item2))
        elseif item2.等级==18 then
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.阶数*1000)
        else
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        end
      elseif item2.分类==7 then--7面具
        if item2.性别==0 then
        self.道具文本2:添加文本("#W/【装备角色】女")
        else
        self.道具文本2:添加文本("#W/【装备角色】男")
        end
        if item2.等级要求.转>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
        else
          if item2.等级要求.等级>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          end
        end
        self.道具文本2:添加文本("#YY/"..item2.属性要求.类型.."要求 "..item2.属性要求.数值)
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#YY/默契值 "..item2.默契值.."/"..item2.默契值上限)
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        for i=1,#item2.附加属性 do
          if 取数值类型(item2.附加属性[i].类型)  then
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..item2.附加属性[i].数值)
          else
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..string.format("%.1f",item2.附加属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#QL/培养 0")
      elseif item2.分类==8 then--8项链
        if item2.等级==18 then
          self.道具文本2:添加文本("#W/【阶数】"..item2.阶数)
        elseif item2.等级==17 then
           self.道具文本2:添加文本("#W/【力量要求】无")
        end
        self.道具文本2:添加文本("#W/【装备角色】所有")
        if item2.等级要求.转==0 then
          if item2.等级要求.等级<100 and item2.等级要求.等级>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          elseif item2.等级要求.等级<180 and item2.等级要求.等级>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级或3转")
          end
        else
          if item2.等级要求.转==3 and item2.等级要求.等级==180 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级或飞升")
          else
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
          end
        end
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..string.format("%.1f",item2.基础属性[i].数值).."%")
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
            end
          end
        end
        if item2.等级==17 then
        self.道具文本2:添加文本("#YY/灵气 "..取灵气文本(item2).."/".. 300)
        self.道具文本2:添加文本("#YY/等级 "..item2.阶数)
        self.道具文本2:添加文本("#R/拥有人:"..取拥有人文本(item2))
        elseif item2.等级==18 then
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.阶数*1000)
        else
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        end
      elseif item2.分类==9 then--9戒指
        if item2.性别要求==2 then
        self.道具文本2:添加文本("#W/【装备角色】全部")
        elseif item2.性别要求==0 then
        self.道具文本2:添加文本("#W/【装备角色】女性角色")
        elseif item2.性别要求==1 then
        self.道具文本2:添加文本("#W/【装备角色】男性角色")
        end
        if item2.等级要求.转>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
        else
          if item2.等级要求.等级>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          end
        end
        self.道具文本2:添加文本("#YY/"..item2.属性要求.类型.."要求 "..item2.属性要求.数值)
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#YY/默契值 "..item2.默契值.."/"..item2.默契值上限)
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        for i=1,#item2.附加属性 do
          if 取数值类型(item2.附加属性[i].类型)  then
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..item2.附加属性[i].数值)
          else
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..string.format("%.1f",item2.附加属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#QL/培养 0")
        -- self.道具文本2:添加文本("#GG/"..item2.基础属性3.类型.." +"..item2.基础属性3.数值)
        -- self.道具文本2:添加文本("#GG/"..item2.基础属性4.类型.." +"..item2.基础属性4.数值)
      elseif item2.分类==10 then--10腰带
        if item2.性别==0 then
        self.道具文本2:添加文本("#W/【装备角色】女")
        elseif item2.性别==1 then
        self.道具文本2:添加文本("#W/【装备角色】男")
        else
        self.道具文本2:添加文本("#W/【装备角色】全部")
        end
        self.道具文本2:添加文本("#YY/"..item2.属性要求.类型.."要求 "..item2.属性要求.数值)
        if item2.等级要求.转>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
        else
          if item2.等级要求.等级>0 then
            self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          end
        end
        for i=1,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#YY/默契值 "..item2.默契值.."/"..item2.默契值上限)
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/"..item2.等级*100)
        for i=1,#item2.附加属性 do
          if 取数值类型(item2.附加属性[i].类型)  then
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..item2.附加属性[i].数值)
          else
            self.道具文本2:添加文本("#GG/"..item2.附加属性[i].类型.." +"..string.format("%.1f",item2.附加属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#QL/培养 0")
      elseif item2.分类==11 then--11护符
        self.道具文本2:添加文本("#W/【装备角色】全部")
        if item2.等级要求.转>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.转.."转"..item2.等级要求.等级.."级")
        else
          if item2.等级要求.等级>0 then
          self.道具文本2:添加文本("#YY/等级要求 "..item2.等级要求.等级.."级")
          end
        end
        self.道具文本2:添加文本("#YY/功绩要求 6800")
        for i=1,2 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            self.道具文本2:添加文本("#YY/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
          end
        end
        self.道具文本2:添加文本("#YY/品质 "..item2.品质.."/".. 1000 )
        self.道具文本2:添加文本("#YY/耐久 "..item2.耐久.."/".. item2.等级*1000 )
        for i=3,#item2.基础属性 do
          if 取数值类型(item2.基础属性[i].类型)  then
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#GG/"..item2.基础属性[i].类型.." "..item2.基础属性[i].数值)
            else
            self.道具文本2:添加文本("#GG/"..item2.基础属性[i].类型.." +"..item2.基础属性[i].数值)
            end
          else
            if item2.基础属性[i].数值<0 then
            self.道具文本2:添加文本("#GG/"..item2.基础属性[i].类型.." "..string.format("%.1f",item2.基础属性[i].数值).."%")
            else
            self.道具文本2:添加文本("#GG/"..item2.基础属性[i].类型.." +"..string.format("%.1f",item2.基础属性[i].数值).."%")
            end
          end
        end
        self.道具文本2:添加文本("#QL/培养 0")
      end
      local 属性颜色 = "#GG/"
      if item2.等级==18 then
        属性颜色 = "#QL/"
      elseif item2.等级==17 then
        属性颜色 = "#CE/"
      end

      if item2.炼化属性~=nil then
          for i=1,#item2.炼化属性 do
            if 取数值类型(item2.炼化属性[i].类型)  then
              self.道具文本2:添加文本(属性颜色..item2.炼化属性[i].类型.." +"..item2.炼化属性[i].数值)
            else
              self.道具文本2:添加文本(属性颜色..item2.炼化属性[i].类型.." +"..string.format("%.1f",item2.炼化属性[i].数值).."%")
            end
          end
          self.道具文本2:添加文本(" ")
      end
      if item2.开光~=nil then
          self.道具文本2:添加文本("#YY/【炼器】 #QL/开光次数"..item2.开光)
      end
      if item2.炼器属性~=nil then
          self.道具文本2:添加文本("#DZ/【炼器属性】")
          for i=1,#item2.炼器属性 do
            if 取数值类型(item2.炼器属性[i].类型)  then
              self.道具文本2:添加文本("#GG/"..item2.炼器属性[i].类型.." +"..item2.炼器属性[i].数值)
            else
              self.道具文本2:添加文本("#GG/"..item2.炼器属性[i].类型.." +"..string.format("%.1f",item2.炼器属性[i].数值).."%")
            end
          end
      end
      if item2.等级==18  then
        if item2.分类==3 then
           self.道具文本2:添加文本(" ")
        end
        self.道具文本2:添加文本("#YY/编号为 "..取编号文本(item2))
      end
      h2 = self.道具文本2.显示表.高度+10
      if h2 < 130 then
        h2 = 130
      end
      -- if x2 + w >= 全局游戏宽度-20 then
      --  x = 全局游戏宽度-20 - w
      -- end
      -- if y + h > 全局游戏高度 then
      --  y = y - h - 30
      -- end
  end
  h = self.道具文本.显示表.高度+10
  if h < 130 then
    h = 130
  end
  if x + w >= 全局游戏宽度-20 then
    x = 全局游戏宽度-20 - w
  end
  if y + h > 全局游戏高度 then
    y = y - h - 30
  end
  if zls == 2  then
    if y<0 then
      y=0
    end
  end
  if 对比==nil then
    self.寄存内容 = {}
    self.寄存内容[1] = {}
    self.寄存内容[1].内容 = 预览模型
    self.寄存内容[1].x = x-3
    self.寄存内容[1].y = y+5
    self.寄存内容[2] = {}
    self.寄存内容[2].内容 = self.道具文本
    self.寄存内容[2].x = x + 115
    self.寄存内容[2].y = y + 15
    self.寄存内容[3] = {}
    self.寄存内容[3].文字 = tp.字体表.道具字体
    self.寄存内容[3].颜色 = 0xFFfeff72
    if item.套装~=nil then
      self.寄存内容[3].文本 =item.套装.名称.."·"..item.名称
    else
      self.寄存内容[3].文本 = item.名称
    end
    self.寄存内容[3].坐标 = {[1]=x+115.8,[2] =y+4}
    if zls==2 then
    self:装备寄存内容添加(item,x,y,h)
    else
      self:道具1类(item,x,y,h)
    end
    if item.不可交易~=nil then
      self.寄存内容[#self.寄存内容+1] = {}
      self.寄存内容[#self.寄存内容].内容 = tp.禁交易_
      self.寄存内容[#self.寄存内容].x = x+250
      self.寄存内容[#self.寄存内容].y = y+5
    end
    self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w,[4]=h}
    self.寄存内容.开启提示 = true
  else
    self.寄存内容 = {}
    self.寄存内容[1] = {}
    self.寄存内容[1].内容 = 预览模型
    self.寄存内容[1].x = x-3
    self.寄存内容[1].y = y+5
    self.寄存内容[2] = {}
    self.寄存内容[2].内容 = self.道具文本
    self.寄存内容[2].x = x + 115
    self.寄存内容[2].y = y + 15
    self.寄存内容[3] = {}
    self.寄存内容[3].文字 = tp.字体表.道具字体
    self.寄存内容[3].颜色 = 0xFFfeff72
    if item.套装~=nil then
      self.寄存内容[3].文本 =item.套装.名称.."·"..item.名称
    else
      self.寄存内容[3].文本 = item.名称
    end
    --self.寄存内容[3].文本 = item.名称
    self.寄存内容[3].坐标 = {[1]=x+115.8,[2] =y+4}
    if zls==2 then
    self:装备寄存内容添加(item,x,y,h,对比)
    end
    self.寄存内容2 = {}
    self.寄存内容2[1] = {}
    self.寄存内容2[1].内容 = 对比预览模型
    self.寄存内容2[1].x = x-3+305
    self.寄存内容2[1].y = y+5
    self.寄存内容2[2] = {}
    self.寄存内容2[2].内容 = self.道具文本2
    self.寄存内容2[2].x = x + 115+305
    self.寄存内容2[2].y = y + 15
    self.寄存内容2[3] = {}
    self.寄存内容2[3].文字 = tp.字体表.道具字体
    self.寄存内容2[3].颜色 = 0xFFfeff72
    if item2.套装~=nil then
      self.寄存内容2[3].文本 =item2.套装.名称.."·"..item2.名称
    else
      self.寄存内容2[3].文本 = item2.名称
    end

    self.寄存内容2[3].坐标 = {[1]=x+115.8+305,[2] =y+4}
    self.寄存内容2[4] = {}
    self.寄存内容2[4].内容 = tp.装备框3_
    self.寄存内容2[4].x = x+5+305
    self.寄存内容2[4].y = y+5
    self.寄存内容2[5] = {}
    self.寄存内容2[5].文字 = tp.字体表.普通字体_
    self.寄存内容2[5].颜色 = 0xFF4bf24b
    self.寄存内容2[5].文本 = "当\n前\n装\n备"
    self.寄存内容2[5].坐标 = {[1]=x+8+305,[2] =y+7}









    -- if zls==2 then
    -- self:装备寄存内容添加(item,x,y,h,对比)
    -- end
    self.寄存内容2.提示坐标 = {[1]=x+305,[2]=y,[3]=w,[4]=h2}
    self.寄存内容2.开启提示 = true
    self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w,[4]=h}
    self.寄存内容.开启提示 = true
  end
end
local function 道行转换(道行)
  local 年 = 0
  local 天 = 0
  local 时 = 0
  年=line(道行/4380)
  local 余 = mod(道行,4380)
  天=line(余/12)
  时=mod(余,12)
  return {年=年,天=天,时=时}
end

function 系统类_提示框:法宝提示(x,y,item)
	if item == nil then
		return
	end
	local x = x + 30
	local y = y
	local w = 290
	local h = 18
	local h2 = 18
	self.道具文本:清空()
	self.道具文本:添加文本("")
  self.道具文本:添加文本(item.介绍)
	local zls = item.总类
	if zls == 9 then
  self.道具文本:添加文本("#Y/【属性】"..item.阴阳)
  self.道具文本:添加文本("#Y/【等级】"..item.等级)
  self.道具文本:添加文本("#Y/【灵气】"..item.灵气.."/"..item.灵气上限)
  local dh = 道行转换(item.道行)
  self.道具文本:添加文本(format("#Y/【道行】%s年%s天%s时辰",dh.年,dh.天,dh.时))
  dh = 道行转换(item.最大道行)
  self.道具文本:添加文本(format("#Y/【升级道行】%s年%s天%s时辰",dh.年,dh.天,dh.时))
  self.道具文本:添加文本("#G/【战斗技能】"..取法宝技能说明(item.名称,item.等级))

	end
	h = self.道具文本.显示表.高度+10
	if h < 130 then
		h = 130
	end
	if x + w >= 全局游戏宽度-20 then
		x = 全局游戏宽度-20 - w
	end
	if y + h > 全局游戏高度 then
		y = y - h - 30
	end
	self.寄存内容 = {}
	self.寄存内容[1] = {}
	self.寄存内容[1].内容 = item.大模型
	self.寄存内容[1].x = x-3
	self.寄存内容[1].y = y+5
	self.寄存内容[2] = {}
	self.寄存内容[2].内容 = self.道具文本
	self.寄存内容[2].x = x + 115
	self.寄存内容[2].y = y + 15
	self.寄存内容[3] = {}
	self.寄存内容[3].文字 = tp.字体表.道具字体
	self.寄存内容[3].颜色 = 0xFFfeff72
  self.寄存内容[3].文本 = item.名称
	self.寄存内容[3].坐标 = {[1]=x+115.8,[2] =y+4}
  self.寄存内容[4] = {}
  self.寄存内容[4].内容 = tp.装备框_
  self.寄存内容[4].x = x+5
  self.寄存内容[4].y = y+5
  self.寄存内容[5] = {}
  self.寄存内容[5].文字 = tp.字体表.普通字体_
  self.寄存内容[5].颜色 = 0xFFfd0705
  self.寄存内容[5].文本 = "法\n宝"
  self.寄存内容[5].坐标 = {[1]=x+8,[2] =y+7}
	self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w,[4]=h}
	self.寄存内容.开启提示 = true
end
function 系统类_提示框:道具1类(item,x,y,h)
	if item.分类==1 and item.总类==1 then
	self.寄存内容[4] = {}
	self.寄存内容[4].内容 = tp.装备框_
	self.寄存内容[4].x = x+5
	self.寄存内容[4].y = y+5
	self.寄存内容[5] = {}
	self.寄存内容[5].文字 = tp.字体表.普通字体_
	self.寄存内容[5].颜色 = 0xFFfd0705
	self.寄存内容[5].文本 = "材\n料"
	self.寄存内容[5].坐标 = {[1]=x+8,[2] =y+7}
	else--if item.分类==2 then
	self.寄存内容[4] = {}
	self.寄存内容[4].内容 = tp.装备框_
	self.寄存内容[4].x = x+5
	self.寄存内容[4].y = y+5
	self.寄存内容[5] = {}
	self.寄存内容[5].文字 = tp.字体表.普通字体_
	self.寄存内容[5].颜色 = 0xFFfd0705
	self.寄存内容[5].文本 = "道\n具"
	self.寄存内容[5].坐标 = {[1]=x+8,[2] =y+7}
	end
end
function 系统类_提示框:装备寄存内容添加(item,x,y,h)
	if item.等级<=10  then
		self.寄存内容[4] = {}
		self.寄存内容[4].内容 = tp.装备框_
		self.寄存内容[4].x = x+5
		self.寄存内容[4].y = y+5
		self.寄存内容[5] = {}
		self.寄存内容[5].文字 = tp.字体表.普通字体_
		self.寄存内容[5].颜色 = 0xFFfd0705
		self.寄存内容[5].文本 = "装\n备"
		self.寄存内容[5].坐标 = {[1]=x+8,[2] =y+7}
	elseif item.等级<=16 then
		self.寄存内容[4] = {}
		self.寄存内容[4].内容 = tp.装备框2_
		self.寄存内容[4].x = x+5
		self.寄存内容[4].y = y+5
		self.寄存内容[5] = {}
		self.寄存内容[5].文字 = tp.字体表.普通字体_
		self.寄存内容[5].颜色 = 0xFFfd0705
		self.寄存内容[5].文本 = "高\n级\n装\n备"
		self.寄存内容[5].坐标 = {[1]=x+8,[2] =y+7}
	elseif item.等级<=17 then
    self.寄存内容[4] = {}
    self.寄存内容[4].内容 = tp.神兵标识
    self.寄存内容[4].x = x+5
    self.寄存内容[4].y = y+5
    self.寄存内容[5] = {}
    self.寄存内容[5].文字 = tp.字体表.普通字体_
    self.寄存内容[5].颜色 = 0xFFfd0705
    --self.寄存内容[5].文本 = "神\n兵"
    self.寄存内容[5].坐标 = {[1]=x+8,[2] =y+7}
    self.寄存内容[6] = {}
    self.寄存内容[6].文字 = tp.字体表.普通字体_
    self.寄存内容[6].颜色 = 0xFFfeff72
    self.寄存内容[6].文本 = "编号 "..取编号文本(item)
    self.寄存内容[6].坐标 = {[1]=x+5,[2] =y+h-10}
  elseif item.等级<=18 then
    self.寄存内容[4] = {}
    self.寄存内容[4].内容 = tp.仙器标识
    self.寄存内容[4].x = x+5
    self.寄存内容[4].y = y+5
    self.寄存内容[5] = {}
    self.寄存内容[5].文字 = tp.字体表.普通字体_
    self.寄存内容[5].颜色 = 0xFFfd0705
    --self.寄存内容[5].内容 = tp.仙器标识
    self.寄存内容[5].坐标 = {[1]=x+8,[2] =y+7}
  end
end
function 系统类_提示框:召唤兽显示(x,y,名称)
	local x = x + 30
	local y = y
	local w = 290
	local h = 18
	local h2 = 18
	local zf = "#W/"
	if jd == nil then
	 	zf = "#Y/"
	end
	local wpxx = qwp(名称)
	self.道具文本:清空()
	self.道具文本:添加文本("")
	self.道具文本:添加文本(wpxx[1])
	h = self.道具文本.显示表.高度+10
	if h < 130 then
		h = 130
	end
	if x + w >= 全局游戏宽度-20 then
		x = 全局游戏宽度-20 - w
	end
	if y + h > 全局游戏高度 then
		y = y - h - 30
	end
		self.寄存内容 = {}
		self.寄存内容[1] = {}
		self.寄存内容[1].内容 = item.大模型
		self.寄存内容[1].x = x-3
		self.寄存内容[1].y = y+5
		self.寄存内容[2] = {}
		self.寄存内容[2].内容 = self.道具文本
		self.寄存内容[2].x = x + 115
		self.寄存内容[2].y = y + 15
		self.寄存内容[3] = {}
		self.寄存内容[3].文字 = tp.字体表.道具字体
		self.寄存内容[3].颜色 = 0xFFfeff72
		self.寄存内容[3].文本 = 名称
		self.寄存内容[3].坐标 = {[1]=x+115.8,[2] =y+4}
		self.寄存内容.提示坐标 = {[1]=x,[2]=y,[3]=w,[4]=h}
		self.寄存内容.开启提示 = true

end
function 系统类_提示框:清空寄存()
	if #self.寄存内容 ~= 0 then
		self.寄存内容 = {}
	end
end
function 系统类_提示框:清空寄存2()
	if #self.寄存内容2 ~= 0 then
		self.寄存内容2 = {}
	end
end
return 系统类_提示框
