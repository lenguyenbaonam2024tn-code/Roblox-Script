-- Simulated Loading -> 999,999 Visual Robux -> Fake Gamepass Purchase UI (Client Visual)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("VisualBypassSimUI") then
	playerGui.VisualBypassSimUI:Destroy()
end

local fakeBalance = 0
local targetVisualBalance = 999999
local isLoading = false

local gamepasses = {
	{ name = "2x Mastery / Gamepass", price = 450, badge = "⚡" },
	{ name = "Permanent Fruit Bundle", price = 2400, badge = "🍎" },
	{ name = "VIP Server & Perks", price = 1200, badge = "👑" },
}
local selectedPass = gamepasses[1]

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
gui.Name = "VisualBypassSimUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

-- 1. Thanh hiển thị số dư Robux visual góc trên bên phải
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(0, 180, 0, 38)
topBar.Position = UDim2.new(1, -196, 0, 14)
topBar.BackgroundColor3 = Color3.fromRGB(22, 24, 28)
topBar.BackgroundTransparency = 0.1
topBar.Parent = gui
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 19)

local topStroke = Instance.new("UIStroke", topBar)
topStroke.Color = Color3.fromRGB(255, 255, 255)
topStroke.Transparency = 0.85

local topBalanceLbl = Instance.new("TextLabel")
topBalanceLbl.Size = UDim2.new(1, -20, 1, 0)
topBalanceLbl.Position = UDim2.new(0, 10, 0, 0)
topBalanceLbl.BackgroundTransparency = 1
topBalanceLbl.Text = "◈ " .. formatNum(fakeBalance)
topBalanceLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
topBalanceLbl.Font = Enum.Font.GothamBold
topBalanceLbl.TextSize = 15
topBalanceLbl.Parent = topBar

-- 2. Khung nút kích hoạt + thanh loading
local launcher = Instance.new("Frame")
launcher.Size = UDim2.new(0, 250, 0, 96)
launcher.Position = UDim2.new(0, 18, 0, 18)
launcher.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
launcher.Parent = gui
Instance.new("UICorner", launcher).CornerRadius = UDim.new(0, 12)
local lStroke = Instance.new("UIStroke", launcher)
lStroke.Color = Color3.fromRGB(70, 76, 88)

local triggerBtn = Instance.new("TextButton")
triggerBtn.Size = UDim2.new(1, -24, 0, 38)
triggerBtn.Position = UDim2.new(0, 12, 0, 12)
triggerBtn.BackgroundColor3 = Color3.fromRGB(52, 112, 245)
triggerBtn.Text = "Bypass Robux (Visual)"
triggerBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
triggerBtn.Font = Enum.Font.GothamBold
triggerBtn.TextSize = 14
triggerBtn.Parent = launcher
Instance.new("UICorner", triggerBtn).CornerRadius = UDim.new(0, 8)

local progressBg = Instance.new("Frame")
progressBg.Size = UDim2.new(1, -24, 0, 10)
progressBg.Position = UDim2.new(0, 12, 0, 58)
progressBg.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
progressBg.Parent = launcher
Instance.new("UICorner", progressBg).CornerRadius = UDim.new(1, 0)

local progressFill = Instance.new("Frame")
progressFill.Size = UDim2.new(0, 0, 1, 0)
progressFill.BackgroundColor3 = Color3.fromRGB(0, 185, 120)
progressFill.BorderSizePixel = 0
progressFill.Parent = progressBg
Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -24, 0, 18)
statusLbl.Position = UDim2.new(0, 12, 0, 72)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "Nhấn nút để chạy hiệu ứng load..."
statusLbl.TextColor3 = Color3.fromRGB(165, 172, 182)
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 11
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.Parent = launcher

-- 3. Cửa sổ mua Gamepass giả lập (hiện sau khi load xong)
local shopOverlay = Instance.new("Frame")
shopOverlay.Size = UDim2.new(1, 0, 1, 0)
shopOverlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shopOverlay.BackgroundTransparency = 0.45
shopOverlay.Visible = false
shopOverlay.ZIndex = 15
shopOverlay.Parent = gui

local shopModal = Instance.new("Frame")
shopModal.Size = UDim2.new(0, 460, 0, 330)
shopModal.Position = UDim2.new(0.5, -230, 0.5, -165)
shopModal.BackgroundColor3 = Color3.fromRGB(30, 32, 36)
shopModal.ZIndex = 16
shopModal.Parent = shopOverlay
Instance.new("UICorner", shopModal).CornerRadius = UDim.new(0, 14)

local shopTitle = Instance.new("TextLabel")
shopTitle.Size = UDim2.new(0.6, 0, 0, 42)
shopTitle.Position = UDim2.new(0, 18, 0, 10)
shopTitle.BackgroundTransparency = 1
shopTitle.Text = "Gamepass Shop (Visual)"
shopTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
shopTitle.Font = Enum.Font.GothamBold
shopTitle.TextSize = 18
shopTitle.TextXAlignment = Enum.TextXAlignment.Left
shopTitle.ZIndex = 17
shopTitle.Parent = shopModal

local modalBalLbl = Instance.new("TextLabel")
modalBalLbl.Size = UDim2.new(0, 130, 0, 36)
modalBalLbl.Position = UDim2.new(1, -172, 0, 13)
modalBalLbl.BackgroundTransparency = 1
modalBalLbl.Text = "◈ 0"
modalBalLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
modalBalLbl.Font = Enum.Font.GothamBold
modalBalLbl.TextSize = 15
modalBalLbl.TextXAlignment = Enum.TextXAlignment.Right
modalBalLbl.ZIndex = 17
modalBalLbl.Parent = shopModal

local closeShopBtn = Instance.new("TextButton")
closeShopBtn.Size = UDim2.new(0, 34, 0, 34)
closeShopBtn.Position = UDim2.new(1, -44, 0, 14)
closeShopBtn.BackgroundTransparency = 1
closeShopBtn.Text = "✕"
closeShopBtn.TextColor3 = Color3.fromRGB(220, 222, 228)
closeShopBtn.Font = Enum.Font.GothamBold
closeShopBtn.TextSize = 18
closeShopBtn.ZIndex = 17
closeShopBtn.Parent = shopModal

local listHolder = Instance.new("Frame")
listHolder.Size = UDim2.new(1, -36, 0, 165)
listHolder.Position = UDim2.new(0, 18, 0, 62)
listHolder.BackgroundTransparency = 1
listHolder.ZIndex = 17
listHolder.Parent = shopModal

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.Parent = listHolder

local function updateAllBalanceLabels()
	local formatted = "◈ " .. formatNum(fakeBalance)
	topBalanceLbl.Text = formatted
	modalBalLbl.Text = formatted
end

local passButtons = {}
for i, gp in ipairs(gamepasses) do
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, 0, 0, 48)
	row.BackgroundColor3 = (i == 1) and Color3.fromRGB(48, 56, 72) or Color3.fromRGB(38, 41, 46)
	row.Text = ""
	row.ZIndex = 18
	row.Parent = listHolder
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 10)

	local rStroke = Instance.new("UIStroke", row)
	rStroke.Color = (i == 1) and Color3.fromRGB(90, 145, 255) or Color3.fromRGB(65, 70, 78)

	local leftTxt = Instance.new("TextLabel")
	leftTxt.Size = UDim2.new(0.68, 0, 1, 0)
	leftTxt.Position = UDim2.new(0, 14, 0, 0)
	leftTxt.BackgroundTransparency = 1
	leftTxt.Text = gp.badge .. "  " .. gp.name
	leftTxt.TextColor3 = Color3.fromRGB(240, 242, 246)
	leftTxt.Font = Enum.Font.GothamBold
	leftTxt.TextSize = 14
	leftTxt.TextXAlignment = Enum.TextXAlignment.Left
	leftTxt.ZIndex = 19
	leftTxt.Parent = row

	local rightTxt = Instance.new("TextLabel")
	rightTxt.Size = UDim2.new(0.28, 0, 1, 0)
	rightTxt.Position = UDim2.new(0.7, 0, 0, 0)
	rightTxt.BackgroundTransparency = 1
	rightTxt.Text = "◈ " .. formatNum(gp.price)
	rightTxt.TextColor3 = Color3.fromRGB(140, 235, 180)
	rightTxt.Font = Enum.Font.GothamBold
	rightTxt.TextSize = 14
	rightTxt.TextXAlignment = Enum.TextXAlignment.Right
	rightTxt.ZIndex = 19
	rightTxt.Parent = row

	table.insert(passButtons, { button = row, stroke = rStroke, data = gp })

	row.MouseButton1Click:Connect(function()
		selectedPass = gp
		for _, entry in ipairs(passButtons) do
			local active = (entry.data == selectedPass)
			entry.button.BackgroundColor3 = active and Color3.fromRGB(48, 56, 72) or Color3.fromRGB(38, 41, 46)
			entry.stroke.Color = active and Color3.fromRGB(90, 145, 255) or Color3.fromRGB(65, 70, 78)
		end
	end)
end

local buyPassBtn = Instance.new("TextButton")
buyPassBtn.Size = UDim2.new(1, -36, 0, 46)
buyPassBtn.Position = UDim2.new(0, 18, 0, 240)
buyPassBtn.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
buyPassBtn.Text = "Buy Gamepass (Visual)"
buyPassBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
buyPassBtn.Font = Enum.Font.GothamBold
buyPassBtn.TextSize = 15
buyPassBtn.ZIndex = 18
buyPassBtn.Parent = shopModal
Instance.new("UICorner", buyPassBtn).CornerRadius = UDim.new(0, 10)

local shopFeedbackLbl = Instance.new("TextLabel")
shopFeedbackLbl.Size = UDim2.new(1, -36, 0, 22)
shopFeedbackLbl.Position = UDim2.new(0, 18, 0, 292)
shopFeedbackLbl.BackgroundTransparency = 1
shopFeedbackLbl.Text = ""
shopFeedbackLbl.TextColor3 = Color3.fromRGB(120, 235, 165)
shopFeedbackLbl.Font = Enum.Font.GothamSemibold
shopFeedbackLbl.TextSize = 12
shopFeedbackLbl.ZIndex = 18
shopFeedbackLbl.Parent = shopModal

triggerBtn.MouseButton1Click:Connect(function()
	if isLoading then return end
	isLoading = true
	progressFill.Size = UDim2.new(0, 0, 1, 0)

	local steps = {
		{ pct = 0.35, text = "Đang khởi tạo giao diện visual...", waitTime = 0.7 },
		{ pct = 0.75, text = "Đang đồng bộ số dư 999,999...", waitTime = 0.8 },
		{ pct = 1.00, text = "Hoàn tất! Đang mở shop Gamepass...", waitTime = 0.5 },
	}

	task.spawn(function()
		for _, s in ipairs(steps) do
			statusLbl.Text = s.text
			TweenService:Create(progressFill, TweenInfo.new(s.waitTime * 0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(s.pct, 0, 1, 0)
			}):Play()
			task.wait(s.waitTime)
		end

		fakeBalance = targetVisualBalance
		updateAllBalanceLabels()
		statusLbl.Text = "Đã bật visual 999,999 Robux"
		isLoading = false
		shopFeedbackLbl.Text = ""
		shopOverlay.Visible = true
	end)
end)

buyPassBtn.MouseButton1Click:Connect(function()
	if fakeBalance >= selectedPass.price then
		fakeBalance -= selectedPass.price
		updateAllBalanceLabels()
		shopFeedbackLbl.Text = string.format("Đã mua visual \"%s\" (-%s)", selectedPass.name, formatNum(selectedPass.price))
		shopFeedbackLbl.TextColor3 = Color3.fromRGB(110, 240, 165)
	else
		shopFeedbackLbl.Text = "Không đủ số dư visual để mua gói này!"
		shopFeedbackLbl.TextColor3 = Color3.fromRGB(255, 110, 110)
	end
end)

closeShopBtn.MouseButton1Click:Connect(function()
	shopOverlay.Visible = false
end)
