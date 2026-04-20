-- ComputerCraft Compatibility Layer for Standard Lua
-- Provides mocks for textutils, fs, http, redstone, write, read

local IS_CC = _G.turtle ~= nil or _G.fs ~= nil or _G.textutils ~= nil

if IS_CC then return end

-- Minimal JSON encoder/decoder
local json = {}

local function encode_value(val)
    local t = type(val)
    if t == "nil" then
        return "null"
    elseif t == "boolean" then
        return val and "true" or "false"
    elseif t == "number" then
        return tostring(val)
    elseif t == "string" then
        return '"' ..
        val:gsub('\\', '\\\\'):gsub('"', '\\"'):gsub('\n', '\\n'):gsub('\r', '\\r'):gsub('\t', '\\t') .. '"'
    elseif t == "table" then
        local is_array = #val > 0 or next(val) == nil
        if is_array then
            local parts = {}
            for i, v in ipairs(val) do parts[i] = encode_value(v) end
            return "[" .. table.concat(parts, ",") .. "]"
        else
            local parts = {}
            for k, v in pairs(val) do
                table.insert(parts, encode_value(tostring(k)) .. ":" .. encode_value(v))
            end
            return "{" .. table.concat(parts, ",") .. "}"
        end
    end
    return "null"
end

local function decode_value(str, pos)
    pos = pos or 1
    while str:sub(pos, pos):match("%s") do pos = pos + 1 end
    local c = str:sub(pos, pos)

    if c == '"' then
        local endp = pos + 1
        while true do
            local ch = str:sub(endp, endp)
            if ch == '"' then break end
            if ch == '\\' then endp = endp + 1 end
            endp = endp + 1
        end
        local s = str:sub(pos + 1, endp - 1):gsub('\\n', '\n'):gsub('\\r', '\r'):gsub('\\t', '\t'):gsub('\\"', '"'):gsub(
        '\\\\', '\\')
        return s, endp + 1
    elseif c == '{' then
        local obj, key = {}, nil
        pos = pos + 1
        while true do
            while str:sub(pos, pos):match("[%s,:]") do pos = pos + 1 end
            if str:sub(pos, pos) == '}' then return obj, pos + 1 end
            if not key then
                key, pos = decode_value(str, pos)
            else
                obj[key], pos = decode_value(str, pos)
                key = nil
            end
        end
    elseif c == '[' then
        local arr = {}
        pos = pos + 1
        while true do
            while str:sub(pos, pos):match("[%s,]") do pos = pos + 1 end
            if str:sub(pos, pos) == ']' then return arr, pos + 1 end
            local val
            val, pos = decode_value(str, pos)
            table.insert(arr, val)
        end
    elseif str:sub(pos, pos + 3) == "true" then
        return true, pos + 4
    elseif str:sub(pos, pos + 4) == "false" then
        return false, pos + 5
    elseif str:sub(pos, pos + 3) == "null" then
        return nil, pos + 4
    else
        local numstr = str:match("^-?%d+%.?%d*[eE]?[+-]?%d*", pos)
        return tonumber(numstr), pos + #numstr
    end
end

json.encode = encode_value
json.decode = function(str) return (decode_value(str, 1)) end

-- HTTP library
local http_ok, socket_http = pcall(require, "socket.http")
local ltn12_ok, ltn12 = pcall(require, "ltn12")
if not http_ok or not ltn12_ok then
    error("Please install luasocket: luarocks install luasocket")
end
local https_ok, https = pcall(require, "ssl.https")

-- Mock textutils
textutils = {
    serialize = function(t)
        if type(t) ~= "table" then return tostring(t) end
        return json.encode(t)
    end,
    unserialize = function(s) return json.decode(s) end,
    serializeJSON = function(t) return json.encode(t) end,
    unserializeJSON = function(s)
        local ok, result = pcall(json.decode, s)
        return ok and result or nil
    end
}

-- Mock fs
fs = {
    exists = function(path)
        local f = io.open(path, "r")
        if f then
            f:close()
            return true
        end
        return false
    end,
    open = function(path, mode)
        local f = io.open(path, mode == "r" and "r" or "w")
        return {
            readAll = function() return f:read("*a") end,
            write = function(_, content) f:write(content) end,
            close = function() f:close() end
        }
    end,
    list = function(path)
        local files = {}
        local p = io.popen('ls -1 "' .. path .. '" 2>/dev/null')
        if p then
            for file in p:lines() do table.insert(files, file) end
            p:close()
        end
        return files
    end
}

-- Mock http
http = {
    post = function(url, body, headers)
        local response_body = {}
        local req_headers = {}
        for k, v in pairs(headers or {}) do req_headers[k] = v end

        local http_impl = url:match("^https") and https or socket_http
        if not http_impl then
            return nil, "HTTPS not available, install luasec: luarocks install luasec"
        end

        local ok, code = http_impl.request {
            url = url,
            method = "POST",
            headers = {
                ["Content-Type"] = req_headers["Content-Type"] or "application/json",
                ["Content-Length"] = #body
            },
            source = ltn12.source.string(body),
            sink = ltn12.sink.table(response_body)
        }

        if not ok or (code ~= 200 and code ~= 201) then
            return nil, "HTTP " .. tostring(code)
        end

        local full_response = table.concat(response_body)
        return {
            readAll = function() return full_response end,
            close = function() end
        }
    end
}

-- Mock redstone
redstone = {
    setOutput = function(side, on)
        print("[Mock Redstone] " .. side .. " = " .. tostring(on))
    end
}

-- Mock write/read
write = function(s)
    io.write(s)
    io.flush()
end
read = function() return io.read() end
