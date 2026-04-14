-- LOVE 模式: 跳过中文文件名 wrapper, 直接加载英文路径
if love and love.graphics then
    return require("Core/Game/gge_function")
end
return require("gge函数")
