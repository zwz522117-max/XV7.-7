-- by XV7 | NEE-Style Dark Panel + Aim Lock + Wall Check + No Recoil + ESP + Movement + FOV
local Players, RunService, UIS, CoreGui, HttpService = game:GetService("Players"), game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("CoreGui"), game:GetService("HttpService")

local function isCallable(v)
	local t = type(v)
	if t == "function" then return true end
	if t == "userdata" then local mt = getmetatable(v); if mt and rawget(mt, "__call") ~= nil then return true end end
	return false
end

local function isEnvCompromised()
	local okP = pcall(function() return Players.GetPlayers(Players) end)
	local okE = pcall(function() return HttpService:JSONEncode({ ok = true }) end)
	local okD, dec = pcall(function() return HttpService:JSONDecode('{"ok":true}') end)
	if not (isCallable(Players.GetPlayers) or okP) then return true end
	if not ((isCallable(HttpService.JSONEncode) or okE) and (isCallable(HttpService.JSONDecode) or okD)) then return true end
	if okD and type(dec) == "table" and dec.ok == true then return false end
	return not (okP and okE and okD)
end
if isEnvCompromised() then return end

local function bxor32(a, b)
	a, b = a % 4294967296, b % 4294967296
	local res, bitVal = 0, 1
	for _ = 1, 32 do
		if a == 0 and b == 0 then break end
		local ba, bb = a % 2, b % 2
		if ba ~= bb then res = res + bitVal end
		a, b, bitVal = (a - ba) / 2, (b - bb) / 2, bitVal * 2
	end
	return res
end

local function xcryptBytes(bytesTbl, seed)
	if type(bytesTbl) ~= "table" then return "" end
	local kLen, sVal = 6, (seed or 73) % 251
	local out = table.create(#bytesTbl)
	for i = 1, #bytesTbl do
		local k = ((sVal + ((i * 29) % 251) + (((i % kLen) * 19) % 251)) % 251) + 1
		out[i] = string.char(bxor32(bytesTbl[i] % 256, k))
	end
	local s = table.concat(out); table.clear(out); return s
end

local function makeCipherTable(str, seed)
	local t, kLen, sVal = {}, 6, (seed or 73) % 251
	for i = 1, #str do
		local k = ((sVal + ((i * 29) % 251) + (((i % kLen) * 19) % 251)) % 251) + 1
		t[i] = bxor32(string.byte(str, i), k)
	end
	return t
end

local STR = { rights = { makeCipherTable("حقوق XV7", 127), 127 }, aimLockD = { makeCipherTable("AIM LOCKED", 211), 211 } }
local function T(k) local e = STR[k]; return e and xcryptBytes(e[1], e[2]) or "" end

local function getLP()
	if Players.LocalPlayer then return Players.LocalPlayer end
	local t0 = os.clock()
	while not Players.LocalPlayer and (os.clock() - t0) < 15 do task.wait(0.05) end
	return Players.LocalPlayer
end

local LP = getLP()
if not LP then return end

local function getGuiParent()
	if type(gethui) == "function" then
		local okH, h = pcall(gethui)
		if okH and typeof(h) == "Instance" then return h end
	end
	local okC, cg = pcall(function() return CoreGui end)
	if okC and typeof(cg) == "Instance" then
		local okTest = pcall(function() local tf = Instance.new("Frame"); tf.Parent = cg; tf:Destroy() end)
		if okTest then return cg end
	end
	local okP, pg = pcall(function() return LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui", 8) end)
	return (okP and typeof(pg) == "Instance") and pg or nil
end

local GP = getGuiParent()
if not GP then return end

local conns, guis = {}, {}
local function trackC(c) if c then table.insert(conns, c) end; return c end
local function trackG(g) if g then table.insert(guis, g) end; return g end

local function makeDrag(frame)
	local dragging, activeInput, dragStart, frameStart = false, nil, nil, nil
	local function onBegin(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging, activeInput, dragStart, frameStart = true, inp, inp.Position, frame.Position
		end
	end
	frame.Active = true
	trackC(frame.InputBegan:Connect(onBegin))
	for _, ch in ipairs(frame:GetChildren()) do
		if ch:IsA("Frame") or ch:IsA("TextLabel") or ch:IsA("ImageLabel") then trackC(ch.InputBegan:Connect(onBegin)) end
	end
	trackC(UIS.InputChanged:Connect(function(inp)
		if not dragging or not dragStart or not frameStart then return end
		if (inp.UserInputType == Enum.UserInputType.MouseMovement) or (inp.UserInputType == Enum.UserInputType.Touch and inp == activeInput) then
			local d = inp.Position - dragStart
			frame.Position = UDim2.new(frameStart.X.Scale, frameStart.X.Offset + d.X, frameStart.Y.Scale, frameStart.Y.Offset + d.Y)
		end
	end))
	trackC(UIS.InputEnded:Connect(function(inp)
		if inp == activeInput or inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging, activeInput = false, nil
		end
	end))
end

for _, n in ipairs({"XV7_Key_UI", "XV7_Unified_UI", "XV7_ESP_Holder"}) do
	local oldG = GP:FindFirstChild(n)
	if oldG then pcall(function() oldG:Destroy() end) end
end

local aimActive, aimTampered = false, false
local S = { AimLock = false, AimStrength = "STRONG", NoRecoil = false, WallCheck = true, ESP = false, MoveBoost = false, FovEnabled = false, RangePct = 69, FOV = 120, SpeedVal = 35 }
local bWS, bJP, bJH, bUJP, bFOV = nil, nil, nil, nil, nil
local lastCamLook = nil
local function cam() return workspace.CurrentCamera end
local function getAimRadiusPx() return math.clamp(math.floor(15 + (S.RangePct / 100) * 185), 15, 200) end
local function getAimLerpAlpha()
	local pct = math.clamp((S.RangePct or 0) / 100, 0, 1)
	if S.AimStrength == "WEAK" then return math.clamp(0.08 + pct * 0.14, 0.08, 0.22) end
	return math.clamp(0.55 + pct * 0.35, 0.55, 0.90)
end
local function isAimIntegrityValid(fovCircle)
	if type(S.RangePct) ~= "number" or S.RangePct < 0 or S.RangePct > 100 then return false end
	if fovCircle and fovCircle.Parent == nil then return false end
	return true
end

local function capStats(h)
	if not h then return end
	if bWS == nil and type(h.WalkSpeed) == "number" and h.WalkSpeed > 0 then bWS = h.WalkSpeed end
	if bJP == nil and h.JumpPower ~= nil then bJP = h.JumpPower end
	if bJH == nil and h.JumpHeight ~= nil then bJH = h.JumpHeight end
	if bUJP == nil then bUJP = h.UseJumpPower end
end

local function syncSpeed(force)
	local h = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
	if not h then return end
	capStats(h)
	local tgt = S.MoveBoost and S.SpeedVal or ((bWS and bWS > 0) and bWS or 16)
	if force or math.abs(h.WalkSpeed - tgt) > 0.05 then pcall(function() h.WalkSpeed = tgt end) end
end

local function syncJump(force)
	local ch = LP.Character
	local h = ch and ch:FindFirstChildOfClass("Humanoid")
	if not ch or not h then return end
	capStats(h)
	local ok, sz = pcall(function() return ch:GetExtentsSize() end)
	local hgt = (ok and sz and sz.Y > 1) and sz.Y or math.max(5, (h.HipHeight or 2) * 3)
	local jh = math.clamp(hgt * 3, 12, 75)
	local g = workspace.Gravity > 0 and workspace.Gravity or 196.2
	local jp = math.clamp(math.sqrt(2 * g * jh), 45, 175)
	pcall(function()
		if S.MoveBoost then
			if h.UseJumpPower then
				if force or math.abs((h.JumpPower or 0) - jp) > 1 then h.JumpPower = jp end
			else
				if h.JumpHeight ~= nil and (force or math.abs(h.JumpHeight - jh) > 0.5) then h.JumpHeight = jh end
			end
		else
			if bUJP ~= nil and h.UseJumpPower ~= bUJP then h.UseJumpPower = bUJP end
			if h.UseJumpPower then
				if bJP and math.abs((h.JumpPower or 0) - bJP) > 0.5 then h.JumpPower = bJP end
			else
				local restoreJH = (type(bJH) == "number" and bJH > 0) and bJH or 7.2
				if h.JumpHeight ~= nil and math.abs(h.JumpHeight - restoreJH) > 0.1 then h.JumpHeight = restoreJH end
			end
		end
	end)
end

local function syncFov(force)
	local c = cam()
	if not c then return end
	if bFOV == nil and type(c.FieldOfView) == "number" and c.FieldOfView > 0 and c.FieldOfView ~= 120 then bFOV = c.FieldOfView end
	local baseFov = (type(bFOV) == "number" and bFOV > 0) and bFOV or 70
	local tgt = S.FovEnabled and (S.FOV or 120) or baseFov
	if force or math.abs(c.FieldOfView - tgt) > 0.05 then pcall(function() c.FieldOfView = tgt end) end
end

local function applyNoRecoil(c)
	if not S.NoRecoil or not c then lastCamLook = nil; return end
	local curLook = c.CFrame.LookVector
	if lastCamLook and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
		local dot = math.clamp(lastCamLook:Dot(curLook), -1, 1)
		local angleDeg = math.deg(math.acos(dot))
		if angleDeg > 0.12 and angleDeg < 15 then
			local stabilizedLook = curLook:Lerp(lastCamLook, aimActive and 0.35 or 0.65).Unit
			c.CFrame = CFrame.lookAt(c.CFrame.Position, c.CFrame.Position + stabilizedLook)
			curLook = c.CFrame.LookVector
		end
	end
	lastCamLook = curLook
end

trackC(LP.CharacterAdded:Connect(function(ch)
	bWS, bJP, bJH, bUJP, bFOV, lastCamLook = nil, nil, nil, nil, nil, nil
	local h = ch:FindFirstChildOfClass("Humanoid") or ch:WaitForChild("Humanoid", 5)
	if h then task.wait(0.2); capStats(h); syncSpeed(true); syncJump(true); syncFov() end
end))

local SG = Instance.new("ScreenGui")
SG.Name = "XV7_Unified_UI"; SG.ResetOnSpawn = false; SG.DisplayOrder = 999; SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; SG.Parent = GP; trackG(SG)

local EspHolder = Instance.new("ScreenGui")
EspHolder.Name = "XV7_ESP_Holder"; EspHolder.ResetOnSpawn = false; EspHolder.DisplayOrder = 998; EspHolder.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; EspHolder.Parent = GP; trackG(EspHolder)

local radInit = getAimRadiusPx()
local FOVC = Instance.new("Frame")
FOVC.Name = "FOVCircle"; FOVC.AnchorPoint = Vector2.new(0.5, 0.5); FOVC.Position = UDim2.new(0.5, 0, 0.5, 0); FOVC.Size = UDim2.new(0, radInit * 2, 0, radInit * 2); FOVC.BackgroundTransparency = 1; FOVC.Visible = false; FOVC.ZIndex = 2; FOVC.Parent = SG
Instance.new("UICorner", FOVC).CornerRadius = UDim.new(1, 0)
local FOVS = Instance.new("UIStroke"); FOVS.Color = Color3.fromRGB(142, 92, 232); FOVS.Thickness = 1.5; FOVS.Transparency = 0.25; FOVS.Parent = FOVC

local espBBs, espHls = {}, {}
local function hpCol(r)
	r = math.clamp(r, 0, 1)
	if r > 0.5 then return Color3.fromRGB(250, 204, 21):Lerp(Color3.fromRGB(74, 222, 128), (r - 0.5) * 2) end
	return Color3.fromRGB(248, 113, 113):Lerp(Color3.fromRGB(250, 204, 21), r * 2)
end

local function buildBillboard(key, nameText)
	local ok, res = pcall(function()
		local bb = Instance.new("BillboardGui")
		bb.Name = "XV7_BB_" .. key; bb.Size = UDim2.new(0, 150, 0, 28); bb.StudsOffsetWorldSpace = Vector3.new(0, 2.3, 0); bb.AlwaysOnTop = true; bb.MaxDistance = 550; bb.Parent = EspHolder
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 0, 16); lbl.BackgroundTransparency = 1; lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 12; lbl.TextStrokeTransparency = 0.2; lbl.TextColor3 = Color3.fromRGB(226, 229, 234); lbl.Text = nameText; lbl.Parent = bb
		local bg = Instance.new("Frame")
		bg.Size = UDim2.new(0, 72, 0, 5); bg.Position = UDim2.new(0.5, -36, 0, 18); bg.BackgroundColor3 = Color3.fromRGB(26, 29, 34); bg.BackgroundTransparency = 0.2; bg.BorderSizePixel = 0; bg.Parent = bb
		Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)
		local fl = Instance.new("Frame")
		fl.Size = UDim2.new(1, 0, 1, 0); fl.BackgroundColor3 = Color3.fromRGB(74, 222, 128); fl.BorderSizePixel = 0; fl.Parent = bg
		Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)
		return {Gui = bb, Label = lbl, HPBg = bg, HPFill = fl}
	end)
	return ok and res or nil
end

local function updESP()
	local myR = LP.Character and (LP.Character:FindFirstChild("HumanoidRootPart") or LP.Character:FindFirstChild("Head"))
	local act = {}
	for _, pl in ipairs(Players:GetPlayers()) do
		if pl ~= LP and pl.Character then
			local k = "P_" .. tostring(pl.UserId); act[k] = true
			local hum = pl.Character:FindFirstChildOfClass("Humanoid")
			local head = pl.Character:FindFirstChild("Head")
			local root = pl.Character:FindFirstChild("HumanoidRootPart") or head or pl.Character:FindFirstChildWhichIsA("BasePart")
			local adornee = (head and head:IsA("BasePart")) and head or root
			local item = espBBs[k]
			if not item or not item.Gui or not item.Gui.Parent then item = buildBillboard(k, pl.DisplayName); if item then espBBs[k] = item end end
			local hl = espHls[k]
			if not hl then
				local okH, iH = pcall(function() return Instance.new("Highlight") end)
				if okH and iH then hl = iH; pcall(function() hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end); hl.FillColor = Color3.fromRGB(122, 74, 212); hl.OutlineColor = Color3.fromRGB(218, 221, 226); hl.FillTransparency = 0.65; hl.OutlineTransparency = 0.1; espHls[k] = hl end
			end
			if item then
				if S.ESP and hum and hum.Health > 0 and adornee and root then
					local dist = myR and math.floor((myR.Position - root.Position).Magnitude) or 0
					item.Gui.Adornee = adornee; item.Gui.Enabled = true; item.Label.Text = string.format("%s [%d]", pl.DisplayName, dist)
					local mhp = (hum.MaxHealth and hum.MaxHealth > 0) and hum.MaxHealth or 100
					local r = math.clamp(hum.Health / mhp, 0, 1)
					item.HPFill.Size = UDim2.new(r, 0, 1, 0); item.HPFill.BackgroundColor3 = hpCol(r)
				else
					item.Gui.Enabled = false
				end
			end
			if hl then
				if S.ESP and hum and hum.Health > 0 and root then pcall(function() hl.Adornee = pl.Character; hl.Parent = EspHolder; hl.Enabled = true end)
				else pcall(function() hl.Enabled = false end) end
			end
		end
	end
	for k, v in pairs(espBBs) do if not act[k] then pcall(function() if v.Gui then v.Gui:Destroy() end end); espBBs[k] = nil end end
	for k, v in pairs(espHls) do if not act[k] then pcall(function() v:Destroy() end); espHls[k] = nil end end
end

local MF = Instance.new("Frame")
MF.Name = "XV7_MainFrame"; MF.Size = UDim2.new(0, 228, 0, 372); MF.Position = UDim2.new(0.5, -114, 0.5, -186); MF.BackgroundColor3 = Color3.fromRGB(12, 14, 17); MF.BorderSizePixel = 0; MF.Active = true; MF.ZIndex = 10; MF.Parent = SG
Instance.new("UICorner", MF).CornerRadius = UDim.new(0, 11)
local MS = Instance.new("UIStroke"); MS.Color = Color3.fromRGB(61, 66, 74); MS.Thickness = 1.3; MS.Parent = MF

local function makeLabel(size, pos, text, col, font, tSize, z)
	local l = Instance.new("TextLabel")
	l.Size = size; l.Position = pos; l.BackgroundTransparency = 1; l.Text = text; l.TextColor3 = col; l.Font = font; l.TextSize = tSize; l.TextXAlignment = Enum.TextXAlignment.Left; l.ZIndex = z; l.Parent = MF
	return l
end

makeLabel(UDim2.new(1, -24, 0, 20), UDim2.new(0, 12, 0, 8), "XV7", Color3.fromRGB(232, 234, 238), Enum.Font.GothamBlack, 18, 12)
makeLabel(UDim2.new(1, -24, 0, 14), UDim2.new(0, 12, 0, 27), T("rights"), Color3.fromRGB(156, 161, 169), Enum.Font.GothamMedium, 11, 12)

local function makeRowButton(yPos, height, labelText)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -20, 0, height); b.Position = UDim2.new(0, 10, 0, yPos); b.BackgroundColor3 = Color3.fromRGB(29, 33, 38); b.Text = labelText; b.TextColor3 = Color3.fromRGB(228, 230, 235); b.Font = Enum.Font.GothamBold; b.TextSize = 11; b.AutoButtonColor = false; b.BorderSizePixel = 0; b.ZIndex = 13; b.Parent = MF
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	local st = Instance.new("UIStroke"); st.Color = Color3.fromRGB(58, 63, 71); st.Thickness = 1; st.Parent = b
	return b, st
end

local BtnAim, StrokeAim = makeRowButton(45, 28, "AIM LOCK")
local BtnPower, StrokePower = makeRowButton(78, 28, "AIM POWER: STRONG")
local BtnRecoil, StrokeRecoil = makeRowButton(111, 28, "NO RECOIL")
local BtnEsp, StrokeEsp = makeRowButton(144, 28, "ESP")
local BtnMove, StrokeMove = makeRowButton(177, 28, "SPEED + JUMP")
local BtnFov, StrokeFov = makeRowButton(210, 28, "FOV: 120")
local BtnHide = makeRowButton(243, 29, "HIDE MENU")
BtnHide.BackgroundColor3 = Color3.fromRGB(32, 36, 42)

makeLabel(UDim2.new(0, 75, 0, 22), UDim2.new(0, 12, 0, 277), "Hide key:", Color3.fromRGB(214, 217, 223), Enum.Font.GothamMedium, 11, 12)

local HideKeyPill = Instance.new("TextButton")
HideKeyPill.Size = UDim2.new(0, 82, 0, 22); HideKeyPill.Position = UDim2.new(1, -92, 0, 277); HideKeyPill.BackgroundColor3 = Color3.fromRGB(29, 33, 38); HideKeyPill.Text = "Right Shift"; HideKeyPill.TextColor3 = Color3.fromRGB(228, 230, 235); HideKeyPill.Font = Enum.Font.GothamMedium; HideKeyPill.TextSize = 11; HideKeyPill.BorderSizePixel = 0; HideKeyPill.ZIndex = 13; HideKeyPill.Parent = MF
Instance.new("UICorner", HideKeyPill).CornerRadius = UDim.new(0, 6)
local hkStroke = Instance.new("UIStroke"); hkStroke.Color = Color3.fromRGB(58, 63, 71); hkStroke.Thickness = 1; hkStroke.Parent = HideKeyPill

local StatusLine1 = makeLabel(UDim2.new(1, -56, 0, 14), UDim2.new(0, 12, 0, 303), "Rec: OFF | Aim: OFF", Color3.fromRGB(210, 213, 219), Enum.Font.GothamMedium, 11, 12)
local StatusLine2 = makeLabel(UDim2.new(1, -56, 0, 14), UDim2.new(0, 12, 0, 317), "ESP: OFF | Wall: ON", Color3.fromRGB(210, 213, 219), Enum.Font.GothamMedium, 11, 12)
local SliderLbl = makeLabel(UDim2.new(1, -56, 0, 14), UDim2.new(0, 12, 0, 331), "Aim FOV: " .. tostring(S.RangePct) .. "% | FOV: " .. tostring(S.FOV), Color3.fromRGB(210, 213, 219), Enum.Font.GothamMedium, 11, 12)

local SliderTrack = Instance.new("TextButton")
SliderTrack.Size = UDim2.new(1, -60, 0, 9); SliderTrack.Position = UDim2.new(0, 12, 0, 352); SliderTrack.BackgroundColor3 = Color3.fromRGB(36, 40, 47); SliderTrack.Text = ""; SliderTrack.AutoButtonColor = false; SliderTrack.BorderSizePixel = 0; SliderTrack.ZIndex = 13; SliderTrack.Parent = MF
Instance.new("UICorner", SliderTrack).CornerRadius = UDim.new(1, 0)

local SliderFill = Instance.new("Frame")
SliderFill.Size = UDim2.new(S.RangePct / 100, 0, 1, 0); SliderFill.BackgroundColor3 = Color3.fromRGB(122, 74, 212); SliderFill.BorderSizePixel = 0; SliderFill.ZIndex = 14; SliderFill.Parent = SliderTrack
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

local SliderThumb = Instance.new("Frame")
SliderThumb.Size = UDim2.new(0, 13, 0, 13); SliderThumb.AnchorPoint = Vector2.new(0.5, 0.5); SliderThumb.Position = UDim2.new(S.RangePct / 100, 0, 0.5, 0); SliderThumb.BackgroundColor3 = Color3.fromRGB(230, 232, 236); SliderThumb.BorderSizePixel = 0; SliderThumb.ZIndex = 15; SliderThumb.Parent = SliderTrack
Instance.new("UICorner", SliderThumb).CornerRadius = UDim.new(0, 4)

local ReopenCircle = Instance.new("TextButton")
ReopenCircle.Name = "XV7_ReopenCircle"; ReopenCircle.Size = UDim2.new(0, 34, 0, 34); ReopenCircle.Position = UDim2.new(1, -40, 1, -40); ReopenCircle.BackgroundColor3 = Color3.fromRGB(230, 232, 236); ReopenCircle.Text = "XV7"; ReopenCircle.TextColor3 = Color3.fromRGB(22, 25, 30); ReopenCircle.Font = Enum.Font.GothamBold; ReopenCircle.TextSize = 9; ReopenCircle.BorderSizePixel = 0; ReopenCircle.ZIndex = 20; ReopenCircle.Parent = MF
Instance.new("UICorner", ReopenCircle).CornerRadius = UDim.new(1, 0)

local FloatingCircle = Instance.new("TextButton")
FloatingCircle.Name = "XV7_Floating_Circle"; FloatingCircle.Size = UDim2.new(0, 40, 0, 40); FloatingCircle.Position = UDim2.new(0.05, 0, 0.25, 0); FloatingCircle.BackgroundColor3 = Color3.fromRGB(22, 25, 30); FloatingCircle.Text = "XV7"; FloatingCircle.TextColor3 = Color3.fromRGB(230, 232, 236); FloatingCircle.Font = Enum.Font.GothamBold; FloatingCircle.TextSize = 10; FloatingCircle.Visible = false; FloatingCircle.Active = true; FloatingCircle.BorderSizePixel = 0; FloatingCircle.ZIndex = 25; FloatingCircle.Parent = SG
Instance.new("UICorner", FloatingCircle).CornerRadius = UDim.new(1, 0)
makeDrag(FloatingCircle)
local fcStroke = Instance.new("UIStroke"); fcStroke.Color = Color3.fromRGB(122, 74, 212); fcStroke.Thickness = 1.5; fcStroke.Parent = FloatingCircle
makeDrag(MF)

local function setBtnState(btn, st, active, onText, offText)
	btn.Text = active and onText or offText
	btn.BackgroundColor3 = active and Color3.fromRGB(54, 34, 82) or Color3.fromRGB(29, 33, 38)
	st.Color = active and Color3.fromRGB(122, 74, 212) or Color3.fromRGB(58, 63, 71)
end

local function refreshVisuals()
	local r = getAimRadiusPx()
	FOVC.Size = UDim2.new(0, r * 2, 0, r * 2); FOVC.Visible = (aimActive and not aimTampered)
	if aimTampered then
		BtnAim.Text = T("aimLockD"); BtnAim.BackgroundColor3 = Color3.fromRGB(68, 22, 28); StrokeAim.Color = Color3.fromRGB(248, 113, 113)
	else
		setBtnState(BtnAim, StrokeAim, aimActive, "AIM LOCK [ON]", "AIM LOCK")
	end
	local isStrong = (S.AimStrength ~= "WEAK")
	BtnPower.Text = isStrong and "AIM POWER: STRONG (قوي)" or "AIM POWER: WEAK (ضعيف)"
	BtnPower.BackgroundColor3 = isStrong and Color3.fromRGB(54, 34, 82) or Color3.fromRGB(36, 40, 48)
	StrokePower.Color = isStrong and Color3.fromRGB(122, 74, 212) or Color3.fromRGB(95, 102, 115)
	setBtnState(BtnRecoil, StrokeRecoil, S.NoRecoil, "NO RECOIL [ON]", "NO RECOIL")
	setBtnState(BtnEsp, StrokeEsp, S.ESP, "ESP [ON]", "ESP")
	setBtnState(BtnMove, StrokeMove, S.MoveBoost, "SPEED + JUMP [ON]", "SPEED + JUMP")
	setBtnState(BtnFov, StrokeFov, S.FovEnabled, "FOV: " .. tostring(S.FOV) .. " [ON]", "FOV: " .. tostring(S.FOV))
	StatusLine1.Text = string.format("Rec: %s | Aim: %s (%s)", S.NoRecoil and "ON" or "OFF", aimActive and "ON" or "OFF", isStrong and "STRONG" or "WEAK")
	StatusLine2.Text = string.format("ESP: %s | Wall: %s", S.ESP and "ON" or "OFF", S.WallCheck and "ON" or "OFF")
	SliderLbl.Text = "Aim FOV: " .. tostring(S.RangePct) .. "% | FOV: " .. tostring(S.FovEnabled and S.FOV or (bFOV or 70))
	local pctNorm = math.clamp(S.RangePct / 100, 0, 1)
	SliderFill.Size = UDim2.new(pctNorm, 0, 1, 0); SliderThumb.Position = UDim2.new(pctNorm, 0, 0.5, 0)
end

local function lockAimForSession() aimTampered, aimActive, S.AimLock, FOVC.Visible = true, false, false, false; refreshVisuals() end
local function setAimState(enabled)
	if aimTampered or not isAimIntegrityValid(FOVC) then lockAimForSession(); return end
	aimActive = (enabled == true); S.AimLock = aimActive; refreshVisuals()
end
local function setSliderPct(val) S.RangePct = math.clamp(math.floor(tonumber(val) or S.RangePct), 0, 100); refreshVisuals() end

local draggingSlider = false
trackC(SliderTrack.InputBegan:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = true
		setSliderPct(math.clamp((inp.Position.X - SliderTrack.AbsolutePosition.X) / math.max(1, SliderTrack.AbsoluteSize.X), 0, 1) * 100)
	end
end))
trackC(UIS.InputEnded:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then draggingSlider = false end
end))
trackC(UIS.InputChanged:Connect(function(inp)
	if draggingSlider and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType.Touch) then
		setSliderPct(math.clamp((inp.Position.X - SliderTrack.AbsolutePosition.X) / math.max(1, SliderTrack.AbsoluteSize.X), 0, 1) * 100)
	end
end))

local function bindClick(btn, fn)
	local lastT = 0
	local function wrapped()
		local now = os.clock()
		if (now - lastT) < 0.08 then return end
		lastT = now; pcall(fn)
	end
	trackC(btn.MouseButton1Click:Connect(wrapped)); trackC(btn.Activated:Connect(wrapped))
end

bindClick(BtnAim, function() if aimTampered then lockAimForSession() else setAimState(not aimActive) end end)
bindClick(BtnPower, function() S.AimStrength = (S.AimStrength == "WEAK") and "STRONG" or "WEAK"; refreshVisuals() end)
bindClick(BtnRecoil, function() S.NoRecoil = not S.NoRecoil; lastCamLook = nil; refreshVisuals() end)
bindClick(BtnEsp, function() S.ESP = not S.ESP; refreshVisuals() end)
bindClick(BtnMove, function() S.MoveBoost = not S.MoveBoost; syncSpeed(true); syncJump(true); refreshVisuals() end)
bindClick(BtnFov, function() S.FOV = 120; S.FovEnabled = not S.FovEnabled; syncFov(true); refreshVisuals() end)

local function toggleMenuVisibility() local nextVis = not MF.Visible; MF.Visible = nextVis; FloatingCircle.Visible = not nextVis end
for _, b in ipairs({BtnHide, ReopenCircle, FloatingCircle, HideKeyPill}) do bindClick(b, toggleMenuVisibility) end
trackC(UIS.InputBegan:Connect(function(inp, gpe)
	if not gpe and (inp.KeyCode == Enum.KeyCode.RightShift or inp.KeyCode == Enum.KeyCode.Insert) then toggleMenuVisibility() end
end))

local function isTargetVisible(cameraObj, targetPart, targetChar)
	if not S.WallCheck then return true end
	local origin, dir = cameraObj.CFrame.Position, targetPart.Position - cameraObj.CFrame.Position
	if dir.Magnitude <= 0.01 then return true end
	local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude
	local ignoreList = {}; if LP.Character then table.insert(ignoreList, LP.Character) end; if targetChar then table.insert(ignoreList, targetChar) end
	params.FilterDescendantsInstances = ignoreList; params.IgnoreWater = true
	local res = workspace:Raycast(origin, dir, params)
	return (not res) or (res.Instance and res.Instance:IsDescendantOf(targetChar))
end

local function closestHead()
	local c = cam(); if not c then return nil end
	local best, bestD = nil, getAimRadiusPx()
	local ctr = Vector2.new(c.ViewportSize.X / 2, c.ViewportSize.Y / 2)
	for _, pl in ipairs(Players:GetPlayers()) do
		if pl ~= LP and pl.Character then
			local hd, hm = pl.Character:FindFirstChild("Head"), pl.Character:FindFirstChildOfClass("Humanoid")
			if hd and hm and hm.Health > 0 then
				local sp, on = c:WorldToViewportPoint(hd.Position)
				if on and sp.Z > 0 then
					local d = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
					if d <= bestD and isTargetVisible(c, hd, pl.Character) then bestD, best = d, hd end
				end
			end
		end
	end
	return best
end

refreshVisuals()
trackC(RunService.RenderStepped:Connect(function()
	local c = cam()
	syncFov(); syncSpeed(false); syncJump(false); updESP()
	if aimTampered or not isAimIntegrityValid(FOVC) or S.AimLock ~= aimActive then lockAimForSession(); return end
	if aimActive and c then
		local tg = closestHead()
		if tg then c.CFrame = c.CFrame:Lerp(CFrame.new(c.CFrame.Position, tg.Position), getAimLerpAlpha()) end
	end
	applyNoRecoil(c)
end))
