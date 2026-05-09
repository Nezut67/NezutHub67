--// 🔥 NEZUT HUB FINAL CLEAN VERSION

-- Anti run twice
if getgenv().NezutLoaded then return end
getgenv().NezutLoaded = true

-- Destroy old GUI
pcall(function()
    game.CoreGui:FindFirstChild("NezutHub"):Destroy()
end)

--// Services
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

--------------------------------------------------
-- CHARACTER SAFE
--------------------------------------------------
local function getChar()
    return player.Character or player.CharacterAdded:Wait()
end

local function hum()
    return getChar():WaitForChild("Humanoid")
end

--------------------------------------------------
-- BLUR EFFECT (LOAD NOTIFICATION)
--------------------------------------------------
local blur = Instance.new("BlurEffect",Lighting)
blur.Size = 0
TweenService:Create(blur,TweenInfo.new(0.5),{Size=18}):Play()

--------------------------------------------------
-- GUI ROOT
--------------------------------------------------
local gui = Instance.new("ScreenGui")
gui.Name = "NezutHub"
gui.Parent = game.CoreGui
gui.ResetOnSpawn = false

--------------------------------------------------
-- POPUP LOADED PANEL
--------------------------------------------------
local mainLoad = Instance.new("Frame",gui)
mainLoad.Size = UDim2.new(0,0,0,0)
mainLoad.Position = UDim2.new(0.5,0,0.5,0)
mainLoad.AnchorPoint = Vector2.new(0.5,0.5)
mainLoad.BackgroundColor3 = Color3.fromRGB(25,25,25)
Instance.new("UICorner",mainLoad)

local title = Instance.new("TextLabel",mainLoad)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "NEZUT HUB"
title.TextColor3 = Color3.fromRGB(255,70,70)
title.Font = Enum.Font.GothamBold
title.TextSize = 26

local info = Instance.new("TextLabel",mainLoad)
info.Position = UDim2.new(0,0,0,60)
info.Size = UDim2.new(1,0,0,30)
info.BackgroundTransparency = 1
info.Text = "Script Loaded Successfully!"
info.TextColor3 = Color3.new(1,1,1)
info.Font = Enum.Font.Gotham
info.TextSize = 18

TweenService:Create(mainLoad,TweenInfo.new(0.4,Enum.EasingStyle.Back),
{Size=UDim2.new(0,400,0,250)}):Play()

task.wait(2)

TweenService:Create(blur,TweenInfo.new(0.5),{Size=0}):Play()
mainLoad:Destroy()

--------------------------------------------------
-- FLOAT BUTTON (ẢNH 2 CÔ GÁI)
--------------------------------------------------
local Toggle = Instance.new("ImageButton",gui)
Toggle.Size=UDim2.new(0,65,0,65)
Toggle.Position=UDim2.new(0,20,0.5,-32)
Toggle.BackgroundTransparency=1
Toggle.Image="rbxassetid://109893731370623"
Instance.new("UICorner",Toggle)

--------------------------------------------------
-- MAIN WINDOW
--------------------------------------------------
local Main = Instance.new("Frame",gui)
Main.Size=UDim2.new(0,0,0,0)
Main.Position=UDim2.new(0.5,-275,0.5,-190)
Main.BackgroundColor3=Color3.fromRGB(30,30,30)
Main.Visible=false
Main.Active=true
Main.Draggable=true
Instance.new("UICorner",Main)

Toggle.MouseButton1Click:Connect(function()
    if Main.Visible then
        TweenService:Create(Main,TweenInfo.new(0.25),{Size=UDim2.new(0,0,0,0)}):Play()
        task.wait(0.25)
        Main.Visible=false
    else
        Main.Visible=true
        TweenService:Create(Main,TweenInfo.new(0.45,Enum.EasingStyle.Back),
        {Size=UDim2.new(0,550,0,380)}):Play()
    end
end)

--------------------------------------------------
-- TAB SYSTEM
--------------------------------------------------
local Tabs=Instance.new("Frame",Main)
Tabs.Size=UDim2.new(0,120,1,0)
Tabs.BackgroundColor3=Color3.fromRGB(45,45,45)

local Pages=Instance.new("Frame",Main)
Pages.Size=UDim2.new(1,-120,1,0)
Pages.Position=UDim2.new(0,120,0,0)
Pages.BackgroundTransparency=1

local function newPage()
    local p=Instance.new("Frame",Pages)
    p.Size=UDim2.new(1,0,1,0)
    p.Visible=false
    return p
end

local function newTab(name,pos,page)
    local b=Instance.new("TextButton",Tabs)
    b.Size=UDim2.new(1,0,0,40)
    b.Position=UDim2.new(0,0,0,pos*40)
    b.Text=name
    b.BackgroundColor3=Color3.fromRGB(60,60,60)
    b.TextColor3=Color3.fromRGB(200,120,255)
    b.MouseButton1Click:Connect(function()
        for _,v in pairs(Pages:GetChildren()) do v.Visible=false end
        page.Visible=true
    end)
end

local Home=newPage()
local Player=newPage()
local World=newPage()
local Admin=newPage()

newTab("Home",0,Home)
newTab("Player",1,Player)
newTab("World",2,World)
newTab("Admin",3,Admin)

Home.Visible=true

--------------------------------------------------
-- BUTTON MAKER
--------------------------------------------------
local function makeBtn(parent,text,y,func)
    local b=Instance.new("TextButton",parent)
    b.Size=UDim2.new(0,200,0,40)
    b.Position=UDim2.new(0,20,0,y)
    b.Text=text
    b.BackgroundColor3=Color3.fromRGB(80,80,80)
    b.TextColor3=Color3.new(1,1,1)
    Instance.new("UICorner",b)
    b.MouseButton1Click:Connect(func)
end

--------------------------------------------------
-- FEATURES
--------------------------------------------------
makeBtn(Player,"Speed x2",20,function() hum().WalkSpeed=32 end)
makeBtn(Player,"Reset Speed",70,function() hum().WalkSpeed=16 end)
makeBtn(Player,"Jump Boost",120,function() hum().JumpPower=100 end)

makeBtn(World,"Day",20,function() Lighting.TimeOfDay="14:00:00" end)
makeBtn(World,"Night",70,function() Lighting.TimeOfDay="00:00:00" end)

local infJump=false
makeBtn(Admin,"Infinite Jump",20,function() infJump=not infJump end)

UIS.JumpRequest:Connect(function()
    if infJump then
        hum():ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
