-- Delta Mobile Menu v3: Desenli Arka Plan + Cam Butonlar + ESP + Aim Assist
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local parentGui = (typeof(gethui) == "function" and gethui()) or CoreGui

for _, name in ipairs({ "DeltaGlassMenu", "DeltaESPFolder" }) do
	local old = parentGui:FindFirstChild(name)
	if old then old:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DeltaGlassMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = parentGui

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "DeltaESPFolder"
ESPFolder.Parent = parentGui

-- Mobil Yüzen Aç/Kapa Butonu
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 74, 0, 38)
ToggleBtn.Position = UDim2.new(0, 16, 0.5, -19)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.BackgroundTransparency = 0.78
ToggleBtn.Text = "AÇ / KAPA"
ToggleBtn.TextColor3 = Color3.fromRGB(245, 248, 255)
ToggleBtn.TextSize = 11
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim2.new(0, 10)

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(255, 255, 255)
ToggleStroke.Transparency = 0.55
ToggleStroke.Thickness = 1.2
ToggleStroke.Parent = ToggleBtn

-- Ana Pencere (Desenli Arka Plan)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 310, 0, 300)
MainFrame.Position = UDim2.new(0.5, -155, 0.5, -150)
MainFrame.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim2.new(0, 14)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255, 255, 255)
MainStroke.Transparency = 0.72
MainStroke.Thickness = 1.2
MainStroke.Parent = MainFrame

-- Geometrik Desen Katmanı (UIGridLayout ile tekrarlayan karo/çapraz desen)
local PatternLayer = Instance.new("Frame")
PatternLayer.Size = UDim2.new(1.4, 0, 1.4, 0)
PatternLayer.Position = UDim2.new(-0.2, 0, -0.2, 0)
PatternLayer.Rotation = -18
PatternLayer.BackgroundTransparency = 1
PatternLayer.ZIndex = 1
PatternLayer.Parent = MainFrame

local PatternGrid = Instance.new("UIGridLayout")
PatternGrid.CellSize = UDim2.new(0, 26, 0, 26)
PatternGrid.CellPadding = UDim2.new(0, 8, 0, 8)
PatternGrid.Parent = PatternLayer

for i = 1, 140 do
	local tile = Instance.new("Frame")
	tile.BackgroundColor3 = (i % 2 == 0) and Color3.fromRGB(80, 140, 255) or Color3.fromRGB(255, 255, 255)
	tile.BackgroundTransparency = (i % 3 == 0) and 0.90 or 0.95
	tile.BorderSizePixel = 0
	tile.ZIndex = 1
	tile.Parent = PatternGrid
	Instance.new("UICorner", tile).CornerRadius = UDim2.new(0, 6)
end

-- Hafif koyu okunabilirlik perdesi
local Tint = Instance.new("Frame")
Tint.Size = UDim2.new(1, 0, 1, 0)
Tint.BackgroundColor3 = Color3.fromRGB(10, 12, 18)
Tint.BackgroundTransparency = 0.35
Tint.BorderSizePixel = 0
Tint.ZIndex = 2
Tint.Parent = MainFrame

-- Başlık
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -24, 0, 38)
Title.Position = UDim2.new(0, 14, 0, 6)
Title.BackgroundTransparency = 1
Title.Text = "MOBILE GLASS MENU"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 15
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 4
Title.Parent = MainFrame

-- Sekmeler
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -24, 0, 32)
TabBar.Position = UDim2.new(0, 12, 0, 46)
TabBar.BackgroundTransparency = 1
TabBar.ZIndex = 4
TabBar.Parent = MainFrame

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim2.new(0, 8)
TabLayout.Parent = TabBar

local Pages, TabButtons = {}, {}

local function makeGlassButton(parent, height, text)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -6, 0, height)
	btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	btn.BackgroundTransparency = 0.84
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(245, 248, 255)
	btn.TextSize = 13
	btn.Font = Enum.Font.GothamSemibold
	btn.AutoButtonColor = false
	btn.ZIndex = 5
	btn.Parent = parent
	Instance.new("UICorner", btn).CornerRadius = UDim2.new(0, 10)

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Transparency = 0.55
	stroke.Thickness = 1
	stroke.Parent = btn

	local grad = Instance.new("UIGradient")
	grad.Rotation = 90
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(170, 200, 255))
	})
	grad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.15),
		NumberSequenceKeypoint.new(1, 0.65)
	})
	grad.Parent = btn

	return btn, stroke
end

local function createPage(name)
	local page = Instance.new("ScrollingFrame")
	page.Name = name
	page.Size = UDim2.new(1, -24, 1, -94)
	page.Position = UDim2.new(0, 12, 0, 86)
	page.BackgroundTransparency = 1
	page.ScrollBarThickness = 3
	page.Visible = false
	page.ZIndex = 4
	page.Parent = MainFrame

	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim2.new(0, 9)
	layout.Parent = page

	Pages[name] = page
	return page
end

local function switchTab(name)
	for k, p in pairs(Pages) do p.Visible = (k == name) end
	for k, b in pairs(TabButtons) do
		local active = (k == name)
		b.btn.BackgroundColor3 = active and Color3.fromRGB(110, 175, 255) or Color3.fromRGB(255, 255, 255)
		b.btn.BackgroundTransparency = active and 0.55 or 0.86
		b.stroke.Transparency = active and 0.2 or 0.65
	end
end

for _, tabName in ipairs({ "Main", "ESP", "Aim" }) do
	createPage(tabName)
	local btn, stroke = makeGlassButton(TabBar, 32, tabName)
	btn.Size = UDim2.new(0, 90, 1, 0)
	btn.MouseButton1Click:Connect(function() switchTab(tabName) end)
	TabButtons[tabName] = { btn = btn, stroke = stroke }
end

local function addGlassToggle(pageName, label, callback)
	local state = false
	local btn, stroke = makeGlassButton(Pages[pageName], 42, label .. ": KAPALI")
	btn.MouseButton1Click:Connect(function()
		state = not state
		btn.Text = label .. (state and ": AÇIK" or ": KAPALI")
		btn.BackgroundColor3 = state and Color3.fromRGB(70, 210, 150) or Color3.fromRGB(255, 255, 255)
		btn.BackgroundTransparency = state and 0.58 or 0.84
		stroke.Color = state and Color3.fromRGB(150, 255, 210) or Color3.fromRGB(255, 255, 255)
		stroke.Transparency = state and 0.25 or 0.55
		callback(state)
	end)
end

-- MAIN
local speedEnabled = false
addGlassToggle("Main", "Hız (32)", function(state)
	speedEnabled = state
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = state and 32 or 16 end
end)

local noclipEnabled = false
addGlassToggle("Main", "Noclip", function(state)
	noclipEnabled = state
end)

RunService.Stepped:Connect(function()
	if noclipEnabled and LocalPlayer.Character then
		for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
			if part:IsA("BasePart") then part.CanCollide = false end
		end
	end
end)

-- ESP
local espEnabled = false
local espHighlights, espTags = {}, {}

local function clearESP()
	for _, h in pairs(espHighlights) do if h then h:Destroy() end end
	for _, t in pairs(espTags) do if t then t:Destroy() end end
	table.clear(espHighlights)
	table.clear(espTags)
end

local function attachESP(plr)
	if plr == LocalPlayer or not plr.Character then return end
	local head = plr.Character:FindFirstChild("Head")
	if not head then return end

	if not espHighlights[plr] then
		local hl = Instance.new("Highlight")
		hl.FillColor = Color3.fromRGB(255, 80, 110)
		hl.OutlineColor = Color3.fromRGB(255, 255, 255)
		hl.FillTransparency = 0.65
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		hl.Adornee = plr.Character
		hl.Parent = ESPFolder
		espHighlights[plr] = hl
	end

	if not espTags[plr] then
		local bg = Instance.new("BillboardGui")
		bg.Size = UDim2.new(0, 140, 0, 22)
		bg.StudsOffset = Vector3.new(0, 2.5, 0)
		bg.AlwaysOnTop = true
		bg.Adornee = head
		bg.Parent = ESPFolder

		local txt = Instance.new("TextLabel")
		txt.Size = UDim2.new(1, 0, 1, 0)
		txt.BackgroundTransparency = 1
		txt.TextColor3 = Color3.fromRGB(255, 255, 255)
		txt.TextStrokeTransparency = 0.2
		txt.TextSize = 12
		txt.Font = Enum.Font.GothamBold
		txt.Parent = bg
		espTags[plr] = txt
	end
end

addGlassToggle("ESP", "Player ESP", function(state)
	espEnabled = state
	if not state then clearESP() end
end)

RunService.RenderStepped:Connect(function()
	if not espEnabled then return end
	local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			attachESP(plr)
			local tag = espTags[plr]
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if tag then
				local dist = myRoot and math.floor((myRoot.Position - plr.Character.HumanoidRootPart.Position).Magnitude) or 0
				local hp = hum and math.floor(hum.Health) or 0
				tag.Text = string.format("%s | %d HP | %dm", plr.DisplayName, hp, dist)
			end
		end
	end
end)

-- AIM ASSIST
local aimEnabled = false
local fovRadius = 150
local smoothness = 0.16

local FOVCircle = Drawing and Drawing.new("Circle")
if FOVCircle then
	FOVCircle.Thickness = 1.5
	FOVCircle.NumSides = 48
	FOVCircle.Filled = false
	FOVCircle.Color = Color3.fromRGB(160, 215, 255)
	FOVCircle.Visible = false
end

local function getClosestTarget()
	local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
	local bestPart, bestDist = nil, fovRadius

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local part = plr.Character:FindFirstChild("Head") or plr.Character:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and part then
				local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
				if onScreen and pos.Z > 0 then
					local d = (Vector2.new(pos.X, pos.Y) - center).Magnitude
					if d < bestDist then
						bestDist = d
						bestPart = part
					end
				end
			end
		end
	end
	return bestPart
end

addGlassToggle("Aim", "Nişan Yardımı (Soft)", function(state)
	aimEnabled = state
	if FOVCircle then FOVCircle.Visible = state end
end)

RunService.RenderStepped:Connect(function()
	local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
	if FOVCircle then
		FOVCircle.Position = center
		FOVCircle.Radius = fovRadius
		FOVCircle.Visible = aimEnabled
	end

	if not aimEnabled then return end
	local target = getClosestTarget()
	if target then
		local desired = CFrame.lookAt(Camera.CFrame.Position, target.Position)
		Camera.CFrame = Camera.CFrame:Lerp(desired, smoothness)
	end
end)

ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

switchTab("Main")
