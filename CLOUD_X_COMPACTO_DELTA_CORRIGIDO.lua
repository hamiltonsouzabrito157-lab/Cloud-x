-- CLOUD X COMPACTO 1/7
-- Apelidos: U2=UDim2.new UO=fromOffset US=fromScale V2=Vector2.new RGB=Color3.fromRGB G/GB=Gotham/Bold
print("CLOUD X: iniciando...")
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
local TweenService=game:GetService("TweenService")
local HttpService=game:GetService("HttpService")
local LocalPlayer=Players.LocalPlayer
local Camera=workspace.CurrentCamera
local U2,UO,US,V2,RGB=UDim2.new,UDim2.fromOffset,UDim2.fromScale,Vector2.new,Color3.fromRGB
local G,GB,LEFT,LO,AY=Enum.Font.Gotham,Enum.Font.GothamBold,Enum.TextXAlignment.Left,Enum.SortOrder.LayoutOrder,Enum.AutomaticSize.Y
local WHITE=Color3.new(1,1,1)

local Settings={
ESP=false,Boxes=false,Lines=false,Names=false,Chams=false,
HealthESP=false,SkeletonESP=false,ChinHat=false,ChinHatRGB=true,ChinHatColor="Roxo",ChinHatSize=1,ChinHatHeight=2.5,ChinHatTransparency=0,ChinHatThickness=1.5,HealthPos="Cima",
ESPMaxDistance=1500,
BoxColor="Roxo",BoxThickness=1.5,BoxTransparency=0,
LineColor="Roxo",LineThickness=2,LineTransparency=0,
NameColor="Branco",NameSize=13,
ChamsColor="Roxo",ChamsTransparency=0.65,
HealthWidth=4,
SkeletonColor="Roxo",SkeletonThickness=2,
BackAlert=false,ShowFOV=false,FOV=120,
AimAssist=false,AimPart="Head",AimSmooth=0.18,AimPriority="Mira",
PredictionEnabled=false,PredictionTime=0.15,IgnoreDead=true,IgnoreTeam=false,
Fly=false,Noclip=false,FlySpeed=50
}
local Defaults={}
for k,v in pairs(Settings)do Defaults[k]=v end

local UI={Accent=1,Theme="Escuro",Opacity=100,ShowFPS=false,Notify=true,Drag=true,MenuKey=Enum.KeyCode.Insert}
local Accents={{"Roxo",RGB(160,40,255)},{"Azul",RGB(45,120,255)},{"Verde",RGB(30,210,115)},{"Rosa",RGB(255,70,180)},{"Vermelho",RGB(240,45,85)},{"Ciano",RGB(20,210,230)},{"Dourado",RGB(240,180,40)},{"Branco",RGB(225,225,240)}}
local Themes={Escuro={Window=RGB(20,20,27),Side=RGB(16,16,22),Card=RGB(28,28,38)},Grafite={Window=RGB(27,27,27),Side=RGB(20,20,20),Card=RGB(38,38,38)}}
local Colors={Accent=Accents[1][2],AccentDark=Accents[1][2]:Lerp(Color3.new(0,0,0),0.35),Window=Themes.Escuro.Window,Side=Themes.Escuro.Side,Card=Themes.Escuro.Card,Text=RGB(236,236,241),Muted=RGB(138,138,153),Off=RGB(58,58,72),Green=RGB(29,158,117),Red=RGB(245,45,90)}
local Themed,Refreshers,Connections={},{},{}

local function Bind(o,p,k)
o[p]=Colors[k]
table.insert(Themed,{o,p,k})
end
local function OnRefresh(f)
table.insert(Refreshers,f)
f()
end
local function RefreshAll()
Colors.Accent=Accents[UI.Accent][2]
Colors.AccentDark=Colors.Accent:Lerp(Color3.new(0,0,0),0.35)
local t=Themes[UI.Theme]
Colors.Window,Colors.Side,Colors.Card=t.Window,t.Side,t.Card
for _,i in ipairs(Themed)do
if i[1] and i[1].Parent then i[1][i[2]]=Colors[i[3]] end
end
for _,f in ipairs(Refreshers)do f()end
end
local function Connect(s,f)
local c=s:Connect(f)
table.insert(Connections,c)
return c
end
local function New(c,p,par)
local o=Instance.new(c)
for k,v in pairs(p or{})do o[k]=v end
o.Parent=par
return o
end
local function Corner(o,r)New("UICorner",{CornerRadius=UDim.new(0,r or 10)},o)end
local function Stroke(o,k,t,tr)
local s=New("UIStroke",{Thickness=t or 1,Transparency=tr or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},o)
Bind(s,"Color",k or "AccentDark")
return s
end
local function Tween(o,d,p)
local t=TweenService:Create(o,TweenInfo.new(d or 0.2,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),p)
t:Play()
return t
end
local function Txt(par,p,k)
if p.BackgroundTransparency==nil then p.BackgroundTransparency=1 end
local t=New("TextLabel",p,par)
if k then Bind(t,"TextColor3",k)end
return t
end
local function Card(c,p,par)
p.BorderSizePixel=0
local o=New(c,p,par)
Bind(o,"BackgroundColor3","Card")
Corner(o,9)
return o
end
local function Div(par,p)
p.Size=U2(1,0,0,1)
p.BackgroundColor3=WHITE
p.BackgroundTransparency=0.92
p.BorderSizePixel=0
return New("Frame",p,par)
end
local function List(par,pad)return New("UIListLayout",{Padding=UDim.new(0,pad),SortOrder=LO},par)end
local function Press(i)return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function Move(i)return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end

local PlayerGui=LocalPlayer:WaitForChild("PlayerGui")
do
local old=PlayerGui:FindFirstChild("CloudX")
if old then old:Destroy()end
end
local ScreenGui=New("ScreenGui",{Name="CloudX",ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},PlayerGui)
local Main=New("CanvasGroup",{Name="Main",AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(600,380),BorderSizePixel=0},ScreenGui)
Bind(Main,"BackgroundColor3","Window")
Corner(Main,14)
Stroke(Main,"AccentDark",1.5,0.2)
local Header=New("Frame",{Name="Header",Size=U2(1,0,0,52),BackgroundTransparency=1},Main)
local logo=New("TextLabel",{Position=UO(14,11),Size=UO(30,30),BorderSizePixel=0,Text="☁",TextSize=18,TextColor3=WHITE,Font=GB},Header)
Bind(logo,"BackgroundColor3","AccentDark")
Corner(logo,9)
Txt(Header,{Position=UO(54,7),Size=UO(150,20),Text="CLOUD X",TextSize=15,Font=GB,TextXAlignment=LEFT},"Text")
Txt(Header,{Position=UO(54,27),Size=UO(150,14),Text="Painel de controle",TextSize=11,Font=G,TextXAlignment=LEFT},"Muted")
Corner(Txt(Header,{AnchorPoint=V2(1,0.5),Position=U2(1,-92,0.5,0),Size=UO(40,20),BackgroundColor3=WHITE,BackgroundTransparency=0.92,Text="v1.0",TextSize=11,Font=G},"Muted"),6)
Div(Header,{AnchorPoint=V2(0,1),Position=US(0,1)})
local function HBtn(x,t,s)
local b=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,x,0.5,0),Size=UO(30,28),Text=t,TextSize=s,Font=GB,AutoButtonColor=false},Header)
Bind(b,"BackgroundColor3","Card")
Bind(b,"TextColor3","Muted")
Corner(b,8)
return b
end
local Minimize,Close=HBtn(-48,"—",16),HBtn(-12,"×",22)
local Footer=New("Frame",{AnchorPoint=V2(0,1),Position=US(0,1),Size=U2(1,0,0,50),BackgroundTransparency=1},Main)
Div(Footer,{})
local FooterStatus=Txt(Footer,{Position=UO(14,0),Size=U2(1,-260,1,0),Text='<font color="rgb(29,158,117)">●</font>  Cloud X pronto',RichText=true,TextSize=12,Font=G,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd},"Muted")
local ResetButton=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,-132,0.5,0),Size=UO(84,30),Text="Resetar",TextSize=12,Font=G,AutoButtonColor=false},Footer)
Bind(ResetButton,"BackgroundColor3","Card")
Bind(ResetButton,"TextColor3","Text")
Corner(ResetButton,8)
local SaveButton=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,-12,0.5,0),Size=UO(112,30),Text="Salvar config",TextSize=12,TextColor3=WHITE,Font=GB,AutoButtonColor=false},Footer)
Bind(SaveButton,"BackgroundColor3","Accent")
Corner(SaveButton,8)-- CLOUD X COMPACTO 2/7
local Body=New("Frame",{Position=UO(0,52),Size=U2(1,0,1,-102),BackgroundTransparency=1},Main)
local Sidebar=New("Frame",{Size=U2(0,130,1,0),BorderSizePixel=0},Body)
Bind(Sidebar,"BackgroundColor3","Side")
List(Sidebar,4)
New("UIPadding",{PaddingTop=UDim.new(0,10),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)},Sidebar)
local Content=New("ScrollingFrame",{Name="Content",Position=U2(0,130,0,0),Size=U2(1,-130,1,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=U2(0,0,0,0),AutomaticCanvasSize=AY},Body)
Bind(Content,"ScrollBarImageColor3","Accent")
New("UIPadding",{PaddingTop=UDim.new(0,12),PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,14),PaddingBottom=UDim.new(0,12)},Content)
List(Content,6)
local Pages,NavButtons,CurrentPage={},{},nil
local function CreatePage(n)
local p=New("Frame",{Name=n,Size=U2(1,0,0,0),AutomaticSize=AY,BackgroundTransparency=1,Visible=false},Content)
List(p,6)
Pages[n]=p
return p
end
local function StyleNav()
for n,b in pairs(NavButtons)do
local a=n==CurrentPage
b.BackgroundTransparency=a and 0 or 1
b.TextColor3=a and WHITE or Colors.Muted
b.Font=a and GB or G
end
end
OnRefresh(StyleNav)
local function ShowPage(n)
for k,p in pairs(Pages)do p.Visible=k==n end
CurrentPage=n
StyleNav()
Content.CanvasPosition=Vector2.zero
end
local function CreateNav(n,s,o)
local b=New("TextButton",{Name=n,Size=U2(1,0,0,40),BackgroundTransparency=1,Text=s.."   "..n,TextSize=13,Font=G,TextXAlignment=LEFT,AutoButtonColor=false,LayoutOrder=o},Sidebar)
Bind(b,"BackgroundColor3","AccentDark")
Corner(b,9)
New("UIPadding",{PaddingLeft=UDim.new(0,10)},b)
b.Activated:Connect(function()ShowPage(n)end)
NavButtons[n]=b
end
CreateNav("Combate","⚔",1)
CreateNav("Visual","◉",2)
CreateNav("Movimento","➤",3)
CreateNav("Personalizar","✿",4)
local CombatPage,VisualPage,MovementPage,CustomizePage=CreatePage("Combate"),CreatePage("Visual"),CreatePage("Movimento"),CreatePage("Personalizar")
local function UpdateLayout()
local v=Camera.ViewportSize
local w=math.max(300,math.min(600,v.X-12))
local h=math.max(300,math.min(520,v.Y-24))
Main.Size=UO(w,h)
local nr=w<520
local s=nr and 92 or 130
Sidebar.Size=U2(0,s,1,0)
Content.Position=U2(0,s,0,0)
Content.Size=U2(1,-s,1,0)
for _,b in pairs(NavButtons)do
b.TextSize=nr and 10 or 13
b.Size=U2(1,0,0,nr and 36 or 40)
end
end
UpdateLayout()
Connect(Camera:GetPropertyChangedSignal("ViewportSize"),UpdateLayout)
local Toast=New("TextLabel",{AnchorPoint=V2(0.5,0),Position=U2(0.5,0,0,14),Size=UO(230,34),Text="",TextSize=12,Font=GB,Visible=false,ZIndex=60},ScreenGui)
Bind(Toast,"BackgroundColor3","Card")
Bind(Toast,"TextColor3","Text")
Corner(Toast,10)
Stroke(Toast,"Accent",1.2,0.3)
local NotifyId=0
local function Notify(t)
if not UI.Notify then return end
NotifyId=NotifyId+1
local id=NotifyId
Toast.Text=t
Toast.Visible=true
task.delay(1.6,function()
if NotifyId==id and Toast.Parent then Toast.Visible=false end
end)
end
local function SetStatus(t)FooterStatus.Text='<font color="rgb(29,158,117)">●</font>  '..t end
local function AddSection(par,t,o)
return Txt(par,{Size=U2(1,0,0,18),Text=t,TextSize=12,Font=G,TextXAlignment=LEFT,LayoutOrder=o},"Muted")
end
local function AddGrid(par,cols,ch,o)
local g=New("Frame",{Size=U2(1,0,0,0),AutomaticSize=AY,BackgroundTransparency=1,LayoutOrder=o},par)
local grid=New("UIGridLayout",{CellSize=U2(1/cols,-(math.ceil(8*(cols-1)/cols)+1),0,ch),CellPadding=UO(8,8),SortOrder=LO},g)
local function FitGrid()
local width=par.AbsoluteSize.X
local fitted=cols
if width>0 and width<360 then fitted=math.min(fitted,2) end
if width>0 and width<225 then fitted=1 end
local gap=8*(fitted-1)
grid.CellSize=U2(1/fitted,-math.ceil(gap/fitted),0,ch)
end
FitGrid()
par:GetPropertyChangedSignal("AbsoluteSize"):Connect(FitGrid)
return g
end
local function AddStack(par,o)
local s=New("Frame",{Size=U2(1,0,0,0),AutomaticSize=AY,BackgroundTransparency=1,LayoutOrder=o},par)
List(s,6)
return s
end
local function AddRow(par,t,h,o,top)
local r=Card("Frame",{Size=U2(1,0,0,h),LayoutOrder=o or 0},par)
Txt(r,{Position=top and UO(12,8) or UO(12,0),Size=top and U2(1,-24,0,18) or U2(0.5,-12,1,0),Text=t,TextSize=12,Font=G,TextXAlignment=LEFT},"Text")
return r
end
local function AddToggle(par,t,tbl,key,o)
local c=Card("TextButton",{Text="",AutoButtonColor=false,LayoutOrder=o or 0},par)
Txt(c,{Position=UO(10,0),Size=U2(1,-52,1,0),Text=t,TextSize=12,Font=G,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd},"Text")
local sw=New("Frame",{AnchorPoint=V2(1,0.5),Position=U2(1,-8,0.5,0),Size=UO(32,18),BorderSizePixel=0},c)
Corner(sw,9)
local kn=New("Frame",{AnchorPoint=V2(0,0.5),Size=UO(14,14),BackgroundColor3=WHITE,BorderSizePixel=0},sw)
Corner(kn,7)
local function State()
local e=tbl[key]
return e and Colors.Accent or Colors.Off,e and U2(1,-16,0.5,0) or U2(0,2,0.5,0)
end
OnRefresh(function()sw.BackgroundColor3,kn.Position=State()end)
c.Activated:Connect(function()
tbl[key]=not tbl[key]
local col,pos=State()
Tween(sw,0.15,{BackgroundColor3=col})
Tween(kn,0.15,{Position=pos})
Notify(t..": "..(tbl[key] and "ON" or "OFF"))
end)
return c
end-- CLOUD X COMPACTO 3/7
local function AddSlider(par,label,tbl,key,mn,mx,step,o,onChange)
local c=Card("Frame",{LayoutOrder=o or 0},par)
Txt(c,{Position=UO(12,6),Size=U2(1,-70,0,18),Text=label,TextSize=12,Font=G,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd},"Text")
local vl=Txt(c,{AnchorPoint=V2(1,0),Position=U2(1,-12,0,6),Size=UO(50,18),TextSize=12,Font=GB,TextXAlignment=Enum.TextXAlignment.Right},"Accent")
local hit=New("TextButton",{Position=U2(0,0,0,26),Size=U2(1,0,1,-26),BackgroundTransparency=1,Text=""},c)
local tr=New("Frame",{AnchorPoint=V2(0,0.5),Position=U2(0,12,0.5,0),Size=U2(1,-24,0,6),BorderSizePixel=0},hit)
Bind(tr,"BackgroundColor3","Off")
Corner(tr,4)
local fl=New("Frame",{Size=US(0,1),BorderSizePixel=0},tr)
Bind(fl,"BackgroundColor3","Accent")
Corner(fl,4)
Corner(New("Frame",{AnchorPoint=V2(0.5,0.5),Position=US(1,0.5),Size=UO(14,14),BackgroundColor3=WHITE,BorderSizePixel=0},fl),7)
local function Refresh()
fl.Size=US(math.clamp((tbl[key]-mn)/(mx-mn),0,1),1)
vl.Text=step<1 and string.format("%.2f",tbl[key]) or tostring(math.floor(tbl[key]+0.5))
end
OnRefresh(Refresh)
local function SetX(x)
local w=tr.AbsoluteSize.X
if w<=0 then return end
local a=math.clamp((x-tr.AbsolutePosition.X)/w,0,1)
local v=mn+a*(mx-mn)
v=math.floor(v/step+0.5)*step
v=math.floor(v*1000+0.5)/1000
tbl[key]=math.clamp(v,mn,mx)
Refresh()
if onChange then onChange()end
end
local dr=false
hit.InputBegan:Connect(function(i)
if Press(i)then
dr=true
Content.ScrollingEnabled=false
SetX(i.Position.X)
end
end)
Connect(UIS.InputChanged,function(i)
if dr and Move(i)then SetX(i.Position.X)end
end)
Connect(UIS.InputEnded,function(i)
if dr and Press(i)then
dr=false
Content.ScrollingEnabled=true
end
end)
return c
end

local function AddList(par,label,tbl,key,opts,names,o)
local c=Card("Frame",{LayoutOrder=o or 0},par)
Txt(c,{Position=UO(12,0),Size=U2(0.42,-12,1,0),Text=label,TextSize=12,Font=G,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd},"Text")
local b=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,-8,0.5,0),Size=U2(0.55,-8,0,30),BackgroundColor3=WHITE,BackgroundTransparency=0.92,BorderSizePixel=0,TextSize=12,Font=GB,AutoButtonColor=false},c)
Bind(b,"TextColor3","Text")
Corner(b,8)
local function Refresh()b.Text=(names and names[tbl[key]] or tostring(tbl[key])).."  ▾"end
OnRefresh(Refresh)
b.Activated:Connect(function()
tbl[key]=opts[(table.find(opts,tbl[key]) or 0)%#opts+1]
Refresh()
end)
return c
end

local function AddSegment(par,t,tbl,key,opts,onChange,o)
local row=AddRow(par,t,44,o)
local g=New("Frame",{AnchorPoint=V2(1,0.5),Position=U2(1,-8,0.5,0),Size=UO(#opts*76,28),BackgroundColor3=WHITE,BackgroundTransparency=0.92,BorderSizePixel=0},row)
Corner(g,8)
local bs={}
local function Refresh()
for op,b in pairs(bs)do
local a=tbl[key]==op
b.BackgroundColor3=Colors.AccentDark
b.BackgroundTransparency=a and 0 or 1
b.TextColor3=a and WHITE or Colors.Muted
b.Font=a and GB or G
end
end
for i,op in ipairs(opts)do
local b=New("TextButton",{Position=U2((i-1)/#opts,0,0,0),Size=U2(1/#opts,0,1,0),BorderSizePixel=0,Text=op,TextSize=12,AutoButtonColor=false},g)
Corner(b,8)
b.Activated:Connect(function()
tbl[key]=op
Refresh()
if onChange then onChange()end
end)
bs[op]=b
end
OnRefresh(Refresh)
return row
end

local function AddButton(par,t,cb,o)
local b=Card("TextButton",{Size=U2(1,0,0,38),Text=t,TextSize=12,Font=GB,AutoButtonColor=false,LayoutOrder=o or 0},par)
Bind(b,"TextColor3","Text")
Stroke(b,"AccentDark",1,0.5)
b.Activated:Connect(function()if cb then cb()end end)
return b
end
local function Toggles(par,tbl,list)
for i,d in ipairs(list)do AddToggle(par,d[1],tbl,d[2],i)end
end

-- CORES DO ESP
local ESPColorNames={"Roxo","Azul","Verde","Rosa","Vermelho","Ciano","Dourado","Branco"}
local function ESPColor(name)
for _,a in ipairs(Accents)do
if a[1]==name then return a[2]end
end
return Colors.Accent
end

-- OPÇÃO EXPANSÍVEL DO ESP
local function AddESPOption(parent,title,key,order,build)
local wrap=New("Frame",{Size=U2(1,0,0,0),AutomaticSize=AY,BackgroundTransparency=1,LayoutOrder=order},parent)
List(wrap,4)
local head=Card("Frame",{Size=U2(1,0,0,42)},wrap)
local name=Txt(head,{Position=UO(11,0),Size=U2(1,-105,1,0),Text=title,TextSize=12,Font=GB,TextXAlignment=LEFT},"Text")
local switch=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,-43,0.5,0),Size=UO(32,20),Text="",AutoButtonColor=false,BorderSizePixel=0},head)
Corner(switch,10)
local knob=New("Frame",{AnchorPoint=V2(0,0.5),Position=U2(0,3,0.5,0),Size=UO(14,14),BackgroundColor3=WHITE,BorderSizePixel=0},switch)
Corner(knob,8)
local arrow=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,-7,0.5,0),Size=UO(30,30),Text="⌄",TextSize=18,Font=GB,TextColor3=Colors.Muted,BackgroundTransparency=1,AutoButtonColor=false},head)
local panel=Card("Frame",{Size=U2(1,0,0,0),AutomaticSize=AY,Visible=false,BackgroundTransparency=0,LayoutOrder=2},wrap)
New("UIPadding",{PaddingTop=UDim.new(0,7),PaddingBottom=UDim.new(0,7),PaddingLeft=UDim.new(0,7),PaddingRight=UDim.new(0,7)},panel)
List(panel,6)
local function Refresh()
local on=Settings[key]
switch.BackgroundColor3=on and Colors.Accent or Colors.Off
knob.Position=on and U2(1,-17,0.5,0) or U2(0,3,0.5,0)
end
OnRefresh(Refresh)
switch.Activated:Connect(function()
Settings[key]=not Settings[key]
Refresh()
Notify(title..": "..(Settings[key] and "ON" or "OFF"))
end)
arrow.Activated:Connect(function()
panel.Visible=not panel.Visible
arrow.Text=panel.Visible and "⌃" or "⌄"
end)
local function AddESPList(label,k,opts,order)
local c=AddList(panel,label,Settings,k,opts,nil,order)
c.Size=U2(1,0,0,40)
return c
end
local function AddESPSlider(label,k,mn,mx,step,order)
local c=AddSlider(panel,label,Settings,k,mn,mx,step,order)
c.Size=U2(1,0,0,52)
return c
end
build(AddESPList,AddESPSlider)
return wrap
end

-- COMBATE
AddSection(CombatPage,"Funções",1)
Toggles(AddGrid(CombatPage,3,40,2),Settings,{{"Aim Assist","AimAssist"},{"Previsão","PredictionEnabled"},{"Ignorar mortos","IgnoreDead"},{"Ignorar time","IgnoreTeam"},{"Mostrar FOV","ShowFOV"}})
AddSection(CombatPage,"Ajustes",3)
do
local a=AddGrid(CombatPage,2,52,4)
AddList(a,"Parte do corpo",Settings,"AimPart",{"Head","HumanoidRootPart","UpperTorso"},{Head="Cabeça",HumanoidRootPart="Centro",UpperTorso="Peito"},1)
AddList(a,"Prioridade",Settings,"AimPriority",{"Mira","Distância"},nil,2)
AddSlider(a,"Tamanho do FOV",Settings,"FOV",40,300,10,3)
AddSlider(a,"Suavidade",Settings,"AimSmooth",0.05,1,0.05,4)
AddSlider(a,"Antecipação",Settings,"PredictionTime",0,0.5,0.05,5)
end

-- ESP EXPANSÍVEL
AddSection(VisualPage,"ESP - CONFIGURAÇÕES INDIVIDUAIS",1)
local ESPStack=AddStack(VisualPage,2)
AddESPOption(ESPStack,"Ativar ESP geral","ESP",1,function(_,slider)
slider("Distância máxima","ESPMaxDistance",100,3000,50,1)
end)
AddESPOption(ESPStack,"Caixas","Boxes",2,function(list,slider)
list("Cor","BoxColor",ESPColorNames,1)
slider("Espessura","BoxThickness",1,5,0.5,2)
slider("Transparência","BoxTransparency",0,1,0.05,3)
end)
AddESPOption(ESPStack,"Linhas","Lines",3,function(list,slider)
list("Cor","LineColor",ESPColorNames,1)
slider("Espessura","LineThickness",1,6,0.5,2)
slider("Transparência","LineTransparency",0,1,0.05,3)
list("Origem","LinesOrigin",{"Baixo","Cima"},4)
end)
AddESPOption(ESPStack,"Nomes","Names",4,function(list,slider)
list("Cor","NameColor",ESPColorNames,1)
slider("Tamanho do texto","NameSize",10,24,1,2)
end)
AddESPOption(ESPStack,"Chams / Destaque","Chams",5,function(list,slider)
list("Cor","ChamsColor",ESPColorNames,1)
slider("Transparência","ChamsTransparency",0,1,0.05,2)
end)
AddESPOption(ESPStack,"Vida","HealthESP",6,function(list,slider)
slider("Largura da barra","HealthWidth",2,10,1,1)
list("Posição","HealthPos",{"Lateral","Cima","Baixo"},2)
end)
AddESPOption(ESPStack,"Esqueleto","SkeletonESP",7,function(list,slider)
list("Cor","SkeletonColor",ESPColorNames,1)
slider("Espessura","SkeletonThickness",1,6,0.5,2)
end)
AddESPOption(ESPStack,"Chin Hat Wireframe","ChinHat",8,function(list,slider)
AddToggle(panel,"RGB animado",Settings,"ChinHatRGB",1)
list("Cor fixa","ChinHatColor",ESPColorNames,2)
slider("Tamanho","ChinHatSize",0.5,2.5,0.1,3)
slider("Altura acima da cabeça","ChinHatHeight",0.5,5,0.1,4)
slider("Transparência","ChinHatTransparency",0,1,0.05,5)
slider("Espessura das linhas","ChinHatThickness",0.5,4,0.5,6)
end)

AddSection(VisualPage,"Alertas",3)
Toggles(AddGrid(VisualPage,3,40,4),Settings,{{"Alerta atrás","BackAlert"}})

-- MOVIMENTO
AddSection(MovementPage,"Funções",1)
Toggles(AddGrid(MovementPage,3,40,2),Settings,{{"Fly","Fly"},{"Noclip","Noclip"}})
AddSection(MovementPage,"Ajustes",3)
AddSlider(AddGrid(MovementPage,2,52,4),"Velocidade do voo",Settings,"FlySpeed",10,150,5,1)-- CLOUD X COMPACTO 4/7

-- WAYPOINT MANAGER
local SavedWaypoints={}
local SelectedWaypoint=nil

AddSection(MovementPage,"WAYPOINT MANAGER",5)
local WaypointNameBox=New("TextBox",{
    Size=U2(1,0,0,36),
    BackgroundColor3=Colors.Card,
    BorderSizePixel=0,
    Text="",
    PlaceholderText="Nome do ponto (opcional)",
    PlaceholderColor3=Colors.Muted,
    TextColor3=Colors.Text,
    TextSize=12,
    Font=G,
    ClearTextOnFocus=false,
    LayoutOrder=6
},MovementPage)
Corner(WaypointNameBox,8)
New("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,8)},WaypointNameBox)

local WaypointList=New("Frame",{
    Size=U2(1,0,0,0),
    AutomaticSize=AY,
    BackgroundTransparency=1,
    LayoutOrder=7
},MovementPage)
List(WaypointList,5)

local WaypointStatus=Txt(MovementPage,{
    Size=U2(1,0,0,20),
    Text="Nenhum waypoint selecionado",
    TextSize=10,
    Font=G,
    TextXAlignment=LEFT,
    LayoutOrder=8
},"Muted")

local function RefreshWaypoints()
    for _,child in ipairs(WaypointList:GetChildren())do
        if child:IsA("TextButton")then child:Destroy()end
    end
    for index,point in ipairs(SavedWaypoints)do
        local row=AddButton(WaypointList,
            (SelectedWaypoint==index and "●  " or "○  ")..point.Name,
            function()
                SelectedWaypoint=index
                local char=LocalPlayer.Character
                local root=char and char:FindFirstChild("HumanoidRootPart")
                if root then
                    WaypointStatus.Text=string.format("%s  •  %.1f studs",point.Name,(point.Position-root.Position).Magnitude)
                else
                    WaypointStatus.Text=point.Name
                end
                RefreshWaypoints()
            end,index)
        row.Size=U2(1,0,0,32)
        row.TextXAlignment=LEFT
    end
end

local function SaveWaypoint()
    local char=LocalPlayer.Character
    local root=char and char:FindFirstChild("HumanoidRootPart")
    if not root then Notify("Personagem indisponível") return end
    local name=WaypointNameBox.Text
    if name=="" then name="Ponto "..tostring(#SavedWaypoints+1)end
    table.insert(SavedWaypoints,{Name=name,Position=root.Position})
    SelectedWaypoint=#SavedWaypoints
    WaypointNameBox.Text=""
    RefreshWaypoints()
    Notify("Waypoint salvo: "..name)
end

local function DeleteWaypoint()
    if not SelectedWaypoint or not SavedWaypoints[SelectedWaypoint]then
        Notify("Selecione um waypoint")
        return
    end
    local name=SavedWaypoints[SelectedWaypoint].Name
    table.remove(SavedWaypoints,SelectedWaypoint)
    SelectedWaypoint=nil
    WaypointStatus.Text="Nenhum waypoint selecionado"
    RefreshWaypoints()
    Notify("Waypoint removido: "..name)
end

local WaypointButtons=AddGrid(MovementPage,2,38,9)
AddButton(WaypointButtons,"＋  Salvar posição",SaveWaypoint,1)
AddButton(WaypointButtons,"✕  Excluir ponto",DeleteWaypoint,2)

local WaypointHUD=New("TextLabel",{
    Name="CloudX_WaypointHUD",
    AnchorPoint=V2(0.5,0.5),
    Position=US(0.5,0.5),
    Size=UO(190,42),
    BackgroundColor3=Colors.Card,
    BackgroundTransparency=0.12,
    BorderSizePixel=0,
    Text="◆ DESTINO",
    TextColor3=Colors.Text,
    TextSize=12,
    Font=GB,
    Visible=false,
    ZIndex=45
},ScreenGui)
Corner(WaypointHUD,9)
Stroke(WaypointHUD,"Accent",1.5,0.15)

local function UpdateWaypointHUD()
    local point=SelectedWaypoint and SavedWaypoints[SelectedWaypoint]
    if not point then
        WaypointHUD.Visible=false
        return
    end
    local char=LocalPlayer.Character
    local root=char and char:FindFirstChild("HumanoidRootPart")
    if not root then WaypointHUD.Visible=false return end
    local delta=point.Position-root.Position
    local screen,onScreen=Camera:WorldToViewportPoint(point.Position)
    WaypointHUD.Text=string.format("◆ %s  •  %.0f studs",point.Name,delta.Magnitude)
    WaypointHUD.Visible=true
    if onScreen and screen.Z>0 then
        WaypointHUD.Position=UO(screen.X,screen.Y-28)
    else
        WaypointHUD.Position=US(0.5,0.12)
    end
end

-- VEHICLE TELEPORT: localiza veículos com VehicleSeat no próprio jogo
local NearbyVehicles={}
local SelectedVehicle=nil
local VehicleSearchRadius=500

AddSection(MovementPage,"VEHICLE TELEPORT",10)
local VehicleStatus=Txt(MovementPage,{
    Size=U2(1,0,0,20),
    Text="Toque em Atualizar para procurar veículos próximos",
    TextSize=10,
    Font=G,
    TextXAlignment=LEFT,
    LayoutOrder=11
},"Muted")

local VehicleList=New("Frame",{
    Size=U2(1,0,0,0),
    AutomaticSize=AY,
    BackgroundTransparency=1,
    LayoutOrder=12
},MovementPage)
List(VehicleList,5)

local function GetVehicleSeat(model)
    if not model or not model:IsA("Model") then return nil end
    return model:FindFirstChildWhichIsA("VehicleSeat",true)
end

local function RefreshVehicles()
    table.clear(NearbyVehicles)
    SelectedVehicle=nil
    for _,child in ipairs(VehicleList:GetChildren())do
        if child:IsA("TextButton")then child:Destroy()end
    end

    local char=LocalPlayer.Character
    local root=char and char:FindFirstChild("HumanoidRootPart")
    if not root then
        VehicleStatus.Text="Personagem indisponível"
        return
    end

    local seen={}
    for _,obj in ipairs(workspace:GetDescendants())do
        if obj:IsA("VehicleSeat")then
            local model=obj:FindFirstAncestorOfClass("Model")
            if model and model~=char and not seen[model] and model:IsDescendantOf(workspace)then
                seen[model]=true
                local seat=GetVehicleSeat(model)
                if seat then
                    local distance=(seat.Position-root.Position).Magnitude
                    if distance<=VehicleSearchRadius then
                        table.insert(NearbyVehicles,{Model=model,Seat=seat,Distance=distance})
                    end
                end
            end
        end
    end

    table.sort(NearbyVehicles,function(a,b)return a.Distance<b.Distance end)
    if #NearbyVehicles==0 then
        VehicleStatus.Text="Nenhum veículo com VehicleSeat encontrado em 500 studs"
        return
    end

    VehicleStatus.Text=tostring(#NearbyVehicles).." veículo(s) encontrado(s) • raio: 500 studs"
    for index,vehicle in ipairs(NearbyVehicles)do
        local label=vehicle.Model.Name..string.format("  •  %.0f studs",vehicle.Distance)
        local row
        row=AddButton(VehicleList,label,function()
            SelectedVehicle=vehicle
            VehicleStatus.Text="Selecionado: "..vehicle.Model.Name..string.format(" • %.0f studs",vehicle.Distance)
            for _,button in ipairs(VehicleList:GetChildren())do
                if button:IsA("TextButton")then
                    button.BackgroundColor3=(button==row) and Colors.AccentDark or Colors.Card
                end
            end
        end,index)
        row.Size=U2(1,0,0,32)
        row.TextXAlignment=LEFT
        row.TextTruncate=Enum.TextTruncate.AtEnd
    end
end

local function TeleportToVehicle()
    local vehicle=SelectedVehicle
    if not vehicle or not vehicle.Model or not vehicle.Model.Parent or not vehicle.Seat or not vehicle.Seat.Parent then
        Notify("Atualize e selecione um veículo")
        return
    end
    local char=LocalPlayer.Character
    local root=char and char:FindFirstChild("HumanoidRootPart")
    local humanoid=char and char:FindFirstChildOfClass("Humanoid")
    if not root or not humanoid or humanoid.Health<=0 then
        Notify("Personagem indisponível")
        return
    end
    local seat=vehicle.Seat
    local target=seat.CFrame*CFrame.new(8,2.5,0)
    local ok=pcall(function()
        char:PivotTo(target)
        root.AssemblyLinearVelocity=Vector3.zero
        root.AssemblyAngularVelocity=Vector3.zero
    end)
    if ok then
        Notify("Teleportado para perto de: "..vehicle.Model.Name)
    else
        Notify("Não foi possível teleportar")
    end
end

local VehicleButtons=AddGrid(MovementPage,2,38,13)
AddButton(VehicleButtons,"⟳  Atualizar veículos",RefreshVehicles,1)
AddButton(VehicleButtons,"➤  Teleportar até veículo",TeleportToVehicle,2)

local ConfigFile,SavedConfig="CloudX_config.json",nil
local function CanFile()return typeof(writefile)=="function" and typeof(readfile)=="function"end
local function CollectConfig()
local d={Settings={},UI={},Waypoints={}}
for k,v in pairs(Settings)do d.Settings[k]=v end
for k,v in pairs(UI)do d.UI[k]=k=="MenuKey" and v.Name or v end
for _,point in ipairs(SavedWaypoints)do
    table.insert(d.Waypoints,{Name=point.Name,X=point.Position.X,Y=point.Position.Y,Z=point.Position.Z})
end
return d
end
local function ApplyConfig(d)
for k,v in pairs(d.Settings or{})do
if Settings[k]~=nil and type(v)==type(Settings[k])then Settings[k]=v end
end
for k,v in pairs(d.UI or{})do
if k=="MenuKey"then
local ok,kc=pcall(function()return Enum.KeyCode[v]end)
if ok and kc then UI.MenuKey=kc end
elseif UI[k]~=nil and type(v)==type(UI[k])then UI[k]=v end
end
if not Accents[UI.Accent]then UI.Accent=1 end
if not Themes[UI.Theme]then UI.Theme="Escuro"end
UI.Opacity=math.clamp(UI.Opacity,50,100)
if type(d.Waypoints)=="table"then
    table.clear(SavedWaypoints)
    SelectedWaypoint=nil
    for _,point in ipairs(d.Waypoints)do
        if type(point)=="table" and type(point.X)=="number" and type(point.Y)=="number" and type(point.Z)=="number" then
            table.insert(SavedWaypoints,{
                Name=tostring(point.Name or ("Ponto "..tostring(#SavedWaypoints+1))),
                Position=Vector3.new(point.X,point.Y,point.Z)
            })
        end
    end
    RefreshWaypoints()
    WaypointStatus.Text="Waypoints carregados: "..tostring(#SavedWaypoints)
end
RefreshAll()
end
local function SaveConfig()
SavedConfig=CollectConfig()
if CanFile()then
local ok=pcall(writefile,ConfigFile,HttpService:JSONEncode(SavedConfig))
SetStatus(ok and "Configuração salva" or "Salva só nesta sessão")
else SetStatus("Salva só nesta sessão")end
Notify("Configuração salva")
end
local function LoadConfig()
local d=SavedConfig
if CanFile()then
local ok,r=pcall(function()return HttpService:JSONDecode(readfile(ConfigFile))end)
if ok and type(r)=="table"then d=r end
end
if d then
ApplyConfig(d)
SetStatus("Configuração carregada")
Notify("Configuração carregada")
else
SetStatus("Nenhuma configuração salva")
Notify("Nenhuma configuração salva")
end
end
local function ResetConfig()
for k,v in pairs(Defaults)do Settings[k]=v end
UI.Accent,UI.Theme,UI.Opacity,UI.ShowFPS,UI.Notify,UI.Drag,UI.MenuKey=1,"Escuro",100,false,true,true,Enum.KeyCode.Insert
RefreshAll()
SetStatus("Configurações resetadas")
Notify("Configurações resetadas")
end
SaveButton.Activated:Connect(SaveConfig)
ResetButton.Activated:Connect(ResetConfig)
local WaitingKey=false
do
AddSection(CustomizePage,"Aparência do menu",1)
local stack=AddStack(CustomizePage,2)
local cr=AddRow(stack,"Cor de destaque",64,1,true)
local sw=New("Frame",{Position=UO(12,32),Size=U2(1,-24,0,24),BackgroundTransparency=1},cr)
New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,8),SortOrder=LO},sw)
local rings={}
for i,d in ipairs(Accents)do
local s=New("TextButton",{Size=UO(22,22),BackgroundColor3=d[2],BorderSizePixel=0,Text="",AutoButtonColor=false,LayoutOrder=i},sw)
Corner(s,11)
rings[i]=New("UIStroke",{Color=WHITE,Thickness=2,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},s)
s.Activated:Connect(function()
UI.Accent=i
RefreshAll()
Notify("Cor: "..d[1])
end)
end
OnRefresh(function()
for i,r in ipairs(rings)do r.Transparency=UI.Accent==i and 0 or 1 end
end)
AddSegment(stack,"Tema",UI,"Theme",{"Escuro","Grafite"},RefreshAll,2)
AddSlider(stack,"Opacidade",UI,"Opacity",50,100,5,3,function()Main.GroupTransparency=1-UI.Opacity/100 end).Size=U2(1,0,0,52)
OnRefresh(function()Main.GroupTransparency=1-UI.Opacity/100 end)
local kr=AddRow(stack,"Tecla do menu",44,4)
local kb=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,-8,0.5,0),Size=UO(100,28),BackgroundColor3=WHITE,BackgroundTransparency=0.92,BorderSizePixel=0,TextSize=12,Font=GB,AutoButtonColor=false},kr)
Bind(kb,"TextColor3","Accent")
Corner(kb,8)
OnRefresh(function()if not WaitingKey then kb.Text=UI.MenuKey.Name end end)
kb.Activated:Connect(function()
WaitingKey=true
kb.Text="Pressione..."
end)
Connect(UIS.InputBegan,function(i)
if WaitingKey and i.UserInputType==Enum.UserInputType.Keyboard then
UI.MenuKey=i.KeyCode
kb.Text=i.KeyCode.Name
Notify("Tecla do menu: "..i.KeyCode.Name)
task.delay(0.2,function()WaitingKey=false end)
end
end)
AddSection(CustomizePage,"Opções",3)
Toggles(AddGrid(CustomizePage,3,40,4),UI,{{"Mostrar FPS","ShowFPS"},{"Notificações","Notify"},{"Arrastar menu","Drag"}})
AddSection(CustomizePage,"Configuração",5)
local cf=AddGrid(CustomizePage,3,38,6)
AddButton(cf,"Salvar",SaveConfig,1)
AddButton(cf,"Carregar",LoadConfig,2)
AddButton(cf,"Resetar",ResetConfig,3)
end
local DisableButton=New("TextButton",{Size=U2(1,0,0,38),BackgroundColor3=RGB(100,15,65),BorderSizePixel=0,Text="✕   Desativar Cloud X",TextSize=12,TextColor3=WHITE,Font=GB,AutoButtonColor=false,LayoutOrder=7},CustomizePage)
Corner(DisableButton,9)
ShowPage("Combate")
local FOVCircle=New("Frame",{Name="FOVCircle",AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(Settings.FOV*2,Settings.FOV*2),BackgroundTransparency=1,Visible=false,ZIndex=20},ScreenGui)
Corner(FOVCircle,500)
Stroke(FOVCircle,"Accent",2,0.15)
local FPSLabel=New("TextLabel",{AnchorPoint=V2(1,0),Position=U2(1,-12,0,12),Size=UO(78,24),Text="60 FPS",TextSize=12,Font=GB,Visible=false,ZIndex=40},ScreenGui)
Bind(FPSLabel,"BackgroundColor3","Card")
Bind(FPSLabel,"TextColor3","Text")
Corner(FPSLabel,8)
local BackAlertFrame=New("Frame",{AnchorPoint=V2(0.5,1),Position=U2(0.5,0,1,-28),Size=UO(235,58),BackgroundTransparency=0.08,Visible=false,ZIndex=30},ScreenGui)
Bind(BackAlertFrame,"BackgroundColor3","Card")
Corner(BackAlertFrame,13)
Stroke(BackAlertFrame,"Accent",2)
New("TextLabel",{Position=UO(10,5),Size=U2(1,-20,0,23),BackgroundTransparency=1,Text="⚠  JOGADOR ATRÁS!",TextColor3=Colors.Red,TextSize=13,Font=GB,ZIndex=31},BackAlertFrame)
local BackAlertInfo=Txt(BackAlertFrame,{Position=UO(10,29),Size=U2(1,-20,0,20),Text="Detectado nas proximidades",TextSize=11,Font=G,ZIndex=31},"Text")-- CLOUD X COMPACTO 5/7
local ESPObjects={}
local ChinHatObjects={}
local CHIN_SEGMENTS=16
local IsValidPlayer

local function RemoveChinHat(p)
local d=ChinHatObjects[p]
if not d then return end
for _,o in ipairs(d.Objects)do
if o and o.Parent then o:Destroy()end
end
ChinHatObjects[p]=nil
end

local function CreateChinHat(p,head)
RemoveChinHat(p)
local data={Head=head,Objects={},Beams={}}
local radius=0.95
local rim={}
for i=1,CHIN_SEGMENTS do
local a=(i-1)*math.pi*2/CHIN_SEGMENTS
local att=New("Attachment",{Name="CloudX_ChinHatPoint",Position=Vector3.new(math.cos(a)*radius,0,math.sin(a)*radius)},head)
 table.insert(data.Objects,att)
 rim[i]=att
end
local apex=New("Attachment",{Name="CloudX_ChinHatApex",Position=Vector3.new(0,0.55,0)},head)
table.insert(data.Objects,apex)
local function AddWire(a,b)
local beam=New("Beam",{Name="CloudX_ChinHatWire",Attachment0=a,Attachment1=b,FaceCamera=true,Width0=Settings.ChinHatThickness*0.025,Width1=Settings.ChinHatThickness*0.025,LightEmission=0.8,Segments=1,CurveSize0=0,CurveSize1=0,Transparency=NumberSequence.new(Settings.ChinHatTransparency)},head)
beam.Color=ColorSequence.new(ESPColor(Settings.ChinHatColor))
table.insert(data.Objects,beam)
table.insert(data.Beams,beam)
end
for i=1,CHIN_SEGMENTS do
AddWire(rim[i],rim[i%CHIN_SEGMENTS+1])
AddWire(rim[i],apex)
end
ChinHatObjects[p]=data
return data
end

local function UpdateChinHat(p)
if not Settings.ChinHat or not IsValidPlayer(p)then
RemoveChinHat(p)
return
end
local head=p.Character and p.Character:FindFirstChild("Head")
if not head or not head:IsA("BasePart")then
RemoveChinHat(p)
return
end
local data=ChinHatObjects[p]
if not data or data.Head~=head or not head.Parent then data=CreateChinHat(p,head)end
local size=Settings.ChinHatSize
local height=Settings.ChinHatHeight
for i=1,CHIN_SEGMENTS do
local a=(i-1)*math.pi*2/CHIN_SEGMENTS
local att=data.Objects[i]
att.Position=Vector3.new(math.cos(a)*0.95*size,height,math.sin(a)*0.95*size)
end
local apex=data.Objects[CHIN_SEGMENTS+1]
apex.Position=Vector3.new(0,height+0.55*size,0)
local color
if Settings.ChinHatRGB then
color=Color3.fromHSV((os.clock()*0.22)%1,1,1)
else
color=ESPColor(Settings.ChinHatColor)
end
for _,beam in ipairs(data.Beams)do
beam.Color=ColorSequence.new(color)
beam.Width0=Settings.ChinHatThickness*0.025
beam.Width1=Settings.ChinHatThickness*0.025
beam.Transparency=NumberSequence.new(Settings.ChinHatTransparency)
end
end

IsValidPlayer=function(p)
if p==LocalPlayer then return false end
local c=p.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
return c~=nil and h~=nil and r~=nil and h.Health>0
end

local function HideESP(p)
local d=ESPObjects[p]
if not d then return end
d.Billboard.Enabled=false
d.Highlight.Enabled=false
d.Line.Visible=false
d.Box.Visible=false
d.HealthBg.Visible=false
for _,l in ipairs(d.Skeleton)do l.Visible=false end
end

local function RemoveESP(p)
local d=ESPObjects[p]
if not d then return end
for k,o in pairs(d)do
if k=="Skeleton"then
for _,l in ipairs(o)do l:Destroy()end
else o:Destroy()end
end
ESPObjects[p]=nil
end

local SkeletonConnections={{"Head","UpperTorso"},{"Head","Torso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}

local function CreateESP(p)
if p==LocalPlayer or ESPObjects[p]then return end
local bb=New("BillboardGui",{Name="CloudX_ESP",Size=UO(150,35),StudsOffset=Vector3.new(0,3,0),AlwaysOnTop=true,Enabled=false},ScreenGui)
local lb=New("TextLabel",{Size=US(1,1),BackgroundTransparency=1,Text=p.Name,TextColor3=ESPColor(Settings.NameColor),TextStrokeTransparency=0.2,TextSize=Settings.NameSize,Font=GB},bb)
local hl=New("Highlight",{Name="CloudX_Highlight",FillColor=ESPColor(Settings.ChamsColor),OutlineColor=ESPColor(Settings.ChamsColor),FillTransparency=Settings.ChamsTransparency,OutlineTransparency=0,Enabled=false},ScreenGui)
local ln=New("Frame",{AnchorPoint=V2(0.5,0.5),BackgroundColor3=ESPColor(Settings.LineColor),BackgroundTransparency=Settings.LineTransparency,BorderSizePixel=0,Visible=false,ZIndex=15},ScreenGui)
local bx=New("Frame",{Name="CloudX_Box",BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=14},ScreenGui)
local bs=New("UIStroke",{Color=ESPColor(Settings.BoxColor),Thickness=Settings.BoxThickness,Transparency=Settings.BoxTransparency,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},bx)
local hb=New("Frame",{Name="CloudX_Health",BackgroundColor3=RGB(30,30,36),BorderSizePixel=0,Visible=false,ZIndex=17},ScreenGui)
Corner(hb,3)
local hf=New("Frame",{BorderSizePixel=0,ZIndex=18},hb)
Corner(hf,3)
local sk={}
for i=1,#SkeletonConnections do
sk[i]=New("Frame",{Name="CloudX_SkeletonLine",AnchorPoint=V2(0.5,0.5),Size=UO(0,Settings.SkeletonThickness),BackgroundColor3=ESPColor(Settings.SkeletonColor),BorderSizePixel=0,Visible=false,ZIndex=16},ScreenGui)
end
ESPObjects[p]={Billboard=bb,Label=lb,Highlight=hl,Line=ln,Box=bx,BoxStroke=bs,HealthBg=hb,HealthFill=hf,Skeleton=sk}
end

local function GetScreenBox(c,r,h)
local hd=c:FindFirstChild("Head")
local top=r.Position.Y+2.5
if hd and hd:IsA("BasePart")then top=hd.Position.Y+hd.Size.Y/2+0.1 end
local down=3
if h.RigType==Enum.HumanoidRigType.R15 then down=r.Size.Y/2+h.HipHeight end
local p=r.Position
local a=Camera:WorldToViewportPoint(Vector3.new(p.X,top,p.Z))
local b=Camera:WorldToViewportPoint(Vector3.new(p.X,p.Y-down,p.Z))
if a.Z<=0 or b.Z<=0 then return nil end
local ht=math.abs(b.Y-a.Y)
if ht<4 then return nil end
local w=ht*0.55
return (a.X+b.X)/2-w/2,math.min(a.Y,b.Y),w,ht
end

local function UpdateBox(d,x,y,w,h)
if Settings.Boxes and x then
d.Box.Position=UO(x,y)
d.Box.Size=UO(w,h)
d.BoxStroke.Color=ESPColor(Settings.BoxColor)
d.BoxStroke.Thickness=Settings.BoxThickness
d.BoxStroke.Transparency=Settings.BoxTransparency
d.Box.Visible=true
else
d.Box.Visible=false
end
end

local function UpdateHealthESP(d,hum,x,y,w,h)
if not Settings.HealthESP or not x then
d.HealthBg.Visible=false
return
end
local pc=math.clamp(hum.Health/math.max(hum.MaxHealth,1),0,1)
local bg,fl,m=d.HealthBg,d.HealthFill,Settings.HealthPos
local width=Settings.HealthWidth
if m=="Lateral"then
bg.Position=UO(x-width-3,y)
bg.Size=UO(width,h)
fl.AnchorPoint=V2(0,1)
fl.Position=US(0,1)
fl.Size=US(1,pc)
else
local len=math.max(w,24)
bg.Position=UO(x+w/2-len/2,m=="Baixo" and y+h+4 or y-8)
bg.Size=UO(len,width)
fl.AnchorPoint=V2(0,0)
fl.Position=US(0,0)
fl.Size=US(pc,1)
end
fl.BackgroundColor3=RGB(235,55,65):Lerp(RGB(40,220,100),pc)
bg.Visible=true
end

local function UpdateChams(p,d)
if Settings.ESP and Settings.Chams and IsValidPlayer(p)then
d.Highlight.Adornee=p.Character
d.Highlight.FillColor=ESPColor(Settings.ChamsColor)
d.Highlight.OutlineColor=ESPColor(Settings.ChamsColor)
d.Highlight.FillTransparency=Settings.ChamsTransparency
d.Highlight.Enabled=true
else
d.Highlight.Enabled=false
end
end

local function DrawSkeletonLine(l,a,b)
local d=b-a
local len=d.Magnitude
if len<1 then return false end
l.Position=UO((a.X+b.X)/2,(a.Y+b.Y)/2)
l.Size=UO(len,Settings.SkeletonThickness)
l.Rotation=math.deg(math.atan2(d.Y,d.X))
l.BackgroundColor3=ESPColor(Settings.SkeletonColor)
l.Visible=true
return true
end

local function UpdateSkeletonESP(d,c)
for i,cn in ipairs(SkeletonConnections)do
local l=d.Skeleton[i]
local drawn=false
if Settings.SkeletonESP then
local a=c:FindFirstChild(cn[1])
local b=c:FindFirstChild(cn[2])
if a and b and a:IsA("BasePart")and b:IsA("BasePart")then
local sa,va=Camera:WorldToViewportPoint(a.Position)
local sb,vb=Camera:WorldToViewportPoint(b.Position)
if va and vb and sa.Z>0 and sb.Z>0 then
drawn=DrawSkeletonLine(l,V2(sa.X,sa.Y),V2(sb.X,sb.Y))
end
end
end
if not drawn then l.Visible=false end
end
end

local function UpdateESP(p,d)
if not d then return end
if not Settings.ESP or not IsValidPlayer(p)then
HideESP(p)
UpdateChams(p,d)
return
end
local c=p.Character
local r=c:FindFirstChild("HumanoidRootPart")
local h=c:FindFirstChildOfClass("Humanoid")
local distance=(Camera.CFrame.Position-r.Position).Magnitude
if distance>Settings.ESPMaxDistance then
HideESP(p)
UpdateChams(p,d)
return
end
d.Billboard.Adornee=r
d.Billboard.Enabled=Settings.Names
d.Label.Text=p.Name.."  ["..math.floor(distance).."m]"
d.Label.TextColor3=ESPColor(Settings.NameColor)
d.Label.TextSize=Settings.NameSize
d.Highlight.Adornee=c
d.Highlight.Enabled=Settings.Chams
d.Highlight.FillColor=ESPColor(Settings.ChamsColor)
d.Highlight.OutlineColor=ESPColor(Settings.ChamsColor)
d.Highlight.FillTransparency=Settings.ChamsTransparency
d.Line.BackgroundColor3=ESPColor(Settings.LineColor)
d.Line.BackgroundTransparency=Settings.LineTransparency
local sp,on=Camera:WorldToViewportPoint(r.Position)
if Settings.Lines and on and sp.Z>0 then
local o=V2(Camera.ViewportSize.X/2,Settings.LinesOrigin=="Cima"and 0 or Camera.ViewportSize.Y)
local t=V2(sp.X,sp.Y)
local dl=t-o
d.Line.Position=UO((o.X+t.X)/2,(o.Y+t.Y)/2)
d.Line.Size=UO(dl.Magnitude,Settings.LineThickness)
d.Line.Rotation=math.deg(math.atan2(dl.Y,dl.X))
d.Line.Visible=true
else
d.Line.Visible=false
end
local x,y,w,ht=GetScreenBox(c,r,h)
UpdateBox(d,x,y,w,ht)
UpdateHealthESP(d,h,x,y,w,ht)
UpdateSkeletonESP(d,c)
UpdateChams(p,d)
end

for _,p in ipairs(Players:GetPlayers())do CreateESP(p)end
Connect(Players.PlayerAdded,CreateESP)
Connect(Players.PlayerRemoving,function(p)
RemoveESP(p)
RemoveChinHat(p)
end)-- CLOUD X COMPACTO 6/7
local function UpdateBackAlert()
local c=LocalPlayer.Character
local r=c and c:FindFirstChild("HumanoidRootPart")
if not Settings.BackAlert or not r then
BackAlertFrame.Visible=false
return
end
local found,near=nil,math.huge
for _,p in ipairs(Players:GetPlayers())do
if IsValidPlayer(p)then
local off=p.Character.HumanoidRootPart.Position-r.Position
local dist=off.Magnitude
if dist<100 and r.CFrame.LookVector:Dot(off.Unit)<-0.35 and dist<near then
near=dist
found=p
end
end
end
if found then
BackAlertFrame.Visible=true
BackAlertInfo.Text=found.Name.."  •  "..math.floor(near).." studs"
else
BackAlertFrame.Visible=false
end
end

local function GetAimPart(c)
if not c then return nil end
return c:FindFirstChild(Settings.AimPart)or c:FindFirstChild("Head")or c:FindFirstChild("HumanoidRootPart")
end
local function IsEnemy(p)
if p==LocalPlayer or not IsValidPlayer(p)then return false end
if Settings.IgnoreTeam and LocalPlayer.Team~=nil and p.Team==LocalPlayer.Team then return false end
if Settings.IgnoreDead then
local h=p.Character:FindFirstChildOfClass("Humanoid")
if not h or h.Health<=0 then return false end
end
return true
end
local function GetClosestTarget()
local best,bs=nil,math.huge
local ctr=V2(Camera.ViewportSize.X/2,Camera.ViewportSize.Y/2)
for _,p in ipairs(Players:GetPlayers())do
if IsEnemy(p)then
local part=GetAimPart(p.Character)
if part and part:IsA("BasePart")then
local s,vis=Camera:WorldToViewportPoint(part.Position)
if vis then
local fc=(V2(s.X,s.Y)-ctr).Magnitude
if fc<=Settings.FOV then
local score=fc
if Settings.AimPriority=="Distância"then score=(part.Position-Camera.CFrame.Position).Magnitude end
if score<bs then
bs=score
best=part
end
end
end
end
end
end
return best
end

local FlyControls=New("Frame",{AnchorPoint=V2(1,0.5),Position=U2(1,-18,0.5,0),Size=UO(48,112),BackgroundTransparency=1,Visible=false,ZIndex=25},ScreenGui)
local FlyVertical=0
local function FlyBtn(y,t,v)
local b=New("TextButton",{Position=UO(0,y),Size=UO(44,44),BorderSizePixel=0,Text=t,TextColor3=WHITE,TextSize=18,Font=GB,ZIndex=26},FlyControls)
Bind(b,"BackgroundColor3","AccentDark")
Corner(b,12)
b.InputBegan:Connect(function(i)if Press(i)then FlyVertical=v end end)
end
FlyBtn(0,"▲",1)
FlyBtn(54,"▼",-1)
Connect(UIS.InputEnded,function(i)if Press(i)then FlyVertical=0 end end)
local FlyVelocity,FlyGyro,FlyRoot=nil,nil,nil
local function StopFly()
if FlyVelocity then FlyVelocity:Destroy()FlyVelocity=nil end
if FlyGyro then FlyGyro:Destroy()FlyGyro=nil end
FlyRoot=nil
FlyControls.Visible=false
end
local function StartFly()
local c=LocalPlayer.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
local r=c and c:FindFirstChild("HumanoidRootPart")
if not h or not r then
Settings.Fly=false
RefreshAll()
return
end
StopFly()
FlyRoot=r
FlyVelocity=New("BodyVelocity",{Name="CloudX_FlyVelocity",MaxForce=Vector3.new(1e6,1e6,1e6),Velocity=Vector3.zero},r)
FlyGyro=New("BodyGyro",{Name="CloudX_FlyGyro",MaxTorque=Vector3.new(1e6,1e6,1e6),P=9000,CFrame=Camera.CFrame},r)
FlyControls.Visible=true
end
local NoclipParts={}
local function RestoreNoclip()
for p,v in pairs(NoclipParts)do
if p and p.Parent then p.CanCollide=v end
end
table.clear(NoclipParts)
end
local function UpdateNoclip()
local c=LocalPlayer.Character
if not Settings.Noclip or not c then
RestoreNoclip()
return
end
for _,p in ipairs(c:GetDescendants())do
if p:IsA("BasePart")then
if NoclipParts[p]==nil then NoclipParts[p]=p.CanCollide end
p.CanCollide=false
end
end
end-- CLOUD X COMPACTO 7/7
local FloatButton=New("TextButton",{Name="CloudX_Float",AnchorPoint=V2(1,1),Position=U2(1,-18,1,-75),Size=UO(52,52),BorderSizePixel=0,Text="C",TextColor3=WHITE,TextSize=25,Font=Enum.Font.GothamBlack,Visible=false,Active=true,ZIndex=50},ScreenGui)
Bind(FloatButton,"BackgroundColor3","AccentDark")
Corner(FloatButton,50)
Stroke(FloatButton,"Accent",2)
local FloatDragging,FloatMoved,FloatStart,FloatStartPosition,FloatTouch=false,false,nil,nil,nil
FloatButton.InputBegan:Connect(function(i)
if Press(i)then
FloatDragging=true
FloatMoved=false
FloatTouch=i.UserInputType==Enum.UserInputType.Touch and i or nil
FloatStart=i.Position
FloatStartPosition=FloatButton.Position
end
end)
Connect(UIS.InputChanged,function(i)
if not FloatDragging or not FloatStart then return end
if not(i.UserInputType==Enum.UserInputType.MouseMovement or(i.UserInputType==Enum.UserInputType.Touch and i==FloatTouch))then return end
local d=i.Position-FloatStart
if math.abs(d.X)>6 or math.abs(d.Y)>6 then FloatMoved=true end
if FloatMoved then
local v=Camera.ViewportSize
local right=math.clamp(-FloatStartPosition.X.Offset-d.X,0,math.max(0,v.X-FloatButton.AbsoluteSize.X))
local bottom=math.clamp(-FloatStartPosition.Y.Offset-d.Y,0,math.max(0,v.Y-FloatButton.AbsoluteSize.Y))
FloatButton.Position=U2(1,-right,1,-bottom)
end
end)
Connect(UIS.InputEnded,function(i)
local ended=i.UserInputType==Enum.UserInputType.MouseButton1 or(i.UserInputType==Enum.UserInputType.Touch and i==FloatTouch)
if not FloatDragging or not ended then return end
local moved=FloatMoved
FloatDragging,FloatMoved,FloatTouch,FloatStart,FloatStartPosition=false,false,nil,nil,nil
if not moved then
Main.Visible=true
FloatButton.Visible=false
end
end)
Minimize.Activated:Connect(function()
Main.Visible=false
FloatButton.Visible=true
end)
Connect(UIS.InputBegan,function(i,pr)
if pr or WaitingKey then return end
if i.KeyCode==UI.MenuKey then
Main.Visible=not Main.Visible
FloatButton.Visible=not Main.Visible
end
end)
local dragging,dragStart,startPosition=false,nil,nil
Header.InputBegan:Connect(function(i)
if not UI.Drag then return end
if Press(i)then
dragging=true
dragStart=i.Position
startPosition=Main.Position
end
end)
Connect(UIS.InputChanged,function(i)
if dragging and Move(i)then
local d=i.Position-dragStart
Main.Position=U2(startPosition.X.Scale,startPosition.X.Offset+d.X,startPosition.Y.Scale,startPosition.Y.Offset+d.Y)
end
end)
Connect(UIS.InputEnded,function(i)if Press(i)then dragging=false end end)
local SmoothFPS=60
Connect(RunService.RenderStepped,function(dt)
if not ScreenGui.Parent then return end
if workspace.CurrentCamera and Camera~=workspace.CurrentCamera then
Camera=workspace.CurrentCamera
UpdateLayout()
end
if UI.ShowFPS then
SmoothFPS=SmoothFPS+((1/math.max(dt,0.001))-SmoothFPS)*0.1
FPSLabel.Text=math.floor(SmoothFPS+0.5).." FPS"
FPSLabel.Visible=true
else
FPSLabel.Visible=false
end
FOVCircle.Visible=Settings.ShowFOV
FOVCircle.Size=UO(Settings.FOV*2,Settings.FOV*2)
FOVCircle.Position=US(0.5,0.5)
for p,d in pairs(ESPObjects)do UpdateESP(p,d)end
for _,p in ipairs(Players:GetPlayers())do
if p~=LocalPlayer then UpdateChinHat(p)end
end
UpdateBackAlert()
if Settings.Fly then
if not FlyVelocity or not FlyGyro or not FlyRoot or not FlyRoot.Parent then StartFly()end
if FlyVelocity and FlyGyro and FlyRoot then
local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
local md=h and h.MoveDirection or Vector3.zero
local v=FlyVertical
if UIS:IsKeyDown(Enum.KeyCode.Space)then v=1
elseif UIS:IsKeyDown(Enum.KeyCode.LeftControl)then v=-1 end
FlyVelocity.Velocity=md*Settings.FlySpeed+Vector3.new(0,v*Settings.FlySpeed,0)
FlyGyro.CFrame=Camera.CFrame
end
elseif FlyVelocity or FlyGyro then
StopFly()
end
UpdateNoclip()
local aim=Settings.AimAssist
if aim and not UIS.TouchEnabled then aim=UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)end
if aim then
local t=GetClosestTarget()
if t and t.Parent then
local pos=t.Position
if Settings.PredictionEnabled then
local r=t.Parent:FindFirstChild("HumanoidRootPart")
if r then pos=pos+r.AssemblyLinearVelocity*Settings.PredictionTime end
end
Camera.CFrame=Camera.CFrame:Lerp(CFrame.lookAt(Camera.CFrame.Position,pos),math.clamp(Settings.AimSmooth,0.01,1))
end
end
end)
local Closing=false
local function CloseMenu()
if Closing then return end
Closing=true
Settings.Fly=false
Settings.Noclip=false
StopFly()
RestoreNoclip()
for _,c in ipairs(Connections)do c:Disconnect()end
table.clear(Connections)
for p in pairs(ESPObjects)do RemoveESP(p)end
for p in pairs(ChinHatObjects)do RemoveChinHat(p)end
ScreenGui:Destroy()
end
Close.Activated:Connect(CloseMenu)
DisableButton.Activated:Connect(CloseMenu)
ScreenGui.Destroying:Connect(function()
StopFly()
RestoreNoclip()
for _,c in ipairs(Connections)do c:Disconnect()end
end)
print("CLOUD X: carregado!")-- CLOUD X COMPACTO 7B
local function Mini()
Main.Visible=false
FloatButton.Visible=true
end
Minimize.Active=true
Minimize.ZIndex=5
Minimize.InputBegan:Connect(function(i)
if Press(i)then Mini()end
end)
Minimize.MouseButton1Click:Connect(Mini)
Minimize.TouchTap:Connect(Mini)-- CLOUD X COMPACTO 7C
local Lighting=game:GetService("Lighting")
local Camera=workspace.CurrentCamera

Settings.Fullbright=false
Settings.CamFOVOn=false
Settings.CamFOV=70
Defaults.Fullbright=false
Defaults.CamFOVOn=false
Defaults.CamFOV=70

AddSection(VisualPage,"Ambiente e câmera",7)
Toggles(AddGrid(VisualPage,3,40,8),Settings,{
{"Fullbright","Fullbright"},
{"Zoom da câmera","CamFOVOn"}
})
AddSlider(AddGrid(VisualPage,2,52,9),"Campo de visão",Settings,"CamFOV",20,120,5,1)

local FBOn=false
local FBOrig={}
local FBAtm={}
local CamOrig=nil

local function FBEnable()
if FBOn then return end
FBOrig={
Brightness=Lighting.Brightness,
ClockTime=Lighting.ClockTime,
FogEnd=Lighting.FogEnd,
GlobalShadows=Lighting.GlobalShadows,
Ambient=Lighting.Ambient,
OutdoorAmbient=Lighting.OutdoorAmbient
}
FBAtm={}
for _,v in ipairs(Lighting:GetChildren())do
if v:IsA("Atmosphere")then
FBAtm[v]={v.Density,v.Haze}
end
end
FBOn=true
end

local function FBDisable()
if not FBOn then return end
for k,v in pairs(FBOrig)do Lighting[k]=v end
for a,v in pairs(FBAtm)do
if a.Parent then
a.Density=v[1]
a.Haze=v[2]
end
end
FBAtm={}
FBOn=false
end

local function RestoreAll()
if FBOn then FBDisable()end
if CamOrig then
local cam=workspace.CurrentCamera
if cam then cam.FieldOfView=CamOrig end
CamOrig=nil
end
end

local function UpdateFullbright()
if Settings.Fullbright then
if not FBOn then FBEnable()end
Lighting.Brightness=2
Lighting.ClockTime=14
Lighting.FogEnd=100000
Lighting.GlobalShadows=false
Lighting.Ambient=Color3.new(1,1,1)
Lighting.OutdoorAmbient=Color3.new(1,1,1)
else
FBDisable()
end
end

local function UpdateCameraFOV()
local cam=workspace.CurrentCamera
if not cam then return end
if Settings.CamFOVOn then
if not CamOrig then CamOrig=cam.FieldOfView end
cam.FieldOfView=Settings.CamFOV
else
if CamOrig then
cam.FieldOfView=CamOrig
CamOrig=nil
end
end
end

RunService.RenderStepped:Connect(function()
UpdateFullbright()
UpdateCameraFOV()
end)-- CLOUD X COMPACTO 7D
Settings.SilentAim=false
Settings.SilentMouse=true
Settings.SilentRay=true
Defaults.SilentAim=false
Defaults.SilentMouse=true
Defaults.SilentRay=true

AddSection(CombatPage,"Silent Aim",5)
Toggles(AddGrid(CombatPage,3,40,6),Settings,{
{"Silent Aim","SilentAim"},
{"Via mouse","SilentMouse"},
{"Via raycast","SilentRay"}
})

local HAS=typeof(hookmetamethod)=="function" and typeof(checkcaller)=="function" and typeof(getnamecallmethod)=="function"
local NC=typeof(newcclosure)=="function" and newcclosure or function(f)return f end
local Mouse=LocalPlayer:GetMouse()
local SilentPart,SilentPos,Hooked=nil,nil,false
local OldIdx,OldNC

local function ShotLike(o,d)
local c=Camera.CFrame
return(o-c.Position).Magnitude<25 and d.Magnitude>40 and d.Unit:Dot(c.LookVector)>0.85
end

local function InstallHooks()
OldIdx=hookmetamethod(game,"__index",NC(function(self,key)
if SilentPos and Settings.SilentAim and Settings.SilentMouse and self==Mouse and not checkcaller()then
if key=="Hit"then return CFrame.new(SilentPos)
elseif key=="Target"then return SilentPart
elseif key=="UnitRay"then
local o=Camera.CFrame.Position
return Ray.new(o,(SilentPos-o).Unit)
end
end
return OldIdx(self,key)
end))

OldNC=hookmetamethod(game,"__namecall",NC(function(self,...)
local m=getnamecallmethod()
if SilentPos and Settings.SilentAim and Settings.SilentRay and self==workspace and not checkcaller()then
if m=="Raycast"then
local o,d=...
if typeof(o)=="Vector3" and typeof(d)=="Vector3" and ShotLike(o,d)then
if setnamecallmethod then setnamecallmethod(m)end
return OldNC(self,o,(SilentPos-o).Unit*d.Magnitude,select(3,...))
end
elseif m=="FindPartOnRay" or m=="FindPartOnRayWithIgnoreList" or m=="FindPartOnRayWithWhitelist"then
local r=...
if typeof(r)=="Ray" and ShotLike(r.Origin,r.Direction)then
if setnamecallmethod then setnamecallmethod(m)end
return OldNC(self,Ray.new(r.Origin,(SilentPos-r.Origin).Unit*r.Direction.Magnitude),select(2,...))
end
end
end
return OldNC(self,...)
end))
end

Connect(RunService.RenderStepped,function()
if not ScreenGui.Parent then return end
if not Settings.SilentAim then
SilentPart,SilentPos=nil,nil
return
end
if not HAS then
Settings.SilentAim=false
RefreshAll()
Notify("Seu executor não tem hookmetamethod")
return
end
if not Hooked then
local ok=pcall(InstallHooks)
if not ok then
Settings.SilentAim=false
RefreshAll()
Notify("Falha ao ativar o Silent Aim")
return
end
Hooked=true
end
local t=GetClosestTarget()
if t and t.Parent then
local pos=t.Position
if Settings.PredictionEnabled then
local r=t.Parent:FindFirstChild("HumanoidRootPart")
if r then pos=pos+r.AssemblyLinearVelocity*Settings.PredictionTime end
end
SilentPart,SilentPos=t,pos
else
SilentPart,SilentPos=nil,nil
end
end)

ScreenGui.Destroying:Connect(function()
Settings.SilentAim=false
SilentPart,SilentPos=nil,nil
end)-- CLOUD X COMPACTO 7F-1
Settings.InfJump=false
Settings.SpeedOn=false
Settings.Speed=32
Settings.JumpOn=false
Settings.JumpPower=80
Defaults.InfJump=false
Defaults.SpeedOn=false
Defaults.Speed=32
Defaults.JumpOn=false
Defaults.JumpPower=80

AddSection(MovementPage,"Pulo e velocidade",9)
Toggles(AddGrid(MovementPage,3,40,10),Settings,{
{"Pulo infinito","InfJump"},
{"Velocidade","SpeedOn"},
{"Força do pulo","JumpOn"}
})
do
local g=AddGrid(MovementPage,2,52,11)
AddSlider(g,"Velocidade de corrida",Settings,"Speed",16,200,1,1)
AddSlider(g,"Força do pulo",Settings,"JumpPower",50,300,5,2)
end

-- CLOUD X COMPACTO 7F-2
local MV={hum=nil,ws=nil,jp=nil,up=nil,sOn=false,jOn=false}
local function MvStep()
local c=LocalPlayer.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
if h~=MV.hum then
MV.hum,MV.sOn,MV.jOn=h,false,false
end
if not h then return end
if Settings.SpeedOn then
if not MV.sOn then
MV.ws=h.WalkSpeed
MV.sOn=true
end
h.WalkSpeed=Settings.Speed
elseif MV.sOn then
h.WalkSpeed=MV.ws
MV.sOn=false
end
if Settings.JumpOn then
if not MV.jOn then
MV.jp=h.JumpPower
MV.up=h.UseJumpPower
MV.jOn=true
end
h.UseJumpPower=true
h.JumpPower=Settings.JumpPower
elseif MV.jOn then
h.UseJumpPower=MV.up
h.JumpPower=MV.jp
MV.jOn=false
end
end
Connect(RunService.Heartbeat,MvStep)

-- CLOUD X COMPACTO 7F-3
Connect(UIS.JumpRequest,function()
if not Settings.InfJump then return end
local c=LocalPlayer.Character
local h=c and c:FindFirstChildOfClass("Humanoid")
if h and h.Health>0 then h:ChangeState(Enum.HumanoidStateType.Jumping)end
end)
ScreenGui.Destroying:Connect(function()
Settings.SpeedOn=false
Settings.JumpOn=false
Settings.InfJump=false
pcall(MvStep)
end)-- CLOUD X COMPACTO 7G-1
Settings.TeamCheck=false
Settings.VisCheck=false
Defaults.TeamCheck=false
Defaults.VisCheck=false

AddSection(CombatPage,"Filtros de alvo",9)
Toggles(AddGrid(CombatPage,3,40,10),Settings,{
{"Team check","TeamCheck"},
{"Só visíveis","VisCheck"}
})

-- CLOUD X COMPACTO 7G-2
local function SameTeam(p)
local lt,pt=LocalPlayer.Team,p.Team
if lt and pt then return lt==pt end
if not LocalPlayer.Neutral and not p.Neutral then return LocalPlayer.TeamColor==p.TeamColor end
return false
end

local function IsVisible(p)
local c=p.Character
local part=GetAimPart(c)
local me=LocalPlayer.Character
if not part or not me then return false end
local rp=RaycastParams.new()
rp.FilterType=Enum.RaycastFilterType.Exclude
rp.IgnoreWater=true
local ign={me}
local o=Camera.CFrame.Position
for _=1,4 do
rp.FilterDescendantsInstances=ign
local r=workspace:Raycast(o,part.Position-o,rp)
if not r then return true end
local i=r.Instance
if i:IsDescendantOf(c)then return true end
if i:IsA("BasePart")and not i:IsA("Terrain")and i.Transparency>0.95 then
table.insert(ign,i)
else
return false
end
end
return false
end

-- CLOUD X COMPACTO 7G-3
local BaseIsEnemy=IsEnemy
IsEnemy=function(p)
if not BaseIsEnemy(p)then return false end
if Settings.TeamCheck and SameTeam(p)then return false end
if Settings.VisCheck and not IsVisible(p)then return false end
return true
end-- CLOUD X COMPACTO 7H
-- RADAR, PLAYER LIST E SPECTATE

Settings.Radar=false
Defaults.Radar=false

AddSection(VisualPage,"Radar de jogadores",10)
Toggles(AddGrid(VisualPage,3,40,11),Settings,{
{"Ativar Radar","Radar"}
})

local Radar=New("Frame",{
Name="CloudX_Radar",
AnchorPoint=V2(1,0),
Position=U2(1,-15,0,45),
Size=UO(150,150),
BackgroundColor3=RGB(20,20,27),
BackgroundTransparency=0.12,
BorderSizePixel=0,
Visible=false,
ZIndex=35
},ScreenGui)

Corner(Radar,75)
Stroke(Radar,"Accent",2,0.15)

local RadarCenter=New("Frame",{
AnchorPoint=V2(0.5,0.5),
Position=US(0.5,0.5),
Size=UO(6,6),
BackgroundColor3=WHITE,
BorderSizePixel=0,
ZIndex=37
},Radar)
Corner(RadarCenter,10)

local RadarDots={}

local function ClearRadar()
for p,dot in pairs(RadarDots)do
dot:Destroy()
RadarDots[p]=nil
end
end

local function UpdateRadar()
Radar.Visible=Settings.Radar
if not Settings.Radar then
ClearRadar()
return
end

local char=LocalPlayer.Character
local root=char and char:FindFirstChild("HumanoidRootPart")
if not root then
ClearRadar()
return
end

local radius=65
local range=250

for _,p in ipairs(Players:GetPlayers())do
if p~=LocalPlayer and IsValidPlayer(p)then
local targetRoot=p.Character:FindFirstChild("HumanoidRootPart")
if targetRoot then
local offset=targetRoot.Position-root.Position
local localOffset=root.CFrame:VectorToObjectSpace(offset)
local x=math.clamp(localOffset.X/range,-1,1)
local z=math.clamp(localOffset.Z/range,-1,1)
local px=75+x*radius
local py=75+z*radius
local dot=RadarDots[p]

if not dot then
dot=New("Frame",{
Size=UO(7,7),
BorderSizePixel=0,
BackgroundColor3=Colors.Accent,
ZIndex=38
},Radar)
Corner(dot,10)
RadarDots[p]=dot
end

dot.Position=UO(px-3.5,py-3.5)
dot.Visible=math.abs(localOffset.X)<=range and math.abs(localOffset.Z)<=range
end
elseif RadarDots[p]then
RadarDots[p]:Destroy()
RadarDots[p]=nil
end
end
end

-- PÁGINA JOGADOR
CreateNav("Jogador","♙",5)
local PlayerPage=CreatePage("Jogador")

AddSection(PlayerPage,"Jogadores do servidor",1)

local SelectedPlayer=nil
local Spectating=false
local PlayerRows={}

-- LISTA COM ALTURA LIMITADA E ROLAGEM PRÓPRIA
local PlayerListFrame=New("ScrollingFrame",{
Name="PlayerList",
Size=U2(1,0,0,125),
BackgroundColor3=Colors.Card,
BorderSizePixel=0,
ScrollBarThickness=3,
ScrollBarImageColor3=Colors.Accent,
CanvasSize=U2(0,0,0,0),
AutomaticCanvasSize=Enum.AutomaticSize.Y,
ScrollingDirection=Enum.ScrollingDirection.Y,
LayoutOrder=2
},PlayerPage)
Corner(PlayerListFrame,9)

New("UIPadding",{
PaddingTop=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5)
},PlayerListFrame)
List(PlayerListFrame,5)

local SelectedLabel=Txt(PlayerPage,{
Size=U2(1,0,0,27),
Text="Nenhum jogador selecionado",
TextSize=11,
Font=G,
TextXAlignment=LEFT,
LayoutOrder=3,
TextTruncate=Enum.TextTruncate.AtEnd
},"Muted")

-- PERFIL DETALHADO DO JOGADOR SELECIONADO
local ProfileCard=Card("Frame",{
Size=U2(1,0,0,0),
AutomaticSize=AY,
LayoutOrder=4
},PlayerPage)
New("UIPadding",{
PaddingTop=UDim.new(0,9),
PaddingBottom=UDim.new(0,9),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10)
},ProfileCard)
List(ProfileCard,6)

local ProfileTitle=Txt(ProfileCard,{
Size=U2(1,0,0,20),
Text="PERFIL DO JOGADOR",
TextSize=12,
Font=GB,
TextXAlignment=LEFT
},"Accent")

local ProfileName=Txt(ProfileCard,{
Size=U2(1,0,0,20),
Text="Selecione um jogador na lista",
TextSize=13,
Font=GB,
TextXAlignment=LEFT
},"Text")

local ProfileUserId=Txt(ProfileCard,{
Size=U2(1,0,0,17),
Text="UserId: —",
TextSize=10,
Font=G,
TextXAlignment=LEFT
},"Muted")

local ProfileHealth=Txt(ProfileCard,{
Size=U2(1,0,0,18),
Text="Vida: —",
TextSize=11,
Font=G,
TextXAlignment=LEFT
},"Text")

local ProfileDistance=Txt(ProfileCard,{
Size=U2(1,0,0,18),
Text="Distância: —",
TextSize=11,
Font=G,
TextXAlignment=LEFT
},"Text")

local ProfileTeam=Txt(ProfileCard,{
Size=U2(1,0,0,18),
Text="Equipe: —",
TextSize=11,
Font=G,
TextXAlignment=LEFT
},"Text")

local ProfileState=Txt(ProfileCard,{
Size=U2(1,0,0,18),
Text="Estado: —",
TextSize=11,
Font=G,
TextXAlignment=LEFT
},"Text")

local ProfileSpeed=Txt(ProfileCard,{
Size=U2(1,0,0,18),
Text="Velocidade: —",
TextSize=11,
Font=G,
TextXAlignment=LEFT
},"Text")

local ProfilePosition=Txt(ProfileCard,{
Size=U2(1,0,0,34),
Text="Posição: X — | Y — | Z —",
TextSize=10,
Font=G,
TextXAlignment=LEFT,
TextYAlignment=Enum.TextYAlignment.Top
},"Muted")

local function ResetPlayerProfile()
ProfileName.Text="Selecione um jogador na lista"
ProfileUserId.Text="UserId: —"
ProfileHealth.Text="Vida: —"
ProfileDistance.Text="Distância: —"
ProfileTeam.Text="Equipe: —"
ProfileState.Text="Estado: —"
ProfileSpeed.Text="Velocidade: —"
ProfilePosition.Text="Posição: X — | Y — | Z —"
end

local function UpdatePlayerProfile()
local p=SelectedPlayer
if not p or not p.Parent then
ResetPlayerProfile()
return
end

ProfileName.Text=p.DisplayName.."  (@"..p.Name..")"
ProfileUserId.Text="UserId: "..tostring(p.UserId)

local char=p.Character
local hum=char and char:FindFirstChildOfClass("Humanoid")
local root=char and char:FindFirstChild("HumanoidRootPart")
local localChar=LocalPlayer.Character
local localRoot=localChar and localChar:FindFirstChild("HumanoidRootPart")

if not hum then
ProfileHealth.Text="Vida: Personagem indisponível"
ProfileDistance.Text="Distância: —"
ProfileTeam.Text="Equipe: "..(p.Team and p.Team.Name or "Sem equipe")
ProfileState.Text="Estado: Sem personagem"
ProfileSpeed.Text="Velocidade: —"
ProfilePosition.Text="Posição: —"
return
end

ProfileHealth.Text=string.format("Vida: %.0f / %.0f HP",hum.Health,hum.MaxHealth)
ProfileTeam.Text="Equipe: "..(p.Team and p.Team.Name or "Sem equipe")
ProfileState.Text="Estado: "..(hum.Health>0 and "Vivo" or "Morto")
ProfileSpeed.Text=string.format("Velocidade: %.1f studs/s",root and root.AssemblyLinearVelocity.Magnitude or 0)

if root then
local pos=root.Position
ProfilePosition.Text=string.format("Posição: X %.1f | Y %.1f | Z %.1f",pos.X,pos.Y,pos.Z)
else
ProfilePosition.Text="Posição: —"
end

if root and localRoot then
ProfileDistance.Text=string.format("Distância: %.1f studs",(root.Position-localRoot.Position).Magnitude)
else
ProfileDistance.Text="Distância: —"
end
end

-- PARAR ESPECTADOR
local function StopSpectate()
Spectating=false
Camera.FieldOfView=70
local char=LocalPlayer.Character
local hum=char and char:FindFirstChildOfClass("Humanoid")
if hum then
Camera.CameraSubject=hum
end
end

-- INICIAR ESPECTADOR
local function StartSpectate()
if not SelectedPlayer or not SelectedPlayer.Parent then
Notify("Selecione um jogador primeiro")
return
end

local char=SelectedPlayer.Character
local hum=char and char:FindFirstChildOfClass("Humanoid")
if not hum or hum.Health<=0 then
Notify("Jogador indisponível")
return
end

Spectating=true
Camera.CameraSubject=hum
Notify("Observando: "..SelectedPlayer.Name)
end


-- SPECTATE PRO: TROCA DE ALVO E ZOOM
local SpectateFOV=70
local function CycleSpectate(direction)
    local available={}
    for _,player in ipairs(Players:GetPlayers())do
        if player~=LocalPlayer and IsValidPlayer(player)then
            table.insert(available,player)
        end
    end
    if #available==0 then Notify("Nenhum jogador disponível") return end
    local current=table.find(available,SelectedPlayer) or 0
    local nextIndex=((current-1+direction)%#available)+1
    SelectedPlayer=available[nextIndex]
    SelectedLabel.Text="Selecionado: "..SelectedPlayer.Name
    UpdatePlayerProfile()
    for player,button in pairs(PlayerRows)do
        button.BackgroundColor3=player==SelectedPlayer and Colors.AccentDark or Colors.Card
    end
    StartSpectate()
end

local function ChangeSpectateZoom(amount)
    if not Spectating then Notify("Inicie o Spectate primeiro") return end
    Camera.FieldOfView=math.clamp(Camera.FieldOfView+amount,30,100)
    Notify("Zoom: "..math.floor(Camera.FieldOfView).."°")
end

-- ATUALIZAR LISTA
local function RefreshPlayerList()
for _,row in pairs(PlayerRows)do
row:Destroy()
end
table.clear(PlayerRows)

for _,p in ipairs(Players:GetPlayers())do
if p~=LocalPlayer then
local row=AddButton(
PlayerListFrame,
p.DisplayName.."  @"..p.Name,
function()
SelectedPlayer=p
SelectedLabel.Text="Selecionado: "..p.Name
UpdatePlayerProfile()
Notify("Jogador selecionado")
for player,button in pairs(PlayerRows)do
button.BackgroundColor3=player==SelectedPlayer and Colors.AccentDark or Colors.Card
end
end
)
row.Size=U2(1,0,0,34)
row.BackgroundColor3=p==SelectedPlayer and Colors.AccentDark or Colors.Card
PlayerRows[p]=row
end
end
end

-- CONTROLES SEPARADOS DA LISTA
AddButton(PlayerPage,"↻  Atualizar lista",RefreshPlayerList,4)

AddSection(PlayerPage,"SPECTATE PRO",6)
local SpectateButtons=AddGrid(PlayerPage,2,40,7)
AddButton(SpectateButtons,"▶  Espectar",StartSpectate,1)
AddButton(SpectateButtons,"■  Parar",StopSpectate,2)
AddButton(SpectateButtons,"◀  Anterior",function()CycleSpectate(-1)end,3)
AddButton(SpectateButtons,"Próximo  ▶",function()CycleSpectate(1)end,4)
local ZoomButtons=AddGrid(PlayerPage,2,36,8)
AddButton(ZoomButtons,"＋  Aproximar",function()ChangeSpectateZoom(-10)end,1)
AddButton(ZoomButtons,"－  Afastar",function()ChangeSpectateZoom(10)end,2)

RefreshPlayerList()

Connect(Players.PlayerAdded,function()
task.defer(RefreshPlayerList)
end)

Connect(Players.PlayerRemoving,function(p)
if SelectedPlayer==p then
SelectedPlayer=nil
StopSpectate()
SelectedLabel.Text="Nenhum jogador selecionado"
ResetPlayerProfile()
end
task.defer(RefreshPlayerList)
end)

-- ATUALIZAÇÃO
local LastProfileUpdate=0
Connect(RunService.RenderStepped,function()
if not ScreenGui.Parent then return end

UpdateRadar()
UpdateWaypointHUD()

if os.clock()-LastProfileUpdate>=0.25 then
LastProfileUpdate=os.clock()
UpdatePlayerProfile()
end

if Spectating then
if not SelectedPlayer or not SelectedPlayer.Parent then
StopSpectate()
else
local char=SelectedPlayer.Character
local hum=char and char:FindFirstChildOfClass("Humanoid")
if hum and Camera.CameraSubject~=hum then
Camera.CameraSubject=hum
end
end
end
end)

-- LIMPEZA
ScreenGui.Destroying:Connect(function()
StopSpectate()
ClearRadar()
end)

print("CLOUD X: Radar e Spectate carregados!")