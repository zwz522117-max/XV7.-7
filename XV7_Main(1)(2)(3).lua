-- by XV7 عم Arabspin
local P,R,U,C=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService"),game:GetService("CoreGui")
local function bx(a,b)a,b=a%4294967296,b%4294967296;local r,v=0,1;for _=1,32 do if a==0 and b==0 then break end;local x,y=a%2,b%2;if x~=y then r=r+v end;a,b,v=(a-x)/2,(b-y)/2,v*2 end;return r end
local function xc(t,s)if type(t)~="table"then return""end;local v,o=(s or 73)%251,table.create(#t);for i=1,#t do local k=((v+((i*29)%251)+(((i%6)*19)%251))%251)+1;o[i]=string.char(bx(t[i]%256,k))end;local w=table.concat(o);table.clear(o);return w end
local function en(s,s0)local t,v={},(s0 or 73)%251;for i=1,#s do local k=((v+((i*29)%251)+(((i%6)*19)%251))%251)+1;t[i]=bx(string.byte(s,i),k)end;return t end
local TAG="XV7 عم Arabspin"
local ST={r={en("حقوق "..TAG,127),127},l={en("AIMBOT LOCKED",211),211}}
local function tx(k)local e=ST[k];return e and xc(e[1],e[2])or""end
local LP=P.LocalPlayer;if not LP then local t0=os.clock();while not P.LocalPlayer and(os.clock()-t0)<15 do task.wait(0.05)end;LP=P.LocalPlayer end;if not LP then return end
local function gP()if type(gethui)=="function"then local ok,h=pcall(gethui);if ok and typeof(h)=="Instance"then return h end end;local okC,cg=pcall(function()return C end);if okC and typeof(cg)=="Instance"and pcall(function()local f=Instance.new("Frame");f.Parent=cg;f:Destroy()end)then return cg end;local okP,pg=pcall(function()return LP:FindFirstChildOfClass("PlayerGui")or LP:WaitForChild("PlayerGui",8)end);return(okP and typeof(pg)=="Instance")and pg or nil end
local GP=gP();if not GP then return end
local cn={};local function tc(c)if c then table.insert(cn,c)end;return c end
local function dgF(f)local d,a,s0,p0=false,nil,nil,nil;local function bg(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d,a,s0,p0=true,i,i.Position,f.Position end end;f.Active=true;tc(f.InputBegan:Connect(bg));for _,ch in ipairs(f:GetChildren())do if ch:IsA("Frame")or ch:IsA("TextLabel")or ch:IsA("ImageLabel")then tc(ch.InputBegan:Connect(bg))end end;tc(U.InputChanged:Connect(function(i)if d and s0 and p0 and((i.UserInputType==Enum.UserInputType.MouseMovement)or(i.UserInputType==Enum.UserInputType.Touch and i==a))then local df=i.Position-s0;f.Position=UDim2.new(p0.X.Scale,p0.X.Offset+df.X,p0.Y.Scale,p0.Y.Offset+df.Y)end end));tc(U.InputEnded:Connect(function(i)if i==a or i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d,a=false,nil end end))end
for _,n in ipairs({"XV7_Key_UI","XV7_Unified_UI","XV7_ESP_Holder","XV7_HL_Holder"})do local g=GP:FindFirstChild(n);if g then pcall(function()g:Destroy()end)end end
local aOn,aBad,lLk,cTg=false,false,nil,nil
local S={AimBot=false,AimStrength="STRONG",AimPart="HEAD",NoRecoil=false,WallCheck=false,ESP=false,MoveBoost=false,FovEnabled=false,Fly=false,FlySpeed=60,RangePct=69,FOV=120,SpeedVal=35}
local bW,bJP,bJH,bUJ,bFV,fV,fG=nil,nil,nil,nil,nil,nil,nil
local function cm()return workspace.CurrentCamera end
local function stgA()return S.AimStrength~="WEAK"end
local function wlA()return not stgA()and(S.WallCheck~=false)end
local function rPx()local c=cm();local mD=c and math.max(120,math.min(c.ViewportSize.X,c.ViewportSize.Y)*0.42)or 200;local p=math.clamp((S.RangePct or 0)/100,0,1);return math.clamp(math.floor(18+p*(mD-18)),18,220)end
local function lrA()local p=math.clamp((S.RangePct or 0)/100,0,1);return not stgA()and math.clamp(0.09+p*0.15,0.09,0.24)or math.clamp(0.95+p*0.05,0.95,1.0)end
local function aOk(fc)return type(S.RangePct)=="number"and S.RangePct>=0 and S.RangePct<=100 and not(fc and fc.Parent==nil)end
local function gPt(ch)if not ch then return nil end;if S.AimPart=="TORSO"then return ch:FindFirstChild("HumanoidRootPart")or ch:FindFirstChild("UpperTorso")or ch:FindFirstChild("Torso")or ch:FindFirstChild("Head")end;return ch:FindFirstChild("Head")or ch:FindFirstChild("HumanoidRootPart")or ch:FindFirstChild("UpperTorso")or ch:FindFirstChild("Torso")end
local function cSt(h)if not h then return end;if not bW and type(h.WalkSpeed)=="number"and h.WalkSpeed>0 then bW=h.WalkSpeed end;if bJP==nil and h.JumpPower~=nil then bJP=h.JumpPower end;if bJH==nil and h.JumpHeight~=nil then bJH=h.JumpHeight end;if bUJ==nil then bUJ=h.UseJumpPower end end
local function clrF()if fV then pcall(function()fV:Destroy()end);
