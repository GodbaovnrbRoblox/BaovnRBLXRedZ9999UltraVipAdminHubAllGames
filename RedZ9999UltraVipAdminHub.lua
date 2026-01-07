if not game:IsLoaded() then game.Loaded:Wait() end

local Players=game:GetService("Players")
local RunService=game:GetService("RunService")
local TeleportService=game:GetService("TeleportService")
local StarterGui=game:GetService("StarterGui")
local TweenService=game:GetService("TweenService")
local VirtualUser=game:GetService("VirtualUser")
local UIS=game:GetService("UserInputService")

local LP=Players.LocalPlayer
local Char,HRP,Hum
local function Setup(c)
    Char=c
    HRP=c:WaitForChild("HumanoidRootPart")
    Hum=c:WaitForChild("Humanoid")
end
Setup(LP.Character or LP.CharacterAdded:Wait())
LP.CharacterAdded:Connect(Setup)

LP.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
end)

pcall(function()
    local mt=getrawmetatable(game)
    setreadonly(mt,false)
    local old=mt.__namecall
    mt.__namecall=newcclosure(function(self,...)
        if tostring(getnamecallmethod())=="Kick" then return end
        return old(self,...)
    end)
    setreadonly(mt,true)
end)

getgenv().VIP_LANG=getgenv().VIP_LANG or "English"
getgenv().VIP_UNLOCK=getgenv().VIP_UNLOCK or false

local KEY="KEY_7393ag638g6384fam848"

local TXT={
English={MAIN="MAIN",PLAYER="PLAYER",TP="TELEPORT",VISUAL="VISUAL",SETTING="SETTING",FLY="Fly",UNFLY="UnFly",ESP="ESP",HOP="Server Hop",WS_P="Speed +",WS_M="Speed -",JP_P="Jump +",SEARCH="Search",LANG="Language"},
Vietnamese={MAIN="CHÍNH",PLAYER="NHÂN VẬT",TP="DỊCH CHUYỂN",VISUAL="HIỂN THỊ",SETTING="CÀI ĐẶT",FLY="Bay",UNFLY="Tắt Bay",ESP="ESP",HOP="Đổi Server",WS_P="Tốc +",WS_M="Tốc -",JP_P="Nhảy +",SEARCH="Tìm",LANG="Ngôn ngữ"},
Russian={MAIN="ГЛАВНАЯ",PLAYER="ИГРОК",TP="ТЕЛЕПОРТ",VISUAL="ВИЗУАЛ",SETTING="НАСТРОЙКИ",FLY="Летать",UNFLY="Стоп",ESP="ESP",HOP="Сервер",WS_P="Скор +",WS_M="Скор -",JP_P="Прыжок +",SEARCH="Поиск",LANG="Язык"},
French={MAIN="MENU",PLAYER="JOUEUR",TP="TÉLÉPORT",VISUAL="VISUEL",SETTING="PARAMÈTRES",FLY="Voler",UNFLY="Stop",ESP="ESP",HOP="Serveur",WS_P="Vitesse +",WS_M="Vitesse -",JP_P="Saut +",SEARCH="Recherche",LANG="Langue"},
Chinese={MAIN="主页",PLAYER="玩家",TP="传送",VISUAL="显示",SETTING="设置",FLY="飞行",UNFLY="停止",ESP="透视",HOP="换服",WS_P="速度+",WS_M="速度-",JP_P="跳跃+",SEARCH="搜索",LANG="语言"},
Chinese_T={MAIN="主頁",PLAYER="玩家",TP="傳送",VISUAL="顯示",SETTING="設定",FLY="飛行",UNFLY="停止",ESP="透視",HOP="換服",WS_P="速度+",WS_M="速度-",JP_P="跳躍+",SEARCH="搜尋",LANG="語言"}
}
local function T(k)return TXT[getgenv().VIP_LANG][k] end

local Gui=Instance.new("ScreenGui",game.CoreGui)
Gui.Name="AdminHubVIP"

local Float=Instance.new("TextButton",Gui)
Float.Size=UDim2.new(0,52,0,52)
Float.Position=UDim2.new(0,20,0.5,-26)
Float.Text="≡"
Float.TextSize=26
Float.BackgroundColor3=Color3.fromRGB(140,0,0)
Float.TextColor3=Color3.new(1,1,1)
Instance.new("UICorner",Float).CornerRadius=UDim.new(1,0)
Float.Active=true
Float.Draggable=true

local Main=Instance.new("Frame",Gui)
Main.Size=UDim2.new(0,580,0,380)
Main.Position=UDim2.new(0.5,-290,0.5,-190)
Main.BackgroundColor3=Color3.fromRGB(15,15,15)
Main.Visible=false
Main.Active=true
Main.Draggable=true
Instance.new("UICorner",Main).CornerRadius=UDim.new(0,10)

local function Tween(o,p,t)
    TweenService:Create(o,TweenInfo.new(t or 0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),p):Play()
end

Float.MouseButton1Click:Connect(function()
    Main.Visible=true
    Tween(Main,{Size=UDim2.new(0,580,0,380)},0.25)
end)

local Top=Instance.new("Frame",Main)
Top.Size=UDim2.new(1,0,0,42)
Top.BackgroundColor3=Color3.fromRGB(140,0,0)

local Title=Instance.new("TextLabel",Top)
Title.Size=UDim2.new(1,0,1,0)
Title.Text="ADMIN HUB VIP"
Title.Font=Enum.Font.GothamBold
Title.TextSize=15
Title.TextColor3=Color3.new(1,1,1)
Title.BackgroundTransparency=1

local Close=Instance.new("TextButton",Top)
Close.Size=UDim2.new(0,42,1,0)
Close.Position=UDim2.new(1,-42,0,0)
Close.Text="×"
Close.TextSize=22
Close.TextColor3=Color3.new(1,1,1)
Close.BackgroundTransparency=1
Close.MouseButton1Click:Connect(function()
    Tween(Main,{Size=UDim2.new(0,0,0,0)},0.2)
    task.delay(0.2,function() Main.Visible=false end)
end)

local Tabs=Instance.new("Frame",Main)
Tabs.Size=UDim2.new(0,160,1,-42)
Tabs.Position=UDim2.new(0,0,0,42)
Tabs.BackgroundColor3=Color3.fromRGB(20,20,20)

local Content=Instance.new("Frame",Main)
Content.Size=UDim2.new(1,-160,1,-42)
Content.Position=UDim2.new(0,160,0,42)
Content.BackgroundColor3=Color3.fromRGB(18,18,18)

local function Clear()
    for _,v in pairs(Content:GetChildren()) do
        v:Destroy()
    end
end

local function Btn(txt,y,cb)
    local b=Instance.new("TextButton",Content)
    b.Size=UDim2.new(0.9,0,0,34)
    b.Position=UDim2.new(0.05,0,0,y)
    b.Text=txt
    b.Font=Enum.Font.Gotham
    b.TextSize=13
    b.TextColor3=Color3.new(1,1,1)
    b.BackgroundColor3=Color3.fromRGB(35,35,35)
    Instance.new("UICorner",b)
    b.MouseButton1Click:Connect(cb)
    Tween(b,{BackgroundColor3=Color3.fromRGB(45,45,45)},0.1)
end

local function TabBtn(txt,y,cb)
    local b=Instance.new("TextButton",Tabs)
    b.Size=UDim2.new(1,0,0,38)
    b.Position=UDim2.new(0,0,0,y)
    b.Text=txt
    b.Font=Enum.Font.Gotham
    b.TextSize=13
    b.TextColor3=Color3.new(1,1,1)
    b.BackgroundColor3=Color3.fromRGB(30,30,30)
    b.MouseButton1Click:Connect(cb)
end

local flying=false
local bv,bg
local function Fly()
    if flying then return end
    flying=true
    bv=Instance.new("BodyVelocity",HRP)
    bv.MaxForce=Vector3.new(1e9,1e9,1e9)
    bg=Instance.new("BodyGyro",HRP)
    bg.MaxTorque=Vector3.new(1e9,1e9,1e9)
    RunService.RenderStepped:Connect(function()
        if not flying then return end
        local cam=workspace.CurrentCamera
        bg.CFrame=cam.CFrame
        local dir=Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir+=cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir-=cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir-=cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir+=cam.CFrame.RightVector end
        bv.Velocity=dir*60
    end)
end

local function UnFly()
    flying=false
    if bv then bv:Destroy() end
    if bg then bg:Destroy() end
end

local ESP=false
local ESPs={}
local function RefreshESP()
    for _,v in pairs(ESPs) do v:Destroy() end
    ESPs={}
    if not ESP then return end
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP and p.Character then
            local box=Instance.new("BoxHandleAdornment",Gui)
            box.Adornee=p.Character
            box.Size=p.Character:GetExtentsSize()
            box.AlwaysOnTop=true
            box.Transparency=0.6
            box.Color3=Color3.fromRGB(255,0,0)
            ESPs[#ESPs+1]=box
        end
    end
end
Players.PlayerAdded:Connect(RefreshESP)
Players.PlayerRemoving:Connect(RefreshESP)

local function MainTab()
    Clear()
    Btn(T("FLY"),20,Fly)
    Btn(T("UNFLY"),60,UnFly)
    Btn(T("HOP"),100,function() TeleportService:Teleport(game.PlaceId,LP) end)
end

local function PlayerTab()
    Clear()
    Btn(T("WS_P"),20,function() Hum.WalkSpeed+=5 end)
    Btn(T("WS_M"),60,function() Hum.WalkSpeed=math.max(16,Hum.WalkSpeed-5) end)
    Btn(T("JP_P"),100,function() Hum.JumpPower+=10 end)
end

local function VisualTab()
    Clear()
    Btn(T("ESP"),20,function() ESP=not ESP RefreshESP() end)
end

local function TeleportTab()
    Clear()
    local box=Instance.new("TextBox",Content)
    box.Size=UDim2.new(0.9,0,0,32)
    box.Position=UDim2.new(0.05,0,0,10)
    box.PlaceholderText=T("SEARCH")
    box.Text=""
    box.BackgroundColor3=Color3.fromRGB(30,30,30)
    box.TextColor3=Color3.new(1,1,1)
    Instance.new("UICorner",box)

    local y=50
    for _,p in pairs(Players:GetPlayers()) do
        if p~=LP then
            local b=Instance.new("TextButton",Content)
            b.Size=UDim2.new(0.9,0,0,28)
            b.Position=UDim2.new(0.05,0,0,y)
            b.Text=p.Name
            b.BackgroundColor3=Color3.fromRGB(35,35,35)
            b.TextColor3=Color3.new(1,1,1)
            Instance.new("UICorner",b)
            b.MouseButton1Click:Connect(function()
                if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    HRP.CFrame=p.Character.HumanoidRootPart.CFrame
                end
            end)
            box:GetPropertyChangedSignal("Text"):Connect(function()
                b.Visible=p.Name:lower():find(box.Text:lower())~=nil
            end)
            y+=32
        end
    end
end

local function SettingTab()
    Clear()
    local y=20
    for _,l in ipairs({"English","Vietnamese","Russian","French","Chinese","Chinese_T"}) do
        Btn(l,y,function()
            getgenv().VIP_LANG=l
            StarterGui:SetCore("SendNotification",{Title="VIP",Text="Language: "..l})
        end)
        y+=40
    end
end

TabBtn(T("MAIN"),10,MainTab)
TabBtn(T("PLAYER"),50,PlayerTab)
TabBtn(T("TP"),90,TeleportTab)
TabBtn(T("VISUAL"),130,VisualTab)
TabBtn(T("SETTING"),170,SettingTab)

if getgenv().VIP_UNLOCK then
    MainTab()
else
    Clear()
    local box=Instance.new("TextBox",Content)
    box.Size=UDim2.new(0.9,0,0,36)
    box.Position=UDim2.new(0.05,0,0,80)
    box.PlaceholderText="Enter Key"
    box.Text=""
    box.BackgroundColor3=Color3.fromRGB(30,30,30)
    box.TextColor3=Color3.new(1,1,1)
    Instance.new("UICorner",box)

    local btn=Instance.new("TextButton",Content)
    btn.Size=UDim2.new(0.9,0,0,36)
    btn.Position=UDim2.new(0.05,0,0,130)
    btn.Text="UNLOCK"
    btn.BackgroundColor3=Color3.fromRGB(140,0,0)
    btn.TextColor3=Color3.new(1,1,1)
    Instance.new("UICorner",btn)

    btn.MouseButton1Click:Connect(function()
        if box.Text==KEY then
            getgenv().VIP_UNLOCK=true
            MainTab()
        else
            box.Text=""
        end
    end)
end
local RS = game:GetService("RunService")

local Stroke = Instance.new("UIStroke")
Stroke.Parent = Main
Stroke.Thickness = 2
Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Stroke.LineJoinMode = Enum.LineJoinMode.Round

local h = 0
RS.RenderStepped:Connect(function(dt)
    h = (h + dt * 0.15) % 1
    Stroke.Color = Color3.fromHSV(h, 1, 1)
end)