local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local function getGuiParent()
	local pg = LocalPlayer:FindFirstChildWhichIsA("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5)
	if pg then
		return pg
	end
	local ok, gui = pcall(function()
		if typeof(gethui) == "function" then
			return gethui()
		end
		return game:GetService("CoreGui")
	end)
	return (ok and gui) or nil
end

local parentGui = getGuiParent()
if not parentGui then
	warn("GUI parent bulunamadi")
	return
end

for _, parent in ipairs({ parentGui, LocalPlayer:FindFirstChild("PlayerGui") }) do
	if parent then
		for _, name in ipairs({ "GlassTribalMenu", "DeltaAimbotMenu", "DeltaAimbotBtn", "DeltaAimbotESP" }) do
			local old = parent:FindFirstChild(name)
			if old then pcall(function() old:Destroy() end) end
		end
	end
end

local wsOld = workspace:FindFirstChild("DeltaAimbotESP")
if wsOld then pcall(function() wsOld:Destroy() end) end

local FOV_COLORS = {
	{ name = "BUZ", color = Color3.fromRGB(140, 210, 255) },
	{ name = "TURKUAZ", color = Color3.fromRGB(70, 245, 225) },
	{ name = "BEYAZ", color = Color3.fromRGB(245, 250, 255) },
}

local ESP_THEMES = {
	{ name = "CAM", fill = Color3.fromRGB(90, 185, 255), outline = Color3.fromRGB(140, 210, 255) },
	{ name = "KEHRİBAR", fill = Color3.fromRGB(255, 175, 70), outline = Color3.fromRGB(255, 215, 130) },
	{ name = "MOR", fill = Color3.fromRGB(165, 115, 255), outline = Color3.fromRGB(210, 180, 255) },
}

local PARTS = { "Head", "HumanoidRootPart", "UpperTorso" }
local PART_LABELS = { Head = "KAFA", HumanoidRootPart = "GÖVDE", UpperTorso = "GÖĞÜS" }
local PRIORITY_MODES = { "YAKIN", "DÜŞÜK HP" }
local FOV_VALUES = { 120, 220, 360, 9999 }
local DIST_VALUES = { 150, 300, 600, 9999 }
local MIN_DIST_VALUES = { 0, 12, 25, 45 }
local YAW_BIAS_VALUES = { 0, -0.06, 0.06 }
local PITCH_OFF_VALUES = { 0, 0.65, -0.55 }
local PANEL_HEIGHTS = { 430, 360, 480 }
local GLASS_TRANS = { 0.18, 0.34, 0.50 }
local STROKE_THICK = { 1.2, 2.0, 3.0 }

local State = {
	Aimbot = false,
	Snap = true,
	SmoothValues = { 0.15, 0.28, 0.45 },
	SmoothIndex = 2,
	PartIndex = 1,
	PriorityIndex = 1,
	Predict = true,
	FOVIndex = 2,
	ShowFOV = true,
	FOVColorIndex = 1,
	FOVThickIndex = 1,
	TargetTag = true,
	Tracer = true,
	ESP = false,
	InfoESP = true,
	ESPThemeIndex = 1,
	ESPFilled = true,
	ShowCounter = true,
	TeamCheck = false,
	WallCheck = true,
	DistIndex = 4,
	GlassIndex = 1,
	ShowTribal = true,
	CamGuard = true,
	-- Yeni 10 özellik (25-34)
	WallESP = true,
	HPBar = true,
	LockDot = true,
	StickyFOV = true,
	YawIndex = 1,
	PitchIndex = 1,
	TracerCenter = false,
	MinDistIndex = 1,
	PanelSizeIndex = 1,
	ShowFPS = true,
	Collapsed = false,
}

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "DeltaAimbotESP"
ESPFolder.Parent = workspace

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GlassTribalMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Parent = parentGui

-- Düşman Sayacı + FPS
local CounterBadge = Instance.new("TextLabel")
CounterBadge.Name = "EnemyCounter"
CounterBadge.Size = UDim2.new(0, 210, 0, 28)
CounterBadge.Position = UDim2.new(0.5, -105, 0, 12)
CounterBadge.BackgroundColor3 = Color3.fromRGB(15, 22, 34)
CounterBadge.BackgroundTransparency = 0.28
CounterBadge.TextColor3 = Color3.fromRGB(220, 244, 255)
CounterBadge.TextSize = 12
CounterBadge.Font = Enum.Font.GothamBlack
CounterBadge.Text = "HEDEF: 0 | FPS: 60"
CounterBadge.Visible = true
CounterBadge.ZIndex = 90
CounterBadge.Parent = ScreenGui
Instance.new("UICorner", CounterBadge).CornerRadius = UDim.new(0, 8)

local counterStroke = Instance.new("UIStroke")
counterStroke.Color = Color3.fromRGB(140, 210, 255)
counterStroke.Thickness = 1
counterStroke.Transparency = 0.45
counterStroke.Parent = CounterBadge

-- Kilit Noktası
local LockDotFrame = Instance.new("Frame")
LockDotFrame.Name = "LockDot"
LockDotFrame.AnchorPoint = Vector2.new(0.5, 0.5)
LockDotFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
LockDotFrame.Size = UDim2.fromOffset(8, 8)
LockDotFrame.BackgroundColor3 = Color3.fromRGB(115, 245, 235)
LockDotFrame.BorderSizePixel = 0
LockDotFrame.Visible = false
LockDotFrame.ZIndex = 95
LockDotFrame.Parent = ScreenGui
Instance.new("UICorner", LockDotFrame).CornerRadius = UDim.new(1, 0)

-- FOV Halkası
local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "FOVCircle"
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
FOVCircle.Size = UDim2.fromOffset(FOV_VALUES[State.FOVIndex] * 2, FOV_VALUES[State.FOVIndex] * 2)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Visible = false
FOVCircle.ZIndex = 2
FOVCircle.Parent = ScreenGui
Instance.new("UICorner", FOVCircle).CornerRadius = UDim.new(1, 0)

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = FOV_COLORS[1].color
fovStroke.Thickness = STROKE_THICK[1]
fovStroke.Transparency = 0.45
fovStroke.Parent = FOVCircle

-- Tracer Çizgisi
local TracerLine = Instance.new("Frame")
TracerLine.Name = "TribalTracer"
TracerLine.AnchorPoint = Vector2.new(0.5, 0.5)
TracerLine.BackgroundColor3 = Color3.fromRGB(115, 245, 235)
TracerLine.BackgroundTransparency = 0.35
TracerLine.BorderSizePixel = 0
TracerLine.Visible = false
TracerLine.ZIndex = 3
TracerLine.Parent = ScreenGui

-- Kilitli Hedef Etiketi
local LockTag = Instance.new("BillboardGui")
LockTag.Name = "TribalLockTag"
LockTag.Size = UDim2.fromOffset(110, 24)
LockTag.StudsOffset = Vector3.new(0, 3.6, 0)
LockTag.AlwaysOnTop = true
LockTag.Enabled = false
LockTag.Parent = ESPFolder

local LockLabel = Instance.new("TextLabel")
LockLabel.Size = UDim2.fromScale(1, 1)
LockLabel.BackgroundColor3 = Color3.fromRGB(14, 30, 46)
LockLabel.BackgroundTransparency = 0.25
LockLabel.TextColor3 = Color3.fromRGB(115, 245, 235)
LockLabel.TextSize = 11
LockLabel.Font = Enum.Font.GothamBlack
LockLabel.Text = "KİLİTLİ"
LockLabel.Parent = LockTag
Instance.new("UICorner", LockLabel).CornerRadius = UDim.new(0, 6)

-- Aç / Kapa Tuşu
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 104, 0, 40)
ToggleBtn.Position = UDim2.new(0, 12, 0.2, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(15, 22, 34)
ToggleBtn.BackgroundTransparency = 0.1
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Text = "KAPAT"
ToggleBtn.TextColor3 = Color3.fromRGB(240, 248, 255)
ToggleBtn.TextSize = 12
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.ZIndex = 120
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 10)

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(140, 210, 255)
toggleStroke.Transparency = 0.3
toggleStroke.Thickness = 1.4
toggleStroke.Parent = ToggleBtn

local COLLAPSED_HEIGHT = 54

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 268, 0, PANEL_HEIGHTS[State.PanelSizeIndex])
MainFrame.Position = UDim2.new(0.5, -134, 0.5, -PANEL_HEIGHTS[State.PanelSizeIndex] / 2)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 22, 34)
MainFrame.BackgroundTransparency = GLASS_TRANS[State.GlassIndex]
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.ZIndex = 20
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 16)

local OuterStroke = Instance.new("UIStroke")
OuterStroke.Color = Color3.fromRGB(140, 210, 255)
OuterStroke.Transparency = 0.35
OuterStroke.Thickness = 1.6
OuterStroke.Parent = MainFrame

-- Tribal Desen Katmanı
local TribalFolder = Instance.new("Folder")
TribalFolder.Name = "TribalArt"
TribalFolder.Parent = MainFrame

local function addTribalShard(size, pos, rot, trans)
	local shard = Instance.new("Frame")
	shard.Size = size
	shard.Position = pos
	shard.Rotation = rot
	shard.BackgroundColor3 = Color3.fromRGB(170, 225, 255)
	shard.BackgroundTransparency = trans or 0.84
	shard.BorderSizePixel = 0
	shard.ZIndex = 22
	shard.Parent = TribalFolder
	Instance.new("UICorner", shard).CornerRadius = UDim.new(1, 0)
end

addTribalShard(UDim2.new(0, 190, 0, 14), UDim2.new(0, -45, 0, 22), 32, 0.84)
addTribalShard(UDim2.new(0, 150, 0, 9),  UDim2.new(0, -35, 0, 42), 24, 0.86)
addTribalShard(UDim2.new(0, 210, 0, 15), UDim2.new(1, -145, 1, -40), -148, 0.83)
addTribalShard(UDim2.new(0, 165, 0, 10), UDim2.new(1, -125, 1, -60), -156, 0.85)

-- Başlık
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, -24, 0, 38)
Header.Position = UDim2.new(0, 12, 0, 8)
Header.BackgroundTransparency = 1
Header.ZIndex = 50
Header.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -44, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "TRIBAL GLASS AIM"
Title.TextColor3 = Color3.fromRGB(240, 248, 255)
Title.TextSize = 15
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 50
Title.Parent = Header

local CollapseBtn = Instance.new("TextButton")
CollapseBtn.Size = UDim2.new(0, 36, 0, 30)
CollapseBtn.Position = UDim2.new(1, -36, 0.5, -15)
CollapseBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
CollapseBtn.BackgroundTransparency = 0.78
CollapseBtn.BorderSizePixel = 0
CollapseBtn.Text = "-"
CollapseBtn.TextColor3 = Color3.fromRGB(240, 248, 255)
CollapseBtn.TextSize = 16
CollapseBtn.Font = Enum.Font.GothamBlack
CollapseBtn.ZIndex = 70
CollapseBtn.Parent = Header
Instance.new("UICorner", CollapseBtn).CornerRadius = UDim.new(0, 8)

local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(1, -24, 0, 1)
Divider.Position = UDim2.new(0, 12, 0, 46)
Divider.BackgroundColor3 = Color3.fromRGB(180, 225, 255)
Divider.BackgroundTransparency = 0.65
Divider.BorderSizePixel = 0
Divider.ZIndex = 50
Divider.Parent = MainFrame

-- Kaydırılabilir Liste (34 buton)
local TOTAL_BUTTONS = 34
local ROW_HEIGHT = 34
local ROW_GAP = 6
local CANVAS_HEIGHT = TOTAL_BUTTONS * (ROW_HEIGHT + ROW_GAP) + 24

local ButtonScroll = Instance.new("ScrollingFrame")
ButtonScroll.Name = "ButtonScroll"
ButtonScroll.Size = UDim2.new(1, -16, 1, -56)
ButtonScroll.Position = UDim2.new(0, 8, 0, 52)
ButtonScroll.BackgroundTransparency = 1
ButtonScroll.BorderSizePixel = 0
ButtonScroll.ScrollBarThickness = 5
ButtonScroll.ScrollBarImageColor3 = Color3.fromRGB(140, 210, 255)
ButtonScroll.ScrollingDirection = Enum.ScrollingDirection.Y
ButtonScroll.AutomaticCanvasSize = Enum.AutomaticSize.None
ButtonScroll.CanvasSize = UDim2.new(0, 0, 0, CANVAS_HEIGHT)
ButtonScroll.Active = true
ButtonScroll.ClipsDescendants = true
ButtonScroll.ZIndex = 60
ButtonScroll.Parent = MainFrame

local buttons = {}
local function createGlassButton(index, text, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -14, 0, ROW_HEIGHT)
	btn.Position = UDim2.new(0, 4, 0, 4 + (index - 1) * (ROW_HEIGHT + ROW_GAP))
	btn.BackgroundColor3 = Color3.fromRGB(35, 55, 82)
	btn.BackgroundTransparency = 0.25
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(245, 250, 255)
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamBold
	btn.ZIndex = 80
	btn.Parent = ButtonScroll
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(190, 230, 255)
	stroke.Transparency = 0.45
	stroke.Thickness = 1
	stroke.Parent = btn

	local busy = false
	local function fire()
		if busy then return end
		busy = true
		if callback then callback(btn) end
		task.delay(0.12, function() busy = false end)
	end
	btn.MouseButton1Click:Connect(fire)
	btn.Activated:Connect(fire)
	buttons[index] = btn
	return btn
end

local stickyTargetPart, stickyTargetChar, stickyUntil = nil, nil, 0

local function resetCamera()
	local cam = workspace.CurrentCamera
	if State.CamGuard and cam and cam.CameraType ~= Enum.CameraType.Custom then
		cam.CameraType = Enum.CameraType.Custom
	end
	LockTag.Enabled = false
	LockTag.Adornee = nil
	TracerLine.Visible = false
	LockDotFrame.Visible = false
end

local espEntries = {}
local function clearESP()
	for _, entry in pairs(espEntries) do
		if entry then
			if entry.hl then pcall(function() entry.hl:Destroy() end) end
			if entry.tag then pcall(function() entry.tag:Destroy() end) end
		end
	end
	table.clear(espEntries)
end

local function isVisible(cam, targetCharacter, targetPart)
	if not State.WallCheck then return true end
	local origin = cam.CFrame.Position
	local direction = targetPart.Position - origin
	local ignoreList = { ESPFolder }
	if LocalPlayer.Character then table.insert(ignoreList, LocalPlayer.Character) end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.IgnoreWater = true
	for _ = 1, 5 do
		params.FilterDescendantsInstances = ignoreList
		local result = workspace:Raycast(origin, direction, params)
		if not result then return true end
		local hit = result.Instance
		if hit:IsDescendantOf(targetCharacter) then return true end
		if hit.Transparency >= 0.9 or ((not hit.CanCollide) and hit.Name ~= "Terrain") then
			table.insert(ignoreList, hit)
		else
			return false
		end
	end
	return false
end

local function createInfoTag(char, plrName)
	local head = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
	if not head then return nil end
	local bb = Instance.new("BillboardGui")
	bb.Name = "TribalInfoTag"
	bb.Adornee = head
	bb.Size = UDim2.fromOffset(128, 40)
	bb.StudsOffset = Vector3.new(0, 2.5, 0)
	bb.AlwaysOnTop = true
	bb.Parent = ESPFolder

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 24)
	lbl.Position = UDim2.new(0, 0, 0, 0)
	lbl.BackgroundTransparency = 0.45
	lbl.BackgroundColor3 = Color3.fromRGB(15, 22, 34)
	lbl.TextColor3 = Color3.fromRGB(220, 244, 255)
	lbl.TextSize = 11
	lbl.Font = Enum.Font.GothamBold
	lbl.Text = plrName
	lbl.Parent = bb
	Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 6)

	local barBg = Instance.new("Frame")
	barBg.Name = "HPBarBg"
	barBg.Size = UDim2.new(1, -12, 0, 5)
	barBg.Position = UDim2.new(0, 6, 0, 28)
	barBg.BackgroundColor3 = Color3.fromRGB(25, 34, 48)
	barBg.BorderSizePixel = 0
	barBg.Parent = bb
	Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

	local barFill = Instance.new("Frame")
	barFill.Name = "HPBarFill"
	barFill.Size = UDim2.new(1, 0, 1, 0)
	barFill.BackgroundColor3 = Color3.fromRGB(90, 235, 150)
	barFill.BorderSizePixel = 0
	barFill.Parent = barBg
	Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

	return bb, lbl, barBg, barFill
end

local fpsAccum, fpsFrames, lastFPS = 0, 0, 60

local function syncESP(dt)
	fpsAccum += dt
	fpsFrames += 1
	if fpsAccum >= 0.4 then
		lastFPS = math.clamp(math.floor((fpsFrames / fpsAccum) + 0.5), 1, 240)
		fpsAccum = 0
		fpsFrames = 0
	end

	local activeCount = 0
	local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	local maxDist = DIST_VALUES[State.DistIndex] or 9999
	local minDist = MIN_DIST_VALUES[State.MinDistIndex] or 0

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			if State.TeamCheck and plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then continue end
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local root = plr.Character:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and root then
				local dist = myRoot and (root.Position - myRoot.Position).Magnitude or 0
				if dist >= minDist and dist <= maxDist then
					activeCount += 1
				end
			end
		end
	end

	CounterBadge.Visible = State.ShowCounter or State.ShowFPS
	if CounterBadge.Visible then
		local parts = {}
		if State.ShowCounter then table.insert(parts, string.format("HEDEF: %d", activeCount)) end
		if State.ShowFPS then table.insert(parts, string.format("FPS: %d", lastFPS)) end
		CounterBadge.Text = table.concat(parts, " | ")
	end

	if not State.ESP then
		if next(espEntries) then clearESP() end
		return
	end

	local theme = ESP_THEMES[State.ESPThemeIndex] or ESP_THEMES[1]
	local cam = workspace.CurrentCamera

	for plr, entry in pairs(espEntries) do
		if not plr.Parent or not plr.Character or entry.char ~= plr.Character then
			if entry.hl then pcall(function() entry.hl:Destroy() end) end
			if entry.tag then pcall(function() entry.tag:Destroy() end) end
			espEntries[plr] = nil
		end
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			if State.TeamCheck and plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then
				if espEntries[plr] then
					if espEntries[plr].hl then pcall(function() espEntries[plr].hl:Destroy() end) end
					if espEntries[plr].tag then pcall(function() espEntries[plr].tag:Destroy() end) end
					espEntries[plr] = nil
				end
				continue
			end
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local root = plr.Character:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and root then
				local entry = espEntries[plr]
				if not entry then
					local ok, hl = pcall(function()
						local h = Instance.new("Highlight")
						h.FillTransparency = State.ESPFilled and 0.72 or 1
						h.FillColor = theme.fill
						h.OutlineColor = theme.outline
						h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						h.Adornee = plr.Character
						h.Parent = ESPFolder
						return h
					end)
					local tag, lbl, barBg, barFill = createInfoTag(plr.Character, plr.DisplayName)
					entry = { char = plr.Character, hl = ok and hl or nil, tag = tag, lbl = lbl, barBg = barBg, barFill = barFill }
					espEntries[plr] = entry
				end
				if entry.hl then
					local visibleTarget = cam and isVisible(cam, plr.Character, root)
					local fillTrans = (not State.ESPFilled) and 1 or (State.WallESP and (visibleTarget and 0.65 or 0.92) or 0.72)
					entry.hl.FillTransparency = fillTrans
					entry.hl.FillColor = theme.fill
					entry.hl.OutlineColor = visibleTarget and Color3.fromRGB(120, 250, 190) or theme.outline
				end
				if entry.tag then
					entry.tag.Enabled = State.InfoESP
					if entry.barBg then entry.barBg.Visible = State.HPBar end
					if entry.barFill and State.HPBar then
						local ratio = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
						entry.barFill.Size = UDim2.new(ratio, 0, 1, 0)
						entry.barFill.BackgroundColor3 = Color3.fromRGB(240, 85, 85):Lerp(Color3.fromRGB(90, 235, 150), ratio)
					end
					if State.InfoESP and entry.lbl then
						local distText = myRoot and string.format(" | %dm", math.floor((root.Position - myRoot.Position).Magnitude)) or ""
						entry.lbl.Text = string.format("%s [%dHP]%s", plr.DisplayName, math.floor(hum.Health), distText)
					end
				end
			elseif espEntries[plr] then
				if espEntries[plr].hl then pcall(function() espEntries[plr].hl:Destroy() end) end
				if espEntries[plr].tag then pcall(function() espEntries[plr].tag:Destroy() end) end
				espEntries[plr] = nil
			end
		end
	end
end

local function updateFOVCircle(locked)
	local fov = FOV_VALUES[State.FOVIndex] or 220
	local visible = State.ShowFOV and (fov < 9999)
	FOVCircle.Visible = visible
	fovStroke.Thickness = STROKE_THICK[State.FOVThickIndex] or 1.2
	if visible then
		FOVCircle.Size = UDim2.fromOffset(fov * 2, fov * 2)
		fovStroke.Color = locked and Color3.fromRGB(115, 245, 235) or (FOV_COLORS[State.FOVColorIndex] or FOV_COLORS[1]).color
	end
end

local function updateTracer(cam, targetPos)
	if not State.Tracer or not targetPos then
		TracerLine.Visible = false
		return
	end
	local sp, onScreen = cam:WorldToViewportPoint(targetPos)
	if not onScreen or sp.Z <= 0 then
		TracerLine.Visible = false
		return
	end
	local originY = State.TracerCenter and 0.5 or 0.85
	local origin = Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * originY)
	local goal = Vector2.new(sp.X, sp.Y)
	local delta = goal - origin
	local dist = delta.Magnitude
	if dist < 4 then
		TracerLine.Visible = false
		return
	end
	TracerLine.Size = UDim2.fromOffset(dist, 2)
	TracerLine.Position = UDim2.fromOffset((origin.X + goal.X) * 0.5, (origin.Y + goal.Y) * 0.5)
	TracerLine.Rotation = math.deg(math.atan2(delta.Y, delta.X))
	TracerLine.Visible = true
end

-- 1..24 Mevcut Özellikler
createGlassButton(1, "1. Aimbot: KAPALI", function(b)
	State.Aimbot = not State.Aimbot
	b.Text = "1. Aimbot: " .. (State.Aimbot and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.Aimbot and Color3.fromRGB(50, 145, 200) or Color3.fromRGB(35, 55, 82)
	if not State.Aimbot then resetCamera() end
end)

createGlassButton(2, "2. Mod: DİREKT", function(b)
	State.Snap = not State.Snap
	b.Text = "2. Mod: " .. (State.Snap and "DİREKT" or "YUMUŞAK")
end)

createGlassButton(3, "3. Yumuşaklık: 0.28", function(b)
	State.SmoothIndex = (State.SmoothIndex % #State.SmoothValues) + 1
	b.Text = string.format("3. Yumuşaklık: %.2f", State.SmoothValues[State.SmoothIndex])
end)

createGlassButton(4, "4. Hedef: KAFA", function(b)
	State.PartIndex = (State.PartIndex % #PARTS) + 1
	local pName = PARTS[State.PartIndex]
	b.Text = "4. Hedef: " .. (PART_LABELS[pName] or pName)
end)

createGlassButton(5, "5. Öncelik: YAKIN", function(b)
	State.PriorityIndex = (State.PriorityIndex % #PRIORITY_MODES) + 1
	b.Text = "5. Öncelik: " .. PRIORITY_MODES[State.PriorityIndex]
end)

createGlassButton(6, "6. Tahmin: AÇIK", function(b)
	State.Predict = not State.Predict
	b.Text = "6. Tahmin: " .. (State.Predict and "AÇIK" or "KAPALI")
end)

createGlassButton(7, "7. FOV: 220", function(b)
	State.FOVIndex = (State.FOVIndex % #FOV_VALUES) + 1
	local v = FOV_VALUES[State.FOVIndex]
	b.Text = "7. FOV: " .. (v >= 9999 and "FULL" or tostring(v))
	updateFOVCircle(false)
end)

createGlassButton(8, "8. FOV Halka: AÇIK", function(b)
	State.ShowFOV = not State.ShowFOV
	b.Text = "8. FOV Halka: " .. (State.ShowFOV and "AÇIK" or "KAPALI")
	updateFOVCircle(false)
end)

createGlassButton(9, "9. FOV Renk: BUZ", function(b)
	State.FOVColorIndex = (State.FOVColorIndex % #FOV_COLORS) + 1
	b.Text = "9. FOV Renk: " .. FOV_COLORS[State.FOVColorIndex].name
	updateFOVCircle(false)
end)

createGlassButton(10, "10. FOV Kalınlık: 1.2", function(b)
	State.FOVThickIndex = (State.FOVThickIndex % #STROKE_THICK) + 1
	b.Text = string.format("10. FOV Kalınlık: %.1f", STROKE_THICK[State.FOVThickIndex])
	updateFOVCircle(false)
end)

createGlassButton(11, "11. Hedef Etiket: AÇIK", function(b)
	State.TargetTag = not State.TargetTag
	b.Text = "11. Hedef Etiket: " .. (State.TargetTag and "AÇIK" or "KAPALI")
	if not State.TargetTag then LockTag.Enabled = false end
end)

createGlassButton(12, "12. Tracer: AÇIK", function(b)
	State.Tracer = not State.Tracer
	b.Text = "12. Tracer: " .. (State.Tracer and "AÇIK" or "KAPALI")
	if not State.Tracer then TracerLine.Visible = false end
end)

createGlassButton(13, "13. ESP: KAPALI", function(b)
	State.ESP = not State.ESP
	b.Text = "13. ESP: " .. (State.ESP and "AÇIK" or "KAPALI")
	syncESP(0)
end)

createGlassButton(14, "14. Can/Mesafe: AÇIK", function(b)
	State.InfoESP = not State.InfoESP
	b.Text = "14. Can/Mesafe: " .. (State.InfoESP and "AÇIK" or "KAPALI")
	syncESP(0)
end)

createGlassButton(15, "15. ESP Tema: CAM", function(b)
	State.ESPThemeIndex = (State.ESPThemeIndex % #ESP_THEMES) + 1
	b.Text = "15. ESP Tema: " .. ESP_THEMES[State.ESPThemeIndex].name
	syncESP(0)
end)

createGlassButton(16, "16. ESP Dolgu: AÇIK", function(b)
	State.ESPFilled = not State.ESPFilled
	b.Text = "16. ESP Dolgu: " .. (State.ESPFilled and "AÇIK" or "KAPALI")
	syncESP(0)
end)

createGlassButton(17, "17. Sayaç: AÇIK", function(b)
	State.ShowCounter = not State.ShowCounter
	b.Text = "17. Sayaç: " .. (State.ShowCounter and "AÇIK" or "KAPALI")
	syncESP(0)
end)

createGlassButton(18, "18. Team Check: KAPALI", function(b)
	State.TeamCheck = not State.TeamCheck
	b.Text = "18. Team Check: " .. (State.TeamCheck and "AÇIK" or "KAPALI")
end)

createGlassButton(19, "19. Wall Check: AÇIK", function(b)
	State.WallCheck = not State.WallCheck
	b.Text = "19. Wall Check: " .. (State.WallCheck and "AÇIK" or "KAPALI")
end)

createGlassButton(20, "20. Max Mesafe: FULL", function(b)
	State.DistIndex = (State.DistIndex % #DIST_VALUES) + 1
	local d = DIST_VALUES[State.DistIndex]
	b.Text = "20. Max Mesafe: " .. (d >= 9999 and "FULL" or (tostring(d) .. "m"))
end)

createGlassButton(21, "21. Cam Opaklık: 1", function(b)
	State.GlassIndex = (State.GlassIndex % #GLASS_TRANS) + 1
	MainFrame.BackgroundTransparency = GLASS_TRANS[State.GlassIndex]
	b.Text = "21. Cam Opaklık: " .. tostring(State.GlassIndex)
end)

createGlassButton(22, "22. Tribal Desen: AÇIK", function(b)
	State.ShowTribal = not State.ShowTribal
	TribalFolder.Visible = State.ShowTribal
	b.Text = "22. Tribal Desen: " .. (State.ShowTribal and "AÇIK" or "KAPALI")
end)

createGlassButton(23, "23. Kamera Koruması: AÇIK", function(b)
	State.CamGuard = not State.CamGuard
	b.Text = "23. Kamera Koruması: " .. (State.CamGuard and "AÇIK" or "KAPALI")
end)

createGlassButton(24, "24. Sıfırla", function()
	State.Aimbot = false
	State.ESP = false
	stickyTargetPart, stickyTargetChar, stickyUntil = nil, nil, 0
	clearESP()
	resetCamera()
	updateFOVCircle(false)
	if buttons[1] then
		buttons[1].Text = "1. Aimbot: KAPALI"
		buttons[1].BackgroundColor3 = Color3.fromRGB(35, 55, 82)
	end
	if buttons[13] then
		buttons[13].Text = "13. ESP: KAPALI"
	end
end)

-- 25..34 Yeni 10 Özellik
createGlassButton(25, "25. Wall ESP: AÇIK", function(b)
	State.WallESP = not State.WallESP
	b.Text = "25. Wall ESP: " .. (State.WallESP and "AÇIK" or "KAPALI")
	syncESP(0)
end)

createGlassButton(26, "26. HP Bar: AÇIK", function(b)
	State.HPBar = not State.HPBar
	b.Text = "26. HP Bar: " .. (State.HPBar and "AÇIK" or "KAPALI")
	syncESP(0)
end)

createGlassButton(27, "27. Kilit Noktası: AÇIK", function(b)
	State.LockDot = not State.LockDot
	b.Text = "27. Kilit Noktası: " .. (State.LockDot and "AÇIK" or "KAPALI")
	if not State.LockDot then LockDotFrame.Visible = false end
end)

createGlassButton(28, "28. Sticky FOV: AÇIK", function(b)
	State.StickyFOV = not State.StickyFOV
	b.Text = "28. Sticky FOV: " .. (State.StickyFOV and "AÇIK" or "KAPALI")
end)

createGlassButton(29, "29. Yatay Sapma: 0.00", function(b)
	State.YawIndex = (State.YawIndex % #YAW_BIAS_VALUES) + 1
	b.Text = string.format("29. Yatay Sapma: %.2f", YAW_BIAS_VALUES[State.YawIndex])
end)

createGlassButton(30, "30. Dikey Sapma: 0.00", function(b)
	State.PitchIndex = (State.PitchIndex % #PITCH_OFF_VALUES) + 1
	b.Text = string.format("30. Dikey Sapma: %.2f", PITCH_OFF_VALUES[State.PitchIndex])
end)

createGlassButton(31, "31. Tracer Çıkış: ALT", function(b)
	State.TracerCenter = not State.TracerCenter
	b.Text = "31. Tracer Çıkış: " .. (State.TracerCenter and "ORTA" or "ALT")
end)

createGlassButton(32, "32. Min Mesafe: 0m", function(b)
	State.MinDistIndex = (State.MinDistIndex % #MIN_DIST_VALUES) + 1
	b.Text = string.format("32. Min Mesafe: %dm", MIN_DIST_VALUES[State.MinDistIndex])
end)

createGlassButton(33, "33. Panel Boy: ORTA", function(b)
	State.PanelSizeIndex = (State.PanelSizeIndex % #PANEL_HEIGHTS) + 1
	local labels = { "ORTA", "KISA", "UZUN" }
	b.Text = "33. Panel Boy: " .. labels[State.PanelSizeIndex]
	if not State.Collapsed then
		local h = PANEL_HEIGHTS[State.PanelSizeIndex]
		TweenService:Create(MainFrame, TweenInfo.new(0.15), {
			Size = UDim2.new(0, 268, 0, h),
			Position = UDim2.new(0.5, -134, 0.5, -h / 2),
		}):Play()
	end
end)

createGlassButton(34, "34. FPS Göster: AÇIK", function(b)
	State.ShowFPS = not State.ShowFPS
	b.Text = "34. FPS Göster: " .. (State.ShowFPS and "AÇIK" or "KAPALI")
	syncESP(0)
end)

updateFOVCircle(false)

local cBusy = false
CollapseBtn.MouseButton1Click:Connect(function()
	if cBusy then return end
	cBusy = true
	State.Collapsed = not State.Collapsed
	CollapseBtn.Text = State.Collapsed and "+" or "-"
	ButtonScroll.Visible = not State.Collapsed
	Divider.Visible = not State.Collapsed
	local h = State.Collapsed and COLLAPSED_HEIGHT or PANEL_HEIGHTS[State.PanelSizeIndex]
	TweenService:Create(MainFrame, TweenInfo.new(0.15), {
		Size = UDim2.new(0, 268, 0, h),
		Position = UDim2.new(0.5, -134, 0.5, -h / 2),
	}):Play()
	task.delay(0.12, function() cBusy = false end)
end)

local tBusy = false
local function toggleMenu()
	if tBusy then return end
	tBusy = true
	MainFrame.Visible = not MainFrame.Visible
	ToggleBtn.Text = MainFrame.Visible and "KAPAT" or "MENU"
	task.delay(0.12, function() tBusy = false end)
end
ToggleBtn.MouseButton1Click:Connect(toggleMenu)
ToggleBtn.Activated:Connect(toggleMenu)

local function getTargetPart(char)
	local desired = PARTS[State.PartIndex] or "Head"
	return char:FindFirstChild(desired) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end

local function isValidTarget(cam, plr)
	if plr == LocalPlayer or not plr.Character then return false, nil end
	if State.TeamCheck and plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then return false, nil end
	local hum = plr.Character:FindFirstChildOfClass("Humanoid")
	local part = getTargetPart(plr.Character)
	if not hum or hum.Health <= 0 or not part then return false, nil end

	local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	local worldDist = myRoot and (part.Position - myRoot.Position).Magnitude or (part.Position - cam.CFrame.Position).Magnitude
	local maxDist = DIST_VALUES[State.DistIndex] or 9999
	local minDist = MIN_DIST_VALUES[State.MinDistIndex] or 0
	if worldDist > maxDist or worldDist < minDist then return false, nil end
	if not isVisible(cam, plr.Character, part) then return false, nil end
	return true, part, hum, worldDist
end

local function getClosestTarget(cam)
	local now = os.clock()
	if State.StickyFOV and stickyTargetPart and stickyTargetChar and now < stickyUntil then
		local hum = stickyTargetChar:FindFirstChildOfClass("Humanoid")
		local part = getTargetPart(stickyTargetChar)
		if hum and hum.Health > 0 and part and isVisible(cam, stickyTargetChar, part) then
			return part, stickyTargetChar
		end
	end

	local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
	local fov = FOV_VALUES[State.FOVIndex] or 220
	local best, bestScore, bestChar = nil, math.huge, nil

	for _, plr in ipairs(Players:GetPlayers()) do
		local ok, part, hum, worldDist = isValidTarget(cam, plr)
		if ok and part then
			local pos, onScreen = cam:WorldToViewportPoint(part.Position)
			local screenDist = (Vector2.new(pos.X, pos.Y) - center).Magnitude
			local inFov = (fov >= 9999) or (onScreen and pos.Z > 0 and screenDist <= fov)
			if inFov then
				local score = (PRIORITY_MODES[State.PriorityIndex] == "DÜŞÜK HP") and hum.Health or worldDist
				if score < bestScore then
					bestScore, best, bestChar = score, part, plr.Character
				end
			end
		end
	end

	if best and bestChar then
		stickyTargetPart, stickyTargetChar, stickyUntil = best, bestChar, now + 0.35
	end
	return best, bestChar
end

local function updateLoop(dt)
	pcall(function()
		syncESP(dt or 0.016)
		if not State.Aimbot then
			resetCamera()
			updateFOVCircle(false)
			return
		end
		local myChar = LocalPlayer.Character
		local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
		if not myHum or myHum.Health <= 0 then
			resetCamera()
			updateFOVCircle(false)
			return
		end
		local cam = workspace.CurrentCamera
		if not cam then return end
		local target, targetChar = getClosestTarget(cam)
		if not target then
			resetCamera()
			updateFOVCircle(false)
			return
		end
		resetCamera()
		updateFOVCircle(true)

		local aimPos = target.Position + Vector3.new(0, PITCH_OFF_VALUES[State.PitchIndex] or 0, 0)
		if State.Predict and target.AssemblyLinearVelocity then
			local dist = (aimPos - cam.CFrame.Position).Magnitude
			local leadTime = math.clamp(dist / 320, 0, 0.18)
			aimPos = aimPos + (target.AssemblyLinearVelocity * leadTime)
		end

		updateTracer(cam, aimPos)
		LockDotFrame.Visible = State.LockDot

		if State.TargetTag and targetChar then
			local head = targetChar:FindFirstChild("Head") or target
			LockTag.Adornee = head
			LockTag.Enabled = true
		else
			LockTag.Enabled = false
		end

		local goal = CFrame.lookAt(cam.CFrame.Position, aimPos)
		local yawBias = YAW_BIAS_VALUES[State.YawIndex] or 0
		if yawBias ~= 0 then
			goal = goal * CFrame.Angles(0, yawBias, 0)
		end
		local alpha = State.Snap and 0.85 or State.SmoothValues[State.SmoothIndex]
		cam.CFrame = cam.CFrame:Lerp(goal, alpha)
	end)
end

pcall(function() RunService:UnbindFromRenderStep("GlassTribalAimLock") end)
RunService:BindToRenderStep("GlassTribalAimLock", Enum.RenderPriority.Camera.Value + 200, updateLoop)

Players.PlayerRemoving:Connect(function(plr)
	local entry = espEntries[plr]
	if entry then
		if entry.hl then pcall(function() entry.hl:Destroy() end) end
		if entry.tag then pcall(function() entry.tag:Destroy() end) end
		espEntries[plr] = nil
	end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
	stickyTargetPart, stickyTargetChar, stickyUntil = nil, nil, 0
	resetCamera()
	local hum = char:WaitForChild("Humanoid", 5)
	local cam = workspace.CurrentCamera
	if hum and cam then cam.CameraSubject = hum end
	task.wait(0.25)
	syncESP(0)
end)
