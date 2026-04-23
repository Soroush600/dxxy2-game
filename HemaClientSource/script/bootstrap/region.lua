--======================================================================--
--	☆ 作者：飞蛾扑火 QQ：1415559882
--======================================================================--
local 场景类_分区 = class()
local tp
local zt
local zts
local bs = require("script/resources/backend_selector")
local _isLove = bs.isLoveBackend()
local function 准备单机本地入口()
	当前状态 = true
	if 客户端 ~= nil then
		客户端.连接结果 = true
		客户端.使用本地服务 = true
	end
end
function 场景类_分区:初始化(根)
	local 资源 = 根.资源
	local 按钮 = 根._按钮
  	self.背景=资源:载入('dhxui.wdf',"网易WDF动画",0x00000025)
  	self.状态背景=资源:载入('dhxui.wdf',"网易WDF动画",0x00000434)
  	self.底图背景=资源:载入('dhxui.wdf',"网易WDF动画",0x00000435)
  	self.服务器背景=资源:载入('dhxui.wdf',"网易WDF动画",0x00000001)
  	self.服务器背景2=资源:载入('dhxui.wdf',"网易WDF动画",0x00000001)

  	self.新区动画=资源:载入('dhxui.wdf',"网易WDF动画",0x00000386)
  	self.新区贴图=资源:载入('dhxui.wdf',"网易WDF动画",0x00000007)

	self.进入 = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000004),0,0,3,true,true)
  	self.推荐按钮 = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000429),0,0,3,true,true)
  	self.天界按钮 = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000430),0,0,3,true,true)
  	self.人界按钮 = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000431),0,0,3,true,true)
  	self.地界按钮 = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000432),0,0,3,true,true)
  	self.魔界按钮 = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000433),0,0,3,true,true)
  	self.回主画面 = 按钮.创建(资源:载入('dhxui.wdf',"网易WDF动画",0x00000003),0,0,3,true,true)

	tp = 根
	zt=tp.字体表.普通字体16
	zts=tp.字体表.人物字体
	self.状态=1
	self.名字=""
	self.下一步=false
	self.下一步种类=0
	self.进入序号=0
	self.单机提示已显示=false
	--self.上拉数值=0
self.服务器数据={
	[1]={----推荐服务器数据
		{名称="隐星之墟",新区=false,状态=1,开区=false,ip="127.0.0.1",端口=8088},
		{名称="奔日之城",新区=false,状态=1,开区=false,ip="127.0.0.1",端口=8088},
		{名称="流云之巅",新区=true,状态=1,开区=true,ip="127.0.0.1",端口=8088},
	},
	[2]={----天界服务器数据
			--[1]={名称="大话测试",新区=true,状态=2,开区=true,ip="127.0.0.1",端口=8081},
			--[2]={名称="本地测试",新区=false,状态=2,开区=true,ip="127.0.0.1",端口=99999},
	--[1]={名称="再续前缘",新区=true,状态=1,开区=true,ip="127.0.0.1",端口=8081},
		--[1]={名称="凌烟阁",新区=true,状态=1,开区=true,ip="211.159.146.189",端口=8081},
		--[1]={名称="太初幻境",新区=false,状态=2,开区=false,ip="127.0.0.1",端口=8081},
	},
	[3]={----人界服务器数据
		--[1]={名称="大话测试",新区=false,状态=2,开区=true,ip="127.0.0.1",端口=8081},
	},
	[4]={----魔界服务器数据
		--[1]={名称="大话测试",新区=true,状态=2,开区=true,ip="127.0.0.1",端口=8081},
	},
	[5]={----魔界服务器数据
		--[1]={名称="大话测试",新区=false,状态=2,开区=true,ip="127.0.0.1",端口=8081},
	}
}
self:创建服务器数据()
self:加载默认选区()
end

function 场景类_分区:加载默认选区()
	self.默认状态=tonumber(f函数.读配置(程序目录.."配置.ini","账号信息","大区")) or 1
	self.默认选区=tonumber(f函数.读配置(程序目录.."配置.ini","账号信息","分区")) or 3
	if not self.服务器数据[self.默认状态] then self.默认状态 = 1 end
	if self.服务器数据[self.默认状态][self.默认选区]==nil then
	   self.默认选区=3
	end
	if self.默认选区 < 3 and self.服务器数据[self.默认状态][3] ~= nil then
		self.默认选区 = 3
	end
	if self.默认状态==1 then
	self.名字="推 荐"
	elseif self.默认状态==2 then
	self.名字="天 界"
	elseif self.默认状态==3 then
	self.名字="人 界"
	elseif self.默认状态==4 then
	self.名字="地 界"
	elseif self.默认状态==5 then
	self.名字="魔 界"
	end
	--print(self.名字)
end

function 场景类_分区:创建服务器数据(状态)
	local 服务器个数 = #self.服务器数据[self.状态]
	self.服务器显示数据={}
	for i=1,服务器个数 do
		if i<=30 then
		self.服务器显示数据[#self.服务器显示数据+1]={}
		self.服务器显示数据[#self.服务器显示数据].图标=tp.资源:载入('dhxui.wdf',"网易WDF动画",0x00000001)
		self.服务器显示数据[#self.服务器显示数据].名称=self.服务器数据[self.状态][i].名称
		self.服务器显示数据[#self.服务器显示数据].新区=self.服务器数据[self.状态][i].新区
		self.服务器显示数据[#self.服务器显示数据].开区=self.服务器数据[self.状态][i].开区
		self.服务器显示数据[#self.服务器显示数据].ip=self.服务器数据[self.状态][i].ip
		self.服务器显示数据[#self.服务器显示数据].端口=self.服务器数据[self.状态][i].端口
		end
	end
end

function 场景类_分区:置状态背景(状态)
	self.状态=状态
	if self.状态==1 then
	self.状态背景=tp.资源:载入('dhxui.wdf',"网易WDF动画",0x00000434)
	elseif self.状态==2 then
	self.状态背景=tp.资源:载入('dhxui.wdf',"网易WDF动画",0x00000434)
	elseif self.状态==3 then
	self.状态背景=tp.资源:载入('dhxui.wdf',"网易WDF动画",0x00000434)
	elseif self.状态==4 then
	self.状态背景=tp.资源:载入('dhxui.wdf',"网易WDF动画",0x00000434)
	elseif self.状态==5 then
	self.状态背景=tp.资源:载入('dhxui.wdf',"网易WDF动画",0x00000434)
	end
	self:创建服务器数据()
end

function 场景类_分区:显示(dt,x,y)
	self.背景:显示(0,0)
	self.状态背景:显示(0,0)
	if 单机模式 and not self.单机提示已显示 then
		tp.提示:写入("#G/当前为单机模式，分区将作为本地存档入口使用。")
		self.单机提示已显示=true
	end
	self.推荐按钮:更新(x,y)
  	self.天界按钮:更新(x,y)
  	self.人界按钮:更新(x,y)
  	self.地界按钮:更新(x,y)
  	self.魔界按钮:更新(x,y)
	self.回主画面:更新(x,y)
	self.进入:更新(x,y)
	self.推荐按钮:显示(45,33)
  	self.天界按钮:显示(166,32)
  	self.人界按钮:显示(288,32)
  	self.地界按钮:显示(407,32)
  	self.魔界按钮:显示(530,32)
	self.回主画面:显示(0,690)
	self.底图背景:显示(25,243)
	self.服务器背景2:显示(350,583)
	self.进入:显示(489,572)
	local h = 0
	local l = 1
	if self.服务器显示数据~=nil and self.服务器显示数据[1]~=nil then
	    for i=1,#self.服务器显示数据 do
	    	h=h+1
	    	if h>5 then
	    	   h=1
	    	   l=l+1
	    	end
	    	self.服务器显示数据[i].图标:显示(130*h-70,l*48+43)
	    	if self.服务器显示数据[i].新区 then
	    	self.新区动画:更新(dt)
  			self.新区动画:显示(130*h-48,l*48+40)
  			self.新区贴图:显示(130*h-68,l*48+43)
	    	end
	    	zt:置颜色(黑色)
	    	zt:显示(130*h-45,l*48+51,self.服务器显示数据[i].名称)
	    	zt:置颜色(白色)
	    	if self.服务器显示数据[i].图标:是否选中(x,y) then
	    	    self.服务器显示数据[i].图标:置高亮()
	    	    if 引擎.鼠标弹起(左键) then
	    	    	if self.服务器显示数据[i].开区 then
		    	    	self.下一步种类=1
		    	    	self.进入序号=i
		    	    	self.下一步=true
		    	    	窗口音效(true)
	    	    	else
	    	    		tp.提示:写入("该区正在火热筹划当中！开发时间请关注更新公告！")
	    	    	end
	    	    end
	    	else
	    		self.服务器显示数据[i].图标:取消高亮()
	    	end
	    end
	end
	-- zts:置颜色(白色)
	-- zts:显示(197,387-self.上拉数值,self.名字)
	zt:置颜色(黑色)
	--print(self.默认选区)
	local 默认服务器 = self.服务器数据[self.默认状态] and self.服务器数据[self.默认状态][self.默认选区] or nil
	if 默认服务器~=nil then
	   zt:显示(377,590,默认服务器.名称)
	end

	zt:置颜色(白色)
	if self.推荐按钮:事件判断() then
		self:置状态背景(1)
	elseif self.天界按钮:事件判断() then
		self:置状态背景(2)
	elseif self.人界按钮:事件判断() then
		self:置状态背景(3)
	elseif self.地界按钮:事件判断() then
		self:置状态背景(4)
	elseif self.魔界按钮:事件判断() then
		self:置状态背景(5)
	elseif self.回主画面:事件判断() then
		tp.进程 = _isLove and 1 or 0
		tp.缓冲:取随机背景()
		if not _isLove then
			引擎.置宽高(800,600)
		end
	elseif self.进入:事件判断() then--self.回主画面
		if 默认服务器 and 默认服务器.开区 then
			self.下一步种类=2
			self.下一步=true
			窗口音效(true)
		else
			tp.提示:写入("该区正在火热筹划当中！开发时间请关注更新公告！")
		end
	end
	if self.下一步 then
	   -- self.上拉数值=self.上拉数值+20
	   -- if self.上拉数值>=1080 then--480
			if self.下一步种类==1 then
				if self.服务器显示数据[self.进入序号].开区 then
					窗口标题.分区=self.服务器显示数据[self.进入序号].名称
					系统参数.服务器.ip,系统参数.服务器.端口=self.服务器显示数据[self.进入序号].ip,self.服务器显示数据[self.进入序号].端口
				if 单机模式 then
					准备单机本地入口()
					tp.提示:写入("#G/已打开本地分区：" .. self.服务器显示数据[self.进入序号].名称)
				else
					客户端:连接处理(self.服务器显示数据[self.进入序号].ip,self.服务器显示数据[self.进入序号].端口)
				end
				f函数.写配置(程序目录.."配置.ini","账号信息","大区",self.状态)
				f函数.写配置(程序目录.."配置.ini","账号信息","分区",self.进入序号)
				if _isLove then
					local ok, flow = pcall(require, "script.bootstrap.love_flow_adapter")
					if ok and flow and type(flow.loadLocalRoleList) == "function" then
						pcall(flow.loadLocalRoleList)
					end
				end
				tp.进程 = _isLove and 6 or 7
				else
				tp.提示:写入("该区正在火热筹划当中！开发时间请关注更新公告！")
				end
			elseif self.下一步种类==2 then
				local 目标服务器 = self.服务器数据[self.默认状态] and self.服务器数据[self.默认状态][self.默认选区] or nil
				if 目标服务器 and 目标服务器.开区 then
					窗口标题.分区=目标服务器.名称
					系统参数.服务器.ip,系统参数.服务器.端口=目标服务器.ip,目标服务器.端口
				if 单机模式 then
					准备单机本地入口()
					tp.提示:写入("#G/已打开本地分区：" .. 目标服务器.名称)
				else
					客户端:连接处理(目标服务器.ip,目标服务器.端口)
				end
				if _isLove then
					local ok, flow = pcall(require, "script.bootstrap.love_flow_adapter")
					if ok and flow and type(flow.loadLocalRoleList) == "function" then
						pcall(flow.loadLocalRoleList)
					end
				end
				tp.进程 = _isLove and 6 or 7
				else
				tp.提示:写入("该区正在火热筹划当中！开发时间请关注更新公告！")
				end
			end
			self.下一步=false
			--self.上拉数值=0
			self.进入序号=0
			self.下一步种类=0
	   	end

end

return 场景类_分区
