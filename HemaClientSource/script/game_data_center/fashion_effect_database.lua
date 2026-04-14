-- @作者: baidwwy
-- @邮箱:  313738139@qq.com
-- @创建时间:   2021-09-04 19:09:38
-- @最后修改来自: baidwwy
-- @Last Modified time: 2021-09-04 19:20:47
function 引擎.取徽章特效(名称)--模型_武器类型_光效_坐骑
	local zy = {}
	if 名称=="龙" then
		zy[1]=0x00000073
		zy[2]="hmui.wdf"
	elseif 名称=="战" then
		zy[1]=0x00000076
		zy[2]="hmui.wdf"
	elseif 名称=="神" then
		zy[1]=0x00000064
		zy[2]="hmui.wdf"
	elseif 名称=="V" then
		zy[1]=0x00000080
		zy[2]="hmui.wdf"
	end
	return zy
end
function 引擎.取头像框特效(名称)--模型_武器类型_光效_坐骑
	local zy = {}
	if 名称=="玫瑰" then
		zy[1]=0x00000098
		zy[2]="hmui.wdf"
	elseif 名称=="春节" then
		zy[1]=0x00000097
		zy[2]="hmui.wdf"
	elseif 名称=="白狐" then
		zy[1]=0x00000096
		zy[2]="hmui.wdf"
	end
	return zy
end
function 引擎.取称谓框特效(名称)--模型_武器类型_光效_坐骑
	local zy = {}
	if 名称=="玫瑰" then
		zy[1]=0x00000095
		zy[2]="hmui.wdf"
	elseif 名称=="鸟" then
		zy[1]=0x00000094
		zy[2]="hmui.wdf"
	elseif 名称=="龙" then
		zy[1]=0x00000093
		zy[2]="hmui.wdf"
	end
	return zy
end
function 引擎.取脚印特效(名称)--模型_武器类型_光效_坐骑
	local zy = {}
	if 名称=="雪花" then
		zy[1]=0x00000109
		zy[2]="hmui.wdf"
	elseif 名称=="鸟" then
		zy[1]=0x00000108
		zy[2]="hmui.wdf"
	elseif 名称=="玫瑰" then
		zy[1]=0x00000107
		zy[2]="hmui.wdf"
	elseif 名称=="熊掌" then
		zy[1]=0x00000106
		zy[2]="hmui.wdf"
	elseif 名称=="烈焰" then
		zy[1]=0x00000105
		zy[2]="hmui.wdf"
	elseif 名称=="不知道" then
		zy[1]=0x00000101
		zy[2]="hmui.wdf"
	end
	return zy
end