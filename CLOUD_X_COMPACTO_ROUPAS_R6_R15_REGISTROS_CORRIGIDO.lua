-- CLOUD X COMPACTO 1/7
-- Apelidos: U2=UDim2.new UO=fromOffset US=fromScale V2=Vector2.new RGB=Color3.fromRGB G/GB=Gotham/Bold
print("[CLOUD X BUILD] LOADING-SCREEN / KEY-ACCESS")
print("[CLOUD X DEBUG] 1 - arquivo iniciou")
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

local PlayerGui=LocalPlayer:WaitForChild("PlayerGui")

-- CONTROLE GLOBAL DO CLOUD X (GitHub)
local AdminConfig={Maintenance=false,Message="Cloud X temporariamente em manutenção."}
do
    local url="https://raw.githubusercontent.com/hamiltonsouzabrito157-lab/Cloud-x/main/CONFIG_CLOUD_X.json?ts="..tostring(os.time())
    local ok,raw=pcall(function() return game:HttpGet(url) end)
    if ok and type(raw)=="string" then
        local decodedOk,data=pcall(function() return HttpService:JSONDecode(raw) end)
        if decodedOk and type(data)=="table" then
            AdminConfig.Maintenance=data.maintenance==true
            if type(data.message)=="string" and data.message~="" then
                AdminConfig.Message=data.message
            end
        end
    end
end
if AdminConfig.Maintenance then
    local maintenanceGui=Instance.new("ScreenGui")
    maintenanceGui.Name="CloudXMaintenance"
    maintenanceGui.ResetOnSpawn=false
    maintenanceGui.IgnoreGuiInset=true
    maintenanceGui.DisplayOrder=10000
    maintenanceGui.Parent=PlayerGui
    local bg=Instance.new("Frame")
    bg.Size=UDim2.fromScale(1,1)
    bg.BackgroundColor3=Color3.fromRGB(8,6,14)
    bg.BorderSizePixel=0
    bg.Parent=maintenanceGui
    local panel=Instance.new("Frame")
    panel.AnchorPoint=Vector2.new(0.5,0.5)
    panel.Position=UDim2.fromScale(0.5,0.5)
    panel.Size=UDim2.fromOffset(290,150)
    panel.BackgroundColor3=Color3.fromRGB(25,19,35)
    panel.BorderSizePixel=0
    panel.Parent=bg
    Instance.new("UICorner",panel).CornerRadius=UDim.new(0,14)
    local closeButton=Instance.new("TextButton")
    closeButton.Name="CloseMaintenance"
    closeButton.ZIndex=20
    closeButton.AnchorPoint=Vector2.new(1,0)
    closeButton.Position=UDim2.new(1,-10,0,10)
    closeButton.Size=UDim2.fromOffset(30,30)
    closeButton.BackgroundColor3=Color3.fromRGB(55,40,70)
    closeButton.BorderSizePixel=0
    closeButton.Text="×"
    closeButton.TextColor3=Color3.fromRGB(245,240,255)
    closeButton.TextSize=22
    closeButton.Font=Enum.Font.GothamBold
    closeButton.AutoButtonColor=true
    closeButton.Parent=panel
    Instance.new("UICorner",closeButton).CornerRadius=UDim.new(0,8)
    closeButton.Activated:Connect(function()
        maintenanceGui:Destroy()
    end)
    local title=Instance.new("TextLabel")
    title.BackgroundTransparency=1
    title.Position=UDim2.fromOffset(12,18)
    title.Size=UDim2.new(1,-24,0,30)
    title.Font=Enum.Font.GothamBold
    title.Text="CLOUD X"
    title.TextColor3=Color3.fromRGB(190,115,255)
    title.TextSize=22
    title.Parent=panel
    local message=Instance.new("TextLabel")
    message.BackgroundTransparency=1
    message.Position=UDim2.fromOffset(18,58)
    message.Size=UDim2.new(1,-36,0,65)
    message.Font=Enum.Font.Gotham
    message.Text=AdminConfig.Message
    message.TextWrapped=true
    message.TextColor3=Color3.fromRGB(235,230,245)
    message.TextSize=13
    message.Parent=panel
    warn("[CLOUD X] Bloqueado pelo administrador: modo manutenção.")
    return
end

-- TELA DE ACESSO CLOUD X (controle pelo CONFIG_CLOUD_X.json)
local KeyConfig={Required=false,Hashes={},Entries={}}
do
    local ok,raw=pcall(function()
        return game:HttpGet("https://raw.githubusercontent.com/hamiltonsouzabrito157-lab/Cloud-x/main/CONFIG_CLOUD_X.json?keyts="..tostring(os.time()))
    end)
    if ok and type(raw)=="string" then
        local decodedOk,data=pcall(function() return HttpService:JSONDecode(raw) end)
        if decodedOk and type(data)=="table" then
            KeyConfig.Required=data.key_required==true
            if type(data.key_hashes)=="table" then KeyConfig.Hashes=data.key_hashes end
            if type(data.key_entries)=="table" then
                KeyConfig.Entries=data.key_entries
            else
                for _,legacyHash in ipairs(KeyConfig.Hashes) do
                    table.insert(KeyConfig.Entries,{sha256=legacyHash})
                end
            end
        end
    end
end

local function CloudXHash(value)
    local cryptoLib=nil
    if type(crypt)=="table" then
        cryptoLib=crypt
    elseif type(syn)=="table" and type(syn.crypt)=="table" then
        cryptoLib=syn.crypt
    end
    if not cryptoLib or type(cryptoLib.hash)~="function" then return nil end
    local ok,digest=pcall(cryptoLib.hash,value,"sha256")
    if ok and type(digest)=="string" then
        return string.lower(digest)
    end
    return nil
end

do
    local accessGui=Instance.new("ScreenGui")
    accessGui.Name="CloudXAccess"
    accessGui.ResetOnSpawn=false
    accessGui.IgnoreGuiInset=true
    accessGui.DisplayOrder=10001
    accessGui.Parent=PlayerGui

    local bg=Instance.new("Frame")
    bg.Size=UDim2.fromScale(1,1)
    bg.BackgroundColor3=Color3.fromRGB(8,6,14)
    bg.BorderSizePixel=0
    bg.Parent=accessGui

    local panel=Instance.new("Frame")
    panel.AnchorPoint=Vector2.new(0.5,0.5)
    panel.Position=UDim2.fromScale(0.5,0.5)
    panel.Size=UDim2.fromOffset(300,205)
    panel.BackgroundColor3=Color3.fromRGB(24,18,34)
    panel.BorderSizePixel=0
    panel.Parent=bg
    Instance.new("UICorner",panel).CornerRadius=UDim.new(0,15)
    local outline=Instance.new("UIStroke")
    outline.Color=Color3.fromRGB(155,75,235)
    outline.Thickness=1.5
    outline.Parent=panel

    local close=Instance.new("TextButton")
    close.Name="CloseAccess"
    close.AnchorPoint=Vector2.new(1,0)
    close.Position=UDim2.new(1,-9,0,9)
    close.Size=UDim2.fromOffset(30,30)
    close.BackgroundColor3=Color3.fromRGB(55,40,70)
    close.BorderSizePixel=0
    close.Text="×"
    close.TextColor3=Color3.fromRGB(245,240,255)
    close.TextSize=22
    close.Font=Enum.Font.GothamBold
    close.ZIndex=5
    close.Parent=panel
    Instance.new("UICorner",close).CornerRadius=UDim.new(0,8)

    local title=Instance.new("TextLabel")
    title.BackgroundTransparency=1
    title.Position=UDim2.fromOffset(15,18)
    title.Size=UDim2.new(1,-30,0,30)
    title.Font=Enum.Font.GothamBold
    title.Text="CLOUD X"
    title.TextColor3=Color3.fromRGB(190,115,255)
    title.TextSize=23
    title.Parent=panel

    local subtitle=Instance.new("TextLabel")
    subtitle.BackgroundTransparency=1
    subtitle.Position=UDim2.fromOffset(18,53)
    subtitle.Size=UDim2.new(1,-36,0,22)
    subtitle.Font=Enum.Font.Gotham
    subtitle.Text=KeyConfig.Required and "Digite sua key de acesso" or "Acesso livre • digite qualquer texto"
    subtitle.TextColor3=Color3.fromRGB(205,195,220)
    subtitle.TextSize=12
    subtitle.Parent=panel

    local input=Instance.new("TextBox")
    input.Position=UDim2.fromOffset(18,88)
    input.Size=UDim2.new(1,-36,0,38)
    input.BackgroundColor3=Color3.fromRGB(39,31,51)
    input.BorderSizePixel=0
    input.PlaceholderText="Sua key..."
    input.PlaceholderColor3=Color3.fromRGB(145,130,160)
    input.Text=""
    input.ClearTextOnFocus=false
    input.TextColor3=Color3.fromRGB(245,240,255)
    input.TextSize=13
    input.Font=Enum.Font.Gotham
    input.Parent=panel
    Instance.new("UICorner",input).CornerRadius=UDim.new(0,8)

    local status=Instance.new("TextLabel")
    status.BackgroundTransparency=1
    status.Position=UDim2.fromOffset(18,132)
    status.Size=UDim2.new(1,-36,0,20)
    status.Font=Enum.Font.Gotham
    status.Text=" "
    status.TextColor3=Color3.fromRGB(245,90,110)
    status.TextSize=10
    status.Parent=panel

    local unlock=Instance.new("TextButton")
    unlock.Position=UDim2.fromOffset(18,158)
    unlock.Size=UDim2.new(1,-36,0,34)
    unlock.BackgroundColor3=Color3.fromRGB(145,65,225)
    unlock.BorderSizePixel=0
    unlock.Text="DESBLOQUEAR"
    unlock.TextColor3=Color3.new(1,1,1)
    unlock.TextSize=12
    unlock.Font=Enum.Font.GothamBold
    unlock.Parent=panel
    Instance.new("UICorner",unlock).CornerRadius=UDim.new(0,8)

    local finished=false
    local granted=false
    close.Activated:Connect(function()
        finished=true
        accessGui:Destroy()
    end)
    unlock.Activated:Connect(function()
        local entered=string.gsub(input.Text or "", "^%s*(.-)%s*$", "%1")
        if entered=="" then
            status.Text="Digite alguma coisa para continuar."
            return
        end
        if not KeyConfig.Required then
            granted=true
        else
            local enteredHash=CloudXHash(entered)
            if not enteredHash then
                status.Text="Seu executor não oferece suporte a SHA-256."
                return
            end
            for _,entry in ipairs(KeyConfig.Entries) do
                local validHash=type(entry)=="table" and entry.sha256 or entry
                local expiresAt=type(entry)=="table" and tonumber(entry.expires_at) or nil
                local notExpired=(not expiresAt) or os.time()<expiresAt
                if type(validHash)=="string" and enteredHash==string.lower(validHash) and notExpired then
                    granted=true
                    break
                end
            end
        end
        if granted then
            finished=true
            accessGui:Destroy()
        else
            status.Text="Key inválida. Confira e tente novamente."
            input.Text=""
        end
    end)

    repeat task.wait() until finished
    if not granted then
        warn("[CLOUD X] Acesso cancelado na tela de key.")
        return
    end
end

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
BackAlert=false,BackArrowESP=false,BackArrowMaxDistance=1500,ShowFOV=false,FOV=120,
CustomAimEnabled=false,CrosshairStyle="Cruz",CrosshairColor="Roxo",CrosshairSize=12,CrosshairThickness=2,CrosshairGap=4,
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

-- CLOUD X: TELA DE ABERTURA COM PROGRESSO
ScreenGui.DisplayOrder=999
local SplashStart=os.clock()
local Splash=New("Frame",{
    Name="CloudXLoading",Size=US(1,1),
    BackgroundColor3=RGB(8,6,14),BackgroundTransparency=0,
    BorderSizePixel=0,ZIndex=100,Active=true
},ScreenGui)
local SplashGlow=New("Frame",{
    AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),
    Size=UO(230,190),BackgroundColor3=RGB(100,35,160),
    BackgroundTransparency=0.78,BorderSizePixel=0,ZIndex=101
},Splash)
Corner(SplashGlow,24)
local SplashPanel=New("Frame",{
    AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),
    Size=UO(260,172),BackgroundColor3=RGB(22,18,31),
    BorderSizePixel=0,ZIndex=102
},Splash)
Corner(SplashPanel,16)
local SplashStroke=New("UIStroke",{Color=RGB(145,75,220),Transparency=0.25,Thickness=1.5},SplashPanel)
local SplashLogo=New("TextLabel",{
    AnchorPoint=V2(0.5,0),Position=US(0.5,0),
    Size=UO(60,48),BackgroundTransparency=1,Text="☁",
    TextColor3=RGB(190,115,255),TextSize=40,Font=GB,ZIndex=103
},SplashPanel)
local SplashTitle=New("TextLabel",{
    Position=UO(0,49),Size=U2(1,0,0,27),BackgroundTransparency=1,
    Text="CLOUD X",TextColor3=WHITE,TextSize=21,Font=GB,ZIndex=103
},SplashPanel)
local SplashSubtitle=New("TextLabel",{
    Position=UO(0,77),Size=U2(1,0,0,18),BackgroundTransparency=1,
    Text="PREPARANDO SUA EXPERIÊNCIA",TextColor3=RGB(165,150,185),
    TextSize=8,Font=GB,ZIndex=103
},SplashPanel)
local SplashTrack=New("Frame",{
    Position=UO(22,112),Size=U2(1,-44,0,6),
    BackgroundColor3=RGB(48,39,60),BorderSizePixel=0,ZIndex=103
},SplashPanel)
Corner(SplashTrack,5)
local SplashFill=New("Frame",{
    Size=U2(0.03,0,1,0),BackgroundColor3=RGB(165,85,255),
    BorderSizePixel=0,ZIndex=104
},SplashTrack)
Corner(SplashFill,5)
local SplashStatus=New("TextLabel",{
    Position=UO(0,126),Size=U2(1,0,0,22),BackgroundTransparency=1,
    Text="Carregando funções...  0%",TextColor3=RGB(185,170,205),
    TextSize=10,Font=G,ZIndex=103
},SplashPanel)
Tween(SplashFill,2.65,{Size=U2(0.88,0,1,0)})
task.spawn(function()
    for i=1,88 do
        if not Splash.Parent then return end
        SplashStatus.Text="Carregando funções...  "..i.."%"
        task.wait(0.03)
    end
end)

local Main=New("CanvasGroup",{Name="Main",AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(600,380),BorderSizePixel=0,Visible=false},ScreenGui)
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
local Sidebar=New("ScrollingFrame",{Name="Sidebar",Size=U2(0,130,1,0),BorderSizePixel=0,CanvasSize=U2(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2,ScrollingDirection=Enum.ScrollingDirection.Y},Body)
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
local b=New("TextButton",{Name=n,Size=U2(1,-4,0,30),BackgroundTransparency=1,Text=s.."  "..n,TextSize=12,Font=G,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,AutoButtonColor=false,LayoutOrder=o},Sidebar)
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
CreateNav("Estilo","✧",5)
CreateNav("Créditos","▶",6)
local CombatPage,VisualPage,MovementPage,CustomizePage=CreatePage("Combate"),CreatePage("Visual"),CreatePage("Movimento"),CreatePage("Personalizar")
local EffectsPage=CreatePage("Estilo")
local CreditsPage=CreatePage("Créditos")

-- PAINEL DE CRÉDITOS / CANAL DO YOUTUBE
do
    local CreditCard=Card("Frame",{Size=U2(1,0,0,158),LayoutOrder=1},CreditsPage)
    Stroke(CreditCard,"Accent",1.2,0.35)
    Txt(CreditCard,{Position=UO(16,12),Size=U2(1,-32,0,24),Text="CLOUD X",TextSize=17,Font=GB,TextXAlignment=LEFT},"Text")
    Txt(CreditCard,{Position=UO(16,42),Size=U2(1,-32,0,20),Text="Desenvolvido por",TextSize=12,Font=G,TextXAlignment=LEFT},"Muted")
    Txt(CreditCard,{Position=UO(16,64),Size=U2(1,-32,0,24),Text="@cloudx-g4x",TextSize=16,Font=GB,TextXAlignment=LEFT},"Accent")
    Txt(CreditCard,{Position=UO(16,91),Size=U2(1,-32,0,18),Text="Acompanhe o canal oficial no YouTube.",TextSize=11,Font=G,TextXAlignment=LEFT},"Muted")
    local YouTubeButton=New("TextButton",{Position=UO(16,116),Size=U2(1,-32,0,32),Text="▶  VISITAR CANAL NO YOUTUBE",TextSize=11,Font=GB,TextColor3=WHITE,AutoButtonColor=false},CreditCard)
    Bind(YouTubeButton,"BackgroundColor3","Accent")
    Corner(YouTubeButton,8)
    YouTubeButton.Activated:Connect(function()
        local url="https://youtube.com/@cloudx-g4x"
        local ok=pcall(function()
            game:GetService("GuiService"):OpenBrowserWindow(url)
        end)
        if not ok and setclipboard then
            pcall(setclipboard,url)
        end
    end)
end
local function UpdateLayout()
local v=Camera.ViewportSize
local w=math.max(300,math.min(600,v.X-20))
local h=math.max(260,math.min(380,v.Y-30))
Main.Size=UO(w,h)
local nr=w<520
local s=nr and 108 or 130
Sidebar.Size=U2(0,s,1,0)
Content.Position=U2(0,s,0,0)
Content.Size=U2(1,-s,1,0)
for _,b in pairs(NavButtons)do b.TextSize=nr and 10 or 12 end
Sidebar.ScrollBarImageColor3=Colors.Accent
end
UpdateLayout()
Connect(Camera:GetPropertyChangedSignal("ViewportSize"),UpdateLayout)
local Toast=New("TextLabel",{AnchorPoint=V2(0.5,0),Position=U2(0.5,0,0,14),Size=UO(280,54),Text="",TextSize=10,TextWrapped=true,Font=GB,Visible=false,ZIndex=60},ScreenGui)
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
New("UIGridLayout",{CellSize=U2(1/cols,-(math.ceil(8*(cols-1)/cols)+1),0,ch),CellPadding=UO(8,8),SortOrder=LO},g)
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
Connections.FunctionHelp={
AimAssist="Assistência de mira: orienta a câmera conforme as opções configuradas. A prévia é apenas demonstrativa.",
PredictionEnabled="Antecipação: estima a posição futura do alvo usando o tempo configurado.",
IgnoreDead="Ignora personagens sem vida.",
IgnoreTeam="Ignora jogadores da mesma equipe, quando o jogo fornece equipes.",
ShowFOV="Mostra o círculo do campo de visão da assistência de mira.",
ESP="Ativa ou desativa o conjunto principal de ESP para jogadores.",
Boxes="Desenha uma caixa ao redor do personagem.",
Lines="Desenha uma linha entre a tela e a posição do personagem.",
Names="Mostra o nome do jogador e sua distância.",
Chams="Destaca visualmente o personagem com um efeito de cor.",
HealthESP="Mostra a barra de vida do personagem.",
SkeletonESP="Desenha as articulações e conexões do esqueleto.",
ChinHat="Mostra o efeito wireframe acima da cabeça.",
NPCESP="Ativa a identificação visual de NPCs.",
NPCESPNames="Mostra nome e distância dos NPCs identificados.",
NPCESPHighlight="Destaca os NPCs identificados.",
BackAlert="Mostra um aviso quando há jogador atrás de você.",
BackArrowESP="Mostra um indicador direcional para jogadores fora do campo de visão.",
CustomAimEnabled="Ativa uma mira personalizada apenas visual, no centro da tela."
}
Connections.ShowFunctionHelp=function(title,key)
    Notify(title..": "..(Connections.FunctionHelp[key] or "Informações sobre esta função."))
end

local function AddToggle(par,t,tbl,key,o)
local c=Card("TextButton",{Size=U2(1,0,0,40),Text="",AutoButtonColor=false,LayoutOrder=o or 0},par)
Txt(c,{Position=UO(10,0),Size=U2(1,-78,1,0),Text=t,TextSize=12,Font=G,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd},"Text")
local info=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,-46,0.5,0),Size=UO(20,22),Text="ⓘ",TextSize=15,Font=GB,BackgroundTransparency=1,AutoButtonColor=false},c)
Bind(info,"TextColor3","Muted")
info.Activated:Connect(function() Connections.ShowFunctionHelp(t,key) end)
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
local c=Card("Frame",{Size=U2(1,0,0,52),LayoutOrder=o or 0},par)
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
local c=Card("Frame",{Size=U2(1,0,0,40),LayoutOrder=o or 0},par)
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
local name=Txt(head,{Position=UO(11,0),Size=U2(1,-132,1,0),Text=title,TextSize=12,Font=GB,TextXAlignment=LEFT},"Text")
local info=New("TextButton",{AnchorPoint=V2(1,0.5),Position=U2(1,-78,0.5,0),Size=UO(20,24),Text="ⓘ",TextSize=15,Font=GB,BackgroundTransparency=1,AutoButtonColor=false},head)
Bind(info,"TextColor3","Muted")
info.Activated:Connect(function() Connections.ShowFunctionHelp(title,key) end)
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

-- ESTILO: AURA E TITULO PERSONALIZADO (efeitos locais)
do
local AuraColors={
    {"Roxo",Color3.fromRGB(170,70,255)},
    {"Azul",Color3.fromRGB(55,145,255)},
    {"Rosa",Color3.fromRGB(255,85,190)},
    {"Vermelho",Color3.fromRGB(255,65,75)},
    {"Verde",Color3.fromRGB(65,235,135)},
    {"Dourado",Color3.fromRGB(255,195,55)},
    {"Ciano",Color3.fromRGB(45,225,235)},
    {"Branco",Color3.fromRGB(245,245,255)}
}
local AuraEnabled=false
local AuraColorIndex=1
local AuraHighlight=nil
local AuraLight=nil
local TitleEnabled=false
local TitleText="CLOUD X"
local TitleColorIndex=1
local TitleGui=nil

local function GetStyleCharacter()
    local char=LocalPlayer.Character
    if not char then return nil,nil end
    return char,char:FindFirstChild("Head")
end
local function ClearAura()
    if AuraHighlight then AuraHighlight:Destroy() AuraHighlight=nil end
    if AuraLight then AuraLight:Destroy() AuraLight=nil end
end
local function ApplyAura()
    ClearAura()
    if not AuraEnabled then return end
    local char=LocalPlayer.Character
    local root=char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso"))
    if not char or not root then return end
    local color=AuraColors[AuraColorIndex][2]
    local h=Instance.new("Highlight")
    h.Name="CloudX_Aura"
    h.Adornee=char
    h.DepthMode=Enum.HighlightDepthMode.Occluded
    h.FillColor=color
    h.OutlineColor=color
    h.FillTransparency=0.72
    h.OutlineTransparency=0.08
    h.Parent=char
    AuraHighlight=h
    local light=Instance.new("PointLight")
    light.Name="CloudX_AuraLight"
    light.Color=color
    light.Brightness=0.7
    light.Range=10
    light.Shadows=false
    light.Parent=root
    AuraLight=light
end
local function ClearTitle()
    if TitleGui then TitleGui:Destroy() TitleGui=nil end
end
local function ApplyTitle()
    ClearTitle()
    if not TitleEnabled then return end
    local char,head=GetStyleCharacter()
    if not char or not head then return end
    local gui=Instance.new("BillboardGui")
    gui.Name="CloudX_CustomTitle"
    gui.Adornee=head
    gui.AlwaysOnTop=false
    gui.LightInfluence=0
    gui.Size=UDim2.fromOffset(190,42)
    gui.StudsOffset=Vector3.new(0,2.7,0)
    gui.MaxDistance=150
    gui.Parent=head
    local label=Instance.new("TextLabel")
    label.Name="Title"
    label.Size=UDim2.fromScale(1,1)
    label.BackgroundTransparency=1
    label.Text=TitleText~="" and TitleText or "CLOUD X"
    label.TextColor3=AuraColors[TitleColorIndex][2]
    label.TextSize=18
    label.Font=Enum.Font.GothamBold
    label.TextScaled=false
    label.TextStrokeColor3=Color3.fromRGB(15,10,22)
    label.TextStrokeTransparency=0.18
    label.Parent=gui
    TitleGui=gui
end

AddSection(EffectsPage,"AURA DO PERSONAGEM",1)
local AuraToggleButton
AuraToggleButton=AddButton(EffectsPage,"✦  Ativar aura",function()
    AuraEnabled=not AuraEnabled
    ApplyAura()
    AuraToggleButton.Text=AuraEnabled and "✓  Aura ativada" or "✦  Ativar aura"
    Notify(AuraEnabled and "Aura ativada" or "Aura desativada")
end,2)
AddButton(EffectsPage,"🎨  Mudar cor da aura",function()
    AuraColorIndex=AuraColorIndex%#AuraColors+1
    ApplyAura()
    Notify("Aura: "..AuraColors[AuraColorIndex][1])
end,3)
AddSection(EffectsPage,"TÍTULO PERSONALIZADO",4)
local TitleInput=New("TextBox",{
    Size=U2(1,0,0,38),BackgroundColor3=Colors.Card,BorderSizePixel=0,
    Text=TitleText,PlaceholderText="Digite seu título...",
    PlaceholderColor3=Colors.Muted,TextColor3=Colors.Text,
    TextSize=12,Font=G,ClearTextOnFocus=false,LayoutOrder=5
},EffectsPage)
Corner(TitleInput,8)
Stroke(TitleInput,"AccentDark",1,0.6)
TitleInput.FocusLost:Connect(function()
    TitleText=string.sub(TitleInput.Text or "",1,24)
    TitleInput.Text=TitleText
    if TitleEnabled then ApplyTitle() end
end)
local TitleToggleButton
TitleToggleButton=AddButton(EffectsPage,"✧  Mostrar título",function()
    TitleEnabled=not TitleEnabled
    ApplyTitle()
    TitleToggleButton.Text=TitleEnabled and "✓  Título visível" or "✧  Mostrar título"
    Notify(TitleEnabled and "Título ativado" or "Título ocultado")
end,6)
AddButton(EffectsPage,"🎨  Mudar cor do título",function()
    TitleColorIndex=TitleColorIndex%#AuraColors+1
    if TitleEnabled then ApplyTitle() end
    Notify("Título: "..AuraColors[TitleColorIndex][1])
end,7)
AddButton(EffectsPage,"↩  Restaurar estilo",function()
    AuraEnabled=false
    TitleEnabled=false
    AuraColorIndex=1
    TitleColorIndex=1
    TitleText="CLOUD X"
    TitleInput.Text=TitleText
    AuraToggleButton.Text="✦  Ativar aura"
    TitleToggleButton.Text="✧  Mostrar título"
    ClearAura()
    ClearTitle()
    Notify("Estilo restaurado")
end,8)

Connect(LocalPlayer.CharacterAdded,function()
    task.wait(0.8)
    if AuraEnabled then ApplyAura() end
    if TitleEnabled then ApplyTitle() end
end)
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

-- ESP DISPLAY: PAINEL PRINCIPAL RECOLHÍVEL
-- PRÉ-VISUALIZAÇÃO INTERATIVA DA ESP (DEMONSTRAÇÃO VISUAL)
do
    local Preview=Card("Frame",{Size=U2(1,0,0,224),LayoutOrder=0},VisualPage)
    Stroke(Preview,"Accent",1.2,0.25)
    Txt(Preview,{Position=UO(12,7),Size=U2(1,-24,0,20),Text="PRÉ-VISUALIZAÇÃO  •  PERSONAGEM",TextSize=11,Font=GB,TextXAlignment=LEFT},"Accent")
    local Stage=New("Frame",{Position=UO(8,32),Size=U2(1,-16,1,-40),BackgroundColor3=RGB(13,10,23),BackgroundTransparency=0.12,BorderSizePixel=0,ClipsDescendants=true},Preview)
    Corner(Stage,9)
    local function Part(parent,name,pos,size,color,transparency)
        return New("Frame",{Name=name,Position=pos,Size=size,BackgroundColor3=color or RGB(165,75,255),BackgroundTransparency=transparency or 0,BorderSizePixel=0},parent)
    end
    local Avatar=New("Frame",{Name="PreviewAvatar",AnchorPoint=V2(0.5,0.5),Position=US(0.62,0.57),Size=UO(88,150),BackgroundTransparency=1},Stage)
    local Glow=Part(Avatar,"Chams",UO(8,14),UO(72,132),RGB(160,40,255),0.65)
    Corner(Glow,12)
    local Head=Part(Avatar,"Head",UO(30,0),UO(28,28),RGB(225,180,145),0)
    Corner(Head,7)
    local Body=Part(Avatar,"Body",UO(22,32),UO(44,48),RGB(45,55,85),0)
    Corner(Body,6)
    local ArmL=Part(Avatar,"ArmL",UO(7,34),UO(12,48),RGB(225,180,145),0)
    local ArmR=Part(Avatar,"ArmR",UO(69,34),UO(12,48),RGB(225,180,145),0)
    local LegL=Part(Avatar,"LegL",UO(25,82),UO(15,42),RGB(35,35,50),0)
    local LegR=Part(Avatar,"LegR",UO(48,82),UO(15,42),RGB(35,35,50),0)
    local Box=New("Frame",{Position=UO(-5,-5),Size=UO(98,160),BackgroundTransparency=1,Visible=false},Avatar)
    Box.AnchorPoint=V2(0,0)
    local BoxStroke=New("UIStroke",{Color=Colors.Accent,Thickness=1.5},Box)
    local NameTag=Txt(Avatar,{AnchorPoint=V2(0.5,1),Position=US(0.5,-0.16),Size=UO(150,18),Text="Player123",TextSize=11,Font=GB,TextXAlignment=Enum.TextXAlignment.Center},"Accent")
    local DistanceTag=Txt(Avatar,{AnchorPoint=V2(0.5,0),Position=US(0.5,-0.04),Size=UO(120,16),Text="128 studs",TextSize=10,Font=G,TextXAlignment=Enum.TextXAlignment.Center},"Text")
    local HealthBg=Part(Avatar,"HealthBg",UO(1,30),UO(5,116),RGB(45,45,55),0)
    local HealthFill=Part(HealthBg,"HealthFill",UO(0,0),U2(1,0,0.78,0),RGB(40,220,100),0)
    local Tracer=Part(Stage,"Tracer",US(0.5,1),UO(2,80),Colors.Accent,0)
    Tracer.AnchorPoint=V2(0.5,1)
    Tracer.Rotation=0
    local AimBadge=Card("Frame",{AnchorPoint=V2(1,0),Position=U2(1,-8,0,8),Size=UO(128,34),Visible=false},Stage)
    Stroke(AimBadge,"Accent",1,0.2)
    Txt(AimBadge,{Position=UO(6,0),Size=U2(1,-12,1,0),Text="◎ Assistência ativa",TextSize=9,Font=GB,TextXAlignment=Enum.TextXAlignment.Center},"Accent")
    local Cross=Txt(Stage,{AnchorPoint=V2(0.5,0.5),Position=US(0.62,0.56),Size=UO(24,24),Text="⌖",TextSize=24,Font=GB,TextXAlignment=Enum.TextXAlignment.Center},"Accent")
    local Skeleton={}
    local function Bone(a,b)
        local line=Part(Avatar,"Bone",UO(0,0),UO(3,10),Colors.Accent,0)
        line.AnchorPoint=V2(0.5,0.5)
        Skeleton[#Skeleton+1]={line=line,a=a,b=b}
    end
    Bone(V2(44,27),V2(44,55))
    Bone(V2(44,39),V2(13,52))
    Bone(V2(44,39),V2(75,52))
    Bone(V2(44,55),V2(32,88))
    Bone(V2(44,55),V2(56,88))
    local function SetBone(b)
        local d=b.b-b.a
        b.line.Position=UO((b.a.X+b.b.X)/2-1.5,(b.a.Y+b.b.Y)/2-5)
        b.line.Size=UO(3,d.Magnitude+10)
        b.line.Rotation=math.deg(math.atan(d.Y,d.X))-90
    end
    for _,b in ipairs(Skeleton) do SetBone(b) end
    local function RefreshPreview()
        local esp=Settings.ESP==true
        local boxOn=esp and Settings.Boxes==true
        local skeletonOn=esp and Settings.SkeletonESP==true
        local nameOn=esp and Settings.Names==true
        local healthOn=esp and Settings.HealthESP==true
        local linesOn=esp and Settings.Lines==true
        local chamsOn=esp and Settings.Chams==true
        Box.Visible=boxOn
        BoxStroke.Color=ESPColor(Settings.BoxColor or "Roxo")
        for _,b in ipairs(Skeleton) do
            b.line.Visible=skeletonOn
            b.line.BackgroundColor3=ESPColor(Settings.SkeletonColor or "Roxo")
            b.line.Size=UO(Settings.SkeletonThickness or 2,b.line.Size.Y.Offset)
            SetBone(b)
        end
        NameTag.Visible=nameOn
        NameTag.TextColor3=ESPColor(Settings.NameColor or "Branco")
        DistanceTag.Visible=nameOn
        Glow.Visible=chamsOn
        Glow.BackgroundColor3=ESPColor(Settings.ChamsColor or "Roxo")
        Glow.BackgroundTransparency=Settings.ChamsTransparency or 0.65
        HealthBg.Visible=healthOn
        Tracer.Visible=linesOn
        Tracer.BackgroundColor3=ESPColor(Settings.LineColor or "Roxo")
        AimBadge.Visible=Settings.AimAssist==true
        Cross.Visible=Settings.CustomAimEnabled==true
        Cross.TextColor3=ESPColor(Settings.CrosshairColor or "Roxo")
        if Settings.ESP~=true then
            Box.Visible=false
            for _,b in ipairs(Skeleton) do b.line.Visible=false end
            NameTag.Visible=false
            DistanceTag.Visible=false
            Glow.Visible=false
            HealthBg.Visible=false
            Tracer.Visible=false
        end
    end
    local tick=0
    Connect(RunService.Heartbeat,function(dt)
        tick=tick+dt
        if tick<0.12 then return end
        tick=0
        if Preview.Parent then RefreshPreview() end
    end)
    local Info=Txt(Stage,{Position=UO(8,Stage.AbsoluteSize.Y-22),Size=U2(1,-16,0,14),Text="Prévia ilustrativa • alterações aparecem aqui",TextSize=8,Font=G,TextXAlignment=Enum.TextXAlignment.Left},"Muted")
    Info.AnchorPoint=V2(0,1)
end

local ESPDisplay=New("Frame",{Size=U2(1,0,0,0),AutomaticSize=AY,BackgroundTransparency=1,LayoutOrder=1},VisualPage)
List(ESPDisplay,7)
local ESPDisplayButton=Card("TextButton",{Size=U2(1,0,0,42),Text="",AutoButtonColor=false,LayoutOrder=1},ESPDisplay)
local ESPDisplayTitle=Txt(ESPDisplayButton,{Position=UO(12,0),Size=U2(1,-48,1,0),Text="ESP PLAYERS",TextSize=13,Font=GB,TextXAlignment=LEFT},"Text")
local ESPDisplayArrow=Txt(ESPDisplayButton,{AnchorPoint=V2(1,0.5),Position=U2(1,-12,0.5,0),Size=UO(24,28),Text="＋",TextSize=18,Font=GB,TextXAlignment=Enum.TextXAlignment.Center},"Accent")
local ESPDisplayBody=New("Frame",{Size=U2(1,0,0,0),AutomaticSize=AY,BackgroundTransparency=1,Visible=false,LayoutOrder=2},ESPDisplay)
List(ESPDisplayBody,8)
ESPDisplayButton.Activated:Connect(function()
    ESPDisplayBody.Visible=not ESPDisplayBody.Visible
    ESPDisplayArrow.Text=ESPDisplayBody.Visible and "−" or "＋"
end)

-- ESP EXPANSÍVEL
AddSection(ESPDisplayBody,"ESP - CONFIGURAÇÕES INDIVIDUAIS",1)
local ESPStack=AddStack(ESPDisplayBody,2)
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

-- ESP EXCLUSIVA PARA NPCS
Settings.NPCESP=Settings.NPCESP==true
Settings.NPCESPNames=Settings.NPCESPNames~=false
Settings.NPCESPHighlight=Settings.NPCESPHighlight~=false
Settings.NPCESPMaxDistance=Settings.NPCESPMaxDistance or 1500
-- SUBPAINEL DE NPCs, INDEPENDENTE E RECOLHÍVEL
local NPCDisplay=New("Frame",{Size=U2(1,0,0,0),AutomaticSize=AY,BackgroundTransparency=1,LayoutOrder=4},VisualPage)
List(NPCDisplay,6)
local NPCDisplayButton=Card("TextButton",{Size=U2(1,0,0,40),Text="",AutoButtonColor=false,LayoutOrder=1},NPCDisplay)
Txt(NPCDisplayButton,{Position=UO(12,0),Size=U2(1,-48,1,0),Text="ESP - NPCs",TextSize=12,Font=GB,TextXAlignment=LEFT},"Text")
local NPCDisplayArrow=Txt(NPCDisplayButton,{AnchorPoint=V2(1,0.5),Position=U2(1,-12,0.5,0),Size=UO(24,28),Text="＋",TextSize=18,Font=GB,TextXAlignment=Enum.TextXAlignment.Center},"Accent")
local NPCStack=New("Frame",{Size=U2(1,0,0,0),AutomaticSize=AY,BackgroundTransparency=1,Visible=false,LayoutOrder=2},NPCDisplay)
List(NPCStack,6)
NPCDisplayButton.Activated:Connect(function()
    NPCStack.Visible=not NPCStack.Visible
    NPCDisplayArrow.Text=NPCStack.Visible and "−" or "＋"
end)
AddToggle(NPCStack,"Ativar ESP de NPCs",Settings,"NPCESP",1)
AddToggle(NPCStack,"Mostrar nomes e distância",Settings,"NPCESPNames",2)
AddToggle(NPCStack,"Destacar NPCs",Settings,"NPCESPHighlight",3)
AddSlider(NPCStack,"Distância máxima",Settings,"NPCESPMaxDistance",100,3000,50,4)

do
    local NPCMarks={}
    local scanClock=0
    local function ClearNPC(model)
        local mark=NPCMarks[model]
        if not mark then return end
        if mark.Highlight then mark.Highlight:Destroy() end
        if mark.Billboard then mark.Billboard:Destroy() end
        NPCMarks[model]=nil
    end
    local function ScanNPCs()
        local now=workspace:GetDescendants()
        local seen={}
        local origin=Camera.CFrame.Position
        for _,obj in ipairs(now) do
            if obj:IsA("Model") and not Players:GetPlayerFromCharacter(obj) then
                local hum=obj:FindFirstChildOfClass("Humanoid")
                local root=obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso") or obj:FindFirstChild("UpperTorso")
                if hum and root and root:IsA("BasePart") and hum.Health>0 then
                    local distance=(origin-root.Position).Magnitude
                    if distance<=Settings.NPCESPMaxDistance then
                        seen[obj]=true
                        local mark=NPCMarks[obj]
                        if not mark then
                            local hi=New("Highlight",{Name="CloudX_NPC_Highlight",Adornee=obj,FillColor=RGB(175,95,255),OutlineColor=RGB(220,190,255),FillTransparency=0.72,OutlineTransparency=0.05,Enabled=false},ScreenGui)
                            local bb=New("BillboardGui",{Name="CloudX_NPC_Name",Adornee=root,Size=UO(170,30),StudsOffset=Vector3.new(0,3.2,0),AlwaysOnTop=true,Enabled=false},ScreenGui)
                            local label=New("TextLabel",{Size=US(1,1),BackgroundTransparency=1,TextColor3=RGB(225,205,255),TextStrokeTransparency=0.15,TextSize=12,Font=GB,Text="NPC"},bb)
                            mark={Highlight=hi,Billboard=bb,Label=label}
                            NPCMarks[obj]=mark
                        end
                        mark.Highlight.Adornee=obj
                        mark.Highlight.Enabled=Settings.NPCESP and Settings.NPCESPHighlight
                        mark.Billboard.Adornee=root
                        mark.Billboard.Enabled=Settings.NPCESP and Settings.NPCESPNames
                        mark.Label.Text=obj.Name.."  ["..math.floor(distance).." studs]"
                    end
                end
            end
        end
        for model in pairs(NPCMarks) do
            if not seen[model] or not model.Parent then ClearNPC(model) end
        end
    end
    Connect(RunService.Heartbeat,function(dt)
        scanClock=scanClock+dt
        if scanClock<0.35 then return end
        scanClock=0
        if not ScreenGui.Parent then return end
        if not Settings.NPCESP then
            for model in pairs(NPCMarks) do
                local mark=NPCMarks[model]
                if mark then
                    mark.Highlight.Enabled=false
                    mark.Billboard.Enabled=false
                end
            end
            return
        end
        ScanNPCs()
    end)
    Connect(ScreenGui.Destroying,function()
        for model in pairs(NPCMarks) do ClearNPC(model) end
    end)
end

AddSection(VisualPage,"Alertas",2)
Toggles(AddGrid(VisualPage,2,40,3),Settings,{{"Alerta clássico","BackAlert"},{"Alerta direcional","BackArrowESP"}})
AddSlider(VisualPage,"Distância do alerta direcional",Settings,"BackArrowMaxDistance",0,3000,50,4)

-- MIRA PERSONALIZADA (APENAS VISUAL)
do
    local CrosshairGui=New("ScreenGui",{
        Name="CloudX_CustomCrosshair",ResetOnSpawn=false,
        IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
        DisplayOrder=998
    },PlayerGui)
    local Holder=New("Frame",{
        Name="Crosshair",AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),
        Size=UO(1,1),BackgroundTransparency=1
    },CrosshairGui)
    local function Part(name)
        return New("Frame",{
            Name=name,AnchorPoint=V2(0.5,0.5),BackgroundColor3=Colors.Accent,
            BorderSizePixel=0,Visible=false
        },Holder)
    end
    local Top,Bottom,Left,Right=Part("Top"),Part("Bottom"),Part("Left"),Part("Right")
    local Dot=Part("Dot")
    Dot.Size=UO(5,5)
    Corner(Dot,10)
    local Circle=New("Frame",{
        Name="Circle",AnchorPoint=V2(0.5,0.5),BackgroundTransparency=1,
        BorderSizePixel=0,Visible=false
    },Holder)
    Corner(Circle,100)
    local CircleStroke=New("UIStroke",{
        Color=Colors.Accent,Thickness=2,Transparency=0
    },Circle)
    local function RefreshCrosshair()
        local enabled=Settings.CustomAimEnabled
        local style=Settings.CrosshairStyle
        local size=Settings.CrosshairSize
        local thick=Settings.CrosshairThickness
        local gap=Settings.CrosshairGap
        local color=ESPColor(Settings.CrosshairColor)
        Holder.Visible=enabled
        for _,p in ipairs({Top,Bottom,Left,Right,Dot}) do p.BackgroundColor3=color end
        CircleStroke.Color=color
        local vertical=style=="Cruz" or style=="Cruz + Ponto"
        local horizontal=vertical
        Top.Visible=enabled and vertical
        Bottom.Visible=enabled and vertical
        Left.Visible=enabled and horizontal
        Right.Visible=enabled and horizontal
        Top.Size=UO(thick,size)
        Bottom.Size=UO(thick,size)
        Left.Size=UO(size,thick)
        Right.Size=UO(size,thick)
        Top.Position=U2(0.5,0,0.5,-gap-size/2)
        Bottom.Position=U2(0.5,0,0.5,gap+size/2)
        Left.Position=U2(0.5,-gap-size/2,0.5,0)
        Right.Position=U2(0.5,gap+size/2,0.5,0)
        Dot.Visible=enabled and (style=="Ponto" or style=="Cruz + Ponto")
        Dot.Size=UO(math.max(3,thick+1),math.max(3,thick+1))
        Dot.Position=US(0.5,0.5)
        Circle.Visible=enabled and style=="Círculo"
        Circle.Size=UO(size*2,size*2)
    end
    local CrosshairPanel=AddStack(VisualPage,5)
    AddSection(CrosshairPanel,"MIRA PERSONALIZADA",1)
    AddToggle(CrosshairPanel,"Ativar mira na tela",Settings,"CustomAimEnabled",2)
    AddList(CrosshairPanel,"Formato",Settings,"CrosshairStyle",{"Cruz","Ponto","Círculo","Cruz + Ponto"},nil,3)
    AddList(CrosshairPanel,"Cor",Settings,"CrosshairColor",ESPColorNames,nil,4)
    AddSlider(CrosshairPanel,"Tamanho",Settings,"CrosshairSize",4,30,1,5)
    AddSlider(CrosshairPanel,"Espessura",Settings,"CrosshairThickness",1,6,1,6)
    AddSlider(CrosshairPanel,"Espaço do centro",Settings,"CrosshairGap",0,14,1,7)
    for _,refresh in ipairs({RefreshCrosshair}) do OnRefresh(refresh) end
    Connect(CrosshairGui.Destroying,function() end)
    local lastCrosshairState=""
    Connect(RunService.RenderStepped,function()
        if not CrosshairGui.Parent then return end
        local state=table.concat({
            tostring(Settings.CustomAimEnabled),tostring(Settings.CrosshairStyle),
            tostring(Settings.CrosshairColor),tostring(Settings.CrosshairSize),
            tostring(Settings.CrosshairThickness),tostring(Settings.CrosshairGap)
        },"|")
        if state~=lastCrosshairState then
            lastCrosshairState=state
            RefreshCrosshair()
        end
    end)
end

-- MOVIMENTO
AddSection(MovementPage,"Funções",1)
Toggles(AddGrid(MovementPage,3,40,2),Settings,{{"Fly","Fly"},{"Noclip","Noclip"}})
AddSection(MovementPage,"Ajustes",3)
AddSlider(AddGrid(MovementPage,2,52,4),"Velocidade do voo",Settings,"FlySpeed",10,150,5,1)

-- TELEPORTE POR NOME (LOCAIS SALVOS NESTA SESSAO)
do
    local SavedPlaces={}
    local function GetLocalRoot()
        local character=LocalPlayer.Character
        if not character then return nil end
        return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso")
    end

    AddSection(MovementPage,"MEUS LOCAIS",5)
    local PlaceName=New("TextBox",{
        Size=U2(1,0,0,38),BackgroundColor3=Colors.Card,BorderSizePixel=0,
        Text="",PlaceholderText="Nome do lugar (ex.: Base, Loja, Casa)",
        PlaceholderColor3=Colors.Muted,TextColor3=Colors.Text,
        TextSize=12,Font=G,ClearTextOnFocus=false,LayoutOrder=6
    },MovementPage)
    Corner(PlaceName,8)
    Stroke(PlaceName,"AccentDark",1,0.6)

    local PlaceList=New("ScrollingFrame",{
        Name="SavedPlacesList",Size=U2(1,0,0,112),BackgroundTransparency=1,
        BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Colors.Accent,
        CanvasSize=U2(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
        ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=8
    },MovementPage)
    List(PlaceList,6)

    local function RefreshPlaces()
        for _,child in ipairs(PlaceList:GetChildren()) do
            if child:IsA("Frame") or child:IsA("TextButton") then child:Destroy() end
        end
        local count=0
        for name,cf in pairs(SavedPlaces) do
            count=count+1
            local row=AddGrid(PlaceList,2,36,count)
            AddButton(row,"↗  "..name,function()
                local root=GetLocalRoot()
                if not root then Notify("Personagem indisponível") return end
                root.CFrame=cf
                Notify("Voltando para: "..name)
            end,1)
            AddButton(row,"✕  Apagar",function()
                SavedPlaces[name]=nil
                RefreshPlaces()
                Notify("Local apagado: "..name)
            end,2)
        end
        if count==0 then
            Txt(PlaceList,{Size=U2(1,0,0,28),Text="Nenhum local salvo ainda.",TextSize=11,Font=G,TextXAlignment=LEFT},"Muted")
        end
    end

    AddButton(MovementPage,"＋  Salvar minha posição",function()
        local name=string.gsub(PlaceName.Text or "","^%s*(.-)%s*$","%1")
        if name=="" then Notify("Digite um nome para o local") return end
        name=string.sub(name,1,24)
        local root=GetLocalRoot()
        if not root then Notify("Personagem indisponível") return end
        SavedPlaces[name]=root.CFrame
        PlaceName.Text=""
        RefreshPlaces()
        Notify("Local salvo: "..name)
    end,7)

    AddSection(MovementPage,"LOCAIS SALVOS — TOQUE NO NOME PARA VOLTAR",9)
    Txt(MovementPage,{
        Size=U2(1,0,0,34),Text="Dê um nome ao lugar e salve sua posição. Depois, basta tocar no nome para voltar. Os locais são mantidos apenas enquanto o script estiver aberto.",
        TextSize=10,Font=G,TextWrapped=true,TextXAlignment=LEFT,LayoutOrder=10
    },"Muted")
    RefreshPlaces()
end

-- CLOUD X COMPACTO 4/7
local ConfigFile,SavedConfig="CloudX_config.json",nil
local function CanFile()return typeof(writefile)=="function" and typeof(readfile)=="function"end
local function CollectConfig()
local d={Settings={},UI={}}
for k,v in pairs(Settings)do d.Settings[k]=v end
for k,v in pairs(UI)do d.UI[k]=k=="MenuKey" and v.Name or v end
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
-- WALLPAPERS DE ANIME EM GALERIA
local WallpaperImage=New("ImageLabel",{
    Name="CloudX_Wallpaper",Size=U2(1,0,1,0),Position=UO(0,0),
    BackgroundTransparency=1,Image="",ImageTransparency=0.80,
    ScaleType=Enum.ScaleType.Crop,ZIndex=0
},Main)
local WallpaperChoices={
    {"Naruto","Naruto Uzumaki","13392259125"},
    {"Naruto","Naruto e Kurama","412408098"},
    {"Naruto","Itachi Uchiha","4733089577"},
    {"Attack on Titan","Eren Yeager","6479589870"},
    {"Attack on Titan","Hange Zoe","6072474496"},
    {"Jujutsu Kaisen","Satoru Gojo","11486398809"},
    {"One Piece","Luffy Gear 5","17639894445"},
    {"Demon Slayer","Nezuko Kamado","5444301508"},
    {"Demon Slayer","Zenitsu Agatsuma","6239939495"},
    {"Chainsaw Man","Power","11778372953"},
    {"Death Note","L Lawliet","5833222294"},
    {"Dragon Ball","Goku","8839224809"}
}
local WallpaperIndex=0
local WallpaperMotion=false
local WallpaperGradient=New("UIGradient",{Rotation=0,Color=ColorSequence.new({
    ColorSequenceKeypoint.new(0,RGB(115,65,190)),
    ColorSequenceKeypoint.new(0.5,RGB(220,160,255)),
    ColorSequenceKeypoint.new(1,RGB(75,45,130))
}),Transparency=NumberSequence.new(0.25)},WallpaperImage)
local WallpaperTween=nil
AddSection(CustomizePage,"WALLPAPERS DE ANIME",3)
local wp=AddStack(CustomizePage,4)
local WallpaperLabel=Txt(wp,{Size=U2(1,0,0,24),Text="Escolha um fundo na galeria",TextSize=10,Font=G,TextXAlignment=LEFT},"Text")
local WallpaperGrid=AddGrid(wp,2,86,1)
for index,choice in ipairs(WallpaperChoices) do
    local tile=New("TextButton",{
        Size=U2(1,0,0,86),Text="",AutoButtonColor=false,
        BackgroundColor3=Colors.Side,BorderSizePixel=0,LayoutOrder=index
    },WallpaperGrid)
    Corner(tile,8)
    Stroke(tile,"AccentDark",1,0.55)
    local thumb=New("ImageLabel",{
        Position=UO(4,4),Size=U2(1,-8,0,55),
        BackgroundColor3=Colors.Card,BorderSizePixel=0,
        ScaleType=Enum.ScaleType.Crop,
        Image="rbxassetid://"..choice[3]
    },tile)
    Corner(thumb,6)
    local caption=New("TextLabel",{
        Position=U2(0,4,1,-24),Size=U2(1,-8,0,20),
        BackgroundTransparency=1,Text=choice[1].." • "..choice[2],
        TextColor3=Colors.Text,TextSize=8,Font=GB,
        TextTruncate=Enum.TextTruncate.AtEnd
    },tile)
    tile.Activated:Connect(function()
        WallpaperIndex=index
        WallpaperImage.Image="rbxassetid://"..choice[3]
        WallpaperImage.ImageTransparency=0.80
        WallpaperLabel.Text="Selecionado: "..choice[1].." • "..choice[2]
        Notify("Wallpaper aplicado: "..choice[1])
    end)
end
AddButton(wp,"✦  Remover wallpaper",function()
    WallpaperImage.Image=""
    WallpaperIndex=0
    WallpaperLabel.Text="Fundo padrão do CLOUD X"
    Notify("Wallpaper removido")
end,2)
local MotionButton
MotionButton=AddButton(wp,"✧  Animação de brilho: desligada",function()
    WallpaperMotion=not WallpaperMotion
    if WallpaperMotion then
        WallpaperTween=TweenService:Create(WallpaperGradient,TweenInfo.new(8,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut,-1),{Rotation=360})
        WallpaperTween:Play()
        MotionButton.Text="✓  Animação de brilho: ligada"
    else
        if WallpaperTween then WallpaperTween:Cancel() WallpaperTween=nil end
        WallpaperGradient.Rotation=0
        MotionButton.Text="✧  Animação de brilho: desligada"
    end
    Notify(WallpaperMotion and "Animação ativada" or "Animação desativada")
end,3)

AddSection(CustomizePage,"Opções",5)AddSection(CustomizePage,"Opções",5)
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
for _,edge in ipairs(d.BoxLines or {})do edge.Visible=false end
d.HealthBg.Visible=false
for _,l in ipairs(d.Skeleton)do l.Visible=false end
end

local function RemoveESP(p)
local d=ESPObjects[p]
if not d then return end
for k,o in pairs(d)do
if k=="Skeleton" or k=="BoxLines"then
for _,l in ipairs(o)do if l and l.Parent then l:Destroy()end end
else if o and o.Parent then o:Destroy()end end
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
local boxLines={}
for i=1,12 do
boxLines[i]=New("Frame",{Name="CloudX_Box3D_Edge",AnchorPoint=V2(0.5,0.5),BackgroundColor3=ESPColor(Settings.BoxColor),BackgroundTransparency=Settings.BoxTransparency,BorderSizePixel=0,Visible=false,ZIndex=14},ScreenGui)
end
local hb=New("Frame",{Name="CloudX_Health",BackgroundColor3=RGB(30,30,36),BorderSizePixel=0,Visible=false,ZIndex=17},ScreenGui)
Corner(hb,3)
local hf=New("Frame",{BorderSizePixel=0,ZIndex=18},hb)
Corner(hf,3)
local sk={}
for i=1,#SkeletonConnections do
sk[i]=New("Frame",{Name="CloudX_SkeletonLine",AnchorPoint=V2(0.5,0.5),Size=UO(0,Settings.SkeletonThickness),BackgroundColor3=ESPColor(Settings.SkeletonColor),BorderSizePixel=0,Visible=false,ZIndex=16},ScreenGui)
end
ESPObjects[p]={Billboard=bb,Label=lb,Highlight=hl,Line=ln,BoxLines=boxLines,HealthBg=hb,HealthFill=hf,Skeleton=sk}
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

local function UpdateBox(d,c)
local edges=d.BoxLines
if not Settings.Boxes or not c or not edges then
if edges then for _,edge in ipairs(edges)do edge.Visible=false end end
return
end
local ok,bboxCF,bboxSize=pcall(function() return c:GetBoundingBox() end)
if not ok or not bboxCF or not bboxSize then
for _,edge in ipairs(edges)do edge.Visible=false end
return
end
local hx,hy,hz=bboxSize.X/2,bboxSize.Y/2,bboxSize.Z/2
local offsets={
Vector3.new(-hx,-hy,-hz),Vector3.new(hx,-hy,-hz),
Vector3.new(-hx,-hy,hz),Vector3.new(hx,-hy,hz),
Vector3.new(-hx,hy,-hz),Vector3.new(hx,hy,-hz),
Vector3.new(-hx,hy,hz),Vector3.new(hx,hy,hz)
}
local corners={}
for i,offset in ipairs(offsets)do
local point,visible=Camera:WorldToViewportPoint(bboxCF:PointToWorldSpace(offset))
if point.Z<=0 then
for _,edge in ipairs(edges)do edge.Visible=false end
return
end
corners[i]=V2(point.X,point.Y)
end
local pairs3D={{1,2},{2,4},{4,3},{3,1},{5,6},{6,8},{8,7},{7,5},{1,5},{2,6},{3,7},{4,8}}
local color=ESPColor(Settings.BoxColor)
for i,pair in ipairs(pairs3D)do
local a,b=corners[pair[1]],corners[pair[2]]
local delta=b-a
local edge=edges[i]
edge.Position=UO((a.X+b.X)/2,(a.Y+b.Y)/2)
edge.Size=UO(delta.Magnitude,math.max(1,Settings.BoxThickness))
edge.Rotation=math.deg(math.atan2(delta.Y,delta.X))
edge.BackgroundColor3=color
edge.BackgroundTransparency=Settings.BoxTransparency
edge.Visible=true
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
UpdateBox(d,c)
UpdateHealthESP(d,h,x,y,w,ht)
UpdateSkeletonESP(d,c)
UpdateChams(p,d)
end

for _,p in ipairs(Players:GetPlayers())do CreateESP(p)end
Connect(Players.PlayerAdded,CreateESP)
Connect(Players.PlayerRemoving,function(p)
RemoveESP(p)
RemoveChinHat(p)
local marker=Connections.BackArrowMarkers and Connections.BackArrowMarkers[p]
if marker and marker.Root then marker.Root:Destroy() end
if Connections.BackArrowMarkers then Connections.BackArrowMarkers[p]=nil end
end)-- CLOUD X COMPACTO 6/7
Connections.BackArrowMarkers={}

Connections.UpdateBackArrowESP=function()
    local camera=workspace.CurrentCamera
    if not Settings.BackArrowESP or not camera or not ScreenGui.Parent then
        for _,marker in pairs(Connections.BackArrowMarkers) do marker.Root.Visible=false end
        return
    end
    local viewport=camera.ViewportSize
    local center=Vector2.new(viewport.X/2,viewport.Y/2)
    local radiusX=math.max(24,center.X-78)
    local radiusY=math.max(24,center.Y-76)
    local visible={}
    local cameraCF=camera.CFrame
    for _,player in ipairs(Players:GetPlayers()) do
        if player~=LocalPlayer and IsValidPlayer(player) then
            local character=player.Character
            local root=character and character:FindFirstChild("HumanoidRootPart")
            local humanoid=character and character:FindFirstChildOfClass("Humanoid")
            if root and humanoid then
                local offset=root.Position-cameraCF.Position
                local distance=offset.Magnitude
                if distance<=(Settings.BackArrowMaxDistance or 1500) and distance>0 then
                    local localDir=cameraCF:VectorToObjectSpace(offset.Unit)
                    local angle=math.atan2(localDir.X,-localDir.Z)
                    local dx,dy=math.sin(angle),-math.cos(angle)
                    local edgeScale=1/math.max(math.abs(dx)/radiusX,math.abs(dy)/radiusY,0.001)
                    local px,py=center.X+dx*edgeScale,center.Y+dy*edgeScale
                    local marker=Connections.BackArrowMarkers[player]
                    if not marker then
                        local rootFrame=New("Frame",{
                            Name="CloudX_Directional_"..tostring(player.UserId),
                            Size=UO(96,48),BackgroundTransparency=1,
                            BorderSizePixel=0,ZIndex=45
                        },ScreenGui)
                        local name=New("TextLabel",{
                            Position=UO(0,0),Size=UO(96,13),
                            BackgroundTransparency=1,Text=player.Name,
                            TextColor3=WHITE,TextStrokeColor3=Color3.new(0,0,0),
                            TextStrokeTransparency=0,TextSize=10,Font=GB,
                            TextXAlignment=Enum.TextXAlignment.Center,
                            TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=47
                        },rootFrame)
                        local distanceLabel=New("TextLabel",{
                            Position=UO(0,13),Size=UO(96,11),
                            BackgroundTransparency=1,Text="0 studs",
                            TextColor3=RGB(220,220,220),TextStrokeColor3=Color3.new(0,0,0),
                            TextStrokeTransparency=0,TextSize=9,Font=GB,
                            TextXAlignment=Enum.TextXAlignment.Center,
                            ZIndex=47
                        },rootFrame)
                        local healthBack=New("Frame",{
                            Position=UO(19,25),Size=UO(58,4),
                            BackgroundColor3=RGB(45,45,45),
                            BackgroundTransparency=0.1,BorderSizePixel=0,ZIndex=46
                        },rootFrame)
                        Corner(healthBack,3)
                        local healthFill=New("Frame",{
                            Size=US(1,1),BackgroundColor3=RGB(35,230,85),
                            BorderSizePixel=0,ZIndex=47
                        },healthBack)
                        Corner(healthFill,3)
                        local arrow=New("TextLabel",{
                            Position=UO(36,31),Size=UO(24,17),
                            BackgroundTransparency=1,Text="▲",
                            TextColor3=RGB(255,55,75),
                            TextStrokeColor3=Color3.new(0,0,0),
                            TextStrokeTransparency=0,TextSize=18,Font=GB,
                            TextXAlignment=Enum.TextXAlignment.Center,
                            TextYAlignment=Enum.TextYAlignment.Center,ZIndex=48
                        },rootFrame)
                        marker={Root=rootFrame,Name=name,Distance=distanceLabel,Health=healthFill,Arrow=arrow}
                        Connections.BackArrowMarkers[player]=marker
                    end
                    marker.Name.Text=player.Name
                    marker.Distance.Text=tostring(math.floor(distance)).." studs"
                    local healthRatio=math.clamp(humanoid.Health/math.max(humanoid.MaxHealth,1),0,1)
                    marker.Health.Size=US(healthRatio,1)
                    marker.Health.BackgroundColor3=healthRatio>0.5 and RGB(35,230,85) or (healthRatio>0.25 and RGB(255,190,45) or RGB(255,65,65))
                    marker.Arrow.Rotation=math.deg(angle)
                    marker.Root.Position=UO(
                        math.clamp(px-48,2,viewport.X-98),
                        math.clamp(py-24,2,viewport.Y-50)
                    )
                    marker.Root.Visible=true
                    visible[player]=true
                end
            end
        end
    end
    for player,marker in pairs(Connections.BackArrowMarkers) do
        if not player.Parent then
            marker.Root:Destroy()
            Connections.BackArrowMarkers[player]=nil
        elseif not visible[player] then
            marker.Root.Visible=false
        end
    end
end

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
local FlyPoseMotors={}
local function SetFlyPose(active)
local c=LocalPlayer.Character
if not c then return end
if active then
for _,obj in ipairs(c:GetDescendants())do
if obj:IsA("Motor6D") then
local n=obj.Name
if n=="RightShoulder" or n=="LeftShoulder" or n=="Right Shoulder" or n=="Left Shoulder" or n=="RightHip" or n=="LeftHip" or n=="Right Hip" or n=="Left Hip" or n=="Waist" then
if FlyPoseMotors[obj]==nil then FlyPoseMotors[obj]=obj.Transform end
if n=="RightShoulder" or n=="Right Shoulder" then
obj.Transform=CFrame.Angles(math.rad(-88),0,math.rad(8))
elseif n=="LeftShoulder" or n=="Left Shoulder" then
obj.Transform=CFrame.Angles(math.rad(-88),0,math.rad(-8))
elseif n=="RightHip" or n=="Right Hip" then
obj.Transform=CFrame.Angles(math.rad(55),0,0)
elseif n=="LeftHip" or n=="Left Hip" then
obj.Transform=CFrame.Angles(math.rad(55),0,0)
elseif n=="Waist" then
obj.Transform=CFrame.Angles(math.rad(-12),0,0)
end
end
end
end
else
for motor,transform in pairs(FlyPoseMotors)do
if motor and motor.Parent then motor.Transform=transform end
end
table.clear(FlyPoseMotors)
end
end
local function StopFly()
SetFlyPose(false)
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
SetFlyPose(true)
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
if Connections.UpdateBackArrowESP then Connections.UpdateBackArrowESP() end
if Settings.Fly then
if not FlyVelocity or not FlyGyro or not FlyRoot or not FlyRoot.Parent then StartFly()end
if FlyVelocity and FlyGyro and FlyRoot then
local h=LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
local md=h and h.MoveDirection or Vector3.zero
local camLook=Camera.CFrame.LookVector
local camRight=Camera.CFrame.RightVector
local flatForward=Vector3.new(camLook.X,0,camLook.Z)
local flatRight=Vector3.new(camRight.X,0,camRight.Z)
if flatForward.Magnitude>0.001 then flatForward=flatForward.Unit end
if flatRight.Magnitude>0.001 then flatRight=flatRight.Unit end
-- Converte o joystick em frente/lado relativo à câmera e aplica a inclinação da câmera.
local forward=md:Dot(flatForward)
local strafe=md:Dot(flatRight)
local move=(camLook*forward)+(camRight*strafe)
local v=FlyVertical
if UIS:IsKeyDown(Enum.KeyCode.Space)then v=1
elseif UIS:IsKeyDown(Enum.KeyCode.LeftControl)then v=-1 end
if move.Magnitude>1 then move=move.Unit end
FlyVelocity.Velocity=move*Settings.FlySpeed+Vector3.new(0,v*Settings.FlySpeed,0)
SetFlyPose(true)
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
SaveConfig()
Main.Visible=false
Settings.Fly=false
Settings.Noclip=false
StopFly()
RestoreNoclip()
local ExitLayer=New("Frame",{
    Name="CloudXClosing",Size=US(1,1),BackgroundColor3=RGB(8,6,14),
    BackgroundTransparency=0,BorderSizePixel=0,ZIndex=200,Active=true
},ScreenGui)
local ExitPanel=New("Frame",{
    AnchorPoint=V2(0.5,0.5),Position=US(0.5,0.5),Size=UO(260,172),
    BackgroundColor3=RGB(22,18,31),BorderSizePixel=0,ZIndex=201
},ExitLayer)
Corner(ExitPanel,16)
New("UIStroke",{Color=RGB(145,75,220),Transparency=0.25,Thickness=1.5},ExitPanel)
New("TextLabel",{
    Position=UO(0,18),Size=U2(1,0,0,34),BackgroundTransparency=1,
    Text="CLOUD X",TextColor3=WHITE,TextSize=21,Font=GB,ZIndex=202
},ExitPanel)
New("TextLabel",{
    Position=UO(0,56),Size=U2(1,0,0,22),BackgroundTransparency=1,
    Text="ENCERRANDO PAINEL...",TextColor3=RGB(185,170,205),
    TextSize=9,Font=GB,ZIndex=202
},ExitPanel)
local ExitTrack=New("Frame",{
    Position=UO(22,94),Size=U2(1,-44,0,6),
    BackgroundColor3=RGB(48,39,60),BorderSizePixel=0,ZIndex=202
},ExitPanel)
Corner(ExitTrack,5)
local ExitFill=New("Frame",{
    Size=U2(0.02,0,1,0),BackgroundColor3=RGB(165,85,255),
    BorderSizePixel=0,ZIndex=203
},ExitTrack)
Corner(ExitFill,5)
local ExitStatus=New("TextLabel",{
    Position=UO(0,110),Size=U2(1,0,0,22),BackgroundTransparency=1,
    Text="Limpando recursos...  0%",TextColor3=RGB(185,170,205),
    TextSize=9,Font=G,ZIndex=202
},ExitPanel)
task.spawn(function()
    for i=1,100 do
        if not ExitLayer.Parent then return end
        ExitFill.Size=U2(i/100,0,1,0)
        ExitStatus.Text="Finalizando...  "..i.."%"
        task.wait(0.014)
    end
end)
task.wait(1.55)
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

;(function()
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
Connect(RunService.RenderStepped,UpdateRadar)
ScreenGui.Destroying:Connect(ClearRadar)
end)() -- fim do escopo isolado do radar

-- CLOUD X - ESCOPO JOGADOR/EMOTES/ROUPAS
;(function()
-- PÁGINA JOGADOR
CreateNav("Jogador","♙",6)
CreateNav("Emotes","♫",7)
local PlayerPage=CreatePage("Jogador")
local EmotesPage=CreatePage("Emotes")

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

-- PARAR ESPECTADOR
local function StopSpectate()
Spectating=false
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

local SpectateButtons=AddGrid(PlayerPage,2,40,5)
AddButton(SpectateButtons,"▶  Espectar",StartSpectate,1)
AddButton(SpectateButtons,"■  Parar",StopSpectate,2)

-- CLOUD X: SCANNER DE INDICADORES DE ANTI-CHEAT (DIAGNÓSTICO LOCAL)
-- Observa apenas objetos visíveis ao cliente; não desativa nem contorna proteções.
AddSection(PlayerPage,"ANTI-CHEAT SCANNER",6)
local AntiCheatScanLabel=Txt(PlayerPage,{
    Size=U2(1,0,0,58),
    Text="Aguardando verificação...\nO scanner procura nomes indicativos em objetos visíveis ao cliente.",
    TextSize=11,
    Font=G,
    TextXAlignment=LEFT,
    TextYAlignment=Enum.TextYAlignment.Top,
    TextWrapped=true,
    LayoutOrder=7
},"Muted")
local AntiCheatScanBusy=false
local function RunAntiCheatScan()
    if AntiCheatScanBusy then return end
    AntiCheatScanBusy=true
    AntiCheatScanLabel.Text="Verificando objetos visíveis ao cliente..."
    task.spawn(function()
        local roots={LocalPlayer}
        local okRF,rf=pcall(function() return game:GetService("ReplicatedFirst") end)
        local okRS,rs=pcall(function() return game:GetService("ReplicatedStorage") end)
        if okRF and rf then table.insert(roots,rf) end
        if okRS and rs then table.insert(roots,rs) end
        local terms={"anticheat","anti-cheat","anti_cheat","sentinel","byfron","hyperion","acclient","acsystem","securitycheck","exploitdetector"}
        local found={}
        local seen={}
        local scanned=0
        for _,root in ipairs(roots) do
            local ok,items=pcall(function() return root:GetDescendants() end)
            if ok and type(items)=="table" then
                for _,obj in ipairs(items) do
                    scanned=scanned+1
                    if obj:IsA("LocalScript") or obj:IsA("ModuleScript") or obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
                        local lower=string.lower(obj.Name)
                        for _,term in ipairs(terms) do
                            if string.find(lower,term,1,true) then
                                local fullName=obj:GetFullName()
                                if not seen[fullName] then
                                    seen[fullName]=true
                                    table.insert(found,fullName)
                                end
                                break
                            end
                        end
                    end
                end
            end
        end
        table.sort(found)
        if #found>0 then
            local lines={}
            for i=1,math.min(#found,5) do
                table.insert(lines,"• "..found[i])
            end
            if #found>5 then table.insert(lines,"• +"..tostring(#found-5).." outro(s)") end
            AntiCheatScanLabel.Text="Possíveis indicadores encontrados ("..tostring(#found).."):\n"..table.concat(lines,"\n").."\nNomes são indícios, não confirmação do Anti-Cheat."
        else
            AntiCheatScanLabel.Text="Nenhum indicador reconhecido nos objetos visíveis ao cliente. Anti-Cheats exclusivos do servidor não podem ser identificados daqui. Itens verificados: "..tostring(scanned)
        end
        AntiCheatScanBusy=false
    end)
end
AddButton(PlayerPage,"⌕  Verificar Anti-Cheat",RunAntiCheatScan,8)
task.delay(2,function()
    if ScreenGui and ScreenGui.Parent then RunAntiCheatScan() end
end)

-- SISTEMA GAZE EMOTES INTEGRADO AO CLOUD X / ABA JOGADOR
;(function()
-- Port dos recursos principais: catálogo, busca, salvos/favoritos, IDs personalizados,
-- reprodução, parada, velocidade, loop, prioridade e parar ao mover.
AddSection(EmotesPage,"ESCOLHA SEU EMOTE",1)

local GazeAvatarEditor=game:GetService("AvatarEditorService")
local GazeEmoteFile="CloudX_GazeEmotes.json"
local GazeConfigFile="CloudX_GazeSettings.json"
local GazeSaved={}
local GazeConfig={
    ["Stop Emote When Moving"]=true,
    ["Fade In"]=0.12,
    ["Fade Out"]=0.12,
    ["Weight"]=1,
    ["Speed"]=1,
    ["Time Position"]=0,
    ["Looped"]=true,
    ["Stop Other Animations On Play"]=true,
    ["High Priority"]=true
}
local function GazeLoadJson(fileName,defaultValue)
    local ok,data=pcall(function()
        if isfile and readfile and isfile(fileName) then
            return HttpService:JSONDecode(readfile(fileName))
        end
        return defaultValue
    end)
    if ok and type(data)=="table" then return data end
    return defaultValue
end
local function GazeSaveJson(fileName,data)
    pcall(function()
        if writefile then writefile(fileName,HttpService:JSONEncode(data)) end
    end)
end
GazeSaved=GazeLoadJson(GazeEmoteFile,{})
GazeConfig=GazeLoadJson(GazeConfigFile,GazeConfig)
for k,v in pairs({
    ["Stop Emote When Moving"]=true,["Fade In"]=0.12,["Fade Out"]=0.12,
    ["Weight"]=1,["Speed"]=1,["Time Position"]=0,["Looped"]=true,
    ["Stop Other Animations On Play"]=true,["High Priority"]=true
}) do if GazeConfig[k]==nil then GazeConfig[k]=v end end

local GazeCurrentTrack=nil
local GazeCurrentAnimation=nil
local GazeCharacter=LocalPlayer.Character
local GazeHumanoid=GazeCharacter and GazeCharacter:FindFirstChildOfClass("Humanoid")
local GazeAnimator=GazeHumanoid and (GazeHumanoid:FindFirstChildOfClass("Animator") or GazeHumanoid:WaitForChild("Animator",3))
local GazeLastPosition=nil
local GazeCurrentTab="Catálogo"
local GazeCatalogPages=nil
local GazeCatalogBusy=false
local GazeCatalogItems={}
local GazeCatalogResults=nil
local GazeSavedResults=nil
local GazeStatus=nil
local GazeSearchBox=nil
local GazeIdBox=nil
local GazeNameBox=nil
local GazeSpeedBox=nil
local GazeLoopButton=nil
local GazeMoveButton=nil
local GazeOtherButton=nil
local GazePriorityButton=nil

local function GazeNotify(message)
    if Notify then Notify(message) end
    if GazeStatus and GazeStatus.Parent then GazeStatus.Text=message end
end
local function GazeStop()
    if GazeCurrentTrack then
        pcall(function() GazeCurrentTrack:Stop(tonumber(GazeConfig["Fade Out"]) or 0.12) end)
        pcall(function() GazeCurrentTrack:Destroy() end)
        GazeCurrentTrack=nil
    end
    if GazeCurrentAnimation then
        pcall(function() GazeCurrentAnimation:Destroy() end)
        GazeCurrentAnimation=nil
    end
end
local GazeResolvedIds={}
local function GazeResolveAnimationId(assetId)
    local id=tonumber(assetId)
    if not id then return nil end
    if GazeResolvedIds[id] then return GazeResolvedIds[id] end
    local resolved=nil
    -- Resolução direcionada ao rig R15: procura uma animação de movimento
    -- fora da pasta Idle no Animate do modelo R6.
    pcall(function()
        local description=Instance.new("HumanoidDescription")
        description.WalkAnimation=id
        description.RunAnimation=id
        description.JumpAnimation=id
        description.FallAnimation=id
        description.ClimbAnimation=id
        description.SwimAnimation=id
        local model=Players:CreateHumanoidModelFromDescription(description,Enum.HumanoidRigType.R15)
        local animate=model:FindFirstChild("Animate")
        if animate then
            for _,folder in ipairs(animate:GetChildren()) do
                if folder:IsA("Folder") and string.lower(folder.Name)~="idle" then
                    for _,obj in ipairs(folder:GetChildren()) do
                        if obj:IsA("Animation") and obj.AnimationId~="" then
                            resolved=tonumber(obj.AnimationId:match("%d+"))
                            if resolved then break end
                        end
                    end
                end
                if resolved then break end
            end
        end
        model:Destroy()
        description:Destroy()
    end)
    -- Alguns emotes são pacotes que contêm a animação real dentro do asset.
    if not resolved then
        pcall(function()
            local objects=game:GetObjects("rbxassetid://"..tostring(id))
            if objects and objects[1] then
                local function scan(object)
                    if object:IsA("Animation") and object.AnimationId~="" then
                        resolved=tonumber(object.AnimationId:match("%d+"))
                        if resolved then return end
                    end
                    for _,child in ipairs(object:GetChildren()) do
                        if not resolved then scan(child) end
                    end
                end
                scan(objects[1])
                for _,object in ipairs(objects) do pcall(function() object:Destroy() end) end
            end
        end)
    end
    resolved=resolved or id
    GazeResolvedIds[id]=resolved
    return resolved
end
local function GazeRefreshCharacter(character)
    GazeCharacter=character
    GazeHumanoid=character and character:WaitForChild("Humanoid",8)
    GazeAnimator=GazeHumanoid and (GazeHumanoid:FindFirstChildOfClass("Animator") or GazeHumanoid:WaitForChild("Animator",5))
    local root=character and character:FindFirstChild("HumanoidRootPart")
    GazeLastPosition=root and root.Position or nil
end
LocalPlayer.CharacterAdded:Connect(function(character)
    GazeStop()
    GazeRefreshCharacter(character)
end)
local function GazePlay(assetId,label)
    GazeStop()
    if not GazeHumanoid or GazeHumanoid.Health<=0 then
        GazeNotify("Personagem indisponível")
        return
    end
    -- Detecta automaticamente o rig atual: R6 ou R15.
    local rig=GazeHumanoid.RigType
    local resolved=GazeResolveAnimationId(assetId)
    if not resolved then GazeNotify("ID de animação inválido") return end
    local animation=Instance.new("Animation")
    animation.AnimationId="rbxassetid://"..tostring(resolved)
    -- Usa a API do Humanoid, igual ao GazeOld, nos dois tipos de rig.
    local ok,track=pcall(function() return GazeHumanoid:LoadAnimation(animation) end)
    if not ok or not track then
        animation:Destroy()
        GazeNotify("Falha ao carregar animação para "..(rig==Enum.HumanoidRigType.R6 and "R6" or "R15"))
        return
    end
    GazeAnimator=GazeHumanoid:FindFirstChildOfClass("Animator")
    local priority=GazeConfig["High Priority"] and Enum.AnimationPriority.Action4 or Enum.AnimationPriority.Action
    if GazeConfig["Stop Other Animations On Play"] and GazeAnimator then
        for _,playing in ipairs(GazeAnimator:GetPlayingAnimationTracks()) do
            if playing~=track then pcall(function() playing:Stop(GazeConfig["Fade Out"]) end) end
        end
    end
    track.Priority=priority
    track.Looped=GazeConfig["Looped"]==true
    GazeCurrentAnimation=animation
    GazeCurrentTrack=track
    local played,err=pcall(function()
        track:Play(tonumber(GazeConfig["Fade In"]) or 0.12,tonumber(GazeConfig["Weight"]) or 1,tonumber(GazeConfig["Speed"]) or 1)
    end)
    if not played then GazeStop() GazeNotify("Falha ao iniciar: "..tostring(err)) return end
    -- Length pode demorar a carregar; aplica a posição só depois que o Roblox carregar o asset.
    task.spawn(function()
        for _=1,30 do
            if GazeCurrentTrack~=track or not track.IsPlaying then return end
            if track.Length>0 then
                local pos=tonumber(GazeConfig["Time Position"]) or 0
                if pos>0 then pcall(function() track.TimePosition=math.clamp(pos,0,1)*track.Length end) end
                return
            end
            task.wait(0.1)
        end
    end)
    GazeNotify("Reproduzindo ("..(rig==Enum.HumanoidRigType.R6 and "R6" or "R15").."): "..tostring(label or assetId))
end
RunService.RenderStepped:Connect(function()
    if GazeCurrentTrack and GazeCurrentTrack.IsPlaying then
        GazeCurrentTrack.Looped=GazeConfig["Looped"]==true
        if GazeConfig["Stop Emote When Moving"] and GazeHumanoid then
            local moving=GazeHumanoid.MoveDirection.Magnitude>0.05
            local state=GazeHumanoid:GetState()
            local jumping=state==Enum.HumanoidStateType.Jumping or state==Enum.HumanoidStateType.Freefall
            if moving or jumping then
                GazeStop()
                GazeNotify("Emote parado ao se mover")
            end
        end
    end
end)

local function GazeFindSaved(id)
    for index,item in ipairs(GazeSaved) do
        if tostring(item.Id or item.AssetId)==tostring(id) then return index end
    end
    return nil
end
local function GazeSaveItem(item)
    local id=item.AssetId or item.Id
    if not id then return end
    local index=GazeFindSaved(id)
    if index then
        table.remove(GazeSaved,index)
        GazeSaveJson(GazeEmoteFile,GazeSaved)
        GazeNotify("Removido dos salvos")
        return
    end
    table.insert(GazeSaved,{
        Id=tonumber(item.Id or id),AssetId=tonumber(id),
        Name=tostring(item.Name or ("Emote "..tostring(id))),
        Price=tonumber(item.Price) or 0,Favorite=false,Idx=#GazeSaved+1
    })
    GazeSaveJson(GazeEmoteFile,GazeSaved)
    GazeNotify("Emote salvo!")
end
local function GazeMakeSearchParams(keyword)
    local params=CatalogSearchParams.new()
    params.SearchKeyword=keyword or ""
    params.CategoryFilter=Enum.CatalogCategoryFilter.None
    params.SalesTypeFilter=Enum.SalesTypeFilter.All
    params.AssetTypes={Enum.AvatarAssetType.EmoteAnimation}
    params.IncludeOffSale=true
    params.SortType=Enum.CatalogSortType.Relevance
    params.Limit=30
    return params
end
local function GazeClearResults(container)
    for _,child in ipairs(container:GetChildren()) do
        if not child:IsA("UIListLayout") and not child:IsA("UIGridLayout") and not child:IsA("UIPadding") then child:Destroy() end
    end
end
local function GazeAddResultCard(container,item,index)
    local card=New("Frame",{
        Size=U2(1,0,0,148),BackgroundColor3=Colors.Card,BorderSizePixel=0,
        LayoutOrder=index or 1
    },container)
    Corner(card,8)
    Stroke(card,"AccentDark",1,0.55)
    local thumb=New("ImageLabel",{
        Position=U2(0.5,-48,0,7),Size=UO(96,82),BackgroundColor3=Colors.Side,
        BorderSizePixel=0,ScaleType=Enum.ScaleType.Fit,
        Image="rbxthumb://type=Asset&id="..tostring(item.AssetId or item.Id).."&w=150&h=150"
    },card)
    Corner(thumb,6)
    local title=Txt(card,{
        Position=U2(0,5,0,93),Size=U2(1,-10,0,20),Text=tostring(item.Name or "Emote"),
        TextSize=11,Font=GB,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd
    },"Text")
    local idLabel=Txt(card,{
        Position=U2(0,5,0,113),Size=U2(1,-10,0,14),
        Text="ID: "..tostring(item.AssetId or item.Id).."  •  "..(tonumber(item.Price)==0 and "Grátis" or tostring(item.Price)),
        TextSize=9,Font=G,TextXAlignment=LEFT
    },"Muted")
    local play=New("TextButton",{
        Position=U2(0,5,1,-27),Size=U2(0.5,-8,0,22),
        Text="▶ Play",TextSize=10,Font=GB,TextColor3=WHITE,
        BackgroundColor3=Colors.Accent,BorderSizePixel=0,AutoButtonColor=true
    },card)
    Corner(play,6)
    play.Activated:Connect(function() GazePlay(item.AssetId or item.Id,item.Name) end)
    local save=New("TextButton",{
        Position=U2(0.5,3,1,-27),Size=U2(0.5,-8,0,22),
        Text=GazeFindSaved(item.AssetId or item.Id) and "★ Salvo" or "☆ Salvar",
        TextSize=9,Font=GB,TextColor3=WHITE,BackgroundColor3=Colors.Side,
        BorderSizePixel=0,AutoButtonColor=true
    },card)
    Corner(save,6)
    save.Activated:Connect(function()
        GazeSaveItem(item)
        save.Text=GazeFindSaved(item.AssetId or item.Id) and "★ Salvo" or "☆ Salvar"
    end)
end
local function GazeRenderSaved()
    if not GazeSavedResults then return end
    GazeClearResults(GazeSavedResults)
    for index,item in ipairs(GazeSaved) do GazeAddResultCard(GazeSavedResults,item,index) end
    if #GazeSaved==0 then
        Txt(GazeSavedResults,{Size=U2(1,-8,0,32),Text="Nenhum emote salvo ainda.",TextSize=11,Font=G,TextXAlignment=LEFT},"Muted")
    end
end
local function GazeRenderCatalog()
    if not GazeCatalogResults then return end
    GazeClearResults(GazeCatalogResults)
    for index,item in ipairs(GazeCatalogItems) do GazeAddResultCard(GazeCatalogResults,item,index) end
    if #GazeCatalogItems==0 then
        Txt(GazeCatalogResults,{Size=U2(1,-8,0,32),Text="Pesquise emotes para ver os resultados.",TextSize=11,Font=G,TextXAlignment=LEFT},"Muted")
    end
end
local function GazeSearchCatalog(nextPage)
    if GazeCatalogBusy then return end
    GazeCatalogBusy=true
    GazeNotify("Buscando emotes no catálogo...")
    task.spawn(function()
        local ok,result=pcall(function()
            if nextPage and GazeCatalogPages then
                GazeCatalogPages:AdvanceToNextPageAsync()
                return GazeCatalogPages
            end
            -- O catálogo é exibido para teste no modo R15.
            -- Não usar o fallback antigo de uma única dança para R6.
            return GazeAvatarEditor:SearchCatalog(GazeMakeSearchParams(GazeSearchBox and GazeSearchBox.Text or ""))
        end)
        if ok and result then
            GazeCatalogPages=result
            if not nextPage then GazeCatalogItems={} end
            local pageOk,page=pcall(function() return result:GetCurrentPage() end)
            if pageOk and type(page)=="table" then
                for _,item in ipairs(page) do
                    table.insert(GazeCatalogItems,{
                        Id=item.Id,AssetId=item.Id,Name=item.Name or "Emote",
                        Price=item.Price or 0
                    })
                end
                GazeRenderCatalog()
                GazeNotify(#GazeCatalogItems.." emote(s) carregado(s)")
            else
                GazeNotify("Não foi possível ler os resultados")
            end
        else
            GazeNotify("Catálogo indisponível neste jogo/cliente")
        end
        GazeCatalogBusy=false
    end)
end

local GazeTabs=AddGrid(EmotesPage,2,36,2)
local function GazeTabButton(label,order)
    local button=AddButton(GazeTabs,label,function()
        GazeCurrentTab=label
        if label=="Salvos" then GazeRenderSaved() end
        if label=="Catálogo" then GazeRenderCatalog() end
        if GazeStatus then GazeStatus.Text="Seção: "..label end
    end,order)
    return button
end
GazeTabButton("Catálogo",1)
GazeTabButton("Salvos",2)

local GazeSearchRow=New("Frame",{Size=U2(1,0,0,38),BackgroundTransparency=1,LayoutOrder=3},EmotesPage)
GazeSearchBox=New("TextBox",{
    Position=UO(0,0),Size=U2(1,-88,1,0),BackgroundColor3=Colors.Card,
    BorderSizePixel=0,Text="",PlaceholderText="Buscar emotes...",
    PlaceholderColor3=Colors.Muted,TextColor3=Colors.Text,TextSize=11,
    Font=G,ClearTextOnFocus=false
},GazeSearchRow)
Corner(GazeSearchBox,7)
local GazeSearchButton=New("TextButton",{
    AnchorPoint=V2(1,0),Position=U2(1,0,0,0),Size=UO(80,38),
    Text="BUSCAR",TextSize=10,Font=GB,TextColor3=WHITE,
    BackgroundColor3=Colors.Accent,BorderSizePixel=0
},GazeSearchRow)
Corner(GazeSearchButton,7)
GazeSearchButton.Activated:Connect(function() GazeSearchCatalog(false) end)
GazeSearchBox.FocusLost:Connect(function(enter) if enter then GazeSearchCatalog(false) end end)

GazeStatus=Txt(EmotesPage,{
    Size=U2(1,0,0,18),Text="Catálogo de emotes • modo R15",
    TextSize=10,Font=G,TextXAlignment=LEFT,LayoutOrder=4
},"Muted")
local GazeResultsFrame=New("ScrollingFrame",{
    Size=U2(1,0,0,210),BackgroundColor3=Colors.Side,BorderSizePixel=0,
    ScrollBarThickness=3,ScrollBarImageColor3=Colors.Accent,
    CanvasSize=U2(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,
    ScrollingDirection=Enum.ScrollingDirection.Y,LayoutOrder=5
},EmotesPage)
Corner(GazeResultsFrame,8)
New("UIPadding",{PaddingTop=UDim.new(0,5),PaddingBottom=UDim.new(0,5),PaddingLeft=UDim.new(0,5),PaddingRight=UDim.new(0,5)},GazeResultsFrame)
New("UIGridLayout",{CellSize=U2(0.5,-8,0,148),CellPadding=UO(8,8),SortOrder=LO},GazeResultsFrame)
GazeCatalogResults=GazeResultsFrame
GazeSavedResults=GazeResultsFrame
GazeRenderCatalog()
GazeSearchCatalog(false)

AddSection(EmotesPage,"Adicionar manualmente (opcional)",6)
local GazeCustomRow=New("Frame",{Size=U2(1,0,0,38),BackgroundTransparency=1,LayoutOrder=12},EmotesPage)
GazeIdBox=New("TextBox",{
    Size=U2(0.48,-4,1,0),BackgroundColor3=Colors.Card,BorderSizePixel=0,
    Text="",PlaceholderText="ID da animação/emote",PlaceholderColor3=Colors.Muted,
    TextColor3=Colors.Text,TextSize=10,Font=G,ClearTextOnFocus=false
},GazeCustomRow)
Corner(GazeIdBox,7)
GazeNameBox=New("TextBox",{
    Position=U2(0.5,4,0,0),Size=U2(0.5,-4,1,0),BackgroundColor3=Colors.Card,
    BorderSizePixel=0,Text="",PlaceholderText="Nome (opcional)",
    PlaceholderColor3=Colors.Muted,TextColor3=Colors.Text,TextSize=10,
    Font=G,ClearTextOnFocus=false
},GazeCustomRow)
Corner(GazeNameBox,7)
AddButton(EmotesPage,"＋  Adicionar aos salvos",function()
    local id=tonumber(GazeIdBox.Text)
    if not id or id<=0 then GazeNotify("Digite um ID válido") return end
    GazeSaveItem({Id=id,AssetId=id,Name=(GazeNameBox.Text~="" and GazeNameBox.Text or ("Emote "..id)),Price=0})
    GazeRenderSaved()
end,7)
AddButton(EmotesPage,"■  Parar emote atual",GazeStop,8)

AddSection(EmotesPage,"CONFIGURAÇÕES",9)
local function GazeToggle(label,key,order)
    local button=AddButton(EmotesPage,"",function()
        GazeConfig[key]=not GazeConfig[key]
        GazeSaveJson(GazeConfigFile,GazeConfig)
        button.Text=(GazeConfig[key] and "✓  " or "○  ")..label
        GazeNotify(label..": "..(GazeConfig[key] and "ON" or "OFF"))
    end,order)
    button.Text=(GazeConfig[key] and "✓  " or "○  ")..label
    return button
end
GazeMoveButton=GazeToggle("Parar ao se mover","Stop Emote When Moving",16)
GazeLoopButton=GazeToggle("Repetir animação (Loop)","Looped",17)
GazeOtherButton=GazeToggle("Parar outras animações","Stop Other Animations On Play",18)
GazePriorityButton=GazeToggle("Prioridade alta","High Priority",19)
local GazeSpeedRow=New("Frame",{Size=U2(1,0,0,38),BackgroundTransparency=1,LayoutOrder=14},EmotesPage)
Txt(GazeSpeedRow,{Size=U2(0.42,0,1,0),Text="Velocidade (0.1–5)",TextSize=10,Font=G,TextXAlignment=LEFT},"Text")
GazeSpeedBox=New("TextBox",{
    Position=U2(0.45,0,0,0),Size=U2(0.55,0,1,0),BackgroundColor3=Colors.Card,
    BorderSizePixel=0,Text=tostring(GazeConfig["Speed"] or 1),
    PlaceholderText="1",TextColor3=Colors.Text,TextSize=11,Font=G,
    ClearTextOnFocus=false
},GazeSpeedRow)
Corner(GazeSpeedBox,7)
GazeSpeedBox.FocusLost:Connect(function()
    local value=tonumber(GazeSpeedBox.Text)
    if not value then value=1 end
    GazeConfig["Speed"]=math.clamp(value,0.1,5)
    GazeSpeedBox.Text=tostring(GazeConfig["Speed"])
    GazeSaveJson(GazeConfigFile,GazeConfig)
    if GazeCurrentTrack and GazeCurrentTrack.IsPlaying then
        pcall(function() GazeCurrentTrack:AdjustSpeed(GazeConfig["Speed"]) end)
    end
end)
AddButton(EmotesPage,"↻  Restaurar configurações",function()
    GazeConfig={
        ["Stop Emote When Moving"]=true,["Fade In"]=0.12,["Fade Out"]=0.12,
        ["Weight"]=1,["Speed"]=1,["Time Position"]=0,["Looped"]=true,
        ["Stop Other Animations On Play"]=true,["High Priority"]=true
    }
    GazeSaveJson(GazeConfigFile,GazeConfig)
    GazeMoveButton.Text="✓  Parar ao se mover"
    GazeLoopButton.Text="✓  Repetir animação (Loop)"
    GazeOtherButton.Text="✓  Parar outras animações"
    GazePriorityButton.Text="✓  Prioridade alta"
    GazeSpeedBox.Text="1"
    GazeNotify("Configurações restauradas")
end,15)


end)()

-- Função imediata: cria um escopo de compilação separado para roupas/visuais.
;(function()
-- ROUPAS E VISUAIS (compatível com rigs R6 e R15)
local CloudOutfitFolderName="CLOUD_X_LocalOutfit"
local CloudOriginalBodyColors=nil
local CloudOriginalCharacter=nil
local function GetCloudBodyParts()
    local char=LocalPlayer.Character
    if not char then return nil,nil end
    local head=char:FindFirstChild("Head")
    local torso=char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("LowerTorso")
    return head,torso
end
local function ClearCloudOutfit()
    local char=LocalPlayer.Character
    if char then
        local old=char:FindFirstChild(CloudOutfitFolderName)
        if old then old:Destroy() end
    end
end
local function SaveCloudOriginalColors(char)
    if CloudOriginalCharacter==char then return end
    CloudOriginalCharacter=char
    CloudOriginalBodyColors=nil
    local body=char:FindFirstChildOfClass("BodyColors")
    if body then CloudOriginalBodyColors=body:Clone() end
end
local function SetCloudBodyColors(preset)
    local char=LocalPlayer.Character
    if not char then Notify("Personagem indisponível") return end
    SaveCloudOriginalColors(char)
    local body=char:FindFirstChildOfClass("BodyColors")
    if not body then
        body=Instance.new("BodyColors")
        body.Parent=char
    end
    body.HeadColor3=preset.head
    body.TorsoColor3=preset.torso
    body.LeftArmColor3=preset.arms
    body.RightArmColor3=preset.arms
    body.LeftLegColor3=preset.legs
    body.RightLegColor3=preset.legs
end
local function AddCloudOutfitPart(folder,partName,parentPart,color,size,offset,shape,transparency)
    if not parentPart then return end
    local part=Instance.new("Part")
    part.Name=partName
    part.Size=size
    part.Color=color
    part.Material=Enum.Material.SmoothPlastic
    part.Shape=shape or Enum.PartType.Block
    part.Transparency=transparency or 0
    part.CanCollide=false
    part.CanTouch=false
    part.CanQuery=false
    part.Massless=true
    part.Anchored=false
    part.CFrame=parentPart.CFrame*CFrame.new(offset)
    part.Parent=folder
    local weld=Instance.new("WeldConstraint")
    weld.Part0=parentPart
    weld.Part1=part
    weld.Parent=part
    return part
end
local function ApplyCloudOutfit(outfitName)
    local char=LocalPlayer.Character
    local hum=char and char:FindFirstChildOfClass("Humanoid")
    if not char or not hum or hum.Health<=0 then Notify("Personagem indisponível") return end
    SaveCloudOriginalColors(char)
    ClearCloudOutfit()
    local head,torso=GetCloudBodyParts()
    local folder=Instance.new("Folder")
    folder.Name=CloudOutfitFolderName
    folder.Parent=char
    local yellow=Color3.fromRGB(255,221,45)
    local blue=Color3.fromRGB(35,105,255)
    local green=Color3.fromRGB(40,190,70)
    local red=Color3.fromRGB(235,35,55)
    local white=Color3.fromRGB(245,245,245)
    local black=Color3.fromRGB(25,25,30)
    local purple=Color3.fromRGB(155,55,235)
    local cyan=Color3.fromRGB(30,220,255)
    local lime=Color3.fromRGB(90,255,70)
    local gray=Color3.fromRGB(105,110,120)
    local presets={
        ["Noob clássico"]={head=yellow,torso=blue,arms=yellow,legs=green},
        ["Palhaço"]={head=white,torso=red,arms=white,legs=purple},
        ["Alienígena"]={head=lime,torso=purple,arms=lime,legs=black},
        ["Robô"]={head=gray,torso=black,arms=gray,legs=gray},
        ["Fantasma"]={head=white,torso=white,arms=white,legs=white}
    }
    local preset=presets[outfitName]
    if not preset then return end
    SetCloudBodyColors(preset)
    if outfitName=="Palhaço" then
        AddCloudOutfitPart(folder,"Nariz de palhaço",head,red,Vector3.new(0.28,0.28,0.28),Vector3.new(0,-0.05,-0.58),Enum.PartType.Ball)
        AddCloudOutfitPart(folder,"Chapéu colorido",head,yellow,Vector3.new(0.9,0.18,0.9),Vector3.new(0,0.72,0),Enum.PartType.Cylinder)
    elseif outfitName=="Alienígena" then
        AddCloudOutfitPart(folder,"Antena alien 1",head,cyan,Vector3.new(0.12,0.65,0.12),Vector3.new(-0.28,0.72,0),Enum.PartType.Cylinder)
        AddCloudOutfitPart(folder,"Antena alien 2",head,cyan,Vector3.new(0.12,0.65,0.12),Vector3.new(0.28,0.72,0),Enum.PartType.Cylinder)
        AddCloudOutfitPart(folder,"Ponta antena 1",head,purple,Vector3.new(0.25,0.25,0.25),Vector3.new(-0.28,1.05,0),Enum.PartType.Ball)
        AddCloudOutfitPart(folder,"Ponta antena 2",head,purple,Vector3.new(0.25,0.25,0.25),Vector3.new(0.28,1.05,0),Enum.PartType.Ball)
    elseif outfitName=="Robô" then
        AddCloudOutfitPart(folder,"Painel robô",torso,cyan,Vector3.new(0.55,0.4,0.12),Vector3.new(0,0.05,-0.48))
        AddCloudOutfitPart(folder,"Orelha robô esquerda",head,gray,Vector3.new(0.22,0.42,0.22),Vector3.new(-0.58,0,0))
        AddCloudOutfitPart(folder,"Orelha robô direita",head,gray,Vector3.new(0.22,0.42,0.22),Vector3.new(0.58,0,0))
    elseif outfitName=="Fantasma" then
        AddCloudOutfitPart(folder,"Aura fantasma",torso,white,Vector3.new(2.1,2.4,1.1),Vector3.new(0,-0.1,0),Enum.PartType.Block,0.72)
    elseif outfitName=="Noob clássico" then
        AddCloudOutfitPart(folder,"Boné noob",head,green,Vector3.new(1.05,0.22,1.05),Vector3.new(0,0.68,0),Enum.PartType.Cylinder)
    end
    Notify("Visual aplicado: "..outfitName)
end
local function RestoreCloudOutfit()
    local char=LocalPlayer.Character
    if not char then return end
    ClearCloudOutfit()
    local current=char:FindFirstChildOfClass("BodyColors")
    if current then current:Destroy() end
    if CloudOriginalCharacter==char and CloudOriginalBodyColors then
        local restore=CloudOriginalBodyColors:Clone()
        restore.Parent=char
    end
    Notify("Visual original restaurado")
end
AddSection(PlayerPage,"Roupas e visuais engraçados",10)
local OutfitButtons=AddGrid(PlayerPage,2,38,11)
AddButton(OutfitButtons,"🟨  Noob clássico",function()ApplyCloudOutfit("Noob clássico")end,1)
AddButton(OutfitButtons,"🤡  Palhaço",function()ApplyCloudOutfit("Palhaço")end,2)
AddButton(OutfitButtons,"👽  Alienígena",function()ApplyCloudOutfit("Alienígena")end,3)
AddButton(OutfitButtons,"🤖  Robô",function()ApplyCloudOutfit("Robô")end,4)
AddButton(OutfitButtons,"👻  Fantasma",function()ApplyCloudOutfit("Fantasma")end,5)
AddButton(OutfitButtons,"↩  Restaurar visual",RestoreCloudOutfit,6)

Connect(LocalPlayer.CharacterAdded,function(char)
    CloudOriginalCharacter=nil
    CloudOriginalBodyColors=nil
    task.wait(0.5)
    SaveCloudOriginalColors(char)
end)
end)() -- fim do escopo isolado de roupas

RefreshPlayerList()

Connect(Players.PlayerAdded,function()
task.defer(RefreshPlayerList)
end)

Connect(Players.PlayerRemoving,function(p)
if SelectedPlayer==p then
SelectedPlayer=nil
StopSpectate()
SelectedLabel.Text="Nenhum jogador selecionado"
end
task.defer(RefreshPlayerList)
end)

-- ATUALIZAÇÃO
Connect(RunService.RenderStepped,function()
if not ScreenGui.Parent then return end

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
end)


if Splash and Splash.Parent then
    local remain=math.max(0,3.0-(os.clock()-SplashStart))
    if remain>0 then task.wait(remain) end
    SplashStatus.Text="Tudo pronto!  100%"
    Tween(SplashFill,0.3,{Size=U2(1,0,1,0)})
    task.wait(0.35)
    Tween(SplashPanel,0.25,{BackgroundTransparency=1,Position=US(0.5,0.47)})
    Tween(SplashGlow,0.25,{BackgroundTransparency=1})
    for _,obj in ipairs(SplashPanel:GetDescendants()) do
        if obj:IsA("TextLabel") then Tween(obj,0.2,{TextTransparency=1})
        elseif obj:IsA("Frame") then Tween(obj,0.2,{BackgroundTransparency=1})
        elseif obj:IsA("UIStroke") then Tween(obj,0.2,{Transparency=1}) end
    end
    task.wait(0.28)
    Splash:Destroy()
end
LoadConfig()
Main.Visible=true

print("CLOUD X: Radar e Spectate carregados!")
end)() -- fim do escopo Jogador/Emotes
