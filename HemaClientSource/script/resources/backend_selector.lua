-- backend_selector.lua: 统一资源对象创建的后端分发器
-- 所有资源对象创建统一从这里走，不再各文件自己决定 require 哪个实现

local backend_selector = {}

local _isLove = (love ~= nil and love.graphics ~= nil)

function backend_selector.isLoveBackend()
    return _isLove
end

function backend_selector.getTextureClass()
    if _isLove then
        return require("script/resources/love_texture_class")
    else
        return require("gge_texture_class")
    end
end

function backend_selector.getSpriteClass()
    if _isLove then
        return require("script/resources/love_sprite_class")
    else
        return require("script/resources/gge_sprite_class")
    end
end

function backend_selector.getTextClass()
    if _isLove then
        return require("script/resources/love_text_class")
    else
        return require("gge_text_class")
    end
end

function backend_selector.getAudioFactory()
    if _isLove then
        return require("script/resources/love_audio_class")
    else
        return require("script/resources/fmod_class")
    end
end

function backend_selector.getAnimationFactory()
    -- animation_resource.lua 的状态机逻辑是通用的，不需要区分后端
    -- 底层精灵/纹理由各自后端类承接
    return require("script/resources/animation_resource")
end

function backend_selector.getParticleClass()
    if _isLove then
        return require("script/resources/love_particle_class")
    else
        return require("gge_particle_class")
    end
end

function backend_selector.getBoundingBoxClass()
    if _isLove then
        return require("script/resources/love_bounding_box")
    else
        return require("gge_bounding_box")
    end
end

----------------------------------------------------------------
-- GUI 控件工厂 (M21: 平台层收敛)
----------------------------------------------------------------
function backend_selector.getButtonClass()
    if _isLove then
        return require("script/gui/love_button_class")
    else
        return require("Core/Game/ggeui/button_class")
    end
end

function backend_selector.getListClass()
    if _isLove then
        return require("script/gui/love_list_class")
    else
        return require("Core/Game/ggeui/list_class")
    end
end

function backend_selector.getSliderClass()
    if _isLove then
        return require("script/gui/love_slider_class")
    else
        return require("Core/Game/ggeui/slider_class")
    end
end

function backend_selector.getProgressClass()
    if _isLove then
        return require("script/gui/love_progress_class")
    else
        return require("Core/Game/ggeui/progress_class")
    end
end

function backend_selector.getDialogClass()
    if _isLove then
        return require("script/gui/love_dialog_class")
    else
        return nil -- GGE 端使用组合控件
    end
end

function backend_selector.getGuiControlClass()
    if _isLove then
        return require("script/gui/love_gui_control")
    else
        return require("Core/Game/ggeui/control_class")
    end
end

function backend_selector.getGuiManager()
    if _isLove then
        return require("script/gui/love_gui_manager")
    else
        return nil -- GGE 端由原生消息循环管理
    end
end

function backend_selector.getWindowClass()
    if _isLove then
        return require("script/gui/love_window_class")
    else
        return nil
    end
end

return backend_selector
