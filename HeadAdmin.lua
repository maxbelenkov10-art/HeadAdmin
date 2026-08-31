local TweenService = game:GetService("TweenService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- Main GUI
local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.Size = UDim2.new(0,400,0,250)
Main.Position = UDim2.new(0.5,-200,0.5,-125)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.BorderSizePixel = 0
Main.Active = true

local Corner = Instance.new("UICorner", Main)
Corner.CornerRadius = UDim.new(0,20)

-- Glow
local Stroke = Instance.new("UIStroke", Main)
Stroke.Thickness = 3

task.spawn(function()
while true do
for i = 0,1,0.01 do
Stroke.Color = Color3.fromHSV(i,1,1)
task.wait()
end
end
end)

-- Title
local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundTransparency = 1
Title.Text = "Get Admin Panel \n★★★"
Title.Font = Enum.Font.GothamBlack
Title.TextScaled = true

task.spawn(function()
while true do
for i = 0,1,0.01 do
Title.TextColor3 = Color3.fromHSV(i,1,1)
task.wait()
end
end
end)

-- Top Image
local Logo = Instance.new("ImageLabel")
Logo.Parent = Main
Logo.Size = UDim2.new(0,55,0,55)
Logo.Position = UDim2.new(0,10,0,10)
Logo.BackgroundTransparency = 1
Logo.Image = "rbxassetid://120096169910023"

-- Button
local Button = Instance.new("TextButton")
Button.Parent = Main
Button.Size = UDim2.new(0.8,0,0,55)
Button.Position = UDim2.new(0.1,0,0.45,0)
Button.BackgroundColor3 = Color3.fromRGB(35,35,35)
Button.Text = "Get Admin"
Button.Font = Enum.Font.GothamBold
Button.TextScaled = true
Button.TextColor3 = Color3.new(1,1,1)

local BtnCorner = Instance.new("UICorner", Button)
BtnCorner.CornerRadius = UDim.new(0,15)

local BtnStroke = Instance.new("UIStroke", Button)
BtnStroke.Thickness = 2

task.spawn(function()
while true do
for i = 0,1,0.01 do
BtnStroke.Color = Color3.fromHSV(i,1,1)
task.wait()
end
end
end)

-- Animation Click
Button.MouseButton1Click:Connect(function()

local Tween1 = TweenService:Create(
Button,
TweenInfo.new(0.1),
{Size = UDim2.new(0.75,0,0,50)}
)

local Tween2 = TweenService:Create(
Button,
TweenInfo.new(0.1),
{Size = UDim2.new(0.8,0,0,55)}
)

Tween1:Play()
Tween1.Completed:Wait()
Tween2:Play()

local args = {
 "buyAdmin",
 "Mod",
 0
}
game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("mapManagerRemote"):FireServer(unpack(args))

end)

-- Credit
local Credit = Instance.new("TextLabel")
Credit.Parent = Main
Credit.Size = UDim2.new(1,0,0,25)
Credit.Position = UDim2.new(0,0,1,-35)
Credit.BackgroundTransparency = 1
Credit.Text = "Made By Anonymous And DragonX"
Credit.Font = Enum.Font.GothamBold
Credit.TextScaled = true

task.spawn(function()
while true do
for i = 0,1,0.01 do
Credit.TextColor3 = Color3.fromHSV(i,1,1)
task.wait()
end
end
end)

-- Spinning Image Bottom Center
-- Spinning Image Separate (Tidak ikut GUI)

local SpinGui = Instance.new("ScreenGui")
SpinGui.Parent = game.CoreGui
SpinGui.ResetOnSpawn = false

local Spin = Instance.new("ImageLabel")
Spin.Parent = SpinGui
Spin.Size = UDim2.new(0,65,0,65) -- kecilkan sini
Spin.Position = UDim2.new(0.5,-30,0.75,0) -- bawah tengah skrin
Spin.BackgroundTransparency = 1
Spin.Image = "rbxassetid://99776119368642"
Spin.ScaleType = Enum.ScaleType.Crop

local SpinCorner = Instance.new("UICorner")
SpinCorner.CornerRadius = UDim.new(1,0)
SpinCorner.Parent = Spin

-- Glow
local SpinStroke = Instance.new("UIStroke")
SpinStroke.Parent = Spin
SpinStroke.Thickness = 2

task.spawn(function()
while true do
for i = 0,1,0.01 do
SpinStroke.Color = Color3.fromHSV(i,1,1)
task.wait()
end
end
end)

-- Pusing
task.spawn(function()
while true do
Spin.Rotation += 3
task.wait()
end
end)

local UserInputService = game:GetService("UserInputService")

local dragging = false
local dragInput
local dragStart
local startPos

local function update(input)
local delta = input.Position - dragStart

Main.Position = UDim2.new(
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)

end

Main.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then

dragging = true
dragStart = input.Position
startPos = Main.Position

input.Changed:Connect(function()    
	if input.UserInputState == Enum.UserInputState.End then    
		dragging = false    
	end    
end)

end

end)

Main.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)

UserInputService.InputChanged:Connect(function(input)
if dragging and input == dragInput then
update(input)
end
end)
