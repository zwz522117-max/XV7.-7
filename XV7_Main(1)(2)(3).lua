-- by XV7 عم Arabspin
local P,R,U,C,H=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("CoreGui"),game:GetService("HttpService")
local function cOk(v)local t=type(v);if t=="function"then return true end;if t=="userdata"then local m=getmetatable(v);return m and rawget(m,"__call")~=nil end;return false end
local function eBad()local a=pcall(function()return P.GetPlayers(P)end);local b=pcall(function()return H:JSONEncode({ok=true})end);local c,d=pcall(function()return H:JSONDecode('{"ok":true}')end);if not(cOk(P.GetPlayers)or a)then return true end;if not((cOk(H.JSONEncode)or b)and(cOk(H.JSONDecode)or c))then return true end;if c and type(d)=="table"and d.ok==true then return false end;return not(a and b and c)end
if eBad()then return end
local function bx(a,b)a,b=a%4294967296,b%4294967296;local r,v=0,1;for _=1,32 do if a==0 and b==0 then break end;local x,y=a%2,b%2;if x~=y then r=r+v end;a,b,v=(a-x)/2,(b-y)/2,v*2 end;return r end
local function xc(t,s)if type(t)~="table"then return""end;local v,o=(s or 73)%251,table.create(#t);for i=1,#t do local k=((v+((i*29)%251)+(((i%6)*19)%251))%251)+1;o[i]=string.char(bx(t[i]%256,k))end;local w=table.concat(o);table.clear(o);return w end
local function en(s,s0)local t,v={},(s0 or 73)%251;for i=1,#s do local k=((v+((i*29)%251)+(((i%6)*19)%251))%251)+1;t[i]=bx(string.byte(s,i),k)end;return t end
local RLM,LRM="\226\128\143","\226\128\142"
local TAG=RLM..LRM.."XV7"..LRM.." "..RLM.."عم"..LRM.." "..LRM.."Arabspin"..LRM
local ST={r={en(RLM.."حقوق "..TAG,127),127},l={en("AIMBOT LOCKED",211),211}}
local function tx(k)local e=ST[k];return e and xc(e[1],e[2])or""end
local LP=P.LocalPlayer;if not LP then local t0=os.clock();while not P.LocalPlayer and(os.clock()-t0)<15 do task.wait(0.05)end;LP=P.LocalPlayer end;if not LP then return end
local function gP()if type(gethui)=="function"then local ok,h=pcall(gethui);if ok and typeof(h)=="Instance"then return h end end;local okC,cg=pcall(function()return C end);if okC and typeof(cg)=="Instance"and pcall(function()local f=Instance.new("Frame");f.Parent=cg;f:Destroy()end)then return cg end;local okP,pg=pcall(function()return LP:FindFirstChildOfClass("PlayerGui")or LP:WaitForChild("PlayerGui",8)end);return(okP and typeof(pg)=="Instance")and pg or nil end
local GP=gP();if not GP then return end
local cn={};local function tc(c)if c then table.insert(cn,c)end;return c end
local function dgF(f)local d,a,s0,p0=false,nil,nil,nil;local function bg(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d,a,s0,p0=true,i,i.Position,f.Position end end;f.Active=true;tc(f.InputBegan:Connect(bg));for _,ch in ipairs(f:GetChildren())do if ch:IsA("Frame")or ch:IsA("TextLabel")or ch:IsA("ImageLabel")then tc(ch.InputBegan:Connect(bg))end end;tc(U.InputChanged:Connect(function(i)if d and s0 and p0 and((i.UserInputType==Enum.UserInputType.MouseMovement)or(i.UserInputType==Enum.UserInputType.Touch and i==a))then local df=i.Position-s0;f.Position=UDim2.new(p0.X.Scale,p0.X.Offset+df.X,p0.Y.Scale,p0.Y.Offset+df.Y)end end));tc(U.InputEnded:Connect(function(i)if i==a or i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d,a=false,nil end end))end
for _,n in ipairs({"XV7_Key_UI","XV7_Unified_UI","XV7_ESP_Holder","XV7_HL_Holder"})do local g=GP:FindFirstChild(n);if g then pcall(function()g:Destroy()end)end end
local aOn,aBad,lLk,cTg=false,false,nil,nil
local S={AimBot=false,AimStrength="STRONG",NoRecoil=false,WallCheck=false,ESP=false,MoveBoost=false,FovEnabled=false,Fly=false,FlySpeed=60,RangePct=69,FOV=120,SpeedVal=35}
local bW,bJP,bJH,bUJ,bFV,fV,fG=nil,nil,nil,nil,nil,nil,nil
local function cm()return workspace.CurrentCamera end
local function stgA()return S.AimStrength~="WEAK"end
local function wlA()return not stgA()and(S.WallCheck~=false)end
local function rPx()return math.clamp(math.floor(15+(S.RangePct/100)*185),15,200)end
local function lrA()local p=math.clamp((S.RangePct or 0)/100,0,1);return not stgA()and math.clamp(0.08+p*0.14,0.08,0.22)or math.clamp(0.80+p*0.20,0.80,1.0)end
local function aOk(fc)return type(S.RangePct)=="number"and S.RangePct>=0 and S.RangePct<=100 and not(fc and fc.Parent==nil)end
local function cSt(h)if not h then return end;if not bW and type(h.WalkSpeed)=="number"and h.WalkSpeed>0 then bW=h.WalkSpeed end;if bJP==nil and h.JumpPower~=nil then bJP=h.JumpPower end;if bJH==nil and h.JumpHeight~=nil then bJH=h.JumpHeight end;if bUJ==nil then bUJ=h.UseJumpPower end end
local function clrF()if fV then pcall(function()fV:Destroy()end);fV=nil end;if fG then pcall(function()fG:Destroy()end);fG=nil end;local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then pcall(function()h.PlatformStand=false end)end end
local function mkF(rt)if not fV or not fV.Parent then fV=Instance.new("BodyVelocity");fV.Name="XV7_FlyVel";fV.MaxForce=Vector3.new(1e5,1e5,1e5);fV.Velocity=Vector3.zero;fV.Parent=rt end;if not fG or not fG.Parent then fG=Instance.new("BodyGyro");fG.Name="XV7_FlyGyro";fG.MaxTorque=Vector3.new(1e5,1e5,1e5);fG.P=9e4;fG.D=1e3;fG.CFrame=rt.CFrame;fG.Parent=rt end end
local function sFly()
	local ch=LP.Character;local hm=ch and ch:FindFirstChildOfClass("Humanoid");local rt=ch and ch:FindFirstChild("HumanoidRootPart");local c=cm()
	if not S.Fly or not ch or not hm or hm.Health<=0 or not rt or not c then clrF();return end
	mkF(rt);pcall(function()hm.PlatformStand=true;rt.AssemblyLinearVelocity=Vector3.zero;rt.AssemblyAngularVelocity=Vector3.zero end)
	local md=hm.MoveDirection;local dr=Vector3.zero
	if md.Magnitude>0.01 then
		local rL,rR=c.CFrame.LookVector,c.CFrame.RightVector
		local fFl=Vector3.new(rL.X,0,rL.Z);if fFl.Magnitude>0.001 then fFl=fFl.Unit end
		local rFl=Vector3.new(rR.X,0,rR.Z);if rFl.Magnitude>0.001 then rFl=rFl.Unit end
		local fw=(-rFl:Cross(Vector3.yAxis)).Unit;local ws=fw*(-fFl:Dot(md))+rFl*(rFl:Dot(md))
		if ws.Magnitude>0.001 then dr=dr+c.CFrame.LookVector*(math.max(0,c.CFrame.LookVector:Dot(md)))+rFl*(rFl:Dot(md)) end
		if dr.Magnitude>0.001 then dr=dr.Unit else dr=md.Unit end
	end
	if U:GetFocusedTextBox()==nil then if U:IsKeyDown(Enum.KeyCode.Space)then dr=dr+Vector3.yAxis end;if U:IsKeyDown(Enum.KeyCode.LeftControl)then dr=dr-Vector3.yAxis end end
	if dr.Magnitude>1 then dr=dr.Unit end
	if fV then fV.Velocity=dr*(S.FlySpeed or 60)end
	if fG then if aOn and cTg then fG.MaxTorque=Vector3.zero else fG.MaxTorque=Vector3.new(1e5,1e5,1e5);fG.CFrame=CFrame.lookAt(rt.Position,rt.Position+c.CFrame.LookVector)end end
end
local function sSpd(f)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if not h then return end;cSt(h);local t=S.MoveBoost and S.SpeedVal or((bW and bW>0)and bW or 16);if f or math.abs(h.WalkSpeed-t)>0.05 then pcall(function()h.WalkSpeed=t end)end end
local function sJmp(f)
	local ch=LP.Character;local h=ch and ch:FindFirstChildOfClass("Humanoid");if not ch or not h then return end;cSt(h)
	local ok,sz=pcall(function()return ch:GetExtentsSize()end);local hg=(ok and sz and sz.Y>1)and sz.Y or math.max(5,(h.HipHeight or 2)*3)
	local jh=math.clamp(hg*3,12,75);local g=workspace.Gravity>0 and workspace.Gravity or 196.2;local jp=math.clamp(math.sqrt(2*g*jh),45,175)
	pcall(function()
		if S.MoveBoost then if h.UseJumpPower then if f or math.abs((h.JumpPower or 0)-jp)>1 then h.JumpPower=jp end
		elseif h.JumpHeight~=nil and(f or math.abs(h.JumpHeight-jh)>0.5)then h.JumpHeight=jh end
		else if bUJ~=nil and h.UseJumpPower~=bUJ then h.UseJumpPower=bUJ end;if h.UseJumpPower then if bJP and math.abs((h.JumpPower or 0)-bJP)>0.5 then h.JumpPower=bJP end
		else local rj=(type(bJH)=="number"and bJH>0)and bJH or 7.2;if h.JumpHeight~=nil and math.abs(h.JumpHeight-rj)>0.1 then h.JumpHeight=rj end end end
	end)
end
local function sFov(f)local c=cm();if not c then return end;if not bFV and type(c.FieldOfView)=="number"and c.FieldOfView>0 and c.FieldOfView~=120 then bFV=c.FieldOfView end;local bf=(type(bFV)=="number"and bFV>0)and bFV or 70;local t=S.FovEnabled and(S.FOV or 120)or bf;if f or math.abs(c.FieldOfView-t)>0.05 then pcall(function()c.FieldOfView=t end)end end
local function nRec(c)if not S.NoRecoil or not c then lLk=nil;return end;local lk=c.CFrame.LookVector;if lLk and U:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)then local a=math.deg(math.acos(math.clamp(lLk:Dot(lk),-1,1)));if a>0.12 and a<15 then lk=lk:Lerp(lLk,aOn and 0.35 or 0.65).Unit;c.CFrame=CFrame.lookAt(c.CFrame.Position,c.CFrame.Position+lk) end end;lLk=lk end
tc(LP.CharacterAdded:Connect(function(ch)bW,bJP,bJH,bUJ,bFV,lLk=nil,nil,nil,nil,nil,nil;clrF();local h=ch:FindFirstChildOfClass("Humanoid")or ch:WaitForChild("Humanoid",5);if h then task.wait(0.2);cSt(h);sSpd(true);sJmp(true);sFov()end end))
local SG=Instance.new("ScreenGui");SG.Name="XV7_Unified_UI";SG.ResetOnSpawn=false;SG.DisplayOrder=999;SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;SG.Parent=GP
local EH=Instance.new("ScreenGui");EH.Name="XV7_ESP_Holder";EH.ResetOnSpawn=false;EH.DisplayOrder=998;EH.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;EH.Parent=GP
local HH=Instance.new("Folder");HH.Name="XV7_HL_Holder";HH.Parent=GP
local FC=Instance.new("Frame");FC.Name="FOVCircle";FC.AnchorPoint=Vector2.new(0.5,0.5);FC.Position=UDim2.new(0.5,0,0.5,0);FC.Size=UDim2.new(0,rPx()*2,0,rPx()*2);FC.BackgroundTransparency=1;FC.Visible=false;FC.ZIndex=2;FC.Parent=SG;Instance.new("UICorner",FC).CornerRadius=UDim.new(1,0)
local FS=Instance.new("UIStroke");FS.Color=Color3.fromRGB(142,92,232);FS.Thickness=1.5;FS.Transparency=0.25;FS.Parent=FC
local bbs,hls={},{}
local function hpC(r)r=math.clamp(r,0,1);return r>0.5 and Color3.fromRGB(250,204,21):Lerp(Color3.fromRGB(74,222,128),(r-0.5)*2)or Color3.fromRGB(248,113,113):Lerp(Color3.fromRGB(250,204,21),r*2)end
local function mkBB(k,nt)local ok,res=pcall(function()local bb=Instance.new("BillboardGui");bb.Name="XV7_BB_"..k;bb.Size=UDim2.new(0,150,0,28);bb.StudsOffset=Vector3.new(0,2.4,0);bb.AlwaysOnTop=true;bb.MaxDistance=600;bb.Enabled=false;bb.Parent=EH;local l=Instance.new("TextLabel");l.Size=UDim2.new(1,0,0,16);l.BackgroundTransparency=1;l.Font=Enum.Font.GothamBold;l.TextSize=12;l.TextStrokeTransparency=0.2;l.TextColor3=Color3.fromRGB(226,229,234);l.Text=nt;l.Parent=bb;local bg=Instance.new("Frame");bg.Size=UDim2.new(0,72,0,5);bg.Position=UDim2.new(0.5,-36,0,18);bg.BackgroundColor3=Color3.fromRGB(26,29,34);bg.BackgroundTransparency=0.2;bg.BorderSizePixel=0;bg.Parent=bb;Instance.new("UICorner",bg).CornerRadius=UDim.new(1,0);local fl=Instance.new("Frame");fl.Size=UDim2.new(1,0,1,0);fl.BackgroundColor3=Color3.fromRGB(74,222,128);fl.BorderSizePixel=0;fl.Parent=bg;Instance.new("UICorner",fl).CornerRadius=UDim.new(1,0);return{Gui=bb,Label=l,HPFill=fl}end);return ok and res or nil end
local function mkHL(k,ch)local ok,hl=pcall(function()local h=Instance.new("Highlight");h.Name="XV7_HL_"..k;h.FillColor=Color3.fromRGB(122,74,212);h.OutlineColor=Color3.fromRGB(218,221,226);h.FillTransparency=0.65;h.OutlineTransparency=0.1;h.Adornee=ch;h.Enabled=false;h.Parent=HH;pcall(function()h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop end);return h end);return ok and hl or nil end
local function clrE(k)if bbs[k]then pcall(function()if bbs[k].Gui then bbs[k].Gui:Destroy()end end);bbs[k]=nil end;if hls[k]then pcall(function()hls[k]:Destroy()end);hls[k]=nil end end
local function apE(pl,mR,sn)
	local k="P_"..tostring(pl.UserId);sn[k]=true;local ch=pl.Character;local hm=ch and ch:FindFirstChildOfClass("Humanoid");local hd=ch and ch:FindFirstChild("Head");local rt=ch and(ch:FindFirstChild("HumanoidRootPart")or hd or ch:FindFirstChildWhichIsA("BasePart"));local ad=(hd and hd:IsA("BasePart"))and hd or rt;local lk=aOn and cTg and ch and cTg:IsDescendantOf(ch);local al=S.ESP and ch and hm and hm.Health>0 and ad and rt
	if al then
		local it=bbs[k];if not it or not it.Gui or not it.Gui.Parent then it=mkBB(k,pl.DisplayName);bbs[k]=it end;local hl=hls[k];if not hl or not hl.Parent then hl=mkHL(k,ch);hls[k]=hl end
		if it then local d=mR and math.floor((mR.Position-rt.Position).Magnitude)or 0;it.Gui.Parent=EH;it.Gui.Adornee=ad;it.Gui.Enabled=true;it.Label.Text=string.format("%s [%d]%s",pl.DisplayName,d,lk and" *"or"");it.Label.TextColor3=lk and Color3.fromRGB(216,180,254)or Color3.fromRGB(226,229,234);local mh=(hm.MaxHealth and hm.MaxHealth>0)and hm.MaxHealth or 100;local r=math.clamp(hm.Health/mh,0,1);it.HPFill.Size=UDim2.new(r,0,1,0);it.HPFill.BackgroundColor3=hpC(r)end
		if hl then pcall(function()hl.Parent=HH;hl.Adornee=ch;hl.Enabled=true;pcall(function()hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop end);hl.FillColor=lk and Color3.fromRGB(168,85,247)or Color3.fromRGB(122,74,212);hl.FillTransparency=lk and 0.45 or 0.65 end)end
	else if bbs[k]and bbs[k].Gui then pcall(function()bbs[k].Gui.Enabled=false end)end;if hls[k]then pcall(function()hls[k].Enabled=false end)end end
end
local function uESP()local mR=LP.Character and(LP.Character:FindFirstChild("HumanoidRootPart")or LP.Character:FindFirstChild("Head"));local sn={};for _,pl in ipairs(P:GetPlayers())do if pl~=LP then apE(pl,mR,sn)end end;for k in pairs(bbs)do if not sn[k]then clrE(k)end end;for k in pairs(hls)do if not sn[k]then clrE(k)end end end
local MF=Instance.new("Frame");MF.Name="XV7_MainFrame";MF.Size=UDim2.new(0,228,0,422);MF.Position=UDim2.new(0.5,-114,0.5,-211);MF.BackgroundColor3=Color3.fromRGB(12,14,17);MF.BorderSizePixel=0;MF.Active=true;MF.ZIndex=10;MF.Parent=SG;Instance.new("UICorner",MF).CornerRadius=UDim.new(0,11)
local MS=Instance.new("UIStroke");MS.Color=Color3.fromRGB(61,66,74);MS.Thickness=1.3;MS.Parent=MF
local function mkL(sz,ps,t0,cl,fn,ts,z,al)local l=Instance.new("TextLabel");l.Size=sz;l.Position=ps;l.BackgroundTransparency=1;l.Text=t0;l.TextColor3=cl;l.Font=fn;l.TextSize=ts;l.TextXAlignment=al or Enum.TextXAlignment.Left;l.ZIndex=z;l.Parent=MF;return l end
mkL(UDim2.new(1,-24,0,20),UDim2.new(0,12,0,8),TAG,Color3.fromRGB(232,234,238),Enum.Font.GothamBlack,16,12,Enum.TextXAlignment.Right)
mkL(UDim2.new(1,-24,0,14),UDim2.new(0,12,0,27),tx("r"),Color3.fromRGB(156,161,169),Enum.Font.GothamMedium,11,12,Enum.TextXAlignment.Right)
local function mkB(y,h,t0)local b=Instance.new("TextButton");b.Size=UDim2.new(1,-20,0,h);b.Position=UDim2.new(0,10,0,y);b.BackgroundColor3=Color3.fromRGB(29,33,38);b.Text=t0;b.TextColor3=Color3.fromRGB(228,230,235);b.Font=Enum.Font.GothamBold;b.TextSize=11;b.AutoButtonColor=false;b.BorderSizePixel=0;b.ZIndex=13;b.Parent=MF;Instance.new("UICorner",b).CornerRadius=UDim.new(0,6);local s=Instance.new("UIStroke");s.Color=Color3.fromRGB(58,63,71);s.Thickness=1;s.Parent=b;return b,s end
local bA,sA=mkB(45,27,"AIMBOT");local bP,sP=mkB(76,27,"AIM POWER: STRONG");local bR,sR=mkB(107,27,"NO RECOIL");local bE,sE=mkB(138,27,"ESP");local bM,sM=mkB(169,27,"SPEED + JUMP");local bF,sF=mkB(200,27,"FLY");local bV,sV=mkB(231,27,"FOV: 120");local bH,sH=mkB(262,28,"HIDE MENU");bH.BackgroundColor3=Color3.fromRGB(32,36,42)
mkL(UDim2.new(0,75,0,21),UDim2.new(0,12,0,294),"Hide key:",Color3.fromRGB(214,217,223),Enum.Font.GothamMedium,11,12)
local hkP=Instance.new("TextButton");hkP.Size=UDim2.new(0,82,0,21);hkP.Position=UDim2.new(1,-92,0,294);hkP.BackgroundColor3=Color3.fromRGB(29,33,38);hkP.Text="Right Shift";hkP.TextColor3=Color3.fromRGB(228,230,235);hkP.Font=Enum.Font.GothamMedium;hkP.TextSize=11;hkP.BorderSizePixel=0;hkP.ZIndex=13;hkP.Parent=MF;Instance.new("UICorner",hkP).CornerRadius=UDim.new(0,6);local hkS=Instance.new("UIStroke");hkS.Color=Color3.fromRGB(58,63,71);hkS.Thickness=1;hkS.Parent=hkP
local S1=mkL(UDim2.new(1,-56,0,14),UDim2.new(0,12,0,319),"Rec: OFF | Bot: OFF",Color3.fromRGB(210,213,219),Enum.Font.GothamMedium,11,12)
local S2=mkL(UDim2.new(1,-56,0,14),UDim2.new(0,12,0,333),"ESP: OFF | Wall: OFF | Fly: OFF",Color3.fromRGB(210,213,219),Enum.Font.GothamMedium,11,12)
local SL=mkL(UDim2.new(1,-56,0,14),UDim2.new(0,12,0,348),"Aim FOV: 69% | FOV: 120",Color3.fromRGB(210,213,219),Enum.Font.GothamMedium,11,12)
local function mkS(y)local tr=Instance.new("TextButton");tr.Size=UDim2.new(1,-60,0,8);tr.Position=UDim2.new(0,12,0,y);tr.BackgroundColor3=Color3.fromRGB(36,40,47);tr.Text="";tr.AutoButtonColor=false;tr.BorderSizePixel=0;tr.ZIndex=13;tr.Parent=MF;Instance.new("UICorner",tr).CornerRadius=UDim.new(1,0);local fl=Instance.new("Frame");fl.Size=UDim2.new(0.5,0,1,0);fl.BackgroundColor3=Color3.fromRGB(122,74,212);fl.BorderSizePixel=0;fl.ZIndex=14;fl.Parent=tr;Instance.new("UICorner",fl).CornerRadius=UDim.new(1,0);local th=Instance.new("Frame");th.Size=UDim2.new(0,12,0,12);th.AnchorPoint=Vector2.new(0.5,0.5);th.Position=UDim2.new(0.5,0,0.5,0);th.BackgroundColor3=Color3.fromRGB(230,232,236);th.BorderSizePixel=0;th.ZIndex=15;th.Parent=tr;Instance.new("UICorner",th).CornerRadius=UDim.new(0,4);return tr,fl,th end
local sTr,sFl,sTh=mkS(368);local FL=mkL(UDim2.new(1,-56,0,14),UDim2.new(0,12,0,381),"Fly Speed: 60",Color3.fromRGB(210,213,219),Enum.Font.GothamMedium,11,12);local fTr,fFl,fTh=mkS(398)
local RC=Instance.new("TextButton");RC.Name="XV7_ReopenCircle";RC.Size=UDim2.new(0,34,0,34);RC.Position=UDim2.new(1,-40,1,-40);RC.BackgroundColor3=Color3.fromRGB(230,232,236);RC.Text="XV7";RC.TextColor3=Color3.fromRGB(22,25,30);RC.Font=Enum.Font.GothamBold;RC.TextSize=9;RC.BorderSizePixel=0;RC.ZIndex=20;RC.Parent=MF;Instance.new("UICorner",RC).CornerRadius=UDim.new(1,0)
local FC2=Instance.new("TextButton");FC2.Name="XV7_Floating_Circle";FC2.Size=UDim2.new(0,40,0,40);FC2.Position=UDim2.new(0.05,0,0.25,0);FC2.BackgroundColor3=Color3.fromRGB(22,25,30);FC2.Text="XV7";FC2.TextColor3=Color3.fromRGB(230,232,236);FC2.Font=Enum.Font.GothamBold;FC2.TextSize=10;FC2.Visible=false;FC2.Active=true;FC2.BorderSizePixel=0;FC2.ZIndex=25;FC2.Parent=SG;Instance.new("UICorner",FC2).CornerRadius=UDim.new(1,0);dgF(FC2)
local fS=Instance.new("UIStroke");fS.Color=Color3.fromRGB(122,74,212);fS.Thickness=1.5;fS.Parent=FC2;dgF(MF)
local function sB(b,s,ac,onT,ofT)b.Text=ac and onT or ofT;b.BackgroundColor3=ac and Color3.fromRGB(54,34,82)or Color3.fromRGB(29,33,38);s.Color=ac and Color3.fromRGB(122,74,212)or Color3.fromRGB(58,63,71)end
local function rV()
	local r=rPx();FC.Size=UDim2.new(0,r*2,0,r*2);FC.Visible=(aOn and not aBad);if aBad then bA.Text=tx("l");bA.BackgroundColor3=Color3.fromRGB(68,22,28);sA.Color=Color3.fromRGB(248,113,113)else sB(bA,sA,aOn,"AIMBOT [ON]","AIMBOT")end
	local sg=stgA();bP.Text=sg and"AIM POWER: STRONG (قوي)"or"AIM POWER: WEAK (ضعيف)";bP.BackgroundColor3=sg and Color3.fromRGB(54,34,82)or Color3.fromRGB(36,40,48);sP.Color=sg and Color3.fromRGB(122,74,212)or Color3.fromRGB(95,102,115)
	sB(bR,sR,S.NoRecoil,"NO RECOIL [ON]","NO RECOIL");sB(bE,sE,S.ESP,"ESP [ON]","ESP");sB(bM,sM,S.MoveBoost,"SPEED + JUMP [ON]","SPEED + JUMP");sB(bF,sF,S.Fly,"FLY [ON]","FLY");sB(bV,sV,S.FovEnabled,"FOV: "..tostring(S.FOV).." [ON]","FOV: "..tostring(S.FOV))
	S1.Text=string.format("Rec: %s | Bot: %s (%s)",S.NoRecoil and"ON"or"OFF",aOn and"ON"or"OFF",sg and"STRONG"or"WEAK");S2.Text=string.format("ESP: %s | Wall: %s | Fly: %s",S.ESP and"ON"or"OFF",wlA()and"ON"or"OFF",S.Fly and"ON"or"OFF")
	SL.Text="Aim FOV: "..tostring(S.RangePct).."% | FOV: "..tostring(S.FovEnabled and S.FOV or(bFV or 70));FL.Text="Fly Speed: "..tostring(S.FlySpeed)
	local p0=math.clamp(S.RangePct/100,0,1);sFl.Size=UDim2.new(p0,0,1,0);sTh.Position=UDim2.new(p0,0,0.5,0);local fp=math.clamp((S.FlySpeed-10)/140,0,1);fFl.Size=UDim2.new(fp,0,1,0);fTh.Position=UDim2.new(fp,0,0.5,0)
end
local function lA()aBad,aOn,S.AimBot,FC.Visible,cTg=true,false,false,false,nil;rV()end
local function sA0(e)if aBad or not aOk(FC)then lA();return end;aOn=(e==true);S.AimBot=aOn;if not aOn then cTg=nil end;rV()end
local function sSl(v)S.RangePct=math.clamp(math.floor(tonumber(v)or S.RangePct),0,100);rV()end
local function sFS(v)S.FlySpeed=math.clamp(math.floor(tonumber(v)or S.FlySpeed),10,150);rV()end
local d1,d2=false,false;local function pX(t,x)return math.clamp((x-t.AbsolutePosition.X)/math.max(1,t.AbsoluteSize.X),0,1)end
tc(sTr.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d1=true;sSl(pX(sTr,i.Position.X)*100)end end));tc(fTr.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d2=true;sFS(10+pX(fTr,i.Position.X)*140)end end));tc(U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d1,d2=false,false end end));tc(U.InputChanged:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then if d1 then sSl(pX(sTr,i.Position.X)*100)end;if d2 then sFS(10+pX(fTr,i.Position.X)*140)end end end))
local function cl(b,fn)local lt=0;local function w()local n=os.clock();if(n-lt)<0.08 then return end;lt=n;pcall(fn)end;tc(b.MouseButton1Click:Connect(w));tc(b.Activated:Connect(w))end
cl(bA,function()if aBad then lA()else sA0(not aOn)end end);cl(bP,function()S.AimStrength=(S.AimStrength=="WEAK")and"STRONG"or"WEAK";rV()end);cl(bR,function()S.NoRecoil=not S.NoRecoil;lLk=nil;rV()end);cl(bE,function()S.ESP=not S.ESP;rV()end);cl(bM,function()S.MoveBoost=not S.MoveBoost;sSpd(true);sJmp(true);rV()end);cl(bF,function()S.Fly=not S.Fly;if not S.Fly then clrF()else sFly()end;rV()end);cl(bV,function()S.FOV=120;S.FovEnabled=not S.FovEnabled;sFov(true);rV()end)
local function tM()local nv=not MF.Visible;MF.Visible=nv;FC2.Visible=not nv end;for _,b in ipairs({bH,RC,FC2,hkP})do cl(b,tM)end;tc(U.InputBegan:Connect(function(i,g)if not g and(i.KeyCode==Enum.KeyCode.RightShift or i.KeyCode==Enum.KeyCode.Insert)then tM()end end))
local function vOk(c,tp,tg)if not wlA()then return true end;local o,d=c.CFrame.Position,tp.Position-c.CFrame.Position;if d.Magnitude<=0.01 then return true end;local p=RaycastParams.new();p.FilterType=Enum.RaycastFilterType.Exclude;local ig={};if LP.Character then table.insert(ig,LP.Character)end;if tg then table.insert(ig,tg)end;p.FilterDescendantsInstances=ig;p.IgnoreWater=true;local r=workspace:Raycast(o,d,p);return(not r)or(r.Instance and r.Instance:IsDescendantOf(tg))end
local function bHd()local c=cm();if not c then return nil end;local b,bd=nil,rPx();local ct=Vector2.new(c.ViewportSize.X/2,c.ViewportSize.Y/2);for _,pl in ipairs(P:GetPlayers())do if pl~=LP and pl.Character then local hd,hm=pl.Character:FindFirstChild("Head"),pl.Character:FindFirstChildOfClass("Humanoid");if hd and hm and hm.Health>0 then local sp,on=c:WorldToViewportPoint(hd.Position);if on and sp.Z>0 then local d=(Vector2.new(sp.X,sp.Y)-ct).Magnitude;if d<=bd and vOk(c,hd,pl.Character)then bd,b=d,hd end end end end end;return b end
rV()
tc(R.RenderStepped:Connect(function()
	local c=cm();sFov();sSpd(false);sJmp(false);sFly()
	if aBad or not aOk(FC)or S.AimBot~=aOn then cTg=nil;lA();uESP();return end
	cTg=nil;if aOn and c then local tg=bHd();if tg then cTg=tg;c.CFrame=c.CFrame:Lerp(CFrame.lookAt(c.CFrame.Position,tg.Position),lrA())end end
	uESP();nRec(c)
end))
