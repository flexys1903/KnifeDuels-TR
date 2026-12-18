-- Roblox Hizmetleri
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Var olan UI varsa temizle
for _, parentService in ipairs({PlayerGui, game:GetService("CoreGui")}) do
	local existing = parentService:FindFirstChild("UtkuBrookhavenGUI")
	if existing then
		existing:Destroy()
	end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UtkuBrookhavenGUI"
ScreenGui.Parent = PlayerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

-- 9 Tema Paleti
local Palettes = {
	{Name = "Bej & Gri", BG = Color3.fromRGB(36, 36, 38), Header = Color3.fromRGB(24, 24, 26), Accent = Color3.fromRGB(212, 194, 158), Soft = Color3.fromRGB(165, 148, 118), Btn = Color3.fromRGB(50, 50, 54), Hover = Color3.fromRGB(64, 64, 69), Text = Color3.fromRGB(245, 240, 232)},
	{Name = "Kartal 1903", BG = Color3.fromRGB(20, 20, 22), Header = Color3.fromRGB(12, 12, 14), Accent = Color3.fromRGB(235, 235, 240), Soft = Color3.fromRGB(120, 120, 128), Btn = Color3.fromRGB(38, 38, 42), Hover = Color3.fromRGB(56, 56, 62), Text = Color3.fromRGB(250, 250, 250)},
	{Name = "Gece Gece", BG = Color3.fromRGB(24, 28, 38), Header = Color3.fromRGB(15, 18, 26), Accent = Color3.fromRGB(130, 190, 255), Soft = Color3.fromRGB(85, 125, 175), Btn = Color3.fromRGB(36, 43, 58), Hover = Color3.fromRGB(48, 58, 78), Text = Color3.fromRGB(232, 240, 252)},
	{Name = "Zümrüt", BG = Color3.fromRGB(22, 34, 30), Header = Color3.fromRGB(14, 22, 19), Accent = Color3.fromRGB(120, 225, 180), Soft = Color3.fromRGB(72, 145, 118), Btn = Color3.fromRGB(34, 52, 46), Hover = Color3.fromRGB(46, 70, 62), Text = Color3.fromRGB(232, 248, 240)},
	{Name = "Kızıl", BG = Color3.fromRGB(38, 24, 26), Header = Color3.fromRGB(24, 15, 16), Accent = Color3.fromRGB(240, 120, 120), Soft = Color3.fromRGB(155, 76, 76), Btn = Color3.fromRGB(56, 36, 39), Hover = Color3.fromRGB(74, 48, 52), Text = Color3.fromRGB(250, 235, 236)},
	{Name = "Siber Mor", BG = Color3.fromRGB(28, 22, 40), Header = Color3.fromRGB(18, 13, 28), Accent = Color3.fromRGB(195, 145, 255), Soft = Color3.fromRGB(120, 82, 175), Btn = Color3.fromRGB(44, 35, 62), Hover = Color3.fromRGB(62, 49, 86), Text = Color3.fromRGB(244, 238, 255)},
	{Name = "Altın Kum", BG = Color3.fromRGB(39, 34, 26), Header = Color3.fromRGB(25, 21, 15), Accent = Color3.fromRGB(245, 200, 110), Soft = Color3.fromRGB(168, 135, 70), Btn = Color3.fromRGB(58, 50, 38), Hover = Color3.fromRGB(76, 65, 49), Text = Color3.fromRGB(255, 248, 230)},
	{Name = "Buz Mavisi", BG = Color3.fromRGB(22, 34, 40), Header = Color3.fromRGB(13, 22, 27), Accent = Color3.fromRGB(125, 225, 245), Soft = Color3.fromRGB(70, 148, 168), Btn = Color3.fromRGB(34, 52, 62), Hover = Color3.fromRGB(46, 70, 84), Text = Color3.fromRGB(232, 250, 255)},
	{Name = "Orman", BG = Color3.fromRGB(26, 33, 24), Header = Color3.fromRGB(16, 21, 15), Accent = Color3.fromRGB(168, 214, 130), Soft = Color3.fromRGB(108, 146, 80), Btn = Color3.fromRGB(40, 51, 37), Hover = Color3.fromRGB(54, 69, 50), Text = Color3.fromRGB(240, 248, 234)},
}

local DEFAULT_SIGNATURE_ID = "rbxassetid://18130106154"

local Config = {
	PaletteIndex = 1,
	CustomAccent = {212, 194, 158},
	BGTransparency = 76,
	OverlayTransparency = 44,
	WalkSpeed = 16,
	JumpPower = 50,
	FlySpeed = 55,
	FOV = 70,
	LockMovement = false,
	ShiftSprint = true,
	KeybindsEnabled = true,
	SignatureAsset = DEFAULT_SIGNATURE_ID,
}

local Theme = {
	BG = Palettes[1].BG,
	Header = Palettes[1].Header,
	Accent = Palettes[1].Accent,
	Soft = Palettes[1].Soft,
	Btn = Palettes[1].Btn,
	Hover = Palettes[1].Hover,
	Text = Palettes[1].Text,
	Muted = Color3.fromRGB(175, 170, 160),
	SignatureAsset = Config.SignatureAsset,
}

local ThemedFrames, ThemedHeaders, ThemedButtons, ThemedAccents, ThemedStrokes = {}, {}, {}, {}, {}
local BGImage, BGOverlay, MiniSigImage

local function AddCorner(instance, radius)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, radius)
	c.Parent = instance
	return c
end

local function AddStroke(instance, color, thickness, transparency)
	local s = Instance.new("UIStroke")
	s.Color = color
	s.Thickness = thickness or 1
	s.Transparency = transparency or 0.35
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	s.Parent = instance
	table.insert(ThemedStrokes, s)
	return s
end

-- Toast Bildirim
local ToastHolder = Instance.new("Frame")
ToastHolder.Parent = ScreenGui
ToastHolder.AnchorPoint = Vector2.new(1, 1)
ToastHolder.Position = UDim2.new(1, -16, 1, -16)
ToastHolder.Size = UDim2.new(0, 265, 0, 180)
ToastHolder.BackgroundTransparency = 1
ToastHolder.ZIndex = 50

local ToastLayout = Instance.new("UIListLayout")
ToastLayout.Parent = ToastHolder
ToastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
ToastLayout.Padding = UDim.new(0, 6)

local function Notify(msg, duration)
	duration = duration or 2.3
	local card = Instance.new("TextLabel")
	card.Parent = ToastHolder
	card.Size = UDim2.new(1, 0, 0, 34)
	card.BackgroundColor3 = Theme.Header
	card.BackgroundTransparency = 0.12
	card.Text = "  " .. tostring(msg)
	card.TextColor3 = Theme.Accent
	card.Font = Enum.Font.GothamSemibold
	card.TextSize = 11
	card.TextXAlignment = Enum.TextXAlignment.Left
	card.TextTruncate = Enum.TextTruncate.AtEnd
	card.ZIndex = 51
	AddCorner(card, 8)
	local s = Instance.new("UIStroke")
	s.Color = Theme.Accent
	s.Thickness = 1
	s.Transparency = 0.55
	s.Parent = card

	task.delay(duration, function()
		if card and card.Parent then
			local tw = TweenService:Create(card, TweenInfo.new(0.25), {BackgroundTransparency = 1, TextTransparency = 1})
			tw:Play()
			tw.Completed:Wait()
			card:Destroy()
		end
	end)
end

-- Config
local CONFIG_FILE = "UtkuMegaHub_v4.json"
local function SaveConfig()
	if type(writefile) ~= "function" then Notify("Executor writefile desteklemiyor"); return end
	local ok = pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(Config)) end)
	Notify(ok and "Ayarlar kaydedildi!" or "Kayıt başarısız")
end

local function LoadConfig()
	if type(isfile) ~= "function" or type(readfile) ~= "function" then return false end
	local ok, raw = pcall(function() if isfile(CONFIG_FILE) then return readfile(CONFIG_FILE) end end)
	if ok and type(raw) == "string" then
		local decOk, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
		if decOk and type(decoded) == "table" then
			for k, v in pairs(decoded) do Config[k] = v end
			return true
		end
	end
	return false
end

local function CopyToClipboardSafe(text)
	if typeof(text) ~= "string" or text == "" then return false end
	local candidates = {setclipboard, toclipboard, set_clipboard, syn and syn.write_clipboard, Clipboard and Clipboard.set}
	for _, fn in ipairs(candidates) do
		if type(fn) == "function" and pcall(fn, text) then return true end
	end
	return false
end

-- 1. KÜÇÜK MENÜ (ATATÜRK İMZASI ARKA PLANLI)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Parent = ScreenGui
ToggleBtn.Position = UDim2.new(0.02, 0, 0.22, 0)
ToggleBtn.Size = UDim2.new(0, 96, 0, 44)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "MEGA v4"
ToggleBtn.TextSize = 12
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.ClipsDescendants = true
AddCorner(ToggleBtn, 10)
AddStroke(ToggleBtn, Theme.Accent, 1.2, 0.25)
table.insert(ThemedHeaders, ToggleBtn)
table.insert(ThemedAccents, ToggleBtn)

MiniSigImage = Instance.new("ImageLabel")
MiniSigImage.Name = "MiniSignature"
MiniSigImage.Parent = ToggleBtn
MiniSigImage.Size = UDim2.new(1, -6, 1, -6)
MiniSigImage.Position = UDim2.new(0, 3, 0, 3)
MiniSigImage.BackgroundTransparency = 1
MiniSigImage.Image = Theme.SignatureAsset
MiniSigImage.ImageTransparency = 0.72
MiniSigImage.ScaleType = Enum.ScaleType.Fit
MiniSigImage.ZIndex = ToggleBtn.ZIndex - 1

-- 2. ANA PENCERE (ATATÜRK İMZASI ARKA PLANLI)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.Position = UDim2.new(0.5, -245, 0.5, -195)
MainFrame.Size = UDim2.new(0, 490, 0, 390)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.ClipsDescendants = true
AddCorner(MainFrame, 12)
AddStroke(MainFrame, Theme.Accent, 1.2, 0.45)
table.insert(ThemedFrames, MainFrame)

BGImage = Instance.new("ImageLabel")
BGImage.Name = "BGSignature"
BGImage.Parent = MainFrame
BGImage.Size = UDim2.new(1, 0, 1, 0)
BGImage.BackgroundTransparency = 1
BGImage.Image = Theme.SignatureAsset
BGImage.ImageTransparency = Config.BGTransparency / 100
BGImage.ScaleType = Enum.ScaleType.Crop
BGImage.ZIndex = 0

BGOverlay = Instance.new("Frame")
BGOverlay.Name = "BGOverlay"
BGOverlay.Parent = MainFrame
BGOverlay.Size = UDim2.new(1, 0, 1, 0)
BGOverlay.BackgroundTransparency = Config.OverlayTransparency / 100
BGOverlay.BorderSizePixel = 0
BGOverlay.ZIndex = 1

local Header = Instance.new("Frame")
Header.Parent = MainFrame
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BorderSizePixel = 0
Header.ZIndex = 2
AddCorner(Header, 12)
table.insert(ThemedHeaders, Header)

local HeaderFiller = Instance.new("Frame")
HeaderFiller.Parent = Header
HeaderFiller.Position = UDim2.new(0, 0, 0.5, 0)
HeaderFiller.Size = UDim2.new(1, 0, 0.5, 0)
HeaderFiller.BorderSizePixel = 0
HeaderFiller.ZIndex = 2
table.insert(ThemedHeaders, HeaderFiller)

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Parent = Header
HeaderTitle.Size = UDim2.new(1, -155, 1, 0)
HeaderTitle.Position = UDim2.new(0, 14, 0, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "Brookhaven RP  |  Utku Mega Hub v4"
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextSize = 14
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.ZIndex = 3
table.insert(ThemedAccents, HeaderTitle)

local StatusPill = Instance.new("TextLabel")
StatusPill.Parent = Header
StatusPill.Size = UDim2.new(0, 96, 0, 22)
StatusPill.Position = UDim2.new(1, -138, 0.5, -11)
StatusPill.BackgroundTransparency = 1
StatusPill.Text = "60 FPS | 0ms"
StatusPill.Font = Enum.Font.GothamSemibold
StatusPill.TextSize = 11
StatusPill.ZIndex = 3
table.insert(ThemedAccents, StatusPill)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Header
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -14)
CloseBtn.Text = "×"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.BorderSizePixel = 0
CloseBtn.ZIndex = 3
AddCorner(CloseBtn, 7)
table.insert(ThemedButtons, CloseBtn)

CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)
ToggleBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

-- 3. SEKMELER
local TabBar = Instance.new("Frame")
TabBar.Parent = MainFrame
TabBar.BackgroundTransparency = 0.18
TabBar.BorderSizePixel = 0
TabBar.Position = UDim2.new(0, 8, 0, 50)
TabBar.Size = UDim2.new(0, 124, 1, -58)
TabBar.ZIndex = 2
AddCorner(TabBar, 10)
table.insert(ThemedHeaders, TabBar)

local TabScroll = Instance.new("ScrollingFrame")
TabScroll.Parent = TabBar
TabScroll.Size = UDim2.new(1, 0, 1, 0)
TabScroll.BackgroundTransparency = 1
TabScroll.BorderSizePixel = 0
TabScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
TabScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
TabScroll.ScrollBarThickness = 2
TabScroll.ZIndex = 3

local TabLayout = Instance.new("UIListLayout")
TabLayout.Parent = TabScroll
TabLayout.Padding = UDim.new(0, 5)

local TabPad = Instance.new("UIPadding")
TabPad.Parent = TabScroll
TabPad.PaddingTop = UDim.new(0, 6)
TabPad.PaddingBottom = UDim.new(0, 6)
TabPad.PaddingLeft = UDim.new(0, 6)
TabPad.PaddingRight = UDim.new(0, 6)

local ContentArea = Instance.new("Frame")
ContentArea.Parent = MainFrame
ContentArea.BackgroundTransparency = 0.25
ContentArea.BorderSizePixel = 0
ContentArea.Position = UDim2.new(0, 140, 0, 50)
ContentArea.Size = UDim2.new(1, -148, 1, -58)
ContentArea.ZIndex = 2
AddCorner(ContentArea, 10)
table.insert(ThemedFrames, ContentArea)

local Tabs, ActiveTabBtn = {}, nil

local function RefreshTabHighlight()
	for _, t in ipairs(Tabs) do
		t.Container.Visible = (t.Button == ActiveTabBtn)
		if t.Button == ActiveTabBtn then
			t.Button.BackgroundColor3 = Theme.Accent
			t.Button.TextColor3 = Theme.Header
		else
			t.Button.BackgroundColor3 = Theme.Btn
			t.Button.TextColor3 = Theme.Text
		end
	end
end

local function ApplySignatureAsset(assetStr)
	Config.SignatureAsset = assetStr
	Theme.SignatureAsset = assetStr
	if BGImage then BGImage.Image = assetStr end
	if MiniSigImage then MiniSigImage.Image = assetStr end
end

local function ApplyTheme()
	for _, f in ipairs(ThemedFrames) do if f and f.Parent then f.BackgroundColor3 = Theme.BG end end
	for _, h in ipairs(ThemedHeaders) do if h and h.Parent then h.BackgroundColor3 = Theme.Header end end
	for _, b in ipairs(ThemedButtons) do
		if b and b.Parent then b.BackgroundColor3 = Theme.Btn; b.TextColor3 = Theme.Accent end
	end
	for _, lbl in ipairs(ThemedAccents) do if lbl and lbl.Parent then lbl.TextColor3 = Theme.Accent end end
	for _, s in ipairs(ThemedStrokes) do if s and s.Parent then s.Color = Theme.Accent end end
	if BGImage then BGImage.ImageColor3 = Theme.Text end
	if MiniSigImage then MiniSigImage.ImageColor3 = Theme.Accent end
	if BGOverlay then BGOverlay.BackgroundColor3 = Theme.Header end
	RefreshTabHighlight()
end

local function CreateTab(name)
	local TabBtn = Instance.new("TextButton")
	TabBtn.Parent = TabScroll
	TabBtn.Size = UDim2.new(1, 0, 0, 34)
	TabBtn.BorderSizePixel = 0
	TabBtn.Text = name
	TabBtn.Font = Enum.Font.GothamSemibold
	TabBtn.TextSize = 12
	TabBtn.ZIndex = 4
	AddCorner(TabBtn, 7)

	local Container = Instance.new("ScrollingFrame")
	Container.Parent = ContentArea
	Container.Size = UDim2.new(1, 0, 1, 0)
	Container.BackgroundTransparency = 1
	Container.BorderSizePixel = 0
	Container.Visible = false
	Container.CanvasSize = UDim2.new(0, 0, 0, 0)
	Container.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Container.ScrollBarThickness = 4
	Container.ZIndex = 3

	local UIList = Instance.new("UIListLayout")
	UIList.Parent = Container
	UIList.Padding = UDim.new(0, 6)
	UIList.SortOrder = Enum.SortOrder.LayoutOrder

	local Pad = Instance.new("UIPadding")
	Pad.Parent = Container
	Pad.PaddingTop = UDim.new(0, 8)
	Pad.PaddingBottom = UDim.new(0, 8)
	Pad.PaddingLeft = UDim.new(0, 8)
	Pad.PaddingRight = UDim.new(0, 8)

	TabBtn.MouseButton1Click:Connect(function() ActiveTabBtn = TabBtn; RefreshTabHighlight() end)
	table.insert(Tabs, {Button = TabBtn, Container = Container})
	if #Tabs == 1 then ActiveTabBtn = TabBtn; RefreshTabHighlight() end
	return Container
end

local function CreateButton(parent, text, callback)
	local btn = Instance.new("TextButton")
	btn.Parent = parent
	btn.Size = UDim2.new(1, 0, 0, 32)
	btn.BackgroundTransparency = 0.12
	btn.BorderSizePixel = 0
	btn.Text = text
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 12
	btn.ZIndex = 4
	AddCorner(btn, 7)
	AddStroke(btn, Theme.Accent, 1, 0.78)
	table.insert(ThemedButtons, btn)
	btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Theme.Hover end)
	btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Theme.Btn end)
	btn.MouseButton1Click:Connect(callback)
	return btn
end

local function CreateInfoLabel(parent, text, height)
	local lbl = Instance.new("TextLabel")
	lbl.Parent = parent
	lbl.Size = UDim2.new(1, 0, 0, height or 24)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = Theme.Muted
	lbl.Font = Enum.Font.Gotham
	lbl.TextSize = 11
	lbl.TextWrapped = true
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 4
	return lbl
end

local function CreateSlider(parent, labelText, minVal, maxVal, defaultVal, onChanged)
	local frame = Instance.new("Frame")
	frame.Parent = parent
	frame.Size = UDim2.new(1, 0, 0, 42)
	frame.BackgroundTransparency = 0.2
	frame.BorderSizePixel = 0
	frame.ZIndex = 4
	AddCorner(frame, 7)
	table.insert(ThemedHeaders, frame)

	local lbl = Instance.new("TextLabel")
	lbl.Parent = frame
	lbl.Size = UDim2.new(1, -16, 0, 18)
	lbl.Position = UDim2.new(0, 8, 0, 2)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText .. ": " .. tostring(defaultVal)
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextSize = 11
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 5
	table.insert(ThemedAccents, lbl)

	local bar = Instance.new("Frame")
	bar.Parent = frame
	bar.Size = UDim2.new(1, -16, 0, 8)
	bar.Position = UDim2.new(0, 8, 0, 25)
	bar.BorderSizePixel = 0
	bar.ZIndex = 5
	AddCorner(bar, 4)
	table.insert(ThemedButtons, bar)

	local fill = Instance.new("Frame")
	fill.Parent = bar
	local initRatio = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1)
	fill.Size = UDim2.new(initRatio, 0, 1, 0)
	fill.BorderSizePixel = 0
	fill.ZIndex = 6
	AddCorner(fill, 4)
	fill.BackgroundColor3 = Theme.Accent
	table.insert(ThemedAccents, fill)

	local dragging = false
	local function updateFromX(x)
		local ratio = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		local val = math.floor(minVal + (maxVal - minVal) * ratio + 0.5)
		fill.Size = UDim2.new(ratio, 0, 1, 0)
		lbl.Text = labelText .. ": " .. tostring(val)
		onChanged(val)
	end

	bar.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true; updateFromX(input.Position.X)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateFromX(input.Position.X)
		end
	end)

	return {
		SetValue = function(val)
			local ratio = math.clamp((val - minVal) / (maxVal - minVal), 0, 1)
			fill.Size = UDim2.new(ratio, 0, 1, 0)
			lbl.Text = labelText .. ": " .. tostring(val)
		end
	}
end

-- SEKMELER
local TargetTab = CreateTab("Oyuncu Seç")
local ToolsTab = CreateTab("İşlemler")
local TPTab = CreateTab("Işınlanma")
local HouseTab = CreateTab("Ev / Ban")
local VisualsTab = CreateTab("Visuals")
local ServerTab = CreateTab("Sunucu")
local ThemeTab = CreateTab("Tema")
local ConfigTab = CreateTab("Ayarlar")
local AboutTab = CreateTab("Hakkımda")

local SelectedTarget, SearchQuery = nil, ""

local function GetHRP(player)
	local char = player and player.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end
local function GetHumanoid(player)
	local char = player and player.Character
	return char and char:FindFirstChildOfClass("Humanoid")
end
local function TryFireRemote(remoteName)
	local rf = ReplicatedStorage:FindFirstChild("Remotes")
	local r = rf and rf:FindFirstChild(remoteName)
	if r and r:IsA("RemoteEvent") then pcall(function() r:FireServer() end) end
end

-- ==================== 0. OYUNCU SEÇ ====================
local SelectedLabel = Instance.new("TextLabel")
SelectedLabel.Parent = TargetTab
SelectedLabel.Size = UDim2.new(1, 0, 0, 26)
SelectedLabel.BackgroundTransparency = 0.2
SelectedLabel.BorderSizePixel = 0
SelectedLabel.Text = "  Seçilen Oyuncu: Yok"
SelectedLabel.Font = Enum.Font.GothamBold
SelectedLabel.TextSize = 12
SelectedLabel.TextXAlignment = Enum.TextXAlignment.Left
SelectedLabel.ZIndex = 4
AddCorner(SelectedLabel, 7)
table.insert(ThemedHeaders, SelectedLabel)
table.insert(ThemedAccents, SelectedLabel)

local SearchBox = Instance.new("TextBox")
SearchBox.Parent = TargetTab
SearchBox.Size = UDim2.new(1, 0, 0, 28)
SearchBox.BackgroundTransparency = 0.15
SearchBox.BorderSizePixel = 0
SearchBox.PlaceholderText = "Oyuncu ara..."
SearchBox.Text = ""
SearchBox.TextColor3 = Theme.Text
SearchBox.PlaceholderColor3 = Theme.Muted
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 11
SearchBox.ClearTextOnFocus = false
SearchBox.ZIndex = 4
AddCorner(SearchBox, 7)
table.insert(ThemedHeaders, SearchBox)

local PlayersScroll = Instance.new("ScrollingFrame")
PlayersScroll.Parent = TargetTab
PlayersScroll.Size = UDim2.new(1, 0, 0, 165)
PlayersScroll.BackgroundTransparency = 0.25
PlayersScroll.BorderSizePixel = 0
PlayersScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayersScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
PlayersScroll.ScrollBarThickness = 3
PlayersScroll.ZIndex = 4
AddCorner(PlayersScroll, 8)
table.insert(ThemedHeaders, PlayersScroll)

local PList = Instance.new("UIListLayout"); PList.Parent = PlayersScroll; PList.Padding = UDim.new(0, 4)
local PPad = Instance.new("UIPadding"); PPad.Parent = PlayersScroll
PPad.PaddingTop = UDim.new(0, 6); PPad.PaddingBottom = UDim.new(0, 6); PPad.PaddingLeft = UDim.new(0, 6); PPad.PaddingRight = UDim.new(0, 6)

local function RefreshPlayerList()
	for _, c in ipairs(PlayersScroll:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
	local q = string.lower(SearchQuery)
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local match = (q == "") or string.find(string.lower(plr.Name), q, 1, true) or string.find(string.lower(plr.DisplayName), q, 1, true)
			if match then
				local isSel = (SelectedTarget == plr)
				local pBtn = Instance.new("TextButton")
				pBtn.Parent = PlayersScroll
				pBtn.Size = UDim2.new(1, 0, 0, 28)
				pBtn.BackgroundColor3 = isSel and Theme.Accent or Theme.Btn
				pBtn.BackgroundTransparency = isSel and 0 or 0.12
				pBtn.BorderSizePixel = 0
				pBtn.Text = (isSel and "✓ " or "") .. plr.DisplayName .. " (@" .. plr.Name .. ")"
				pBtn.TextColor3 = isSel and Theme.Header or Theme.Text
				pBtn.Font = Enum.Font.GothamSemibold
				pBtn.TextSize = 11
				pBtn.TextTruncate = Enum.TextTruncate.AtEnd
				pBtn.ZIndex = 5
				AddCorner(pBtn, 6)
				pBtn.MouseButton1Click:Connect(function()
					SelectedTarget = plr
					SelectedLabel.Text = "  Seçilen Oyuncu: " .. plr.Name
					RefreshPlayerList()
					Notify("Hedef: " .. plr.Name)
				end)
			end
		end
	end
end
SearchBox:GetPropertyChangedSignal("Text"):Connect(function() SearchQuery = SearchBox.Text; RefreshPlayerList() end)
CreateButton(TargetTab, "Listeyi Manuel Yenile", RefreshPlayerList)
RefreshPlayerList()
Players.PlayerAdded:Connect(RefreshPlayerList)
Players.PlayerRemoving:Connect(function(plr)
	if SelectedTarget == plr then SelectedTarget = nil; SelectedLabel.Text = "  Seçilen Oyuncu: Yok" end
	RefreshPlayerList()
end)

-- ==================== 1. İŞLEMLER (GERÇEK FLY & NOCLIP) ====================
local Viewing, NoclipEnabled, FlyEnabled = false, false, false
local InfJumpEnabled, ClickTPEnabled, AntiAFKEnabled = false, false, false
local FollowEnabled, OrbitEnabled, SpinEnabled, FreezeEnabled = false, false, false, false
local OrbitAngle = 0
local FlyBV, FlyBG

local ViewBtn, NoclipBtn, FlyBtn, InfJumpBtn, ClickTPBtn, AntiAFKBtn, FollowBtn, OrbitBtn, SpinBtn, FreezeBtn, LockMoveBtn

local function ResetCamera()
	Viewing = false
	local hum = GetHumanoid(LocalPlayer)
	if hum then workspace.CurrentCamera.CameraSubject = hum end
	if ViewBtn then ViewBtn.Text = "Seçilen Oyuncuyu İzle: KAPALI" end
end

local function CleanupFly()
	if FlyBV then FlyBV:Destroy(); FlyBV = nil end
	if FlyBG then FlyBG:Destroy(); FlyBG = nil end
	local hum = GetHumanoid(LocalPlayer)
	if hum then hum.PlatformStand = false end
end

local function SetNoclip(state)
	NoclipEnabled = state
	TryFireRemote(state and "NoClip" or "UnNoClip")
	if not state then
		local char = LocalPlayer.Character
		if char then
			for _, p in ipairs(char:GetDescendants()) do
				if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then p.CanCollide = true end
			end
		end
	end
	if NoclipBtn then NoclipBtn.Text = "Noclip [N]: " .. (state and "AÇIK" or "KAPALI") end
	Notify("Noclip " .. (state and "açıldı" or "kapandı"))
end

local function SetFly(state)
	FlyEnabled = state
	TryFireRemote(state and "StartFly" or "StopFly")
	if state then
		local hrp = GetHRP(LocalPlayer)
		local hum = GetHumanoid(LocalPlayer)
		if hrp and hum then
			CleanupFly()
			hum.PlatformStand = true
			FlyBV = Instance.new("BodyVelocity")
			FlyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
			FlyBV.Velocity = Vector3.zero
			FlyBV.Parent = hrp

			FlyBG = Instance.new("BodyGyro")
			FlyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
			FlyBG.P = 1e4
			FlyBG.CFrame = hrp.CFrame
			FlyBG.Parent = hrp
		end
	else
		CleanupFly()
	end
	if FlyBtn then FlyBtn.Text = "Fly [G]: " .. (state and "AÇIK" or "KAPALI") end
	Notify("Fly " .. (state and "açıldı" or "kapandı"))
end

ViewBtn = CreateButton(ToolsTab, "Seçilen Oyuncuyu İzle: KAPALI", function()
	if not Viewing then
		local tHum = GetHumanoid(SelectedTarget)
		if tHum then Viewing = true; workspace.CurrentCamera.CameraSubject = tHum; ViewBtn.Text = "Seçilen Oyuncuyu İzle: AÇIK"
		else Notify("Önce oyuncu seçin!") end
	else ResetCamera() end
end)

CreateButton(ToolsTab, "Seçilen Oyuncuya Işınlan", function()
	local myHRP, tHRP = GetHRP(LocalPlayer), GetHRP(SelectedTarget)
	if myHRP and tHRP then myHRP.CFrame = tHRP.CFrame * CFrame.new(0, 0, 3); Notify(SelectedTarget.Name .. " yanına ışınlandın") end
end)

NoclipBtn = CreateButton(ToolsTab, "Noclip [N]: KAPALI", function() SetNoclip(not NoclipEnabled) end)
FlyBtn = CreateButton(ToolsTab, "Fly [G]: KAPALI", function() SetFly(not FlyEnabled) end)

FollowBtn = CreateButton(ToolsTab, "Hedefi Takip Et: KAPALI", function()
	FollowEnabled = not FollowEnabled
	if FollowEnabled then OrbitEnabled = false; OrbitBtn.Text = "Hedef Etrafında Dön: KAPALI" end
	FollowBtn.Text = "Hedefi Takip Et: " .. (FollowEnabled and "AÇIK" or "KAPALI")
end)

OrbitBtn = CreateButton(ToolsTab, "Hedef Etrafında Dön: KAPALI", function()
	OrbitEnabled = not OrbitEnabled
	if OrbitEnabled then FollowEnabled = false; FollowBtn.Text = "Hedefi Takip Et: KAPALI" end
	OrbitBtn.Text = "Hedef Etrafında Dön: " .. (OrbitEnabled and "AÇIK" or "KAPALI")
end)

SpinBtn = CreateButton(ToolsTab, "Spinbot: KAPALI", function()
	SpinEnabled = not SpinEnabled
	SpinBtn.Text = "Spinbot: " .. (SpinEnabled and "AÇIK" or "KAPALI")
end)

FreezeBtn = CreateButton(ToolsTab, "Karakteri Dondur: KAPALI", function()
	FreezeEnabled = not FreezeEnabled
	local hrp = GetHRP(LocalPlayer)
	if hrp then hrp.Anchored = FreezeEnabled end
	FreezeBtn.Text = "Karakteri Dondur: " .. (FreezeEnabled and "AÇIK" or "KAPALI")
end)

CreateButton(ToolsTab, "Otur / Kalk (Sit Toggle)", function()
	local hum = GetHumanoid(LocalPlayer)
	if hum then hum.Sit = not hum.Sit end
end)

CreateSlider(ToolsTab, "WalkSpeed", 16, 120, Config.WalkSpeed, function(v)
	Config.WalkSpeed = v
	local hum = GetHumanoid(LocalPlayer)
	if hum then hum.WalkSpeed = v end
end)

CreateSlider(ToolsTab, "JumpPower", 50, 180, Config.JumpPower, function(v)
	Config.JumpPower = v
	local hum = GetHumanoid(LocalPlayer)
	if hum then hum.UseJumpPower = true; hum.JumpPower = v end
end)

CreateSlider(ToolsTab, "Fly Hızı", 15, 160, Config.FlySpeed, function(v) Config.FlySpeed = v end)

LockMoveBtn = CreateButton(ToolsTab, "Hız/Zıplama Kilitle: " .. (Config.LockMovement and "AÇIK" or "KAPALI"), function()
	Config.LockMovement = not Config.LockMovement
	LockMoveBtn.Text = "Hız/Zıplama Kilitle: " .. (Config.LockMovement and "AÇIK" or "KAPALI")
end)

InfJumpBtn = CreateButton(ToolsTab, "Infinite Jump: KAPALI", function()
	InfJumpEnabled = not InfJumpEnabled
	InfJumpBtn.Text = "Infinite Jump: " .. (InfJumpEnabled and "AÇIK" or "KAPALI")
end)

ClickTPBtn = CreateButton(ToolsTab, "Ctrl+Tık Işınlanma: KAPALI", function()
	ClickTPEnabled = not ClickTPEnabled
	ClickTPBtn.Text = "Ctrl+Tık Işınlanma: " .. (ClickTPEnabled and "AÇIK" or "KAPALI")
end)

AntiAFKBtn = CreateButton(ToolsTab, "Anti-AFK: KAPALI", function()
	AntiAFKEnabled = not AntiAFKEnabled
	AntiAFKBtn.Text = "Anti-AFK: " .. (AntiAFKEnabled and "AÇIK" or "KAPALI")
end)

CreateButton(ToolsTab, "Karakteri Yeniden Doğur [R]", function()
	local hum = GetHumanoid(LocalPlayer)
	if hum then hum.Health = 0 end
end)

UserInputService.JumpRequest:Connect(function()
	if InfJumpEnabled then
		local hum = GetHumanoid(LocalPlayer)
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

LocalPlayer:GetMouse().Button1Down:Connect(function()
	if ClickTPEnabled and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
		local mouse = LocalPlayer:GetMouse()
		local hrp = GetHRP(LocalPlayer)
		if hrp and mouse.Hit then hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)) end
	end
end)

LocalPlayer.Idled:Connect(function()
	if AntiAFKEnabled then
		local vu = game:GetService("VirtualUser")
		pcall(function() vu:CaptureController(); vu:ClickButton2(Vector2.new()) end)
	end
end)

RunService.Stepped:Connect(function()
	if NoclipEnabled and LocalPlayer.Character then
		for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
			if p:IsA("BasePart") then p.CanCollide = false end
		end
	end
end)

RunService.Heartbeat:Connect(function(dt)
	local hum = GetHumanoid(LocalPlayer)
	local hrp = GetHRP(LocalPlayer)
	local cam = workspace.CurrentCamera

	if hum then
		local sprintBoost = (Config.ShiftSprint and UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)) and 12 or 0
		local targetSpeed = Config.WalkSpeed + sprintBoost
		if Config.LockMovement or sprintBoost > 0 then
			if hum.WalkSpeed ~= targetSpeed then hum.WalkSpeed = targetSpeed end
		end
		if Config.LockMovement and hum.JumpPower ~= Config.JumpPower then
			hum.UseJumpPower = true; hum.JumpPower = Config.JumpPower
		end
	end

	if FlyEnabled and hrp and cam and FlyBV and FlyBG then
		local moveDir = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir += cam.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir -= cam.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir += cam.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir -= cam.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDir += Vector3.yAxis end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir -= Vector3.yAxis end
		if hum and hum.MoveDirection.Magnitude > 0 and moveDir.Magnitude == 0 then
			moveDir = Vector3.new(hum.MoveDirection.X, 0, hum.MoveDirection.Z)
		end
		FlyBV.Velocity = (moveDir.Magnitude > 0) and (moveDir.Unit * Config.FlySpeed) or Vector3.zero
		FlyBG.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + cam.CFrame.LookVector)
	end

	if SpinEnabled and hrp then
		hrp.CFrame = hrp.CFrame * CFrame.Angles(0, dt * 16, 0)
	end

	if SelectedTarget and (FollowEnabled or OrbitEnabled) and hrp then
		local tHRP = GetHRP(SelectedTarget)
		if tHRP then
			if FollowEnabled then hrp.CFrame = tHRP.CFrame * CFrame.new(0, 0, 4)
			elseif OrbitEnabled then
				OrbitAngle += dt * 3.5
				local off = Vector3.new(math.cos(OrbitAngle) * 6, 1.5, math.sin(OrbitAngle) * 6)
				hrp.CFrame = CFrame.lookAt(tHRP.Position + off, tHRP.Position)
			end
		end
	end
end)

LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.35)
	if Viewing then ResetCamera() end
	if NoclipEnabled then SetNoclip(false) end
	if FlyEnabled then SetFly(false) end
	FreezeEnabled = false
	local hum = GetHumanoid(LocalPlayer)
	if hum then hum.WalkSpeed = Config.WalkSpeed; hum.UseJumpPower = true; hum.JumpPower = Config.JumpPower end
end)

-- ==================== 2. IŞINLANMA ====================
local Locations = {
	{"Merkez / Spawn", Vector3.new(-12, 18, 120)},
	{"Karakol / Polis", Vector3.new(-140, 18, 180)},
	{"Hastane", Vector3.new(-220, 18, 50)},
	{"Banka", Vector3.new(-30, 18, -100)},
	{"Okul", Vector3.new(-330, 18, 200)},
	{"Kasa / Gizli Oda", Vector3.new(-50, 20, -110)},
	{"Gökyüzü AFK Noktası", Vector3.new(0, 320, 0)},
}
for _, loc in ipairs(Locations) do
	local name, pos = loc[1], loc[2]
	CreateButton(TPTab, name .. "  →  Işınlan", function()
		local hrp = GetHRP(LocalPlayer)
		if hrp then hrp.CFrame = CFrame.new(pos); Notify(name .. " konumuna ışınlandın") end
	end)
end

-- ==================== 3. EV / BAN ====================
CreateInfoLabel(HouseTab, "Yerel çalışma alanındaki bilinen ban engellerini temizler.", 30)
CreateButton(HouseTab, "Ev Ban Engellerini Temizle", function()
	local removed = 0
	for _, obj in ipairs(workspace:GetDescendants()) do
		local n = string.lower(obj.Name)
		if obj.Name == "BanBlock" or obj.Name == "BanBariyer" or obj.Name == "HouseBan" or string.find(n, "ban") then
			if obj:IsA("BasePart") or obj:IsA("Folder") or obj:IsA("Model") or obj:IsA("BoolValue") or obj:IsA("StringValue") then
				pcall(function() obj:Destroy(); removed += 1 end)
			end
		end
	end
	Notify("Temizlenen ban nesnesi: " .. tostring(removed))
end)

-- ==================== 4. VISUALS ====================
local ESPEnabled, HighlightEnabled, FullBrightEnabled = false, false, false
local ESPBtn, HLBtn, FBBtn
local SavedLighting = {Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, GlobalShadows = Lighting.GlobalShadows}

local function ClearVisuals()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr.Character then
			local head = plr.Character:FindFirstChild("Head")
			if head and head:FindFirstChild("UtkuESP") then head.UtkuESP:Destroy() end
			local hl = plr.Character:FindFirstChild("UtkuHighlight")
			if hl then hl:Destroy() end
		end
	end
end

local function UpdateVisualsForPlayer(plr)
	if plr == LocalPlayer or not plr.Character then return end
	local char = plr.Character
	local head, tHRP, myHRP = char:FindFirstChild("Head"), char:FindFirstChild("HumanoidRootPart"), GetHRP(LocalPlayer)
	if ESPEnabled and head and tHRP and myHRP then
		local bb = head:FindFirstChild("UtkuESP")
		if not bb then
			bb = Instance.new("BillboardGui"); bb.Name = "UtkuESP"; bb.AlwaysOnTop = true; bb.Size = UDim2.new(0, 150, 0, 28); bb.StudsOffset = Vector3.new(0, 2.2, 0); bb.Parent = head
			local lbl = Instance.new("TextLabel"); lbl.Name = "ESPLabel"; lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1; lbl.TextStrokeTransparency = 0.35; lbl.TextSize = 12; lbl.Font = Enum.Font.GothamBold; lbl.Parent = bb
		end
		local dist = math.floor((myHRP.Position - tHRP.Position).Magnitude)
		local lbl = bb:FindFirstChild("ESPLabel")
		if lbl then lbl.Text = plr.Name .. " [" .. tostring(dist) .. "m]"; lbl.TextColor3 = Theme.Accent end
	end
	if HighlightEnabled then
		local hl = char:FindFirstChild("UtkuHighlight")
		if not hl then hl = Instance.new("Highlight"); hl.Name = "UtkuHighlight"; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent = char end
		hl.FillColor = Theme.Accent; hl.OutlineColor = Theme.Text; hl.FillTransparency = 0.65
	end
end

ESPBtn = CreateButton(VisualsTab, "Oyuncu ESP: KAPALI", function() ESPEnabled = not ESPEnabled; ESPBtn.Text = "Oyuncu ESP: " .. (ESPEnabled and "AÇIK" or "KAPALI"); if not ESPEnabled then ClearVisuals() end end)
HLBtn = CreateButton(VisualsTab, "Highlight (Chams): KAPALI", function() HighlightEnabled = not HighlightEnabled; HLBtn.Text = "Highlight (Chams): " .. (HighlightEnabled and "AÇIK" or "KAPALI"); if not HighlightEnabled then ClearVisuals() end end)
FBBtn = CreateButton(VisualsTab, "FullBright: KAPALI", function()
	FullBrightEnabled = not FullBrightEnabled
	FBBtn.Text = "FullBright: " .. (FullBrightEnabled and "AÇIK" or "KAPALI")
	Lighting.Brightness = FullBrightEnabled and 2 or SavedLighting.Brightness
	Lighting.ClockTime = FullBrightEnabled and 14 or SavedLighting.ClockTime
	Lighting.GlobalShadows = FullBrightEnabled and false or SavedLighting.GlobalShadows
end)
CreateButton(VisualsTab, "FPS Boost (Düşük Grafik)", function()
	Lighting.GlobalShadows = false
	for _, v in ipairs(workspace:GetDescendants()) do
		if v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end
	end
	Notify("FPS Boost uygulandı")
end)
CreateSlider(VisualsTab, "Kamera FOV", 50, 120, Config.FOV, function(v) Config.FOV = v; workspace.CurrentCamera.FieldOfView = v end)

task.spawn(function()
	while task.wait(0.25) do
		if ESPEnabled or HighlightEnabled then
			for _, plr in ipairs(Players:GetPlayers()) do UpdateVisualsForPlayer(plr) end
		end
	end
end)

-- ==================== 5. SUNUCU ====================
local ServerInfo = CreateInfoLabel(ServerTab, "Oyuncu: 0 | Yakın (50m): 0", 34)
task.spawn(function()
	while task.wait(1) do
		local myHRP = GetHRP(LocalPlayer)
		local near = 0
		if myHRP then
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LocalPlayer then
					local h = GetHRP(p)
					if h and (h.Position - myHRP.Position).Magnitude <= 50 then near += 1 end
				end
			end
		end
		ServerInfo.Text = "Oyuncu: " .. tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers) .. " | Yakın (50m): " .. tostring(near)
	end
end)
CreateButton(ServerTab, "JobId Kopyala", function() Notify(CopyToClipboardSafe(tostring(game.JobId)) and "JobId kopyalandı!" or "Pano desteklenmiyor") end)
CreateButton(ServerTab, "Sunucuya Yeniden Gir (Rejoin)", function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
CreateButton(ServerTab, "Başka Sunucuya Geç (Server Hop)", function()
	local ok, body = pcall(function() return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100") end)
	if ok and body then
		local data = HttpService:JSONDecode(body)
		for _, srv in ipairs(data.data or {}) do
			if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then
				TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, LocalPlayer); return
			end
		end
	end
	Notify("Uygun sunucu bulunamadı")
end)

-- ==================== 6. TEMA & İMZA ====================
CreateInfoLabel(ThemeTab, "Atatürk İmzası Asset ID (Küçük + Ana Menü):", 22)
local SigBox = Instance.new("TextBox")
SigBox.Parent = ThemeTab; SigBox.Size = UDim2.new(1, 0, 0, 28); SigBox.BackgroundTransparency = 0.15; SigBox.BorderSizePixel = 0
SigBox.Text = tostring(Config.SignatureAsset); SigBox.TextColor3 = Theme.Text; SigBox.Font = Enum.Font.Gotham; SigBox.TextSize = 11; SigBox.ClearTextOnFocus = false; SigBox.ZIndex = 4
AddCorner(SigBox, 7); table.insert(ThemedHeaders, SigBox)

CreateButton(ThemeTab, "İmza ID Uygula", function()
	local raw = string.gsub(SigBox.Text, "^%s*(.-)%s*$", "%1")
	local asset = string.match(raw, "^rbxassetid://") and raw or ("rbxassetid://" .. tostring(string.match(raw, "%d+") or ""))
	if asset ~= "rbxassetid://" then ApplySignatureAsset(asset); Notify("İmza güncellendi") else Notify("Geçerli ID gir") end
end)

local rSlider, gSlider, bSlider
local function ApplyPaletteByIndex(idx)
	local pal = Palettes[idx] or Palettes[1]
	Config.PaletteIndex = idx
	Theme.BG, Theme.Header, Theme.Accent, Theme.Soft, Theme.Btn, Theme.Hover, Theme.Text = pal.BG, pal.Header, pal.Accent, pal.Soft, pal.Btn, pal.Hover, pal.Text
	Config.CustomAccent = {math.floor(pal.Accent.R * 255), math.floor(pal.Accent.G * 255), math.floor(pal.Accent.B * 255)}
	ApplyTheme()
	if rSlider then rSlider.SetValue(Config.CustomAccent[1]) end
	if gSlider then gSlider.SetValue(Config.CustomAccent[2]) end
	if bSlider then bSlider.SetValue(Config.CustomAccent[3]) end
end

for i, pal in ipairs(Palettes) do
	CreateButton(ThemeTab, "Palet: " .. pal.Name, function() ApplyPaletteByIndex(i); Notify("Tema: " .. pal.Name) end)
end

local function syncCustomAccent() Theme.Accent = Color3.fromRGB(Config.CustomAccent[1], Config.CustomAccent[2], Config.CustomAccent[3]); ApplyTheme() end
rSlider = CreateSlider(ThemeTab, "Kırmızı (R)", 0, 255, Config.CustomAccent[1], function(v) Config.CustomAccent[1] = v; syncCustomAccent() end)
gSlider = CreateSlider(ThemeTab, "Yeşil (G)", 0, 255, Config.CustomAccent[2], function(v) Config.CustomAccent[2] = v; syncCustomAccent() end)
bSlider = CreateSlider(ThemeTab, "Mavi (B)", 0, 255, Config.CustomAccent[3], function(v) Config.CustomAccent[3] = v; syncCustomAccent() end)
CreateSlider(ThemeTab, "Arka Plan Şeffaflığı (%)", 0, 100, Config.BGTransparency, function(v) Config.BGTransparency = v; if BGImage then BGImage.ImageTransparency = v / 100 end end)
CreateSlider(ThemeTab, "Karartma Katmanı (%)", 0, 100, Config.OverlayTransparency, function(v) Config.OverlayTransparency = v; if BGOverlay then BGOverlay.BackgroundTransparency = v / 100 end end)

-- ==================== 7. AYARLAR ====================
CreateButton(ConfigTab, "Ayarları Kaydet (JSON)", SaveConfig)
CreateButton(ConfigTab, "Ayarları Yükle (JSON)", function()
	if LoadConfig() then
		ApplyPaletteByIndex(Config.PaletteIndex); syncCustomAccent(); ApplySignatureAsset(Config.SignatureAsset); SigBox.Text = Config.SignatureAsset
		if BGImage then BGImage.ImageTransparency = Config.BGTransparency / 100 end
		if BGOverlay then BGOverlay.BackgroundTransparency = Config.OverlayTransparency / 100 end
		workspace.CurrentCamera.FieldOfView = Config.FOV
		Notify("Ayarlar yüklendi!")
	else Notify("Kayıtlı config bulunamadı") end
end)
local KBBtn = CreateButton(ConfigTab, "Kısayol Tuşları: " .. (Config.KeybindsEnabled and "AÇIK" or "KAPALI"), function()
	Config.KeybindsEnabled = not Config.KeybindsEnabled; KBBtn.Text = "Kısayol Tuşları: " .. (Config.KeybindsEnabled and "AÇIK" or "KAPALI")
end)

-- ==================== 8. HAKKIMDA ====================
local AboutCard = Instance.new("Frame"); AboutCard.Parent = AboutTab; AboutCard.Size = UDim2.new(1, 0, 0, 150); AboutCard.BackgroundTransparency = 0.2; AboutCard.BorderSizePixel = 0; AboutCard.ZIndex = 4; AddCorner(AboutCard, 10); table.insert(ThemedHeaders, AboutCard)
local AboutLayout = Instance.new("UIListLayout"); AboutLayout.Parent = AboutCard; AboutLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center; AboutLayout.Padding = UDim.new(0, 10)
local AboutPad = Instance.new("UIPadding"); AboutPad.Parent = AboutCard; AboutPad.PaddingTop = UDim.new(0, 14); AboutPad.PaddingBottom = UDim.new(0, 12); AboutPad.PaddingLeft = UDim.new(0, 12); AboutPad.PaddingRight = UDim.new(0, 12)
local AboutLabel = Instance.new("TextLabel"); AboutLabel.Parent = AboutCard; AboutLabel.Size = UDim2.new(1, 0, 0, 22); AboutLabel.BackgroundTransparency = 1; AboutLabel.Text = "Roblox: AMATOR_TURK  |  1903"; AboutLabel.Font = Enum.Font.GothamBold; AboutLabel.TextSize = 14; AboutLabel.ZIndex = 5; table.insert(ThemedAccents, AboutLabel)
CreateButton(AboutCard, "Instagram: @utku.ss (Kopyala)", function() Notify(CopyToClipboardSafe("https://instagram.com/utku.ss") and "Instagram linki kopyalandı!" or "Pano desteklenmiyor") end)

-- FPS & Ping
local frameCount, elapsed = 0, 0
RunService.RenderStepped:Connect(function(dt)
	frameCount += 1; elapsed += dt
	if elapsed >= 0.5 then
		local fps = math.floor(frameCount / elapsed)
		local ping = 0
		pcall(function() ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()) end)
		StatusPill.Text = tostring(fps) .. " FPS | " .. tostring(ping) .. "ms"
		frameCount, elapsed = 0, 0
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.F then MainFrame.Visible = not MainFrame.Visible
	elseif Config.KeybindsEnabled then
		if input.KeyCode == Enum.KeyCode.N then SetNoclip(not NoclipEnabled)
		elseif input.KeyCode == Enum.KeyCode.G then SetFly(not FlyEnabled)
		elseif input.KeyCode == Enum.KeyCode.R then local hum = GetHumanoid(LocalPlayer); if hum then hum.Health = 0 end end
	end
end)

LoadConfig()
ApplyPaletteByIndex(Config.PaletteIndex)
syncCustomAccent()
ApplySignatureAsset(Config.SignatureAsset)
SigBox.Text = Config.SignatureAsset
workspace.CurrentCamera.FieldOfView = Config.FOV
Notify("Utku Mega Hub v4 hazır!")
