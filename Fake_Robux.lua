-- Fake Robux & Perm Fruit Gift Simulator (Client Visual)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local parentGui = (pcall(function() return CoreGui.Name end) and CoreGui) or player:WaitForChild("PlayerGui")

if parentGui:FindFirstChild("BloxPermGiftSim") then
	parentGui.BloxPermGiftSim:Destroy()
end

-- Cấu hình mặc định
local fakeBalance = 25000
local targetReceiver = player.Name -- Mặc định tặng cho chính mình hoặc nhập tên người nhận

-- Danh sách gói Perm Fruit / Gamepass mẫu
local items = {
	{ name = "Permanent Dragon", price = 5000, color = Color3.fromRGB(255, 85, 65), icon = "🐉" },
	{ name = "Permanent Kitsune", price = 4000, color = Color3.fromRGB(70, 175, 255), icon = "🦊" },
	{ name = "Permanent Leopard", price = 3000, color = Color3.fromRGB(255, 195, 55), icon = "🐆" },
	{ name = "Permanent Dough", price = 2400, color = Color3.fromRGB(245, 165, 120), icon = "🍩" },
	{ name = "Permanent Buddha", price = 1650, color = Color3.fromRGB(255, 215, 70), icon = "✨" },
	{ name = "Dark Blade (Yoru)", price = 1200, color = Color3.fromRGB(85, 235, 130), icon = "⚔️" },
}
local selectedItem = items[1]

local function formatNum(n)
	local s = tostring(math.floor(n))
	while true do
		local k
		s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then break end
	end
	return s
end

-- ScreenGui chính
local gui = Instance.new("ScreenGui")
gui.Name = "BloxPermGiftSim"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parentGui

-- 1. Thanh hiển thị số dư Robux góc trên bên phải
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(0, 165, 0, 36)
topBar.Position = UDim2.new(1, -180, 0, 12)
topBar.BackgroundColor3 = Color3.fromRGB(20, 22, 26)
topBar.BackgroundTransparency = 0.1
topBar.Parent = gui
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 18)

local topStroke = Instance.new("UIStroke")
topStroke.Color = Color3.fromRGB(255, 255, 255)
topStroke.Transparency = 0.85
topStroke.Parent = topBar

local robuxIcon = Instance.new("TextLabel")
robuxIcon.Size = UDim2.new(0, 30, 1, 0)
robuxIcon.Position = UDim2.new(0, 8, 0, 0)
robuxIcon.BackgroundTransparency = 1
robuxIcon.Text = "⏣"
robuxIcon.TextColor3 = Color3.fromRGB(240, 200, 80)
robuxIcon.Font = Enum.Font.GothamBold
robuxIcon.TextSize = 18
robuxIcon.Parent = topBar

local balanceText = Instance.new("TextLabel")
balanceText.Size = UDim2.new(1, -44, 1, 0)
balanceText.Position = UDim2.new(0, 36, 0, 0)
balanceText.BackgroundTransparency = 1
balanceText.Text = formatNum(fakeBalance)
balanceText.TextColor3 = Color3.fromRGB(255, 255, 255)
balanceText.Font = Enum.Font.GothamBold
balanceText.TextSize = 15
balanceText.TextXAlignment = Enum.TextXAlignment.Left
balanceText.Parent = topBar

-- Nút ẩn/hiện menu điều khiển
local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 36, 0, 36)
toggleBtn.Position = UDim2.new(1, -222, 0, 12)
toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 33, 38)
toggleBtn.Text = "🎁"
toggleBtn.TextSize = 18
toggleBtn.Parent = gui
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 18)

-- 2. Bảng điều khiển chọn Perm Fruit & chỉnh Robux
local panel = Instance.new("Frame")
panel.Size = UDim2.new(0, 260, 0, 265)
panel.Position = UDim2.new(1, -275, 0, 56)
panel.BackgroundColor3 = Color3.fromRGB(25, 27, 32)
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(70, 75, 85)
panelStroke.Thickness = 1
panelStroke.Parent = panel

local pTitle = Instance.new("TextLabel")
pTitle.Size = UDim2.new(1, -20, 0, 28)
pTitle.Position = UDim2.new(0, 12, 0, 6)
pTitle.BackgroundTransparency = 1
pTitle.Text = "Blox Gift & Robux Simulator"
pTitle.TextColor3 = Color3.fromRGB(255, 215, 90)
pTitle.Font = Enum.Font.GothamBold
pTitle.TextSize = 13
pTitle.TextXAlignment = Enum.TextXAlignment.Left
pTitle.Parent = panel

-- Ô chỉnh số dư Robux
local robuxInput = Instance.new("TextBox")
robuxInput.Size = UDim2.new(0.62, 0, 0, 30)
robuxInput.Position = UDim2.new(0.05, 0, 0, 38)
robuxInput.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
robuxInput.Text = tostring(fakeBalance)
robuxInput.PlaceholderText = "Số Robux..."
robuxInput.TextColor3 = Color3.fromRGB(255, 255, 255)
robuxInput.Font = Enum.Font.GothamSemibold
robuxInput.TextSize = 13
robuxInput.Parent = panel
Instance.new("UICorner", robuxInput).CornerRadius = UDim.new(0, 6)

local setRobuxBtn = Instance.new("TextButton")
setRobuxBtn.Size = UDim2.new(0.28, 0, 0, 30)
setRobuxBtn.Position = UDim2.new(0.69, 0, 0, 38)
setRobuxBtn.BackgroundColor3 = Color3.fromRGB(50, 115, 230)
setRobuxBtn.Text = "Set R$"
setRobuxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
setRobuxBtn.Font = Enum.Font.GothamBold
setRobuxBtn.TextSize = 12
setRobuxBtn.Parent = panel
Instance.new("UICorner", setRobuxBtn).CornerRadius = UDim.new(0, 6)

-- Ô nhập tên người nhận quà
local userInput = Instance.new("TextBox")
userInput.Size = UDim2.new(0.92, 0, 0, 30)
userInput.Position = UDim2.new(0.05, 0, 0, 74)
userInput.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
userInput.Text = player.Name
userInput.PlaceholderText = "Tên người nhận quà..."
userInput.TextColor3 = Color3.fromRGB(180, 230, 255)
userInput.Font = Enum.Font.GothamSemibold
userInput.TextSize = 13
userInput.Parent = panel
Instance.new("UICorner", userInput).CornerRadius = UDim.new(0, 6)

-- Danh sách nút chọn nhanh Perm Fruit
local listFrame = Instance.new("ScrollingFrame")
listFrame.Size = UDim2.new(0.92, 0, 0, 105)
listFrame.Position = UDim2.new(0.05, 0, 0, 110)
listFrame.BackgroundColor3 = Color3.fromRGB(18, 20, 24)
listFrame.BorderSizePixel = 0
listFrame.ScrollBarThickness = 4
listFrame.CanvasSize = UDim2.new(0, 0, 0, #items * 32)
listFrame.Parent = panel
Instance.new("UICorner", listFrame).CornerRadius = UDim.new(0, 6)

local uiList = Instance.new("UIListLayout")
uiList.Padding = UDim.new(0, 3)
uiList.Parent = listFrame

for _, item in ipairs(items) do
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -6, 0, 28)
	btn.BackgroundColor3 = Color3.fromRGB(32, 35, 42)
	btn.Text = string.format(" %s %s  (⏣ %s)", item.icon, item.name, formatNum(item.price))
	btn.TextColor3 = item.color
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 12
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.Parent = listFrame
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

	btn.MouseButton1Click:Connect(function()
		selectedItem = item
		for _, child in ipairs(listFrame:GetChildren()) do
			if child:IsA("TextButton") then
				child.BackgroundColor3 = Color3.fromRGB(32, 35, 42)
			end
		end
		btn.BackgroundColor3 = Color3.fromRGB(55, 65, 85)
	end)
end

-- Nút mở hộp thoại mua hàng giống Roblox
local promptBtn = Instance.new("TextButton")
promptBtn.Size = UDim2.new(0.92, 0, 0, 34)
promptBtn.Position = UDim2.new(0.05, 0, 0, 222)
promptBtn.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
promptBtn.Text = "Mở bảng Gift / Mua Perm"
promptBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
promptBtn.Font = Enum.Font.GothamBold
promptBtn.TextSize = 13
promptBtn.Parent = panel
Instance.new("UICorner", promptBtn).CornerRadius = UDim.new(0, 8)

-- 3. Popup Xác Nhận Mua Hàng Chuẩn Phong Cách Roblox PromptPurchase
local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
overlay.BackgroundTransparency = 0.45
overlay.Visible = false
overlay.ZIndex = 20
overlay.Parent = gui

local promptBox = Instance.new("Frame")
promptBox.Size = UDim2.new(0, 380, 0, 225)
promptBox.Position = UDim2.new(0.5, -190, 0.5, -112)
promptBox.BackgroundColor3 = Color3.fromRGB(35, 37, 40)
promptBox.ZIndex = 21
promptBox.Parent = overlay
Instance.new("UICorner", promptBox).CornerRadius = UDim.new(0, 12)

local promptHeader = Instance.new("TextLabel")
promptHeader.Size = UDim2.new(1, -20, 0, 38)
promptHeader.Position = UDim2.new(0, 10, 0, 4)
promptHeader.BackgroundTransparency = 1
promptHeader.Text = "Buy Item"
promptHeader.TextColor3 = Color3.fromRGB(255, 255, 255)
promptHeader.Font = Enum.Font.GothamBold
promptHeader.TextSize = 17
promptHeader.ZIndex = 22
promptHeader.Parent = promptBox

local divider = Instance.new("Frame")
divider.Size = UDim2.new(1, -24, 0, 1)
divider.Position = UDim2.new(0, 12, 0, 42)
divider.BackgroundColor3 = Color3.fromRGB(65, 68, 74)
divider.BorderSizePixel = 0
divider.ZIndex = 22
divider.Parent = promptBox

local itemIconBox = Instance.new("TextLabel")
itemIconBox.Size = UDim2.new(0, 72, 0, 72)
itemIconBox.Position = UDim2.new(0, 18, 0, 54)
itemIconBox.BackgroundColor3 = Color3.fromRGB(25, 27, 30)
itemIconBox.Text = "🐉"
itemIconBox.TextSize = 38
itemIconBox.ZIndex = 22
itemIconBox.Parent = promptBox
Instance.new("UICorner", itemIconBox).CornerRadius = UDim.new(0, 10)

local itemQuestion = Instance.new("TextLabel")
itemQuestion.Size = UDim2.new(1, -112, 0, 72)
itemQuestion.Position = UDim2.new(0, 100, 0, 54)
itemQuestion.BackgroundTransparency = 1
itemQuestion.TextWrapped = true
itemQuestion.TextXAlignment = Enum.TextXAlignment.Left
itemQuestion.TextYAlignment = Enum.TextYAlignment.Center
itemQuestion.TextColor3 = Color3.fromRGB(230, 233, 238)
itemQuestion.Font = Enum.Font.Gotham
itemQuestion.TextSize = 14
itemQuestion.ZIndex = 22
itemQuestion.Parent = promptBox

local cancelBtn = Instance.new("TextButton")
cancelBtn.Size = UDim2.new(0.44, 0, 0, 38)
cancelBtn.Position = UDim2.new(0.05, 0, 0, 142)
cancelBtn.BackgroundColor3 = Color3.fromRGB(35, 37, 40)
cancelBtn.Text = "Cancel"
cancelBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
cancelBtn.Font = Enum.Font.GothamBold
cancelBtn.TextSize = 15
cancelBtn.ZIndex = 22
cancelBtn.Parent = promptBox
Instance.new("UICorner", cancelBtn).CornerRadius = UDim.new(0, 8)
local cStroke = Instance.new("UIStroke", cancelBtn)
cStroke.Color = Color3.fromRGB(110, 115, 122)

local buyBtn = Instance.new("TextButton")
buyBtn.Size = UDim2.new(0.44, 0, 0, 38)
buyBtn.Position = UDim2.new(0.51, 0, 0, 142)
buyBtn.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
buyBtn.Text = "⏣ 5,000"
buyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
buyBtn.Font = Enum.Font.GothamBold
buyBtn.TextSize = 15
buyBtn.ZIndex = 22
buyBtn.Parent = promptBox
Instance.new("UICorner", buyBtn).CornerRadius = UDim.new(0, 8)

local remainText = Instance.new("TextLabel")
remainText.Size = UDim2.new(1, -20, 0, 24)
remainText.Position = UDim2.new(0, 10, 0, 188)
remainText.BackgroundTransparency = 1
remainText.Text = "Your balance after this transaction will be ⏣ 20,000"
remainText.TextColor3 = Color3.fromRGB(155, 160, 168)
remainText.Font = Enum.Font.Gotham
remainText.TextSize = 12
remainText.ZIndex = 22
remainText.Parent = promptBox

-- 4. Banner thông báo Gift thành công kiểu Blox Fruits
local giftBanner = Instance.new("Frame")
giftBanner.Size = UDim2.new(0, 420, 0, 56)
giftBanner.Position = UDim2.new(0.5, -210, 0, -70)
giftBanner.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
giftBanner.ZIndex = 30
giftBanner.Parent = gui
Instance.new("UICorner", giftBanner).CornerRadius = UDim.new(0, 10)
local gStroke = Instance.new("UIStroke", giftBanner)
gStroke.Color = Color3.fromRGB(255, 200, 60)
gStroke.Thickness = 2

local giftText = Instance.new("TextLabel")
giftText.Size = UDim2.new(1, -20, 1, 0)
giftText.Position = UDim2.new(0, 10, 0, 0)
giftText.BackgroundTransparency = 1
giftText.TextColor3 = Color3.fromRGB(255, 230, 120)
giftText.Font = Enum.Font.GothamBold
giftText.TextSize = 15
giftText.ZIndex = 31
giftText.Parent = giftBanner

local function showGiftBanner(msg)
	giftText.Text = msg
	giftBanner.Position = UDim2.new(0.5, -210, 0, -70)
	TweenService:Create(giftBanner, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Position = UDim2.new(0.5, -210, 0, 24)
	}):Play()
	task.delay(3.5, function()
		TweenService:Create(giftBanner, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
			Position = UDim2.new(0.5, -210, 0, -70)
		}):Play()
	end)
end

-- Logic xử lý
local function setBalance(val)
	fakeBalance = math.max(0, math.floor(val))
	balanceText.Text = formatNum(fakeBalance)
end

toggleBtn.MouseButton1Click:Connect(function()
	panel.Visible = not panel.Visible
end)

setRobuxBtn.MouseButton1Click:Connect(function()
	local n = tonumber(robuxInput.Text)
	if n and n >= 0 then
		setBalance(n)
	end
end)

promptBtn.MouseButton1Click:Connect(function()
	local receiver = (userInput.Text ~= "" and userInput.Text) or player.Name
	targetReceiver = receiver
	itemIconBox.Text = selectedItem.icon
	itemQuestion.Text = string.format(
		"Would you like to gift \"%s\" to %s?",
		selectedItem.name,
		targetReceiver
	)
	buyBtn.Text = "⏣ " .. formatNum(selectedItem.price)
	local after = fakeBalance - selectedItem.price
	if after >= 0 then
		remainText.Text = "Your balance after this transaction will be ⏣ " .. formatNum(after)
		remainText.TextColor3 = Color3.fromRGB(155, 160, 168)
		buyBtn.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
	else
		remainText.Text = "Insufficient Robux for this transaction!"
		remainText.TextColor3 = Color3.fromRGB(255, 100, 100)
		buyBtn.BackgroundColor3 = Color3.fromRGB(90, 95, 100)
	end
	overlay.Visible = true
end)

cancelBtn.MouseButton1Click:Connect(function()
	overlay.Visible = false
end)

buyBtn.MouseButton1Click:Connect(function()
	if fakeBalance >= selectedItem.price then
		setBalance(fakeBalance - selectedItem.price)
		overlay.Visible = false
		showGiftBanner(string.format("🎁 Sent %s to %s!", selectedItem.name, targetReceiver))
	end
end)
