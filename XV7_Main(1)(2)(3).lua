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
local SG=Instance.new("ScreenGui");SG.Name="XV7_Unified_UI";SG.ResetOn
