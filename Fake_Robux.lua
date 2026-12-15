-- Auto-Sync Robux Visual Across UI & CoreGui (if accessible)
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer
local fakeBalance = 142876 -- Đổi số Robux visual bạn muốn hiển thị

local function formatNum(n)
	local s = tostring(math.floor(n))
	while true do
		local k
		s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
		if k == 0 then break end
	end
	return s
end

-- Hàm quét và cập nhật text số Robux trên các container có thể truy cập
local function syncRobuxVisual(oldBalance, newBalance)
	local oldFormatted = formatNum(oldBalance)
	local newFormatted = formatNum(newBalance)

	local targets = { player:FindFirstChild("PlayerGui") }
	local okCore, core = pcall(function() return CoreGui end)
	if okCore and core then
		table.insert(targets, core)
	end

	for _, root in ipairs(targets) do
		if root then
			pcall(function()
				for _, obj in ipairs(root:GetDescendants()) do
					if obj:IsA("TextLabel") or obj:IsA("TextButton") then
						-- Bỏ qua chính UI điều khiển của script nếu cần
						if not obj:IsDescendantOf(root:FindFirstChild("RobuxVisualPatcher")) then
							if obj.Text == tostring(oldBalance) or obj.Text == oldFormatted then
								obj.Text = newFormatted
							end
						end
					end
				end
			end)
		end
	end
end

-- Tạo mini panel góc trên để chỉnh số Robux và ép đồng bộ
local function createPatcherUI()
	local parentGui = (pcall(function() return CoreGui.Name end) and CoreGui) or player:WaitForChild("PlayerGui")
	if parentGui:FindFirstChild("RobuxVisualPatcher") then
		parentGui.RobuxVisualPatcher:Destroy()
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "RobuxVisualPatcher"
	gui.ResetOnSpawn = false
	gui.Parent = parentGui

	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, 190, 0, 74)
	frame.Position = UDim2.new(1, -205, 0, 56)
	frame.BackgroundColor3 = Color3.fromRGB(24, 26, 30)
	frame.Parent = gui
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

	local box = Instance.new("TextBox")
	box.Size = UDim2.new(0.62, 0, 0, 28)
	box.Position = UDim2.new(0.05, 0, 0, 10)
	box.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
	box.Text = tostring(fakeBalance)
	box.TextColor3 = Color3.fromRGB(255, 255, 255)
	box.Font = Enum.Font.GothamBold
	box.TextSize = 13
	box.Parent = frame
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.28, 0, 0, 28)
	btn.Position = UDim2.new(0.70, 0, 0, 10)
	btn.BackgroundColor3 = Color3.fromRGB(0, 176, 111)
	btn.Text = "Sync"
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 12
	btn.Parent = frame
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

	local info = Instance.new("TextLabel")
	info.Size = UDim2.new(0.9, 0, 0, 24)
	info.Position = UDim2.new(0.05, 0, 0, 42)
	info.BackgroundTransparency = 1
	info.Text = "Visual: " .. formatNum(fakeBalance)
	info.TextColor3 = Color3.fromRGB(170, 180, 190)
	info.Font = Enum.Font.Gotham
	info.TextSize = 12
	info.TextXAlignment = Enum.TextXAlignment.Left
	info.Parent = frame

	btn.MouseButton1Click:Connect(function()
		local num = tonumber(box.Text)
		if num and num >= 0 then
			local prev = fakeBalance
			fakeBalance = math.floor(num)
			info.Text = "Visual: " .. formatNum(fakeBalance)
			syncRobuxVisual(prev, fakeBalance)
		end
	end)

	-- Tự động quét định kỳ khi mở popup
	task.spawn(function()
		while gui.Parent do
			syncRobuxVisual(0, fakeBalance)
			task.wait(1.5)
		end
	end)
end

createPatcherUI()
