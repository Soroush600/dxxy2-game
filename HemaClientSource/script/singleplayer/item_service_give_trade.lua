return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 写入最近联系人 = 共享.写入最近联系人
  local 写入当前道具缓存 = 共享.写入当前道具缓存
  local 深拷贝数据 = 共享.深拷贝数据

  function 本地道具服务:处理打开给予窗口(内容)
    return {}
  end

  function 本地道具服务:处理提交给予(内容)
    return {}
  end

  function 本地道具服务:处理单机交易请求(内容)
    return {}
  end

  function 本地道具服务:处理单机交易锁定(内容)
    return {}
  end

  function 本地道具服务:处理单机交易结束(提示文本, 保留锁定内容)
    return {}
  end

  function 本地道具服务:处理提交单机交易()
    return {}
  end
end
