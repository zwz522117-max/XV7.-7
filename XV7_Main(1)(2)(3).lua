-- by XV7 | NEE-Style Dark Panel + Aim Lock + Wall Check + No Recoil + ESP + Movement + FOV
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local function isCallable(v)
	local t = type(v)
	if t == "function" then return true end
	if t == "userdata" then
		local mt = getmetatable(v)
		if mt and rawget(mt, "__call") ~= nil then return true end
	end
	return false
end

local function isEnvCompromised()
	local okP = pcall(function() return Players.GetPlayers(Players) end)
	local okE = pcall(function() return HttpService:JSONEncode({ ok = true }) end)
	local okD, dec = pcall(function() return HttpService:JSONDecode('{"ok":true}') end)
	if not (isCallable(Players.GetPlayers) or okP) then return true end
	if not ((isCallable(HttpService.JSONEncode) or okE) and (isCallable(HttpService.JSONDecode) or okD)) then return true end
	if okD and type(dec) == "table" and dec.ok == true then
		return false
	end
	return not (okP and okE and okD)
end

if isEnvCompromised() then return end

local function bxor32(a, b)
	a = a % 4294967296
	b = b % 4294967296
	local res = 0
	local bitVal = 1
	for _ = 1, 32 do
		if a == 0 and b == 0 then break end
		local ba = a % 2
		local bb = b % 2
		if ba ~= bb then
			res = res + bitVal
		end
		a = (a - ba) / 2
		b = (b - bb) / 2
		bitVal = bitVal * 2
	end
	return res
end

local function xcryptBytes(bytesTbl, seed)
	if type(bytesTbl) ~= "table" then return "" end
	local kLen = 6
	local sVal = (seed or 73) % 251
	local out = table.create(#bytesTbl)
	for i = 1, #bytesTbl do
		local k = ((sVal + ((i * 29) % 251) + (((i % kLen) * 19) % 251)) % 251) + 1
		out[i] = string.char(bxor32(bytesTbl[i] % 256, k))
	end
	local s = table.concat(out)
	table.clear(out)
	return s
end

local function makeCipherTable(str, seed)
	local t = {}
	local kLen = 6
	local sVal = (seed or 73) % 251
	for i = 1, #str do
		local k = ((sVal + ((i * 29) % 251) + (((i % kLen) * 19) % 251)) % 251) + 1
		t[i] = bxor32(string.byte(str, i), k)
	end
	return t
end

local STR = {
	rights   = { makeCipherTable("حقوق XV7", 127), 127 },
	aimLockD = { makeCipherTable("AIM LOCKED", 211), 211 },
}

local function T(keyName)
	local entry = STR[keyName]
	if not entry then return "" end
	return xcryptBytes(entry[1], entry[2])
end

local function getLP()
	if Players.LocalPlayer then return Players.LocalPlayer end
	local t0 = os.clock()
	while not Players.LocalPlayer and (os.clock() - t0) < 15 do
		task.wait(0.05)
	end
	return Players.LocalPlayer
end

local LP = getLP()
if not LP then return end

local function getGuiParent()
	if type(gethui) == "function" then
		local okH, h = pcall(gethui)
		if okH and typeof(h) == "Instance" then
			return h
		end
	end
	local okC, cg = pcall(function() return CoreGui end)
	if okC and typeof(cg) == "Instance" then
		local okTest = pcall(function()
			local testF = Instance.new("Frame")
			testF.Parent = cg
			testF:Destroy()
		end)
		if okTest then return cg end
	end
	local okP, pg = pcall(function()
		return LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui", 8)
	end)
	if okP and typeof(pg) == "Instance" then
		return pg
	end
	return nil
end

local GP = getGuiParent()
if not GP then return end

local conns, guis = {}, {}

local function trackC(c)
	if c then table.insert(conns, c) end
	return c
end

local function trackG(g)
	if g then table.insert(guis, g) end
	return g
end

local function makeDrag(frame)
	local dragging = false
	local activeInput = nil
	local dragStart = nil
	local frameStart = nil

	local function onBegin(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			activeInput = inp
			dragStart = inp.Position
			frameStart = frame.Position
		end
	end

	frame.Active = true
	trackC(frame.InputBegan:Connect(onBegin))

	for _, ch in ipairs(frame:GetChildren()) do
		if ch:IsA("Frame") or ch:IsA("TextLabel") or ch:IsA("ImageLabel") then
			trackC(ch.InputBegan:Connect(onBegin))
		end
	end

	trackC(UserInputService.InputChanged:Connect(function(inp)
		if not dragging or not dragStart or not frameStart then return end
		local isMove = (inp.UserInputType == Enum.UserInputType.MouseMovement) or (inp.UserInputType == Enum.UserInputType.Touch and inp == activeInput)
		if isMove then
			local delta = inp.Position - dragStart
			frame.Position = UDim2.new(
				frameStart.X.Scale,
				frameStart.X.Offset + delta.X,
				frameStart.Y.Scale,
				frameStart.Y.Offset + delta.Y
			)
		end
	end))

	trackC(UserInputService.InputEnded:Connect(function(inp)
		if inp == activeInput or inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = false
			activeInput = nil
		end
	end))
end

for _, n in ipairs({"XV7_Key_UI", "XV7_Unified_UI", "XV7_
