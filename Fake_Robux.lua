-- Custom Visual Modal: Buy Robux and item (Full Control Over Robux Number)
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("CustomBuyRobuxVisual") then
	playerGui.CustomBuyRobuxVisual:Destroy()
end

local fakeBalance = 14188

local function formatNum(n)
	local s = tostring(math.floor(math.max(0, n)))
	while true do
		local k
		s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then break end
	end
	return s
end

local gui = Instance.new("ScreenGui")
gui.Name = "CustomBuyRobuxVisual"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

-- Thanh điều khiển nhỏ để bạn nhập số Robux muốn hiển thị
local ctrlBar = Instance.new("Frame")
ctrlBar.Size = UDim2.new(0, 230, 0, 42)
ctrlBar.Position = UDim2.new(0, 16, 0, 16)
ctrlBar.BackgroundColor3 = Color3.fromRGB(24, 26, 30)
ctrlBar.ZIndex = 50
ctrlBar.Parent = gui
Instance.new("UICorner", ctrlBar).CornerRadius = UDim.new(0, 10)

local inputBox = Instance.new("TextBox")
inputBox.Size = UDim2.new(0.62, 0, 0, 28)
inputBox.Position = UDim2.new(0.04, 0, 0.5, -14)
inputBox.BackgroundColor3 = Color3.fromRGB(15, 17, 20)
inputBox.Text = tostring(fakeBalance)
inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
inputBox.Font = Enum.Font.GothamBold
inputBox.TextSize = 13
inputBox.ClearTextOnFocus = false
inputBox.ZIndex = 51
inputBox.Parent = ctrlBar
Instance.new("UICorner", inputBox).CornerRadius = UDim.new(0, 6)

local applyBtn = Instance.new("TextButton")
applyBtn.Size = UDim2.new(0.29, 0, 0, 28)
applyBtn.Position = UDim2.new(0.68, 0, 0.5, -14)
applyBtn.BackgroundColor3 = Color3.fromRGB(55, 115, 245)
applyBtn.Text = "Đổi số"
applyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
applyBtn.Font = Enum.Font.GothamBold
applyBtn.TextSize = 12
applyBtn.ZIndex = 51
applyBtn.Parent = ctrlBar
Instance.new("UICorner", applyBtn).CornerRadius = UDim.new(0, 6)

-- Nền tối & Modal "Buy Robux and item"
local backdrop = Instance.new("Frame")
backdrop.Size = UDim2.new(1, 0, 1, 0)
backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
backdrop.BackgroundTransparency = 0.45
backdrop.BorderSizePixel = 0
backdrop.Parent = gui

local modal = Instance.new("Frame")
modal.Size = UDim2.new(0, 540, 0, 390)
modal.Position = UDim2.new(0.5, -270, 0.5, -195)
modal.BackgroundColor3 = Color3.fromRGB(30, 32, 36)
modal.BorderSizePixel = 0
modal.Parent = backdrop
Instance.new("UICorner", modal).CornerRadius = UDim.new(0, 14)

-- Header + Số Robux góc trên bên phải (chỗ bạn muốn visual)
local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(0.55, 0, 0, 44)
titleLbl.Position = UDim2.new(0, 20, 0, 10)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "Buy Robux and item"
titleLbl.TextColor3 = Color3.fromRGB(245, 246, 248)
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 20
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Parent = modal

local balBadge = Instance.new("TextLabel")
balBadge.Size = UDim2.new(0, 140, 0, 36)
balBadge.Position = UDim2.new(1, -185, 0, 14)
balBadge.BackgroundTransparency = 1
balBadge.Text = "◈ " .. formatNum(fakeBalance)
balBadge.TextColor3 = Color3.fromRGB(245, 246, 248)
balBadge.Font = Enum.Font.GothamBold
balBadge.TextSize = 16
balBadge.TextXAlignment = Enum.TextXAlignment.Right
balBadge.Parent = modal

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 36, 0, 36)
closeBtn.Position = UDim2.new(1, -46, 0, 14)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(220, 222, 226)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 20
closeBtn.Parent = modal

-- Dòng vật phẩm mẫu
local itemRow = Instance.new("Frame")
itemRow.Size = UDim2.new(1, -40, 0, 68)
itemRow.Position = UDim2.new(0, 20, 0, 66)
itemRow.BackgroundTransparency = 1
itemRow.Parent = modal

local itemName = Instance.new("TextLabel")
itemName.Size = UDim2.new(1, -90, 0, 26)
itemName.Position = UDim2.new(0, 84, 0, 6)
itemName.BackgroundTransparency = 1
itemName.Text = "Permanent Fruit / Item"
itemName.TextColor3 = Color3.fromRGB(240, 242, 245)
itemName.Font = Enum.Font.GothamBold
itemName.TextSize = 16
itemName.TextXAlignment = Enum.TextXAlignment.Left
itemName.Parent = itemRow

local itemPrice = Instance.new("TextLabel")
itemPrice.Size = UDim2.new(1, -90, 0, 24)
itemPrice.Position = UDim2.new(0, 84, 0, 34)
itemPrice.BackgroundTransparency = 1
itemPrice.Text = "◈ 1,200"
itemPrice.TextColor3 = Color3.fromRGB(210, 214, 220)
itemPrice.Font = Enum.Font.GothamSemibold
itemPrice.TextSize = 15
itemPrice.TextXAlignment = Enum.TextXAlignment.Left
itemPrice.Parent = itemRow

-- Khung gói Robux mẫu
local packBox = Instance.new("Frame")
packBox.Size = UDim2.new(1, -40, 0, 56)
packBox.Position = UDim2.new(0, 20, 0, 148)
packBox.BackgroundColor3 = Color3.fromRGB(38, 41, 46)
packBox.Parent = modal
Instance.new("UICorner", packBox).CornerRadius = UDim.new(0, 10)
local pStroke = Instance.new("UIStroke", packBox)
pStroke.Color = Color3.fromRGB(235, 238, 242)
pStroke.Thickness = 1.5

local packLeft = Instance.new("TextLabel")
packLeft.Size = UDim2.new(0.6, 0, 1, 0)
packLeft.Position = UDim2.new(0, 16, 0, 0)
packLeft.BackgroundTransparency = 1
packLeft.Text = "◈ 1,200"
packLeft.TextColor3 = Color3.fromRGB(255, 255, 255)
packLeft.Font = Enum.Font.GothamBold
packLeft.TextSize = 16
packLeft.TextXAlignment = Enum.TextXAlignment.Left
packLeft.Parent = packBox

local packRight = Instance.new("TextLabel")
packRight.Size = UDim2.new(0.35, 0, 1, 0)
packRight.Position = UDim2.new(0.62, 0, 0, 0)
packRight.BackgroundTransparency = 1
packRight.Text = "$19.98"
packRight.TextColor3 = Color3.fromRGB(240, 242, 245)
packRight.Font = Enum.Font.GothamBold
packRight.TextSize = 16
packRight.TextXAlignment = Enum.TextXAlignment.Right
packRight.Parent = packBox

-- Nút Buy màu xanh
local buyBtn = Instance.new("TextButton")
buyBtn.Size = UDim2.new(1, -40, 0, 48)
buyBtn.Position = UDim2.new(0, 20, 0, 235)
buyBtn.BackgroundColor3 = Color3.fromRGB(52, 108, 245)
buyBtn.Text = "Buy"
buyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
buyBtn.Font = Enum.Font.GothamBold
buyBtn.TextSize = 16
buyBtn.Parent = modal
Instance.new("UICorner", buyBtn).CornerRadius = UDim.new(0, 10)

local function refreshBalanceDisplay()
	balBadge.Text = "◈ " .. formatNum(fakeBalance)
end

applyBtn.MouseButton1Click:Connect(function()
	local n = tonumber(inputBox.Text)
	if n and n >= 0 then
		fakeBalance = math.floor(n)
		refreshBalanceDisplay()
	end
end)

buyBtn.MouseButton1Click:Connect(function()
	fakeBalance = fakeBalance + 1200
	inputBox.Text = tostring(fakeBalance)
	refreshBalanceDisplay()
end)

closeBtn.MouseButton1Click:Connect(function()
	backdrop.Visible = not backdrop.Visible
end)
