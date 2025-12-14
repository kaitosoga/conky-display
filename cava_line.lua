-- ~/.config/conky/cava_line.lua
function conky_ping()
return "PONG"
end

local PATH = "/somepath/.cache/cava_vals"
local BARS = 24
local IMG = "/somepath/.config/conky/px.png" -- 1x1 pixel image

local X0 = 0
local BOTTOM_MARGIN = 35
local W = 10
local GAP = 7
local HMAX = 50

local function read_vals(n)
local out = {}
local f = io.open(PATH, "r")
if f then
local last
for line in f:lines() do last = line end
f:close()
if last then
for v in last:gmatch("([^;]+)") do
local num = tonumber(v) or 0
if num < 0 then num = 0 elseif num > 100 then num = 100 end
out[#out+1] = num
end
end
end

local r = {}
for i=1,n do r[i] = out[i] or 0 end
return r
end

function conky_cava_line()
if conky_window == nil then return "" end
local base = conky_window.height - BOTTOM_MARGIN

local vals, v = {}, {}
do
local f = io.open(PATH, "r")
if f then
local last; for line in f:lines() do last = line end; f:close()
if last then
for s in last:gmatch("([^;]+)") do
local n = tonumber(s) or 0
if n < 0 then n = 0 elseif n > 100 then n = 100 end
vals[#vals+1] = n
end
end
end
for i=1,BARS do v[i] = vals[i] or 0 end
end

local parts, x = {}, X0
for i=1,BARS do
local h = math.floor(v[i]*HMAX/100 + 0.5); if h < 1 then h = 1 end
local y = base - h
parts[#parts+1] = string.format("${image %s -p %d,%d -s %dx%d}", IMG, x, y, W, h)
x = x + W + GAP
end
return table.concat(parts, " ")
end
