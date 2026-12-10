-- by XV7 عم Arabspin
local Plrs,RS,UIS,CG,HS=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("CoreGui"),game:GetService("HttpService")
local function callOk(v)local t=type(v);if t=="function"then return true end;if t=="userdata"then local mt=getmetatable(v);return mt and rawget(mt,"__call")~=nil end;return false end
local function envBad()local okP=pcall(function()return Plrs.GetPlayers(Plrs)end);local okE=pcall(function()return HS:JSONEncode({ok=true})end);local okD,d=pcall(function()return HS:JSONDecode('{"ok":true}')end);if not(callOk(Plrs.GetPlayers)or okP)then return true end;if not((callOk(HS.JSONEncode)or okE)and(callOk(HS.JSONDecode)or okD))then return true end;if okD and type(d)=="table"and d.ok==true then return false end;return not(okP and okE and okD)end
if envBad()then return end
local function bxor(a,b)a,b=a%4294967296,b%4294967296;local r,bv=0,1;for _=1,32 do if a==0 and b==0 then break end;local ba,bb=a%2,b%2;if ba~=bb then r=r+bv end;a,b,bv=(a-ba)/2,(b-bb)/2,bv*2 end;return r end
local function xcrypt(tbl,sd)if type(tbl)~="table"then return""end;local sv,o=(sd or 73)%251,table.create(#tbl);for i=1,#tbl do local k=((sv+((i*29)%251)+(((i%6)*19)%251))%251)+1;o[i]=string.char(bxor(tbl[i]%256,k))end;local s=table.concat(o);table.clear(o);return s end
local function enc(str,sd)local t,sv={},(sd or 73)%251;for i=1,#str do local k=((sv+((i*29)%251)+(((i%6)*19)%251))%251)+1;t[i]=bxor(string.byte(str,i),k)end;return t end
local RLM,LRM="\226\128\143","\226\128\142"
local TAG=RLM..LRM.."XV7"..LRM.." "..RLM.."عم"..LRM.." "..LRM.."Arabspin"..LRM
local STR={r={enc(RLM.."حقوق "..TAG,127),127},l={enc("AIMBOT LOCKED",211),211}}
local function T(k)local e=STR[k];return e and xcrypt(e[1],e[2])or""end
local LP=Plrs.LocalPlayer;if not LP then local t0=os.clock();while not Plrs.LocalPlayer and(os.clock()-t0)<15 do task.wait(0.05)end;LP=Plrs.LocalPlayer end;if not LP then return end
local function guiP()if type(gethui)=="function"then local ok,h=pcall(gethui);if ok and typeof(h)=="Instance"then return h end end;local okC,cg=pcall(function()return CG end);if okC and typeof(cg)=="Instance"and pcall(function()local f=Instance.new("Frame");f.Parent=cg;f:Destroy()end)then return cg end;local okP,pg=pcall(function()return LP:FindFirstChildOfClass("PlayerGui")or LP:WaitForChild("PlayerGui",8)end);return(okP and typeof(pg)=="Instance")and pg or nil end
local GP=guiP();if not GP then return end
local conns={};local function tc(c)if c then table.insert(conns,c)end;return c end
local function drag(fr)local dg,ai,ds,fs=false,nil,nil,nil;local function bg(inp)if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then dg,ai,ds,fs=true,inp,inp.Position,fr.Position end end;fr.Active=true;tc(fr.InputBegan:Connect(bg));for _,ch in ipairs(fr:GetChildren())do if ch:IsA("Frame")or ch:IsA("TextLabel")or ch:IsA("ImageLabel")then tc(ch.InputBegan:Connect(bg))end end;tc(UIS.InputChanged:Connect(function(inp)if dg and ds and fs and((inp.UserInputType==Enum.UserInputType.MouseMovement)or(inp.UserInputType==Enum.UserInputType.Touch and inp==ai))then local d=inp.Position-ds;fr.Position=UDim2.new(fs.X.Scale,fs.X.Offset+d.X,fs.Y.Scale,fs.Y.Offset+d.Y)end end));tc(UIS.InputEnded:Connect(function(inp)if inp==ai or inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then dg,ai=false,nil end end))end
for _,n in ipairs({"XV7_Key_UI","XV7_Unified_UI","XV7_ESP_Holder","XV7_HL_Holder"})do local g=GP:FindFirstChild(n);if g then pcall(function()g:Destroy()end)end end
local aimOn,aimBad,lastLook,curTarget=false,false,nil,nil
local S={AimBot=false,AimStrength="STRONG",NoRecoil=false,WallCheck=false,ESP=false,MoveBoost=false,FovEnabled=false,RangePct=69,FOV=120,SpeedVal=35}
local bWS,bJP,bJH,bUJP,bFOV=nil,nil,nil,nil,nil
local function cam()return workspace.CurrentCamera end
local function isStrongAim()return S.AimStrength~="WEAK"end
local function wallActive()return not isStrongAim()and(S.WallCheck~=false)end
local function radPx()return math.clamp(math.floor(15+(S.RangePct/100)*185),15,200)end
local function lerpA()local p=math.clamp((S.RangePct or 0)/100,0,1);return not isStrongAim()and math.clamp(0.08+p*0.14,0.08,0.22)or math.clamp(0.80+p*0.20,0.80,1.0)end
local function aimOk(fc)return type(S.RangePct)=="number"and S.RangePct>=0 and S.RangePct<=100 and not(fc and fc.Parent==nil)end
local function capSt(h)if not h then return end;if not bWS and type(h.WalkSpeed)=="number"and h.WalkSpeed>0 then bWS=h.WalkSpeed end;if bJP==nil and h.JumpPower~=nil then bJP=h.JumpPower end;if bJH==nil and h.JumpHeight~=nil then bJH=h.JumpHeight end;if bUJP==nil then bUJP=h.UseJumpPower end end
local function syncSpd(f)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if not h then return end;capSt(h);local t=S.MoveBoost and S.SpeedVal or((bWS and bWS>0)and bWS or 16);if f or math.abs(h.WalkSpeed-t)>0.05 then pcall(function()h.WalkSpeed=t end)end end
local function syncJmp(f)
	local ch=LP.Character;local h=ch and ch:FindFirstChildOfClass("Humanoid");if not ch or not h then return end;capSt(h)
	local ok,sz=pcall(function()return ch:GetExtentsSize()end);local hgt=(ok and sz and sz.Y>1)and sz.Y or math.max(5,(h.HipHeight or 2)*3)
	local jh=math.clamp(hgt*3,12,75);local g=workspace.Gravity>0 and workspace.Gravity or 196.2;local jp=math.clamp(math.sqrt(2*g*jh),45,175)
	pcall(function()
		if S.MoveBoost then
			if h.UseJumpPower then if f or math.abs((h.JumpPower or 0)-jp)>1 then h.JumpPower=jp end
			elseif h.JumpHeight~=nil and(f or math.abs(h.JumpHeight-jh)>0.5)then h.JumpHeight=jh end
		else
			if bUJP~=nil and h.UseJumpPower~=bUJP then h.UseJumpPower=bUJP end
			if h.UseJumpPower then if bJP and math.abs((h.JumpPower or 0)-bJP)>0.5 then h.JumpPower=bJP end
			else local rj=(type(bJH)=="number"and bJH>0)and bJH or 7.2;if h.JumpHeight~=nil and math.abs(h.JumpHeight-rj)>0.1 then h.JumpHeight=rj end end
		end
	end)
end
local function syncFov(f)local c=cam();if not c then return end;if not bFOV and type(c.FieldOfView)=="number"and c.FieldOfView>0 and c.FieldOfView~=120 then bFOV=c.FieldOfView end;local bf=(type(bFOV)=="number"and bFOV>0)and bFOV or 70;local t=S.FovEnabled and(S.FOV or 120)or bf;if f or math.abs(c.FieldOfView-t)>0.05 then pcall(function()c.FieldOfView=t end)end end
local function noRec(c)if not S.NoRecoil or not c then lastLook=nil;return end;local lk=c.CFrame.LookVector;if lastLook and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)then local ang=math.deg(math.acos(math.clamp(lastLook:Dot(lk),-1,1)));if ang>0.12 and ang<15 then lk=lk:Lerp(lastLook,aimOn and 0.35 or 0.65).Unit;c.CFrame=CFrame.lookAt(c.CFrame.Position,c.CFrame.Position+lk) end end;lastLook=lk end
tc(LP.CharacterAdded:Connect(function(ch)bWS,bJP,bJH,bUJP,bFOV,lastLook=nil,nil,nil,nil,nil,nil;local h=ch:FindFirstChildOfClass("Humanoid")or ch:WaitForChild("Humanoid",5);if h then task.wait(0.2);capSt(h);syncSpd(true);syncJmp(true);syncFov()end end))
local SG=Instance.new("ScreenGui");SG.Name="XV7_Unified_UI";SG.ResetOnSpawn=false;SG.DisplayOrder=999;SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;SG.Parent=GP
local EspH=Instance.new("ScreenGui");EspH.Name="XV7_ESP_Holder";EspH.ResetOnSpawn=false;EspH.DisplayOrder=998;EspH.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;EspH.Parent=GP
local HlH=Instance.new("Folder");HlH.Name="XV7_HL_Holder";HlH.Parent=GP
local FOVC=Instance.new("Frame");FOVC.Name="FOVCircle";FOVC.AnchorPoint=Vector2.new(0.5,0.5);FOVC.Position=UDim2.new(0.5,0,0.5,0);FOVC.Size=UDim2.new(0,radPx()*2,0,radPx()*2);FOVC.BackgroundTransparency=1;FOVC.Visible=false;FOVC.ZIndex=2;FOVC.Parent=SG;Instance.new("UICorner",FOVC).CornerRadius=UDim.new(1,0)
local FOVS=Instance.new("UIStroke");FOVS.Color=Color3.fromRGB(142,92,232);FOVS.Thickness=1.5;FOVS.Transparency=0.25;FOVS.Parent=FOVC
local bbs,hls={},{}
local function hpC(r)r=math.clamp(r,0,1);return r>0.5 and Color3.fromRGB(250,204,21):Lerp(Color3.fromRGB(74,222,128),(r-0.5)*2)or Color3.fromRGB(248,113,113):Lerp(Color3.fromRGB(250,204,21),r*2)end
local function mkBB(k,nt)local ok,res=pcall(function()local bb=Instance.new("BillboardGui");bb.Name="XV7_BB_"..k;bb.Size=UDim2.new(0,150,0,28);bb.StudsOffset=Vector3.new(0,2.4,0);bb.AlwaysOnTop=true;bb.MaxDistance=600;bb.Enabled=false;bb.Parent=EspH;local l=Instance.new("TextLabel");l.Size=UDim2.new(1,0,0,16);l.BackgroundTransparency=1;l.Font=Enum.Font.GothamBold;l.TextSize=12;l.TextStrokeTransparency=0.2;l.TextColor3=Color3.fromRGB(226,229,234);l.Text=nt;l.Parent=bb;local bg=Instance.new("Frame");bg.Size=UDim2.new(0,72,0,5);bg.Position=UDim2.new(0.5,-36,0,18);bg.BackgroundColor3=Color3.fromRGB(26,29,34);bg.BackgroundTransparency=0.2;bg.BorderSizePixel=0;bg.Parent=bb;Instance.new("UICorner",bg).CornerRadius=UDim.new(1,0);local fl=Instance.new("Frame");fl.Size=UDim2.new(1,0,1,0);fl.BackgroundColor3=Color3.fromRGB(74,222,128);fl.BorderSizePixel=0;fl.Parent=bg;Instance.new("UICorner",fl).CornerRadius=UDim.new(1,0);return{Gui=bb,Label=l,HPFill=fl}end);return ok and res or nil end
local function mkHL(k,ch)local ok,hl=pcall(function()local h=Instance.new("Highlight");h.Name="XV7_HL_"..k;h.FillColor=Color3.fromRGB(122,74,212);h.OutlineColor=Color3.fromRGB(218,221,226);h.FillTransparency=0.65;h.OutlineTransparency=0.1;h.Adornee=ch;h.Enabled=false;h.Parent=HlH;pcall(function()h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop end);return h end);return ok and hl or nil end
local function clearESPItem(k)if bbs[k]then pcall(function()if bbs[k].Gui then bbs[k].Gui:Destroy()end end);bbs[k]=nil end;if hls[k]then pcall(function()hls[k]:Destroy()end);hls[k]=nil end end
local function applyPlayerESP(pl,myR,seen)
	local k="P_"..tostring(pl.UserId);seen[k]=true;local ch=pl.Character;local hum=ch and ch:FindFirstChildOfClass("Humanoid");local hd=ch and ch:FindFirstChild("Head");local rt=ch and(ch:FindFirstChild("HumanoidRootPart")or hd or ch:FindFirstChildWhichIsA("BasePart"));local ad=(hd and hd:IsA("BasePart"))and hd or rt;local locked=aimOn and curTarget and ch and curTarget:IsDescendantOf(ch);local alive=S.ESP and ch and hum and hum.Health>0 and ad and rt
	if alive then
		local it=bbs[k];if not it or not it.Gui or not it.Gui.Parent then it=mkBB(k,pl.DisplayName);bbs[k]=it end;local hl=hls[k];if not hl or not hl.Parent then hl=mkHL(k,ch);hls[k]=hl end
		if it then local d=myR and math.floor((myR.Position-rt.Position).Magnitude)or 0;it.Gui.Parent=EspH;it.Gui.Adornee=ad;it.Gui.Enabled=true;it.Label.Text=string.format("%s [%d]%s",pl.DisplayName,d,locked and" *"or"");it.Label.TextColor3=locked and Color3.fromRGB(216,180,254)or Color3.fromRGB(226,229,234);local mhp=(hum.MaxHealth and hum.MaxHealth>0)and hum.MaxHealth or 100;local r=math.clamp(hum.Health/mhp,0,1);it.HPFill.Size=UDim2.new(r,0,1,0);it.HPFill.BackgroundColor3=hpC(r)end
		if hl then pcall(function()hl.Parent=HlH;hl.Adornee=ch;hl.Enabled=true;pcall(function()hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop end);hl.FillColor=locked and Color3.fromRGB(168,85,247)or Color3.fromRGB(122,74,212);hl.FillTransparency=locked and 0.45 or 0.65 end)end
	else
		if bbs[k]and bbs[k].Gui then pcall(function()bbs[k].Gui.Enabled=false end)end;if hls[k]then pcall(function()hls[k].Enabled=false end)end
	end
end
local function updESP()local myR=LP.Character and(LP.Character:FindFirstChild("HumanoidRootPart")or LP.Character:FindFirstChild("Head"));local seen={};for _,pl in ipairs(Plrs:GetPlayers())do if pl~=LP then applyPlayerESP(pl,myR,seen)end end;for k in pairs(bbs)do if not seen[k]then clearESPItem(k)end end;for k in pairs(hls)do if not seen[k]then clearESPItem(k)end end end
local MF=Instance.new("Frame");MF.Name="XV7_MainFrame";MF.Size=UDim2.new(0,228,0,372);MF.Position=UDim2.new(0.5,-114,0.5,-186);MF.BackgroundColor3=Color3.fromRGB(12,14,17);MF.BorderSizePixel=0;MF.Active=true;MF.ZIndex=10;MF.Parent=SG;Instance.new("UICorner",MF).CornerRadius=UDim.new(0,11)
local MS=Instance.new("UIStroke");MS.Color=Color3.fromRGB(61,66,74);MS.Thickness=1.3;MS.Parent=MF
local function mkLbl(sz,ps,tx,col,fnt,ts,z,al)local l=Instance.new("TextLabel");l.Size=sz;l.Position=ps;l.BackgroundTransparency=1;l.Text=tx;l.TextColor3=col;l.Font=fnt;l.TextSize=ts;l.TextXAlignment=al or Enum.TextXAlignment.Left;l.ZIndex=z;l.Parent=MF;return l end
mkLbl(UDim2.new(1,-24,0,20),UDim2.new(0,12,0,8),TAG,Color3.fromRGB(232,234,238),Enum.Font.GothamBlack,16,12,Enum.TextXAlignment.Right)
mkLbl(UDim2.new(1,-24,0,14),UDim2.new(0,12,0,27),T("r"),Color3.fromRGB(156,161,169),Enum.Font.GothamMedium,11,12,Enum.TextXAlignment.Right)
local function mkBtn(y,h,tx)local b=Instance.new("TextButton");b.Size=UDim2.new(1,-20,0,h);b.Position=UDim2.new(0,10,0,y);b.BackgroundColor3=Color3.fromRGB(29,33,38);b.Text=tx;b.TextColor3=Color3.fromRGB(228,230,235);b.Font=Enum.Font.GothamBold;b.TextSize=11;b.AutoButtonColor=false;b.BorderSizePixel=0;b.ZIndex=13;b.Parent=MF;Instance.new("UICorner",b).CornerRadius=UDim.new(0,6);local st=Instance.new("UIStroke");st.Color=Color3.fromRGB(58,63,71);st.Thickness=1;st.Parent=b;return b,st end
local BtnAim,StAim=mkBtn(45,28,"AIMBOT")
local BtnPower,StPower=mkBtn(78,28,"AIM POWER: STRONG")
local BtnRecoil,StRecoil=mkBtn(111,28,"NO RECOIL")
local BtnEsp,StEsp=mkBtn(144,28,"ESP")
local BtnMove,StMove=mkBtn(177,28,"SPEED + JUMP")
local BtnFov,StFov=mkBtn(210,28,"FOV: 120")
local BtnHide=mkBtn(243,29,"HIDE MENU");BtnHide.BackgroundColor3=Color3.fromRGB(32,36,42)
mkLbl(UDim2.new(0,75,0,22),UDim2.new(0,12,0,277),"Hide key:",Color3.fromRGB(214,217,223),Enum.Font.GothamMedium,11,12)
local HideKeyPill=Instance.new("TextButton");HideKeyPill.Size=UDim2.new(0,82,0,22);HideKeyPill.Position=UDim2.new(1,-92,0,277);HideKeyPill.BackgroundColor3=Color3.fromRGB(29,33,38);HideKeyPill.Text="Right Shift";HideKeyPill.TextColor3=Color3.fromRGB(228,230,235);HideKeyPill.Font=Enum.Font.GothamMedium;HideKeyPill.TextSize=11;HideKeyPill.BorderSizePixel=0;HideKeyPill.ZIndex=13;HideKeyPill.Parent=MF;Instance.new("UICorner",HideKeyPill).CornerRadius=UDim.new(0,6);local hkS=Instance.new("UIStroke");hkS.Color=Color3.fromRGB(58,63,71);hkS.Thickness=1;hkS.Parent=HideKeyPill
local St1=mkLbl(UDim2.new(1,-56,0,14),UDim2.new(0,12,0,303),"Rec: OFF | Bot: OFF",Color3.fromRGB(210,213,219),Enum.Font.GothamMedium,11,12)
local St2=mkLbl(UDim2.new(1,-56,0,14),UDim2.new(0,12,0,317),"ESP: OFF | Wall: OFF",Color3.fromRGB(210,213,219),Enum.Font.GothamMedium,11,12)
local SlLbl=mkLbl(UDim2.new(1,-56,0,14),UDim2.new(0,12,0,331),"Aim FOV: 69% | FOV: 120",Color3.fromRGB(210,213,219),Enum.Font.GothamMedium,11,12)
local SlTr=Instance.new("TextButton");SlTr.Size=UDim2.new(1,-60,0,9);SlTr.Position=UDim2.new(0,12,0,352);SlTr.BackgroundColor3=Color3.fromRGB(36,40,47);SlTr.Text="";SlTr.AutoButtonColor=false;SlTr.BorderSizePixel=0;SlTr.ZIndex=13;SlTr.Parent=MF;Instance.new("UICorner",SlTr).CornerRadius=UDim.new(1,0)
local SlFl=Instance.new("Frame");SlFl.Size=UDim2.new(S.RangePct/100,0,1,0);SlFl.BackgroundColor3=Color3.fromRGB(122,74,212);SlFl.BorderSizePixel=0;SlFl.ZIndex=14;SlFl.Parent=SlTr;Instance.new("UICorner",SlFl).CornerRadius=UDim.new(1,0)
local SlTh=Instance.new("Frame");SlTh.Size=UDim2.new(0,13,0,13);SlTh.AnchorPoint=Vector2.new(0.5,0.5);SlTh.Position=UDim2.new(S.RangePct/100,0,0.5,0);SlTh.BackgroundColor3=Color3.fromRGB(230,232,236);SlTh.BorderSizePixel=0;SlTh.ZIndex=15;SlTh.Parent=SlTr;Instance.new("UICorner",SlTh).CornerRadius=UDim.new(0,4)
local ReC=Instance.new("TextButton");ReC.Name="XV7_ReopenCircle";ReC.Size=UDim2.new(0,34,0,34);ReC.Position=UDim2.new(1,-40,1,-40);ReC.BackgroundColor3=Color3.fromRGB(230,232,236);ReC.Text="XV7";ReC.TextColor3=Color3.fromRGB(22,25,30);ReC.Font=Enum.Font.GothamBold;ReC.TextSize=9;ReC.BorderSizePixel=0;ReC.ZIndex=20;ReC.Parent=MF;Instance.new("UICorner",ReC).CornerRadius=UDim.new(1,0)
local FlC=Instance.new("TextButton");FlC.Name="XV7_Floating_Circle";FlC.Size=UDim2.new(0,40,0,40);FlC.Position=UDim2.new(0.05,0,0.25,0);FlC.BackgroundColor3=Color3.fromRGB(22,25,30);FlC.Text="XV7";FlC.TextColor3=Color3.fromRGB(230,232,236);FlC.Font=Enum.Font.GothamBold;FlC.TextSize=10;FlC.Visible=false;FlC.Active=true;FlC.BorderSizePixel=0;FlC.ZIndex=25;FlC.Parent=SG;Instance.new("UICorner",FlC).CornerRadius=UDim.new(1,0);drag(FlC)
local fcS=Instance.new("UIStroke");fcS.Color=Color3.fromRGB(122,74,212);fcS.Thickness=1.5;fcS.Parent=FlC;drag(MF)
local function setB(b,st,ac,onT,offT)b.Text=ac and onT or offT;b.BackgroundColor3=ac and Color3.fromRGB(54,34,82)or Color3.fromRGB(29,33,38);st.Color=ac and Color3.fromRGB(122,74,212)or Color3.fromRGB(58,63,71)end
local function refV()local r=radPx();FOVC.Size=UDim2.new(0,r*2,0,r*2);FOVC.Visible=(aimOn and not aimBad);if aimBad then BtnAim.Text=T("l");BtnAim.BackgroundColor3=Color3.fromRGB(68,22,28);StAim.Color=Color3.fromRGB(248,113,113)else setB(BtnAim,StAim,aimOn,"AIMBOT [ON]","AIMBOT")end;local stg=isStrongAim();BtnPower.Text=stg and"AIM POWER: STRONG (قوي)"or"AIM POWER: WEAK (ضعيف)";BtnPower.BackgroundColor3=stg and Color3.fromRGB(54,34,82)or Color3.fromRGB(36,40,48);StPower.Color=stg and Color3.fromRGB(122,74,212)or Color3.fromRGB(95,102,115);setB(BtnRecoil,StRecoil,S.NoRecoil,"NO RECOIL [ON]","NO RECOIL");setB(BtnEsp,StEsp,S.ESP,"ESP [ON]","ESP");setB(BtnMove,StMove,S.MoveBoost,"SPEED + JUMP [ON]","SPEED + JUMP");setB(BtnFov,StFov,S.FovEnabled,"FOV: "..tostring(S.FOV).." [ON]","FOV: "..tostring(S.FOV));St1.Text=string.format("Rec: %s | Bot: %s (%s)",S.NoRecoil and"ON"or"OFF",aimOn and"ON"or"OFF",stg and"STRONG"or"WEAK");St2.Text=string.format("ESP: %s | Wall: %s",S.ESP and"ON"or"OFF",wallActive()and"ON"or"OFF");SlLbl.Text="Aim FOV: "..tostring(S.RangePct).."% | FOV: "..tostring(S.FovEnabled and S.FOV or(bFOV or 70));local pn=math.clamp(S.RangePct/100,0,1);SlFl.Size=UDim2.new(pn,0,1,0);SlTh.Position=UDim2.new(pn,0,0.5,0)end
local function lockAim()aimBad,aimOn,S.AimBot,FOVC.Visible,curTarget=true,false,false,false,nil;refV()end
local function setAim(e)if aimBad or not aimOk(FOVC)then lockAim();return end;aimOn=(e==true);S.AimBot=aimOn;if not aimOn then curTarget=nil end;refV()end
local function setSl(v)S.RangePct=math.clamp(math.floor(tonumber(v)or S.RangePct),0,100);refV()end
local drSl=false;tc(SlTr.InputBegan:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then drSl=true;setSl(math.clamp((inp.Position.X-SlTr.AbsolutePosition.X)/math.max(1,SlTr.AbsoluteSize.X),0,1)*100)end end));tc(UIS.InputEnded:Connect(function(inp)if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then drSl=false end end));tc(UIS.InputChanged:Connect(function(inp)if drSl and(inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch)then setSl(math.clamp((inp.Position.X-SlTr.AbsolutePosition.X)/math.max(1,SlTr.AbsoluteSize.X),0,1)*100)end end))
local function clk(b,fn)local lt=0;local function w()local n=os.clock();if(n-lt)<0.08 then return end;lt=n;pcall(fn)end;tc(b.MouseButton1Click:Connect(w));tc(b.Activated:Connect(w))end
clk(BtnAim,function()if aimBad then lockAim()else setAim(not aimOn)end end);clk(BtnPower,function()S.AimStrength=(S.AimStrength=="WEAK")and"STRONG"or"WEAK";refV()end);clk(BtnRecoil,function()S.NoRecoil=not S.NoRecoil;lastLook=nil;refV()end);clk(BtnEsp,function()S.ESP=not S.ESP;refV()end);clk(BtnMove,function()S.MoveBoost=not S.MoveBoost;syncSpd(true);syncJmp(true);refV()end);clk(BtnFov,function()S.FOV=120;S.FovEnabled=not S.FovEnabled;syncFov(true);refV()end)
local function togMenu()local nv=not MF.Visible;MF.Visible=nv;FlC.Visible=not nv end;for _,b in ipairs({BtnHide,ReC,FlC,HideKeyPill})do clk(b,togMenu)end;tc(UIS.InputBegan:Connect(function(inp,gpe)if not gpe and(inp.KeyCode==Enum.KeyCode.RightShift or inp.KeyCode==Enum.KeyCode.Insert)then togMenu()end end))
local function visOk(c,tp,tcg)if not wallActive()then return true end;local o,d=c.CFrame.Position,tp.Position-c.CFrame.Position;if d.Magnitude<=0.01 then return true end;local p=RaycastParams.new();p.FilterType=Enum.RaycastFilterType.Exclude;local ig={};if LP.Character then table.insert(ig,LP.Character)end;if tcg then table.insert(ig,tcg)end;p.FilterDescendantsInstances=ig;p.IgnoreWater=true;local res=workspace:Raycast(o,d,p);return(not res)or(res.Instance and res.Instance:IsDescendantOf(tcg))end
local function bestHd()local c=cam();if not c then return nil end;local b,bd=nil,radPx();local ctr=Vector2.new(c.ViewportSize.X/2,c.ViewportSize.Y/2);for _,pl in ipairs(Plrs:GetPlayers())do if pl~=LP and pl.Character then local hd,hm=pl.Character:FindFirstChild("Head"),pl.Character:FindFirstChildOfClass("Humanoid");if hd and hm and hm.Health>0 then local sp,on=c:WorldToViewportPoint(hd.Position);if on and sp.Z>0 then local d=(Vector2.new(sp.X,sp.Y)-ctr).Magnitude;if d<=bd and visOk(c,hd,pl.Character)then bd,b=d,hd end end end end end;return b end
refV()
tc(RS.RenderStepped:Connect(function()
	local c=cam();syncFov();syncSpd(false);syncJmp(false)
	if aimBad or not aimOk(FOVC)or S.AimBot~=aimOn then curTarget=nil;lockAim();updESP();return end
	curTarget=nil
	if aimOn and c then local tg=bestHd();if tg then curTarget=tg;c.CFrame=c.CFrame:Lerp(CFrame.lookAt(c.CFrame.Position,tg.Position),lerpA())end end
	updESP();noRec(c)
end))
