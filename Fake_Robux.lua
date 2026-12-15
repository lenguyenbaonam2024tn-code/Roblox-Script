-- Fake Robux Visual & Purchase Simulator (Client-Side)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local parentGui = (pcall(function() return CoreGui.Name end) and CoreGui) or player:WaitForChild("PlayerGui")

-- Xóa UI cũ nếu chạy lại script
if parentGui:FindFirstChild("FakeRobuxVisualUI") then
	parentGui.FakeRobuxVisualUI:Destroy()
end

-- Trạng thái số dư giả lập (Visual)
local fakeBalance = 12500

-- Hàm format số có dấu phẩy
local function formatNum(n)
	local s = tostring(math.floor(n))
	while true do
		local k
		s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then break end
	end
	return s
end

-- Khởi tạo ScreenGui
local gui = Instance.new("ScreenGui")
gui.Name = "FakeRobuxVisualUI"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = parentGui

-- 1. Thanh hiển thị số dư Robux góc trên bên phải (giống Topbar)
local topBar = Instance.new("Frame")
topBar.Name = "RobuxTopBar"
topBar.Size = UDim2.new(0, 175, 0, 36)
topBar.Position = UDim2.new(1, -190, 0, 12)
topBar.BackgroundColor3 = Color3.fromRGB(25, 27, 29)
topBar.BackgroundTransparency = 0.15
topBar.BorderSizePixel = 0
topBar.Parent = gui

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 18)
topCorner.Parent = topBar

local topStroke = Instance.new("UIStroke")
topStroke.Color = Color3.fromRGB(255, 255, 255)
topStroke.Transparency = 0.85
topStroke.Thickness = 1
topStroke.Parent = topBar

local iconLabel = Instance.new("TextLabel")
iconLabel.Size = UDim2.new(0, 28, 1, 0)
iconLabel.Position = UDim2.new(0, 8, 0, 0)
iconLabel.BackgroundTransparency = 1
iconLabel.Text = "⏣"
iconLabel.TextColor3 = Color3.fromRGB(235, 195, 75)
iconLabel.Font = Enum.Font.GothamBold
iconLabel.TextSize = 18
iconLabel.Parent = topBar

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

-- 2. Bảng điều khiển Visual (Tạo giao dịch giả lập)
local panel = Instance.new("Frame")
panel.Name = "ControlPanel"
panel.Size = UDim2.new(0, 250, 0, 155)
panel.Position = UDim2.new(1, -265, 0, 58)
panel.BackgroundColor3 = Color3.fromRGB(30, 32, 36)
panel.BorderSizePixel = 0
panel.Parent = gui

local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 10)
panelCorner.Parent = panel

local panelTitle = Instance.new("TextLabel")
panelTitle.Size = UDim2.new(1, -20, 0, 28)
panelTitle.Position = UDim2.new(0, 10, 0, 6)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "Robux Visual Simulator"
panelTitle.TextColor3 = Color3.fromRGB(200, 205, 210)
panelTitle.Font = Enum.Font.GothamBold
panelTitle.TextSize = 13
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.Parent = panel

local amountBox = Instance.new("TextBox")
amountBox.Size = UDim2.new(1, -20, 0, 34)
amountBox.Position = UDim2.new(0, 10, 0, 38)
amountBox.BackgroundColor3 = Color3.fromRGB(20, 22, 25)
amountBox.Text = "1000"
amountBox.PlaceholderText = "Nhập số Robux..."
amountBox.TextColor3 = Color3.fromRGB(255, 255, 255)
amountBox.Font = Enum.Font.GothamSemibold
amountBox.TextSize = 14
amountBox.ClearTextOnFocus = false
amountBox.Parent = panel

local boxCorner = Instance.new("UICorner")
boxCorner.CornerRadius = UDim.new(0, 6)
boxCorner.Parent = amountBox

local setBtn = Instance.new("TextButton")
setBtn.Size = UDim2.new(0.46, 0, 0, 34)
setBtn.Position = UDim2.new(0.04, 0, 0, 80)
setBtn.BackgroundColor3 = Color3.fromRGB(55, 115, 230)
setBtn.Text = "Đặt số dư"
setBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
setBtn.Font = Enum.Font.GothamBold
setBtn.TextSize = 13
setBtn.Parent = panel
Instance.new("UICorner", setBtn).CornerRadius = UDim.new(0, 6)

local buyPromptBtn = Instance.new("TextButton")
buyPromptBtn.Size = UDim2.new(0.46, 0, 0, 34)
buyPromptBtn.Position = UDim2.new(0.50, 0, 0, 80)
buyPromptBtn.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
buyPromptBtn.Text = "Test Mua Đồ"
buyPromptBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
buyPromptBtn.Font = Enum.Font.GothamBold
buyPromptBtn.TextSize = 13
buyPromptBtn.Parent = panel
Instance.new("UICorner", buyPromptBtn).CornerRadius = UDim.new(0, 6)

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -20, 0, 24)
statusLabel.Position = UDim2.new(0, 10, 0, 122)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Sẵn sàng (Client Visual)"
statusLabel.TextColor3 = Color3.fromRGB(140, 150, 160)
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 12
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = panel

-- 3. Popup xác nhận mua hàng giả lập (giống hộp thoại PromptPurchase)
local promptOverlay = Instance.new("Frame")
promptOverlay.Size = UDim2.new(1, 0, 1, 0)
promptOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
promptOverlay.BackgroundTransparency = 0.5
promptOverlay.Visible = false
promptOverlay.ZIndex = 10
promptOverlay.Parent = gui

local modal = Instance.new("Frame")
modal.Size = UDim2.new(0, 340, 0, 195)
modal.Position = UDim2.new(0.5, -170, 0.5, -97)
modal.BackgroundColor3 = Color3.fromRGB(35, 37, 41)
modal.ZIndex = 11
modal.Parent = promptOverlay
Instance.new("UICorner", modal).CornerRadius = UDim.new(0, 12)

local modalTitle = Instance.new("TextLabel")
modalTitle.Size = UDim2.new(1, -24, 0, 36)
modalTitle.Position = UDim2.new(0, 12, 0, 8)
modalTitle.BackgroundTransparency = 1
modalTitle.Text = "Xác nhận mua vật phẩm (Visual)"
modalTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
modalTitle.Font = Enum.Font.GothamBold
modalTitle.TextSize = 16
modalTitle.ZIndex = 12
modalTitle.Parent = modal

local modalDesc = Instance.new("TextLabel")
modalDesc.Size = UDim2.new(1, -30, 0, 65)
modalDesc.Position = UDim2.new(0, 15, 0, 48)
modalDesc.BackgroundTransparency = 1
modalDesc.TextWrapped = true
modalDesc.Text = ""
modalDesc.TextColor3 = Color3.fromRGB(210, 215, 220)
modalDesc.Font = Enum.Font.Gotham
modalDesc.TextSize = 14
modalDesc.ZIndex = 12
modalDesc.Parent = modal

local cancelBtn = Instance.new("TextButton")
cancelBtn.Size = UDim2.new(0.44, 0, 0, 38)
cancelBtn.Position = UDim2.new(0.05, 0, 1, -50)
cancelBtn.BackgroundColor3 = Color3.fromRGB(65, 68, 75)
cancelBtn.Text = "Hủy"
cancelBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
cancelBtn.Font = Enum.Font.GothamBold
cancelBtn.TextSize = 14
cancelBtn.ZIndex = 12
cancelBtn.Parent = modal
Instance.new("UICorner", cancelBtn).CornerRadius = UDim.new(0, 8)

local confirmBtn = Instance.new("TextButton")
confirmBtn.Size = UDim2.new(0.44, 0, 0, 38)
confirmBtn.Position = UDim2.new(0.51, 0, 1, -50)
confirmBtn.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
confirmBtn.Text = "Mua ngay"
confirmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
confirmBtn.Font = Enum.Font.GothamBold
confirmBtn.TextSize = 14
confirmBtn.ZIndex = 12
confirmBtn.Parent = modal
Instance.new("UICorner", confirmBtn).CornerRadius = UDim.new(0, 8)

-- Hiệu ứng cập nhật số dư
local pendingCost = 0
local function updateVisualBalance(newVal)
	fakeBalance = math.max(0, math.floor(newVal))
	balanceText.Text = formatNum(fakeBalance)
	
	-- Hiệu ứng nháy nhẹ khi đổi số
	TweenService:Create(topBar, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(45, 70, 55)}):Play()
	task.delay(0.15, function()
		TweenService:Create(topBar, TweenInfo.new(0.25), {BackgroundColor3 = Color3.fromRGB(25, 27, 29)}):Play()
	end)
end

-- Sự kiện nút bấm
setBtn.MouseButton1Click:Connect(function()
	local val = tonumber(amountBox.Text)
	if val and val >= 0 then
		updateVisualBalance(val)
		statusLabel.Text = "Đã đặt số dư: " .. formatNum(val) .. " R$"
		statusLabel.TextColor3 = Color3.fromRGB(100, 220, 150)
	else
		statusLabel.Text = "Số nhập không hợp lệ!"
		statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
	end
end)

buyPromptBtn.MouseButton1Click:Connect(function()
	local cost = tonumber(amountBox.Text)
	if not cost or cost <= 0 then
		statusLabel.Text = "Nhập giá tiền hợp lệ để test!"
		statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
		return
	end
	pendingCost = math.floor(cost)
	modalDesc.Text = string.format(
		"Bạn có muốn mua vật phẩm thử nghiệm với giá ⏣ %s?\nSố dư sau giao dịch: ⏣ %s",
		formatNum(pendingCost),
		formatNum(math.max(0, fakeBalance - pendingCost))
	)
	promptOverlay.Visible = true
end)

cancelBtn.MouseButton1Click:Connect(function()
	promptOverlay.Visible = false
	statusLabel.Text = "Đã hủy giao dịch."
	statusLabel.TextColor3 = Color3.fromRGB(160, 165, 175)
end)

confirmBtn.MouseButton1Click:Connect(function()
	promptOverlay.Visible = false
	if fakeBalance >= pendingCost then
		updateVisualBalance(fakeBalance - pendingCost)
		statusLabel.Text = "Mua thành công (-" .. formatNum(pendingCost) .. " R$)"
		statusLabel.TextColor3 = Color3.fromRGB(0, 230, 140)
	else
		statusLabel.Text = "Không đủ số dư Robux giả lập!"
		statusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
	end
end)
