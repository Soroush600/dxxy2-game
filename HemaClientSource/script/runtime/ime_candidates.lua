-- ime_candidates.lua: Windows IME candidate provider for LOVE2D
-- Exposes getCandidates() compatible with chat IME panel polling.

local M = {}

local okFfi, ffi = pcall(require, "ffi")
if not okFfi then
    function M.getCandidates()
        return {candidates = {}, selected = 1, page = 1, totalPages = 1}
    end
    return M
end

local isWindows = (type(jit) == "table" and type(jit.os) == "string" and jit.os == "Windows")
if not isWindows then
    function M.getCandidates()
        return {candidates = {}, selected = 1, page = 1, totalPages = 1}
    end
    return M
end

ffi.cdef[[
typedef void* HANDLE;
typedef HANDLE HWND;
typedef HANDLE HIMC;
typedef unsigned int UINT;
typedef unsigned long DWORD;
typedef long LONG;
typedef wchar_t WCHAR;

typedef struct tagCANDIDATELIST {
    DWORD dwSize;
    DWORD dwStyle;
    DWORD dwCount;
    DWORD dwSelection;
    DWORD dwPageStart;
    DWORD dwPageSize;
    DWORD dwOffset[1];
} CANDIDATELIST;

HWND GetForegroundWindow(void);
HIMC ImmGetContext(HWND hWnd);
int ImmReleaseContext(HWND hWnd, HIMC hIMC);
LONG ImmGetCandidateListW(HIMC hIMC, DWORD deIndex, CANDIDATELIST* lpCandList, DWORD dwBufLen);
]]

local user32 = ffi.load("user32")
local imm32 = ffi.load("imm32")

local CP_UTF8 = 65001

ffi.cdef[[
int WideCharToMultiByte(
    UINT CodePage,
    DWORD dwFlags,
    const WCHAR* lpWideCharStr,
    int cchWideChar,
    char* lpMultiByteStr,
    int cbMultiByte,
    const char* lpDefaultChar,
    int* lpUsedDefaultChar
);
]]

local function wideToUtf8(widePtr, wideCharCount)
    if widePtr == nil then
        return ""
    end
    local count = wideCharCount or -1
    local need = ffi.C.WideCharToMultiByte(CP_UTF8, 0, widePtr, count, nil, 0, nil, nil)
    if need <= 0 then
        return ""
    end
    local buf = ffi.new("char[?]", need)
    local written = ffi.C.WideCharToMultiByte(CP_UTF8, 0, widePtr, count, buf, need, nil, nil)
    if written <= 0 then
        return ""
    end
    if count == -1 then
        return ffi.string(buf, math.max(0, written - 1))
    end
    return ffi.string(buf, written)
end

local function fetchCandidateData(himc)
    local required = imm32.ImmGetCandidateListW(himc, 0, nil, 0)
    if required <= 0 then
        return nil
    end
    local raw = ffi.new("uint8_t[?]", required)
    local cand = ffi.cast("CANDIDATELIST*", raw)
    local got = imm32.ImmGetCandidateListW(himc, 0, cand, required)
    if got <= 0 then
        return nil
    end

    local count = tonumber(cand.dwCount) or 0
    local selection = tonumber(cand.dwSelection) or 0
    local pageStart = tonumber(cand.dwPageStart) or 0
    local pageSize = tonumber(cand.dwPageSize) or 0
    local candidates = {}

    local offsetPtr = ffi.cast("DWORD*", ffi.cast("uint8_t*", cand) + 24)
    for i = 0, count - 1 do
        local offset = tonumber(offsetPtr[i]) or 0
        if offset > 0 and offset < required then
            local wptr = ffi.cast("const WCHAR*", ffi.cast("uint8_t*", cand) + offset)
            local text = wideToUtf8(wptr, -1)
            if text ~= "" then
                candidates[#candidates + 1] = text
            end
        end
    end

    if #candidates <= 0 then
        return nil
    end

    local page = 1
    local totalPages = 1
    local selected = selection + 1
    if pageSize > 0 then
        page = math.floor(pageStart / pageSize) + 1
        totalPages = math.max(1, math.ceil(count / pageSize))
        local pageEnd = math.min(count - 1, pageStart + pageSize - 1)
        local paged = {}
        for i = pageStart, pageEnd do
            if candidates[i + 1] then
                paged[#paged + 1] = candidates[i + 1]
            end
        end
        if #paged > 0 then
            candidates = paged
            selected = selection - pageStart + 1
        end
    end

    if selected < 1 or selected > #candidates then
        selected = 1
    end
    return {
        candidates = candidates,
        selected = selected,
        page = page,
        totalPages = totalPages
    }
end

function M.getCandidates()
    local hwnd = user32.GetForegroundWindow()
    if hwnd == nil or hwnd == ffi.NULL then
        return {candidates = {}, selected = 1, page = 1, totalPages = 1}
    end
    local himc = imm32.ImmGetContext(hwnd)
    if himc == nil or himc == ffi.NULL then
        return {candidates = {}, selected = 1, page = 1, totalPages = 1}
    end

    local ok, result = pcall(fetchCandidateData, himc)
    imm32.ImmReleaseContext(hwnd, himc)

    if ok and type(result) == "table" then
        return result
    end
    return {candidates = {}, selected = 1, page = 1, totalPages = 1}
end

return M
