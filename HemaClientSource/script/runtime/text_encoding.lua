-- text_encoding.lua: lightweight text encoding helpers for LOVE runtime

local M = {}

local okFfi, ffi = pcall(require, "ffi")
local isWindows = okFfi and type(jit) == "table" and tostring(jit.os) == "Windows"

if isWindows then
    pcall(ffi.cdef, [[
        int MultiByteToWideChar(unsigned int, unsigned long, const char*, int, wchar_t*, int);
        int WideCharToMultiByte(unsigned int, unsigned long, const wchar_t*, int, char*, int, const char*, int*);
    ]])
end

local CP_ACP = 0
local CP_UTF8 = 65001

local function isUtf8Text(s)
    local u8 = rawget(_G, "utf8") or utf8
    if type(u8) == "table" and type(u8.len) == "function" then
        return pcall(u8.len, s)
    end
    return true
end

function M.ansiToUtf8(s)
    s = tostring(s or "")
    if s == "" or not isWindows then
        return s
    end
    local wlen = ffi.C.MultiByteToWideChar(CP_ACP, 0, s, #s, nil, 0)
    if wlen <= 0 then
        return s
    end
    local wbuf = ffi.new("wchar_t[?]", wlen + 1)
    ffi.C.MultiByteToWideChar(CP_ACP, 0, s, #s, wbuf, wlen)
    local ulen = ffi.C.WideCharToMultiByte(CP_UTF8, 0, wbuf, wlen, nil, 0, nil, nil)
    if ulen <= 0 then
        return s
    end
    local ubuf = ffi.new("char[?]", ulen + 1)
    ffi.C.WideCharToMultiByte(CP_UTF8, 0, wbuf, wlen, ubuf, ulen, nil, nil)
    return ffi.string(ubuf, ulen)
end

function M.toUtf8(s)
    s = tostring(s or "")
    if s == "" then
        return ""
    end
    if isUtf8Text(s) then
        return s
    end
    local converted = M.ansiToUtf8(s)
    if converted ~= "" then
        return converted
    end
    return s
end

return M

