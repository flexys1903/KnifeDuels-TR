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

-- Güvenli getgenv fallback
local env = (type(getgenv) == "function" and getgenv()) or _G

for _, parentService in ipairs({PlayerGui, game:GetService("CoreGui")}) do
	pcall(function()
		local existing = parentService:FindFirstChild("UtkuBrookhavenGUI")
		if existing then existing:Destroy() end
	end)
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UtkuBrookhavenGUI"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999999

local guiParentSet = false
pcall(function()
	if type(gethui) == "function" then
		local hui = gethui()
		if hui then
			ScreenGui.Parent = hui
			guiParentSet = true
		end
	end
end)
if not guiParentSet then
	pcall(function()
		ScreenGui.Parent = game:GetService("CoreGui")
		guiParentSet = true
	end)
end
if not guiParentSet then
	ScreenGui.Parent = PlayerGui
end

-- 14 Tema Paleti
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
	{Name = "Obsidyen Altın", BG = Color3.fromRGB(17, 17, 19), Header = Color3.fromRGB(9, 9, 11), Accent = Color3.fromRGB(255, 215, 115), Soft = Color3.fromRGB(145, 118, 56), Btn = Color3.fromRGB(31, 31, 35), Hover = Color3.fromRGB(46, 46, 52), Text = Color3.fromRGB(255, 250, 238)},
	{Name = "Gündoğumu", BG = Color3.fromRGB(42, 27, 25), Header = Color3.fromRGB(27, 17, 16), Accent = Color3.fromRGB(255, 165, 115), Soft = Color3.fromRGB(175, 102, 70), Btn = Color3.fromRGB(62, 40, 37), Hover = Color3.fromRGB(82, 54, 49), Text = Color3.fromRGB(255, 242, 235)},
	{Name = "Lavanta", BG = Color3.fromRGB(31, 27, 41), Header = Color3.fromRGB(20, 17, 28), Accent = Color3.fromRGB(215, 190, 255), Soft = Color3.fromRGB(128, 108, 168), Btn = Color3.fromRGB(48, 42, 64), Hover = Color3.fromRGB(65, 57, 86), Text = Color3.fromRGB(248, 244, 255)},
	{Name = "Kömür Beyaz", BG = Color3.fromRGB(28, 29, 31), Header = Color3.fromRGB(18, 19, 21), Accent = Color3.fromRGB(245, 246, 248), Soft = Color3.fromRGB(130, 134, 140), Btn = Color3.fromRGB(43, 45, 48), Hover = Color3.fromRGB(58, 61, 65), Text = Color3.fromRGB(255, 255, 255)},
	{Name = "Gece Yarısı", BG = Color3.fromRGB(16, 20, 34), Header = Color3.fromRGB(10, 13, 23), Accent = Color3.fromRGB(95, 240, 215), Soft = Color3.fromRGB(52, 140, 128), Btn = Color3.fromRGB(27, 34, 56), Hover = Color3.fromRGB(38, 48, 78), Text = Color3.fromRGB(228, 252, 248)},
}

local DEFAULT_SIGNATURE_ID = "rbxassetid://18130106154"

local Config = {
	PaletteIndex = 1,
	CustomAccent = {212, 194, 158},
	BGTransparency = 72,
	OverlayTransparency = 44,
	WalkSpeed = 16,
	JumpPower = 50,
	FlySpeed = 65,
	Gravity = math.floor(workspace.Gravity + 0.5),
	FOV = 70,
	LockMovement = false,
	ShiftSprint = true,
	AutoJump = false,
	VoidGuard = true,
	KeybindsEnabled = true,
	SignatureAsset = DEFAULT_SIGNATURE_ID,
	LocalFileName = "ataturk_imza.png",
}

local Theme = {
	BG = Palettes[1].BG, Header = Palettes[1].Header, Accent = Palettes[1].Accent,
	Soft = Palettes[1].Soft, Btn = Palettes[1].Btn, Hover = Palettes[1].Hover, Text = Palettes[1].Text,
	Muted = Color3.fromRGB(175, 170, 160),
	SignatureAsset = Config.SignatureAsset,
}

local ThemedFrames, ThemedHeaders, ThemedButtons, ThemedAccents, ThemedStrokes = {}, {}, {}, {}, {}
local BGImage, BGOverlay, MiniSigImage, WatermarkSigLabel

local function AddCorner(instance, radius)
	local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, radius); c.Parent = instance; return c
end
local function AddStroke(instance, color, thickness, transparency)
	local s = Instance.new("UIStroke"); s.Color = color; s.Thickness = thickness or 1; s.Transparency = transparency or 0.35
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = instance; table.insert(ThemedStrokes, s); return s
end

-- Toast Bildirim
local ToastHolder = Instance.new("Frame"); ToastHolder.Parent = ScreenGui; ToastHolder.AnchorPoint = Vector2.new(1, 1)
ToastHolder.Position = UDim2.new(1, -16, 1, -16); ToastHolder.Size = UDim2.new(0, 275, 0, 180); ToastHolder.BackgroundTransparency = 1; ToastHolder.ZIndex = 120
local ToastLayout = Instance.new("UIListLayout"); ToastLayout.Parent = ToastHolder; ToastLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom; ToastLayout.Padding = UDim.new(0, 6)

local function Notify(msg, duration)
	duration = duration or 2.3
	local card = Instance.new("TextLabel"); card.Parent = ToastHolder; card.Size = UDim2.new(1, 0, 0, 34)
	card.BackgroundColor3 = Theme.Header; card.BackgroundTransparency = 0.12; card.Text = "  " .. tostring(msg)
	card.TextColor3 = Theme.Accent; card.Font = Enum.Font.GothamSemibold; card.TextSize = 11; card.TextXAlignment = Enum.TextXAlignment.Left
	card.TextTruncate = Enum.TextTruncate.AtEnd; card.ZIndex = 121
	AddCorner(card, 8); local s = Instance.new("UIStroke"); s.Color = Theme.Accent; s.Thickness = 1; s.Transparency = 0.55; s.Parent = card
	task.delay(duration, function()
		if card and card.Parent then
			local tw = TweenService:Create(card, TweenInfo.new(0.25), {BackgroundTransparency = 1, TextTransparency = 1})
			tw:Play(); tw.Completed:Wait(); if card and card.Parent then card:Destroy() end
		end
	end)
end

-- Config
local CONFIG_FILE = "UtkuMegaHub_v6.json"
local function SaveConfig()
	if type(writefile) ~= "function" then Notify("Executor writefile desteklemiyor"); return end
	local ok = pcall(function() writefile(CONFIG_FILE, HttpService:JSONEncode(Config)) end)
	Notify(ok and "Ayarlar kaydedildi!" or "Kayıt başarısız")
end
local function LoadConfig()
	if type(isfile) ~= "function" or type(readfile) ~= "function" then return false end
	local ok, raw = pcall(function() if isfile(CONFIG_FILE) then return readfile(CONFIG_FILE) end end)
	if ok and type(raw) == "string" and raw ~= "" then
		local decOk, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
		if decOk and type(decoded) == "table" then
			for k, v in pairs(decoded) do
				if Config[k] ~= nil and type(v) == type(Config[k]) then
					Config[k] = v
				end
			end
			return true
		end
	end
	return false
end
local function CopyToClipboardSafe(text)
	if typeof(text) ~= "string" or text == "" then return false end
	for _, fn in ipairs({setclipboard, toclipboard, set_clipboard, syn and syn.write_clipboard, Clipboard and Clipboard.set}) do
		if type(fn) == "function" and pcall(fn, text) then return true end
	end
	return false
end

local function ApplySignatureAsset(assetStr)
	if typeof(assetStr) ~= "string" or assetStr == "" then return end
	Config.SignatureAsset = assetStr; Theme.SignatureAsset = assetStr
	if BGImage then BGImage.Image = assetStr end
	if MiniSigImage then MiniSigImage.Image = assetStr end
end
local function TryLoadLocalSignature(fileName)
	local clean = string.gsub(tostring(fileName or ""), "^%s*(.-)%s*$", "%1")
	if clean == "" then return false, "Dosya adı boş" end
	if type(isfile) ~= "function" or type(getcustomasset) ~= "function" then return false, "getcustomasset yok" end
	local ok, asset = pcall(function()
		if isfile(clean) then return getcustomasset(clean) end
		if isfile("workspace/" .. clean) then return getcustomasset("workspace/" .. clean) end
		return nil
	end)
	if ok and type(asset) == "string" and asset ~= "" then
		Config.LocalFileName = clean; ApplySignatureAsset(asset); return true, "Yerel resim yüklendi: " .. clean
	end
	return false, "Dosya bulunamadı: " .. clean
end

-- 1. KÜÇÜK MENÜ (ATATÜRK İMZASI)
local ToggleBtn = Instance.new("TextButton"); ToggleBtn.Name = "ToggleBtn"; ToggleBtn.Parent = ScreenGui
ToggleBtn.Position = UDim2.new(0.03, 0, 0.45, 0); ToggleBtn.Size = UDim2.new(0, 114, 0, 48)
ToggleBtn.Font = Enum.Font.GothamBold; ToggleBtn.Text = "MEGA v6.4"; ToggleBtn.TextSize = 12
ToggleBtn.Active = true; ToggleBtn.Draggable = true; ToggleBtn.ClipsDescendants = true; ToggleBtn.ZIndex = 110
AddCorner(ToggleBtn, 10); AddStroke(ToggleBtn, Theme.Accent, 1.2, 0.25)
table.insert(ThemedHeaders, ToggleBtn); table.insert(ThemedAccents, ToggleBtn)

MiniSigImage = Instance.new("ImageLabel"); MiniSigImage.Name = "MiniSignature"; MiniSigImage.Parent = ToggleBtn
MiniSigImage.Size = UDim2.new(1, -6, 1, -6); MiniSigImage.Position = UDim2.new(0, 3, 0, 3); MiniSigImage.BackgroundTransparency = 1
MiniSigImage.Image = Theme.SignatureAsset; MiniSigImage.ImageTransparency = 0.65; MiniSigImage.ScaleType = Enum.ScaleType.Fit; MiniSigImage.ZIndex = 109

-- 2. ANA PENCERE
local MainFrame = Instance.new("Frame"); MainFrame.Name = "MainFrame"; MainFrame.Parent = ScreenGui
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0.78, 0, 0.78, 0)
local sizeClamp = Instance.new("UISizeConstraint"); sizeClamp.MinSize = Vector2.new(360, 260); sizeClamp.MaxSize = Vector2.new(560, 430); sizeClamp.Parent = MainFrame
MainFrame.Active = true; MainFrame.Draggable = true; MainFrame.ClipsDescendants = true; MainFrame.Visible = true; MainFrame.ZIndex = 20
AddCorner(MainFrame, 12); AddStroke(MainFrame, Theme.Accent, 1.2, 0.45); table.insert(ThemedFrames, MainFrame)

BGImage = Instance.new("ImageLabel"); BGImage.Name = "BGSignature"; BGImage.Parent = MainFrame; BGImage.Size = UDim2.new(1, 0, 1, 0)
BGImage.BackgroundTransparency = 1; BGImage.Image = Theme.SignatureAsset; BGImage.ImageTransparency = Config.BGTransparency / 100; BGImage.ScaleType = Enum.ScaleType.Crop; BGImage.ZIndex = 21

WatermarkSigLabel = Instance.new("TextLabel"); WatermarkSigLabel.Parent = MainFrame; WatermarkSigLabel.AnchorPoint = Vector2.new(1, 1)
WatermarkSigLabel.Position = UDim2.new(1, -14, 1, -8); WatermarkSigLabel.Size = UDim2.new(0, 220, 0, 28); WatermarkSigLabel.BackgroundTransparency = 1
WatermarkSigLabel.Text = "K. Atatürk  •  193∞"; WatermarkSigLabel.Font = Enum.Font.GothamBold; WatermarkSigLabel.TextSize = 15; WatermarkSigLabel.TextTransparency = 0.55; WatermarkSigLabel.TextXAlignment = Enum.TextXAlignment.Right; WatermarkSigLabel.ZIndex = 23
table.insert(ThemedAccents, WatermarkSigLabel)

BGOverlay = Instance.new("Frame"); BGOverlay.Name = "BGOverlay"; BGOverlay.Parent = MainFrame; BGOverlay.Size = UDim2.new(1, 0, 1, 0)
BGOverlay.BackgroundTransparency = Config.OverlayTransparency / 100; BGOverlay.BorderSizePixel = 0; BGOverlay.ZIndex = 22

local Header = Instance.new("Frame"); Header.Parent = MainFrame; Header.Size = UDim2.new(1, 0, 0, 42); Header.BorderSizePixel = 0; Header.ZIndex = 24; AddCorner(Header, 12); table.insert(ThemedHeaders, Header)
local HeaderFiller = Instance.new("Frame"); HeaderFiller.Parent = Header; HeaderFiller.Position = UDim2.new(0, 0, 0.5, 0); HeaderFiller.Size = UDim2.new(1, 0, 0.5, 0); HeaderFiller.BorderSizePixel = 0; HeaderFiller.ZIndex = 24; table.insert(ThemedHeaders, HeaderFiller)
local HeaderTitle = Instance.new("TextLabel"); HeaderTitle.Parent = Header; HeaderTitle.Size = UDim2.new(1, -155, 1, 0); HeaderTitle.Position = UDim2.new(0, 14, 0, 0); HeaderTitle.BackgroundTransparency = 1; HeaderTitle.Text = "Brookhaven RP  |  Utku Mega Hub v6.4"; HeaderTitle.Font = Enum.Font.GothamBold; HeaderTitle.TextSize = 13; HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left; HeaderTitle.ZIndex = 25; table.insert(ThemedAccents, HeaderTitle)
local StatusPill = Instance.new("TextLabel"); StatusPill.Parent = Header; StatusPill.Size = UDim2.new(0, 96, 0, 22); StatusPill.Position = UDim2.new(1, -138, 0.5, -11); StatusPill.BackgroundTransparency = 1; StatusPill.Text = "60 FPS | 0ms"; StatusPill.Font = Enum.Font.GothamSemibold; StatusPill.TextSize = 11; StatusPill.ZIndex = 25; table.insert(ThemedAccents, StatusPill)
local CloseBtn = Instance.new("TextButton"); CloseBtn.Parent = Header; CloseBtn.Size = UDim2.new(0, 28, 0, 28); CloseBtn.Position = UDim2.new(1, -36, 0.5, -14); CloseBtn.Text = "×"; CloseBtn.Font = Enum.Font.GothamBold; CloseBtn.TextSize = 18; CloseBtn.BorderSizePixel = 0; CloseBtn.ZIndex = 26; AddCorner(CloseBtn, 7); table.insert(ThemedButtons, CloseBtn)
CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)
ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
	if MainFrame.Visible then
		MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
		MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	end
end)

-- 3. SEKMELER
local TabBar = Instance.new("Frame"); TabBar.Parent = MainFrame; TabBar.BackgroundTransparency = 0.18; TabBar.BorderSizePixel = 0; TabBar.Position = UDim2.new(0, 8, 0, 50); TabBar.Size = UDim2.new(0, 122, 1, -58); TabBar.ZIndex = 24; AddCorner(TabBar, 10); table.insert(ThemedHeaders, TabBar)
local TabScroll = Instance.new("ScrollingFrame"); TabScroll.Parent = TabBar; TabScroll.Size = UDim2.new(1, 0, 1, 0); TabScroll.BackgroundTransparency = 1; TabScroll.BorderSizePixel = 0; TabScroll.CanvasSize = UDim2.new(0, 0, 0, 0); TabScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y; TabScroll.ScrollBarThickness = 2; TabScroll.ZIndex = 25
local TabLayout = Instance.new("UIListLayout"); TabLayout.Parent = TabScroll; TabLayout.Padding = UDim.new(0, 5)
local TabPad = Instance.new("UIPadding"); TabPad.Parent = TabScroll; TabPad.PaddingTop = UDim.new(0, 6); TabPad.PaddingBottom = UDim.new(0, 6); TabPad.PaddingLeft = UDim.new(0, 6); TabPad.PaddingRight = UDim.new(0, 6)

local ContentArea = Instance.new("Frame"); ContentArea.Parent = MainFrame; ContentArea.BackgroundTransparency = 0.25; ContentArea.BorderSizePixel = 0; ContentArea.Position = UDim2.new(0, 138, 0, 50); ContentArea.Size = UDim2.new(1, -146, 1, -58); ContentArea.ZIndex = 24; AddCorner(ContentArea, 10); table.insert(ThemedFrames, ContentArea)

local Tabs, ActiveTabBtn = {}, nil
local function RefreshTabHighlight()
	for _, t in ipairs(Tabs) do
		t.Container.Visible = (t.Button == ActiveTabBtn)
		if t.Button == ActiveTabBtn then t.Button.BackgroundColor3 = Theme.Accent; t.Button.TextColor3 = Theme.Header
		else t.Button.BackgroundColor3 = Theme.Btn; t.Button.TextColor3 = Theme.Text end
	end
end
local function ApplyTheme()
	for _, f in ipairs(ThemedFrames) do if f and f.Parent then f.BackgroundColor3 = Theme.BG end end
	for _, h in ipairs(ThemedHeaders) do if h and h.Parent then h.BackgroundColor3 = Theme.Header end end
	for _, b in ipairs(ThemedButtons) do if b and b.Parent then b.BackgroundColor3 = Theme.Btn; b.TextColor3 = Theme.Accent end end
	for _, lbl in ipairs(ThemedAccents) do if lbl and lbl.Parent then lbl.TextColor3 = Theme.Accent end end
	for _, s in ipairs(ThemedStrokes) do if s and s.Parent then s.Color = Theme.Accent end end
	if BGImage then BGImage.ImageColor3 = Theme.Text end
	if MiniSigImage then MiniSigImage.ImageColor3 = Theme.Accent end
	if BGOverlay then BGOverlay.BackgroundColor3 = Theme.Header end
	RefreshTabHighlight()
end

local function CreateTab(name)
	local TabBtn = Instance.new("TextButton"); TabBtn.Parent = TabScroll; TabBtn.Size = UDim2.new(1, 0, 0, 32); TabBtn.BorderSizePixel = 0; TabBtn.Text = name; TabBtn.Font = Enum.Font.GothamSemibold; TabBtn.TextSize = 11; TabBtn.ZIndex = 26; AddCorner(TabBtn, 7)
	local Container = Instance.new("ScrollingFrame"); Container.Parent = ContentArea; Container.Size = UDim2.new(1, 0, 1, 0); Container.BackgroundTransparency = 1; Container.BorderSizePixel = 0; Container.Visible = false; Container.CanvasSize = UDim2.new(0, 0, 0, 0); Container.AutomaticCanvasSize = Enum.AutomaticSize.Y; Container.ScrollBarThickness = 4; Container.ZIndex = 25
	local UIList = Instance.new("UIListLayout"); UIList.Parent = Container; UIList.Padding = UDim.new(0, 6); UIList.SortOrder = Enum.SortOrder.LayoutOrder
	local Pad = Instance.new("UIPadding"); Pad.Parent = Container; Pad.PaddingTop = UDim.new(0, 8); Pad.PaddingBottom = UDim.new(0, 8); Pad.PaddingLeft = UDim.new(0, 8); Pad.PaddingRight = UDim.new(0, 8)
	TabBtn.MouseButton1Click:Connect(function() ActiveTabBtn = TabBtn; RefreshTabHighlight() end)
	table.insert(Tabs, {Button = TabBtn, Container = Container})
	if #Tabs == 1 then ActiveTabBtn = TabBtn; RefreshTabHighlight() end
	return Container
end

local function CreateButton(parent, text, callback)
	local btn = Instance.new("TextButton"); btn.Parent = parent; btn.Size = UDim2.new(1, 0, 0, 31); btn.BackgroundTransparency = 0.12; btn.BorderSizePixel = 0; btn.Text = text; btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 11; btn.ZIndex = 26; AddCorner(btn, 7); AddStroke(btn, Theme.Accent, 1, 0.78); table.insert(ThemedButtons, btn)
	btn.MouseEnter:Connect(function() btn.BackgroundColor3 = Theme.Hover end)
	btn.MouseLeave:Connect(function() btn.BackgroundColor3 = Theme.Btn end)
	btn.MouseButton1Click:Connect(callback)
	return btn
end

local function CreateInfoLabel(parent, text, height)
	local lbl = Instance.new("TextLabel"); lbl.Parent = parent; lbl.Size = UDim2.new(1, 0, 0, height or 24); lbl.BackgroundTransparency = 1; lbl.Text = text; lbl.TextColor3 = Theme.Muted; lbl.Font = Enum.Font.Gotham; lbl.TextSize = 11; lbl.TextWrapped = true; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.ZIndex = 26; return lbl
end

local function CreateSlider(parent, labelText, minVal, maxVal, defaultVal, onChanged)
	local frame = Instance.new("Frame"); frame.Parent = parent; frame.Size = UDim2.new(1, 0, 0, 42); frame.BackgroundTransparency = 0.2; frame.BorderSizePixel = 0; frame.ZIndex = 26; AddCorner(frame, 7); table.insert(ThemedHeaders, frame)
	local lbl = Instance.new("TextLabel"); lbl.Parent = frame; lbl.Size = UDim2.new(1, -16, 0, 18); lbl.Position = UDim2.new(0, 8, 0, 2); lbl.BackgroundTransparency = 1; lbl.Text = labelText .. ": " .. tostring(defaultVal); lbl.Font = Enum.Font.GothamSemibold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.ZIndex = 27; table.insert(ThemedAccents, lbl)
	local bar = Instance.new("Frame"); bar.Parent = frame; bar.Size = UDim2.new(1, -16, 0, 8); bar.Position = UDim2.new(0, 8, 0, 25); bar.BorderSizePixel = 0; bar.ZIndex = 27; AddCorner(bar, 4); table.insert(ThemedButtons, bar)
	local fill = Instance.new("Frame"); fill.Parent = bar; local initRatio = math.clamp((defaultVal - minVal) / (maxVal - minVal), 0, 1); fill.Size = UDim2.new(initRatio, 0, 1, 0); fill.BorderSizePixel = 0; fill.ZIndex = 28; AddCorner(fill, 4); fill.BackgroundColor3 = Theme.Accent; table.insert(ThemedAccents, fill)
	local dragging = false
	local function updateFromX(x)
		local ratio = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
		local val = math.floor(minVal + (maxVal - minVal) * ratio + 0.5)
		fill.Size = UDim2.new(ratio, 0, 1, 0); lbl.Text = labelText .. ": " .. tostring(val); onChanged(val)
	end
	bar.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true; updateFromX(input.Position.X) end end)
	UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
	UserInputService.InputChanged:Connect(function(input) if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then updateFromX(input.Position.X) end end)
	return {SetValue = function(val) local r = math.clamp((val - minVal) / (maxVal - minVal), 0, 1); fill.Size = UDim2.new(r, 0, 1, 0); lbl.Text = labelText .. ": " .. tostring(val) end}
end

-- SEKMELER
local TargetTab = CreateTab("Oyuncu Seç")
local CloneTab = CreateTab("Avatar Kopyala")
local ToolsTab = CreateTab("İşlemler")
local WorldTab = CreateTab("Araç & Dünya")
local TPTab = CreateTab("Işınlanma")
local HouseTab = CreateTab("Ev / Ban")
local VisualsTab = CreateTab("Visuals")
local ServerTab = CreateTab("Sunucu")
local ThemeTab = CreateTab("Tema")
local ConfigTab = CreateTab("Ayarlar")
local AboutTab = CreateTab("Hakkımda")

local SelectedTarget, SearchQuery = nil, ""
local function GetHRP(p) local c = p and p.Character; return c and c:FindFirstChild("HumanoidRootPart") end
local function GetHumanoid(p) local c = p and p.Character; return c and c:FindFirstChildOfClass("Humanoid") end
local function TryFireRemote(name)
	local rf = ReplicatedStorage:FindFirstChild("Remotes"); local r = rf and rf:FindFirstChild(name)
	if r and r:IsA("RemoteEvent") then pcall(function() r:FireServer() end) end
end

-- ==================== 0. OYUNCU SEÇ ====================
local SelectedLabel = Instance.new("TextLabel"); SelectedLabel.Parent = TargetTab; SelectedLabel.Size = UDim2.new(1, 0, 0, 26); SelectedLabel.BackgroundTransparency = 0.2; SelectedLabel.BorderSizePixel = 0; SelectedLabel.Text = "  Seçilen Oyuncu: Yok"; SelectedLabel.Font = Enum.Font.GothamBold; SelectedLabel.TextSize = 12; SelectedLabel.TextXAlignment = Enum.TextXAlignment.Left; SelectedLabel.ZIndex = 26; AddCorner(SelectedLabel, 7); table.insert(ThemedHeaders, SelectedLabel); table.insert(ThemedAccents, SelectedLabel)
local SearchBox = Instance.new("TextBox"); SearchBox.Parent = TargetTab; SearchBox.Size = UDim2.new(1, 0, 0, 28); SearchBox.BackgroundTransparency = 0.15; SearchBox.BorderSizePixel = 0; SearchBox.PlaceholderText = "Oyuncu ara..."; SearchBox.Text = ""; SearchBox.TextColor3 = Theme.Text; SearchBox.PlaceholderColor3 = Theme.Muted; SearchBox.Font = Enum.Font.Gotham; SearchBox.TextSize = 11; SearchBox.ClearTextOnFocus = false; SearchBox.ZIndex = 26; AddCorner(SearchBox, 7); table.insert(ThemedHeaders, SearchBox)
local PlayersScroll = Instance.new("ScrollingFrame"); PlayersScroll.Parent = TargetTab; PlayersScroll.Size = UDim2.new(1, 0, 0, 165); PlayersScroll.BackgroundTransparency = 0.25; PlayersScroll.BorderSizePixel = 0; PlayersScroll.CanvasSize = UDim2.new(0, 0, 0, 0); PlayersScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y; PlayersScroll.ScrollBarThickness = 3; PlayersScroll.ZIndex = 26; AddCorner(PlayersScroll, 8); table.insert(ThemedHeaders, PlayersScroll)
local PList = Instance.new("UIListLayout"); PList.Parent = PlayersScroll; PList.Padding = UDim.new(0, 4)
local PPad = Instance.new("UIPadding"); PPad.Parent = PlayersScroll; PPad.PaddingTop = UDim.new(0, 6); PPad.PaddingBottom = UDim.new(0, 6); PPad.PaddingLeft = UDim.new(0, 6); PPad.PaddingRight = UDim.new(0, 6)

local function RefreshPlayerList()
	for _, c in ipairs(PlayersScroll:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
	local q = string.lower(SearchQuery)
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local match = (q == "") or string.find(string.lower(plr.Name), q, 1, true) or string.find(string.lower(plr.DisplayName), q, 1, true)
			if match then
				local isSel = (SelectedTarget == plr)
				local pBtn = Instance.new("TextButton"); pBtn.Parent = PlayersScroll; pBtn.Size = UDim2.new(1, 0, 0, 28); pBtn.BackgroundColor3 = isSel and Theme.Accent or Theme.Btn; pBtn.BackgroundTransparency = isSel and 0 or 0.12; pBtn.BorderSizePixel = 0
				local distTxt = ""
				local myH, tH = GetHRP(LocalPlayer), GetHRP(plr)
				if myH and tH then distTxt = " [" .. tostring(math.floor((myH.Position - tH.Position).Magnitude)) .. "m]" end
				pBtn.Text = (isSel and "✓ " or "") .. plr.DisplayName .. " (@" .. plr.Name .. ")" .. distTxt
				pBtn.TextColor3 = isSel and Theme.Header or Theme.Text; pBtn.Font = Enum.Font.GothamSemibold; pBtn.TextSize = 11; pBtn.TextTruncate = Enum.TextTruncate.AtEnd; pBtn.ZIndex = 27; AddCorner(pBtn, 6)
				pBtn.MouseButton1Click:Connect(function() SelectedTarget = plr; SelectedLabel.Text = "  Seçilen Oyuncu: " .. plr.Name; RefreshPlayerList(); Notify("Hedef: " .. plr.Name) end)
			end
		end
	end
end
SearchBox:GetPropertyChangedSignal("Text"):Connect(function() SearchQuery = SearchBox.Text; RefreshPlayerList() end)
CreateButton(TargetTab, "Listeyi Manuel Yenile", RefreshPlayerList); RefreshPlayerList()
Players.PlayerAdded:Connect(RefreshPlayerList)
Players.PlayerRemoving:Connect(function(plr) if SelectedTarget == plr then SelectedTarget = nil; SelectedLabel.Text = "  Seçilen Oyuncu: Yok" end; RefreshPlayerList() end)

-- ==================== 0.5 AVATAR KOPYALA (V9 REMOTE CLONER + R6/R15 JSON) ====================
local CLONE_JSON_PATH = "luex/clone.json"
local CloneState = {
	TargetName = tostring(env.targetName or "tranmyAAmac"),
	SaveJson = (env.saves == true),
	LoadFromJson = (env.loadfiles == true),
	AutoReload = false,
	CachedUserId = nil,
	CachedAppearance = nil,
	CachedDescription = nil,
}

-- V9 RemoteCache & Doğrulamalı Kopyalama Motoru (Bozulmadan Entegre)
local V9_isCopying = false
local V9_lockedTarget = nil
local V9_RemoteCache = {}
local V9_StatusLabel

local function V9_SetStatus(msg)
	if V9_StatusLabel and V9_StatusLabel.Parent then
		V9_StatusLabel.Text = tostring(msg)
	end
end

local function V9_BuildRemoteCache()
	V9_RemoteCache = {}
	for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
		if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
			V9_RemoteCache[obj.Name] = obj
		end
	end
end
V9_BuildRemoteCache()

local function V9_FireAny(name, ...)
	local r = V9_RemoteCache[name]
	if not r then
		V9_BuildRemoteCache()
		r = V9_RemoteCache[name]
	end
	if r then
		if r:IsA("RemoteEvent") then
			r:FireServer(...)
			return true
		elseif r:IsA("RemoteFunction") then
			return r:InvokeServer(...)
		end
	end
	return false
end

local function V9_ExtractId(val)
	if type(val) == "number" then
		return (val > 0 and math.floor(val) == val) and val or nil
	elseif type(val) == "string" then
		local num = string.match(val, "id=(%d+)") or string.match(val, "://(%d+)") or string.match(val, "(%d+)")
		if num and tonumber(num) and tonumber(num) > 1000 then
			return tonumber(num)
		end
	end
	return nil
end

local function V9_EquipUniversal(id, category)
	id = V9_ExtractId(id)
	if not id then return end

	if category == "Body" then
		pcall(function() V9_FireAny("WearBundle", id) end)
		task.wait(0.08)
		pcall(function() V9_FireAny("Wear", id) end)
		task.wait(0.14)
	elseif category == "Face" then
		pcall(function() V9_FireAny("WearFace", id) end)
		task.wait(0.08)
		pcall(function() V9_FireAny("Wear", id) end)
		task.wait(0.08)
		pcall(function() V9_FireAny("ChangeFace", id) end)
		task.wait(0.14)
	elseif category == "Shirt" then
		pcall(function() V9_FireAny("WearShirt", id) end)
		task.wait(0.08)
		pcall(function() V9_FireAny("Wear", id) end)
		task.wait(0.14)
	elseif category == "Pants" then
		pcall(function() V9_FireAny("WearPants", id) end)
		task.wait(0.08)
		pcall(function() V9_FireAny("Wear", id) end)
		task.wait(0.14)
	else
		pcall(function() V9_FireAny("Wear", id) end)
		task.wait(0.08)
		pcall(function() V9_FireAny("WearAccessory", id) end)
		task.wait(0.14)
	end
end

local function V9_GetMyEquippedSet()
	local set = {}
	local myChar = LocalPlayer.Character
	local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
	if not myHum then return set end
	local myDesc = myHum:GetAppliedDescription()

	for _, prop in ipairs({"Head", "Torso", "RightArm", "LeftArm", "RightLeg", "LeftLeg", "Shirt", "Pants", "Face", "GraphicTShirt"}) do
		local v = V9_ExtractId(myDesc[prop])
		if v then set[v] = true end
	end
	for _, prop in ipairs({"HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory", "ShouldersAccessory", "FrontAccessory", "BackAccessory", "WaistAccessory"}) do
		local s = myDesc[prop]
		if s and s ~= "" then
			for x in string.gmatch(s, "([^,]+)") do
				local v = V9_ExtractId(x)
				if v then set[v] = true end
			end
		end
	end
	pcall(function()
		for _, item in ipairs(myDesc:GetAccessories(true)) do
			local v = V9_ExtractId(item.AssetId)
			if v then set[v] = true end
		end
	end)
	return set
end

local function V9_CopyAvatar(target)
	if V9_isCopying then return end
	local char = target and target.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then
		V9_SetStatus("V9 Hata: Karakter yüklenmemiş!")
		Notify("Hedef karakter yüklenmemiş!")
		return
	end

	V9_isCopying = true
	V9_SetStatus("V9 1/7 Eski eşyalar temizleniyor...")

	local desc = hum:GetAppliedDescription()

	-- 1. Temizlik
	pcall(function() V9_FireAny("RemoveAllAssets") end)
	task.wait(0.65)

	-- 2. Vücut Parçaları
	V9_SetStatus("V9 2/7 Sağ/Sol kol ve vücut...")
	local hId = desc.Head or 0
	local tId = desc.Torso or 0
	local raId = desc.RightArm or 0
	local laId = desc.LeftArm or 0
	local rlId = desc.RightLeg or 0
	local llId = desc.LeftLeg or 0

	pcall(function() V9_FireAny("ChangeCharacterBody", {hId, tId, raId, laId, rlId, llId}) end)
	task.wait(0.18)
	pcall(function() V9_FireAny("ChangeCharacterBody", hId, tId, raId, laId, rlId, llId) end)
	task.wait(0.22)

	local bodyPartsList = {hId, tId, raId, laId, rlId, llId}
	for _, pid in ipairs(bodyPartsList) do
		if pid and pid > 0 then
			V9_EquipUniversal(pid, "Body")
		end
	end

	for _, partName in ipairs({"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "RightUpperLeg", "UpperTorso"}) do
		local mp = char:FindFirstChild(partName)
		if mp and mp:IsA("MeshPart") then
			local mId = V9_ExtractId(mp.MeshId)
			if mId then
				pcall(function() V9_FireAny("Wear", mId) end)
				task.wait(0.1)
			end
		end
	end

	-- 3. Ten Rengi ve Vücut Oranları
	V9_SetStatus("V9 3/7 Ten rengi ve oranlar...")
	pcall(function()
		local c = desc.HeadColor
		V9_FireAny("ChangeBodyColor", BrickColor.new(c).Name)
		task.wait(0.12)
		V9_FireAny("ChangeBodyColor", c)
	end)
	task.wait(0.15)

	pcall(function()
		V9_FireAny("UpdateCharacterAppearance", {
			HeightScale = desc.HeightScale,
			WidthScale = desc.WidthScale,
			DepthScale = desc.DepthScale,
			HeadScale = desc.HeadScale,
			BodyTypeScale = desc.BodyTypeScale,
			ProportionScale = desc.ProportionScale
		})
	end)
	task.wait(0.22)

	-- 4. Kıyafetler
	V9_SetStatus("V9 4/7 Kıyafetler...")
	if desc.Shirt and desc.Shirt > 0 then V9_EquipUniversal(desc.Shirt, "Shirt") end
	if desc.Pants and desc.Pants > 0 then V9_EquipUniversal(desc.Pants, "Pants") end
	if desc.GraphicTShirt and desc.GraphicTShirt > 0 then V9_EquipUniversal(desc.GraphicTShirt, "Accessory") end

	-- 5. Yüz ve Yüz Aksesuarları
	V9_SetStatus("V9 5/7 Yüz ve yüz aksesuarları...")
	if desc.Face and desc.Face > 0 then
		V9_EquipUniversal(desc.Face, "Face")
	end

	if desc.FaceAccessory and desc.FaceAccessory ~= "" then
		for idStr in string.gmatch(desc.FaceAccessory, "([^,]+)") do
			V9_EquipUniversal(idStr, "Accessory")
		end
	end

	local head = char:FindFirstChild("Head")
	if head then
		if head:IsA("MeshPart") then
			local headMeshId = V9_ExtractId(head.MeshId)
			if headMeshId then V9_EquipUniversal(headMeshId, "Face") end
		end
		for _, child in ipairs(head:GetDescendants()) do
			if child:IsA("Decal") or child:IsA("Texture") then
				local texId = V9_ExtractId(child.Texture)
				if texId then V9_EquipUniversal(texId, "Face") end
			elseif child:IsA("SpecialMesh") then
				local smId = V9_ExtractId(child.MeshId)
				if smId then V9_EquipUniversal(smId, "Face") end
			end
		end
	end

	-- 6. Animasyonlar
	V9_SetStatus("V9 6/7 Animasyonlar...")
	local animFields = {"WalkAnimation", "RunAnimation", "IdleAnimation", "JumpAnimation", "FallAnimation", "ClimbAnimation", "SwimAnimation"}
	for _, field in ipairs(animFields) do
		local aId = V9_ExtractId(desc[field])
		if aId then
			pcall(function() V9_FireAny("Wear", aId) end)
			task.wait(0.14)
		end
	end

	-- 7. Aksesuarlar ve Doğrulama Döngüsü
	V9_SetStatus("V9 7/7 Aksesuarlar & Doğrulama...")
	local targetItems = {}

	local accFields = {"HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory", "ShouldersAccessory", "FrontAccessory", "BackAccessory", "WaistAccessory"}
	for _, field in ipairs(accFields) do
		local str = desc[field]
		if str and str ~= "" then
			for idStr in string.gmatch(str, "([^,]+)") do
				local id = V9_ExtractId(idStr)
				if id then targetItems[id] = "Accessory" end
			end
		end
	end

	pcall(function()
		for _, item in ipairs(desc:GetAccessories(true)) do
			local id = V9_ExtractId(item.AssetId)
			if id then targetItems[id] = "Accessory" end
		end
	end)

	for _, obj in ipairs(char:GetChildren()) do
		if obj:IsA("Accessory") then
			local nId = V9_ExtractId(obj.Name)
			if nId then targetItems[nId] = "Accessory" end
			for _, attrVal in pairs(obj:GetAttributes()) do
				local aId = V9_ExtractId(attrVal)
				if aId then targetItems[aId] = "Accessory" end
			end
			for _, sub in ipairs(obj:GetDescendants()) do
				if sub:IsA("NumberValue") or sub:IsA("IntValue") or sub:IsA("StringValue") then
					local vId = V9_ExtractId(sub.Value)
					if vId then targetItems[vId] = "Accessory" end
				end
			end
		end
	end

	for id, cat in pairs(targetItems) do
		V9_EquipUniversal(id, cat)
	end

	task.wait(0.35)
	local myNow = V9_GetMyEquippedSet()

	if laId and laId > 0 and not myNow[laId] then
		pcall(function() V9_FireAny("ChangeCharacterBody", {hId, tId, raId, laId, rlId, llId}) end)
		task.wait(0.15)
		V9_EquipUniversal(laId, "Body")
	end
	if raId and raId > 0 and not myNow[raId] then
		V9_EquipUniversal(raId, "Body")
	end
	if desc.Face and desc.Face > 0 and not myNow[desc.Face] then
		V9_EquipUniversal(desc.Face, "Face")
	end

	for id, cat in pairs(targetItems) do
		if not myNow[id] then
			V9_EquipUniversal(id, cat)
		end
	end

	V9_SetStatus("V9 Tamamlandı: " .. target.DisplayName)
	Notify("V9 Avatar kopyalandı: " .. target.DisplayName)
	V9_isCopying = false
end

local function cloneGetUserId(name)
	local id
	local ok = pcall(function() id = Players:GetUserIdFromNameAsync(name) end)
	return ok and id or nil
end
local function cloneGetAppearance(userId)
	local app
	local ok = pcall(function() app = Players:GetCharacterAppearanceAsync(userId) end)
	return ok and app or nil
end
local function cloneGetDescription(userId)
	local desc
	local ok = pcall(function() desc = Players:GetHumanoidDescriptionFromUserId(userId) end)
	return ok and desc or nil
end
local function cloneClearLook(char)
	for _, v in ipairs(char:GetChildren()) do
		if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") or v:IsA("CharacterMesh") then
			v:Destroy()
		end
	end
	local head = char:FindFirstChild("Head")
	if head then
		local face = head:FindFirstChildOfClass("Decal")
		if face then face:Destroy() end
	end
end
local function cloneToInt(v)
	local n = tonumber(v)
	if not n then return nil end
	return math.floor(n)
end
local function cloneSnapshotDescription(desc)
	if not desc then return nil end
	local out = {}
	local intProps = {"Head", "Face", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg", "GraphicTShirt", "Shirt", "Pants"}
	local stringProps = {"HatAccessory", "HairAccessory", "FaceAccessory", "NeckAccessory", "ShouldersAccessory", "FrontAccessory", "BackAccessory", "WaistAccessory"}
	local numberProps = {"BodyTypeScale", "DepthScale", "HeadScale", "HeightScale", "ProportionScale", "WidthScale"}
	for _, prop in ipairs(intProps) do
		local v = cloneToInt(desc[prop]); if v and v > 0 then out[prop] = v end
	end
	for _, prop in ipairs(stringProps) do
		local v = desc[prop]; if type(v) == "string" and v ~= "" then out[prop] = v end
	end
	for _, prop in ipairs(numberProps) do
		local v = tonumber(desc[prop]); if v then out[prop] = v end
	end
	return out
end
local function cloneBuildDescriptionFromSnapshot(snapshot)
	if type(snapshot) ~= "table" then return nil end
	local desc = Instance.new("HumanoidDescription")
	for prop, value in pairs(snapshot) do
		pcall(function() desc[prop] = value end)
	end
	return desc
end
local function cloneSaveJson(userId, desc)
	if type(makefolder) ~= "function" or type(writefile) ~= "function" then
		Notify("Executor makefolder/writefile desteklemiyor")
		return false
	end
	local data = {
		userid = userId,
		target_name = CloneState.TargetName,
		timestamp_unix = os.time(),
		description = cloneSnapshotDescription(desc),
	}
	pcall(function() makefolder("luex") end)
	local ok, encoded = pcall(function() return HttpService:JSONEncode(data) end)
	if not ok then Notify("Clone JSON encode hatası"); return false end
	local okW = pcall(function() writefile(CLONE_JSON_PATH, encoded) end)
	if okW then Notify("Avatar kaydedildi: " .. CLONE_JSON_PATH) end
	return okW
end
local function cloneTryLoadFromJson()
	if type(isfile) ~= "function" or type(readfile) ~= "function" then return nil, nil end
	local okExists, exists = pcall(function() return isfile(CLONE_JSON_PATH) end)
	if not okExists or not exists then return nil, nil end
	local okRead, raw = pcall(function() return readfile(CLONE_JSON_PATH) end)
	if not okRead or type(raw) ~= "string" or raw == "" then return nil, nil end
	local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
	if not okDec or type(data) ~= "table" then return nil, nil end
	local desc = cloneBuildDescriptionFromSnapshot(data.description)
	if not desc then return nil, nil end
	return desc, data
end
local function cloneForceWeld(accessory, char)
	local handle = accessory:FindFirstChild("Handle")
	if not handle then return end
	handle.Anchored = false; handle.CanCollide = false; handle.Massless = true
	for _, v in ipairs(handle:GetChildren()) do
		if v:IsA("Weld") or v:IsA("WeldConstraint") then v:Destroy() end
	end
	local preferred = {
		"HatAttachment", "HairAttachment", "FaceFrontAttachment", "FaceCenterAttachment",
		"NeckAttachment", "BodyFrontAttachment", "BodyBackAttachment",
		"LeftShoulderAttachment", "RightShoulderAttachment",
		"LeftGripAttachment", "RightGripAttachment",
		"WaistFrontAttachment", "WaistBackAttachment", "WaistCenterAttachment",
		"LeftFootAttachment", "RightFootAttachment",
	}
	local accAttachment
	for _, name in ipairs(preferred) do
		local at = handle:FindFirstChild(name)
		if at and at:IsA("Attachment") then accAttachment = at; break end
	end
	if not accAttachment then accAttachment = handle:FindFirstChildWhichIsA("Attachment") end
	if not accAttachment then return end
	local charAttachment
	for _, desc in ipairs(char:GetDescendants()) do
		if desc:IsA("Attachment") and desc.Name == accAttachment.Name then charAttachment = desc; break end
	end
	if not charAttachment then return end
	local targetPart = charAttachment.Parent
	if not targetPart or not targetPart:IsA("BasePart") then return end
	local weld = Instance.new("Weld")
	weld.Name = "AccessoryWeld_Fixed"
	weld.Part0 = targetPart
	weld.Part1 = handle
	weld.C0 = charAttachment.CFrame
	weld.C1 = accAttachment.CFrame
	weld.Parent = handle
end
local function cloneEnsureOnlineData(forceRefresh)
	if not forceRefresh and CloneState.CachedUserId and CloneState.CachedAppearance then return true end
	local uid = cloneGetUserId(CloneState.TargetName)
	if not uid then Notify("Kullanıcı bulunamadı: " .. CloneState.TargetName); return false end
	local app = cloneGetAppearance(uid)
	if not app then Notify("Appearance alınamadı: " .. CloneState.TargetName); return false end
	CloneState.CachedUserId = uid
	CloneState.CachedAppearance = app
	CloneState.CachedDescription = cloneGetDescription(uid)
	if CloneState.SaveJson and CloneState.CachedDescription then
		cloneSaveJson(uid, CloneState.CachedDescription)
	end
	return true
end
local function cloneApplyFromOnline(char, humanoid, forceRefresh)
	if not cloneEnsureOnlineData(forceRefresh) then return false end
	cloneClearLook(char)
	if CloneState.CachedDescription then
		local okDesc = pcall(function() humanoid:ApplyDescription(CloneState.CachedDescription) end)
		if not okDesc then
			pcall(function() humanoid:ApplyDescriptionReset(CloneState.CachedDescription) end)
		end
	end
	for _, v in ipairs(CloneState.CachedAppearance:GetChildren()) do
		if v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") or v:IsA("CharacterMesh") or v.Name == "Animate" then
			v:Clone().Parent = char
		end
	end
	local h1 = CloneState.CachedAppearance:FindFirstChild("Head")
	local h2 = char:FindFirstChild("Head")
	if h1 and h2 then
		local face = h1:FindFirstChildOfClass("Decal")
		if face then face:Clone().Parent = h2 end
	end
	for _, v in ipairs(CloneState.CachedAppearance:GetChildren()) do
		if v:IsA("Accessory") then
			local acc = v:Clone()
			acc.Parent = char
			local h = acc:FindFirstChild("Handle")
			if h then h.Anchored = false; h.CanCollide = false; h.Massless = true end
			task.wait()
			if not acc:FindFirstChildWhichIsA("Weld", true) and not acc:FindFirstChildWhichIsA("WeldConstraint", true) then
				cloneForceWeld(acc, char)
			end
		end
	end
	local rigLabel = (humanoid.RigType == Enum.HumanoidRigType.R15) and "R15" or "R6"
	Notify("Avatar kopyalandı (" .. rigLabel .. "): " .. CloneState.TargetName)
	return true
end
local function cloneApplyFromJson(char, humanoid)
	local jsonDesc, data = cloneTryLoadFromJson()
	if not jsonDesc then
		Notify("Geçerli clone.json bulunamadı")
		return false
	end
	cloneClearLook(char)
	local okApply = pcall(function() humanoid:ApplyDescriptionReset(jsonDesc) end)
	if not okApply then pcall(function() humanoid:ApplyDescription(jsonDesc) end) end
	local rigLabel = (humanoid.RigType == Enum.HumanoidRigType.R15) and "R15" or "R6"
	Notify("JSON avatar yüklendi (" .. rigLabel .. "): " .. ((data and data.target_name) or "unknown"))
	return true
end
local function applyCloneToCharacter(char, forceRefresh)
	local humanoid = char:WaitForChild("Humanoid", 5)
	if not humanoid then return end
	char:WaitForChild("Head", 5)
	task.wait(0.2)
	if CloneState.LoadFromJson and cloneApplyFromJson(char, humanoid) then return end
	cloneApplyFromOnline(char, humanoid, forceRefresh)
end

CreateInfoLabel(CloneTab, "V9 Remote Cloner + R6/R15 Weld Fix + JSON (luex/clone.json)", 28)
V9_StatusLabel = CreateInfoLabel(CloneTab, "V9 Durum: Hedef seç veya kopyala", 20)
local CloneNameBox = Instance.new("TextBox"); CloneNameBox.Parent = CloneTab; CloneNameBox.Size = UDim2.new(1, 0, 0, 28); CloneNameBox.BackgroundTransparency = 0.15; CloneNameBox.BorderSizePixel = 0
CloneNameBox.PlaceholderText = "Hedef Roblox kullanıcı adı..."; CloneNameBox.Text = CloneState.TargetName; CloneNameBox.TextColor3 = Theme.Text; CloneNameBox.PlaceholderColor3 = Theme.Muted; CloneNameBox.Font = Enum.Font.Gotham; CloneNameBox.TextSize = 11; CloneNameBox.ClearTextOnFocus = false; CloneNameBox.ZIndex = 26
AddCorner(CloneNameBox, 7); table.insert(ThemedHeaders, CloneNameBox)

CreateButton(CloneTab, "Seçili Oyuncunun Adını Al", function()
	if SelectedTarget then
		CloneNameBox.Text = SelectedTarget.Name
		CloneState.TargetName = SelectedTarget.Name
		Notify("Avatar hedefi: " .. SelectedTarget.Name)
	else
		Notify("Önce 'Oyuncu Seç' sekmesinden oyuncu seç!")
	end
end)
CreateButton(CloneTab, "V9 ile Kopyala (Seçili Oyuncu / Doğrulamalı)", function()
	local target = SelectedTarget
	if not target then
		local q = string.gsub(CloneNameBox.Text, "^%s*(.-)%s*$", "%1")
		if q ~= "" then target = Players:FindFirstChild(q) end
	end
	if not target then
		Notify("Sunucuda hedef oyuncu bulunamadı!")
		return
	end
	task.spawn(V9_CopyAvatar, target)
end)

local V9LockBtn
V9LockBtn = CreateButton(CloneTab, "V9 Kilit (Doğunca Tekrarla): KAPALI", function()
	if V9_lockedTarget then
		V9_lockedTarget = nil
		V9LockBtn.Text = "V9 Kilit (Doğunca Tekrarla): KAPALI"
		Notify("V9 kilit kaldırıldı")
	elseif SelectedTarget then
		V9_lockedTarget = SelectedTarget
		V9LockBtn.Text = "V9 Kilit (Doğunca Tekrarla): AÇIK (" .. SelectedTarget.Name .. ")"
		Notify("V9 kilitlendi: " .. SelectedTarget.Name)
	else
		Notify("Önce 'Oyuncu Seç' sekmesinden oyuncu seç!")
	end
end)

CreateButton(CloneTab, "V9 Remote Önbelleğini Yenile", function()
	V9_BuildRemoteCache()
	V9_SetStatus("V9 RemoteCache yenilendi")
	Notify("Remote önbelleği yenilendi")
end)
CreateButton(CloneTab, "V9 Orijinal Avatara Dön (Reset)", function()
	V9_lockedTarget = nil
	if V9LockBtn then V9LockBtn.Text = "V9 Kilit (Doğunca Tekrarla): KAPALI" end
	pcall(function() V9_FireAny("ResetCharacterAppearance") end)
	V9_SetStatus("V9 Reset gönderildi")
	Notify("Orijinal avatara dönüş isteği gönderildi")
end)
CreateButton(CloneTab, "Avatarı Kopyala (R6 / R15 Yerel)", function()
	local name = string.gsub(CloneNameBox.Text, "^%s*(.-)%s*$", "%1")
	if name == "" then Notify("Kullanıcı adı gir!"); return end
	CloneState.TargetName = name
	CloneState.LoadFromJson = false
	if LocalPlayer.Character then task.spawn(applyCloneToCharacter, LocalPlayer.Character, true) end
end)
CreateButton(CloneTab, "Avatarı JSON'a Kaydet (luex/clone.json)", function()
	local name = string.gsub(CloneNameBox.Text, "^%s*(.-)%s*$", "%1")
	if name == "" then Notify("Kullanıcı adı gir!"); return end
	CloneState.TargetName = name
	local uid = cloneGetUserId(name)
	if not uid then Notify("Kullanıcı bulunamadı"); return end
	local desc = cloneGetDescription(uid)
	if not desc then Notify("Description alınamadı"); return end
	cloneSaveJson(uid, desc)
end)
CreateButton(CloneTab, "JSON'dan Avatar Yükle", function()
	if LocalPlayer.Character then
		local hum = GetHumanoid(LocalPlayer)
		if hum then cloneApplyFromJson(LocalPlayer.Character, hum) end
	end
end)

local AutoCloneBtn
AutoCloneBtn = CreateButton(CloneTab, "Doğunca Otomatik Uygula: KAPALI", function()
	CloneState.AutoReload = not CloneState.AutoReload
	AutoCloneBtn.Text = "Doğunca Otomatik Uygula: " .. (CloneState.AutoReload and "AÇIK" or "KAPALI")
	if env._cloneAutoReloadConn then
		env._cloneAutoReloadConn:Disconnect()
		env._cloneAutoReloadConn = nil
	end
	if CloneState.AutoReload then
		env._cloneAutoReloadConn = LocalPlayer.CharacterAdded:Connect(function(newChar)
			task.spawn(applyCloneToCharacter, newChar, false)
		end)
		Notify("Otomatik avatar yenileme açıldı")
	else
		Notify("Otomatik avatar yenileme kapandı")
	end
end)

-- ==================== 1. İŞLEMLER ====================
local Viewing, AimLockEnabled, NoclipEnabled, FlyEnabled = false, false, false, false
local InfJumpEnabled, ClickTPEnabled, AntiAFKEnabled = false, false, false
local FollowEnabled, OrbitEnabled, SpinEnabled, StrafeEnabled, FreezeEnabled = false, false, false, false, false
local OrbitAngle, StrafeAngle = 0, 0
local FlyBV, FlyBG
local LastSafeCFrame = nil

local ViewBtn, AimLockBtn, NoclipBtn, FlyBtn, InfJumpBtn, ClickTPBtn, AntiAFKBtn, FollowBtn, OrbitBtn, SpinBtn, StrafeBtn, FreezeBtn, LockMoveBtn, AutoJumpBtn, VoidGuardBtn

local function ResetCamera()
	Viewing = false; AimLockEnabled = false
	local hum = GetHumanoid(LocalPlayer)
	if hum then workspace.CurrentCamera.CameraSubject = hum end
	if ViewBtn then ViewBtn.Text = "Seçilen Oyuncuyu İzle: KAPALI" end
	if AimLockBtn then AimLockBtn.Text = "Kamerayı Hedefe Kilitle: KAPALI" end
end
local function CleanupFly()
	if FlyBV then FlyBV:Destroy(); FlyBV = nil end
	if FlyBG then FlyBG:Destroy(); FlyBG = nil end
	local hum = GetHumanoid(LocalPlayer)
	if hum then hum.PlatformStand = false end
end
local function SetNoclip(state)
	NoclipEnabled = state; TryFireRemote(state and "NoClip" or "UnNoClip")
	if not state and LocalPlayer.Character then
		for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then p.CanCollide = true end end
	end
	if NoclipBtn then NoclipBtn.Text = "Noclip [N]: " .. (state and "AÇIK" or "KAPALI") end
	Notify("Noclip " .. (state and "açıldı" or "kapandı"))
end
local function SetFly(state)
	FlyEnabled = state; TryFireRemote(state and "StartFly" or "StopFly")
	if state then
		local hrp, hum = GetHRP(LocalPlayer), GetHumanoid(LocalPlayer)
		if hrp and hum then
			CleanupFly(); hum.PlatformStand = true
			FlyBV = Instance.new("BodyVelocity"); FlyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5); FlyBV.Velocity = Vector3.zero; FlyBV.Parent = hrp
			FlyBG = Instance.new("BodyGyro"); FlyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5); FlyBG.P = 1e4; FlyBG.CFrame = hrp.CFrame; FlyBG.Parent = hrp
		end
	else CleanupFly() end
	if FlyBtn then FlyBtn.Text = "Fly (Bakış Yönü) [G]: " .. (state and "AÇIK" or "KAPALI") end
	Notify("Fly " .. (state and "açıldı" or "kapandı"))
end

ViewBtn = CreateButton(ToolsTab, "Seçilen Oyuncuyu İzle: KAPALI", function()
	if not Viewing then local tHum = GetHumanoid(SelectedTarget); if tHum then Viewing = true; workspace.CurrentCamera.CameraSubject = tHum; ViewBtn.Text = "Seçilen Oyuncuyu İzle: AÇIK" else Notify("Önce oyuncu seçin!") end
	else ResetCamera() end
end)
AimLockBtn = CreateButton(ToolsTab, "Kamerayı Hedefe Kilitle: KAPALI", function()
	if not SelectedTarget then Notify("Önce oyuncu seçin!"); return end
	AimLockEnabled = not AimLockEnabled; AimLockBtn.Text = "Kamerayı Hedefe Kilitle: " .. (AimLockEnabled and "AÇIK" or "KAPALI")
end)
CreateButton(ToolsTab, "Seçilen Oyuncuya Işınlan", function() local m, t = GetHRP(LocalPlayer), GetHRP(SelectedTarget); if m and t then m.CFrame = t.CFrame * CFrame.new(0, 0, 3); Notify(SelectedTarget.Name .. " yanına ışınlandın") end end)
CreateButton(ToolsTab, "Hedefin Arkasına Geç", function() local m, t = GetHRP(LocalPlayer), GetHRP(SelectedTarget); if m and t then m.CFrame = t.CFrame * CFrame.new(0, 0, -4); Notify("Arkasına geçtin") end end)
CreateButton(ToolsTab, "Hedefin Üstüne Çık", function() local m, t = GetHRP(LocalPlayer), GetHRP(SelectedTarget); if m and t then m.CFrame = t.CFrame * CFrame.new(0, 7, 0); Notify("Üstüne çıktın") end end)
CreateButton(ToolsTab, "Baktığın Yere Işınlan (Crosshair)", function()
	local cam, hrp = workspace.CurrentCamera, GetHRP(LocalPlayer)
	if cam and hrp then
		local params = RaycastParams.new(); params.FilterDescendantsInstances = {LocalPlayer.Character}; params.FilterType = Enum.RaycastFilterType.Exclude
		local res = workspace:Raycast(cam.CFrame.Position, cam.CFrame.LookVector * 220, params)
		hrp.CFrame = CFrame.new(res and (res.Position + Vector3.new(0, 3, 0)) or (cam.CFrame.Position + cam.CFrame.LookVector * 35))
		Notify("Baktığın yere ışınlandın")
	end
end)

NoclipBtn = CreateButton(ToolsTab, "Noclip [N]: KAPALI", function() SetNoclip(not NoclipEnabled) end)
FlyBtn = CreateButton(ToolsTab, "Fly (Bakış Yönü) [G]: KAPALI", function() SetFly(not FlyEnabled) end)
FollowBtn = CreateButton(ToolsTab, "Hedefi Takip Et: KAPALI", function() FollowEnabled = not FollowEnabled; if FollowEnabled then OrbitEnabled = false; OrbitBtn.Text = "Hedef Etrafında Dön: KAPALI" end; FollowBtn.Text = "Hedefi Takip Et: " .. (FollowEnabled and "AÇIK" or "KAPALI") end)
OrbitBtn = CreateButton(ToolsTab, "Hedef Etrafında Dön: KAPALI", function() OrbitEnabled = not OrbitEnabled; if OrbitEnabled then FollowEnabled = false; FollowBtn.Text = "Hedefi Takip Et: KAPALI" end; OrbitBtn.Text = "Hedef Etrafında Dön: " .. (OrbitEnabled and "AÇIK" or "KAPALI") end)
SpinBtn = CreateButton(ToolsTab, "Spinbot: KAPALI", function() SpinEnabled = not SpinEnabled; SpinBtn.Text = "Spinbot: " .. (SpinEnabled and "AÇIK" or "KAPALI") end)
StrafeBtn = CreateButton(ToolsTab, "Yengeç Adım (Strafe): KAPALI", function() StrafeEnabled = not StrafeEnabled; StrafeBtn.Text = "Yengeç Adım (Strafe): " .. (StrafeEnabled and "AÇIK" or "KAPALI") end)
FreezeBtn = CreateButton(ToolsTab, "Karakteri Dondur: KAPALI", function() FreezeEnabled = not FreezeEnabled; local h = GetHRP(LocalPlayer); if h then h.Anchored = FreezeEnabled end; FreezeBtn.Text = "Karakteri Dondur: " .. (FreezeEnabled and "AÇIK" or "KAPALI") end)
AutoJumpBtn = CreateButton(ToolsTab, "Auto Jump: " .. (Config.AutoJump and "AÇIK" or "KAPALI"), function() Config.AutoJump = not Config.AutoJump; AutoJumpBtn.Text = "Auto Jump: " .. (Config.AutoJump and "AÇIK" or "KAPALI") end)
VoidGuardBtn = CreateButton(ToolsTab, "Void Guard (Düşünce Kurtar): " .. (Config.VoidGuard and "AÇIK" or "KAPALI"), function() Config.VoidGuard = not Config.VoidGuard; VoidGuardBtn.Text = "Void Guard (Düşünce Kurtar): " .. (Config.VoidGuard and "AÇIK" or "KAPALI") end)
CreateButton(ToolsTab, "Otur / Kalk (Sit Toggle)", function() local hum = GetHumanoid(LocalPlayer); if hum then hum.Sit = not hum.Sit end end)
CreateButton(ToolsTab, "Ragdoll / Kurtar", function() local hum = GetHumanoid(LocalPlayer); if hum then hum.PlatformStand = false; hum:ChangeState(Enum.HumanoidStateType.GettingUp) end end)
CreateButton(ToolsTab, "Havadan Yere Çek (Dive)", function() local h = GetHRP(LocalPlayer); if h then h.AssemblyLinearVelocity = Vector3.new(0, -140, 0) end end)

CreateSlider(ToolsTab, "WalkSpeed", 16, 120, Config.WalkSpeed, function(v) Config.WalkSpeed = v; local h = GetHumanoid(LocalPlayer); if h then h.WalkSpeed = v end end)
CreateSlider(ToolsTab, "JumpPower", 50, 180, Config.JumpPower, function(v) Config.JumpPower = v; local h = GetHumanoid(LocalPlayer); if h then h.UseJumpPower = true; h.JumpPower = v end end)
CreateSlider(ToolsTab, "Fly Hızı", 15, 180, Config.FlySpeed, function(v) Config.FlySpeed = v end)

LockMoveBtn = CreateButton(ToolsTab, "Hız/Zıplama Kilitle: " .. (Config.LockMovement and "AÇIK" or "KAPALI"), function() Config.LockMovement = not Config.LockMovement; LockMoveBtn.Text = "Hız/Zıplama Kilitle: " .. (Config.LockMovement and "AÇIK" or "KAPALI") end)
InfJumpBtn = CreateButton(ToolsTab, "Infinite Jump: KAPALI", function() InfJumpEnabled = not InfJumpEnabled; InfJumpBtn.Text = "Infinite Jump: " .. (InfJumpEnabled and "AÇIK" or "KAPALI") end)
ClickTPBtn = CreateButton(ToolsTab, "Ctrl+Tık Işınlanma: KAPALI", function() ClickTPEnabled = not ClickTPEnabled; ClickTPBtn.Text = "Ctrl+Tık Işınlanma: " .. (ClickTPEnabled and "AÇIK" or "KAPALI") end)
AntiAFKBtn = CreateButton(ToolsTab, "Anti-AFK: KAPALI", function() AntiAFKEnabled = not AntiAFKEnabled; AntiAFKBtn.Text = "Anti-AFK: " .. (AntiAFKEnabled and "AÇIK" or "KAPALI") end)
CreateButton(ToolsTab, "Karakteri Yeniden Doğur [R]", function() local h = GetHumanoid(LocalPlayer); if h then h.Health = 0 end end)

-- ==================== 1.5 ARAÇ & DÜNYA ====================
local WorldStats = CreateInfoLabel(WorldTab, "Yerçekimi: " .. tostring(Config.Gravity) .. " | Seat Sayısı: -", 30)
CreateSlider(WorldTab, "Yerçekimi (Gravity)", 0, 260, Config.Gravity, function(v) Config.Gravity = v; workspace.Gravity = v end)
CreateButton(WorldTab, "En Yakın Koltuğa Otur (Nearest Seat)", function()
	local hrp = GetHRP(LocalPlayer); if not hrp then return end
	local best, bestDist = nil, math.huge
	for _, obj in ipairs(workspace:GetDescendants()) do
		if (obj:IsA("Seat") or obj:IsA("VehicleSeat")) and obj.Occupant == nil then
			local d = (obj.Position - hrp.Position).Magnitude
			if d < bestDist then bestDist = d; best = obj end
		end
	end
	if best then best:Sit(GetHumanoid(LocalPlayer)); Notify("Koltuğa oturuldu (" .. math.floor(bestDist) .. "m)") else Notify("Boş koltuk bulunamadı") end
end)
CreateButton(WorldTab, "Yakın Araç / Koltuk Say", function()
	local hrp = GetHRP(LocalPlayer); local seats, vehs = 0, 0
	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("Seat") then seats += 1
		elseif obj:IsA("VehicleSeat") then vehs += 1 end
	end
	WorldStats.Text = "Yerçekimi: " .. tostring(workspace.Gravity) .. " | Seat: " .. tostring(seats) .. " | VehicleSeat: " .. tostring(vehs)
	if hrp then Notify("Seat: " .. seats .. " / Araç: " .. vehs) end
end)
CreateButton(WorldTab, "Atmosphere / Sis Temizle", function()
	for _, v in ipairs(Lighting:GetDescendants()) do if v:IsA("Atmosphere") or v:IsA("BlurEffect") then v:Destroy() end end
	Notify("Sis ve bulanıklık temizlendi")
end)
CreateButton(WorldTab, "Sesleri Sustur / Aç (Workspace)", function()
	local muted = 0
	for _, s in ipairs(workspace:GetDescendants()) do if s:IsA("Sound") and s.Playing then s.Volume = 0; muted += 1 end end
	Notify("Susturulan ses: " .. tostring(muted))
end)

UserInputService.JumpRequest:Connect(function() if InfJumpEnabled then local h = GetHumanoid(LocalPlayer); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end end)
LocalPlayer:GetMouse().Button1Down:Connect(function()
	if ClickTPEnabled and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
		local m, h = LocalPlayer:GetMouse(), GetHRP(LocalPlayer)
		if h and m.Hit then h.CFrame = CFrame.new(m.Hit.Position + Vector3.new(0, 3, 0)) end
	end
end)
LocalPlayer.Idled:Connect(function() if AntiAFKEnabled then local vu = game:GetService("VirtualUser"); pcall(function() vu:CaptureController(); vu:ClickButton2(Vector2.new()) end) end end)
RunService.Stepped:Connect(function()
	if NoclipEnabled and LocalPlayer.Character then
		for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
	end
end)
RunService.Heartbeat:Connect(function(dt)
	local hum, hrp, cam = GetHumanoid(LocalPlayer), GetHRP(LocalPlayer), workspace.CurrentCamera
	if hum and hrp then
		if Config.VoidGuard and hrp.Position.Y > -40 and hum.FloorMaterial ~= Enum.Material.Air then LastSafeCFrame = hrp.CFrame end
		if Config.VoidGuard and hrp.Position.Y < -90 and LastSafeCFrame then hrp.CFrame = LastSafeCFrame; Notify("Void Guard kurtardı!") end
		local boost = (Config.ShiftSprint and UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)) and 12 or 0
		if Config.LockMovement or boost > 0 then hum.WalkSpeed = Config.WalkSpeed + boost end
		if Config.LockMovement then hum.UseJumpPower = true; hum.JumpPower = Config.JumpPower end
		if Config.AutoJump and hum.FloorMaterial ~= Enum.Material.Air then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
	if FlyEnabled and hrp and cam and FlyBV and FlyBG then
		local look, right = cam.CFrame.LookVector, cam.CFrame.RightVector
		local moveVec = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveVec += look end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveVec -= look end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveVec += right end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveVec -= right end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveVec += Vector3.yAxis end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then moveVec -= Vector3.yAxis end
		if moveVec.Magnitude == 0 and hum and hum.MoveDirection.Magnitude > 0 then
			local md = hum.MoveDirection
			moveVec = (right * md.X) + (look * (-md.Z))
		end
		FlyBV.Velocity = (moveVec.Magnitude > 0) and (moveVec.Unit * Config.FlySpeed) or Vector3.zero
		FlyBG.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + look)
	end
	if AimLockEnabled and SelectedTarget and cam then local tHRP = GetHRP(SelectedTarget); if tHRP then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, tHRP.Position) end end
	if SpinEnabled and hrp then hrp.CFrame = hrp.CFrame * CFrame.Angles(0, dt * 16, 0) end
	if StrafeEnabled and hrp then StrafeAngle += dt * 5; hrp.CFrame = hrp.CFrame * CFrame.new(math.cos(StrafeAngle) * 0.45, 0, 0) end
	if SelectedTarget and (FollowEnabled or OrbitEnabled) and hrp then
		local tHRP = GetHRP(SelectedTarget)
		if tHRP then
			if FollowEnabled then hrp.CFrame = tHRP.CFrame * CFrame.new(0, 0, 4)
			elseif OrbitEnabled then OrbitAngle += dt * 3.5; local off = Vector3.new(math.cos(OrbitAngle) * 6, 1.5, math.sin(OrbitAngle) * 6); hrp.CFrame = CFrame.lookAt(tHRP.Position + off, tHRP.Position) end
		end
	end
end)
LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.35); if Viewing or AimLockEnabled then ResetCamera() end; if NoclipEnabled then SetNoclip(false) end; if FlyEnabled then SetFly(false) end
	FreezeEnabled = false; local hum = GetHumanoid(LocalPlayer); if hum then hum.WalkSpeed = Config.WalkSpeed; hum.UseJumpPower = true; hum.JumpPower = Config.JumpPower end
	if V9_lockedTarget and V9_lockedTarget.Parent == Players then
		task.wait(0.65)
		task.spawn(V9_CopyAvatar, V9_lockedTarget)
	end
end)

-- ==================== 2. IŞINLANMA ====================
local Locations = {
	{"Merkez / Spawn", Vector3.new(-12, 18, 120)}, {"Karakol / Polis", Vector3.new(-140, 18, 180)}, {"Hastane", Vector3.new(-220, 18, 50)},
	{"Banka", Vector3.new(-30, 18, -100)}, {"Okul", Vector3.new(-330, 18, 200)}, {"Kasa / Gizli Oda", Vector3.new(-50, 20, -110)},
	{"Gökyüzü AFK Noktası", Vector3.new(0, 320, 0)},
}
for _, loc in ipairs(Locations) do local n, p = loc[1], loc[2]; CreateButton(TPTab, n .. "  →  Işınlan", function() local h = GetHRP(LocalPlayer); if h then h.CFrame = CFrame.new(p); Notify(n .. " konumuna ışınlandın") end end) end

-- ==================== 3. EV / BAN ====================
CreateInfoLabel(HouseTab, "Yerel çalışma alanındaki bilinen ban engellerini temizler.", 30)
CreateButton(HouseTab, "Ev Ban Engellerini Temizle", function()
	local removed = 0
	for _, obj in ipairs(workspace:GetDescendants()) do
		local n = string.lower(obj.Name)
		if obj.Name == "BanBlock" or obj.Name == "BanBariyer" or obj.Name == "HouseBan" or string.find(n, "ban") then
			if obj:IsA("BasePart") or obj:IsA("Folder") or obj:IsA("Model") or obj:IsA("BoolValue") or obj:IsA("StringValue") then pcall(function() obj:Destroy(); removed += 1 end) end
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
			local head = plr.Character:FindFirstChild("Head"); if head and head:FindFirstChild("UtkuESP") then head.UtkuESP:Destroy() end
			local hl = plr.Character:FindFirstChild("UtkuHighlight"); if hl then hl:Destroy() end
		end
	end
end
local function UpdateVisualsForPlayer(plr)
	if plr == LocalPlayer or not plr.Character then return end
	local char = plr.Character; local head, tHRP, myHRP = char:FindFirstChild("Head"), char:FindFirstChild("HumanoidRootPart"), GetHRP(LocalPlayer)
	if ESPEnabled and head and tHRP and myHRP then
		local bb = head:FindFirstChild("UtkuESP")
		if not bb then
			bb = Instance.new("BillboardGui"); bb.Name = "UtkuESP"; bb.AlwaysOnTop = true; bb.Size = UDim2.new(0, 150, 0, 28); bb.StudsOffset = Vector3.new(0, 2.2, 0); bb.Parent = head
			local lbl = Instance.new("TextLabel"); lbl.Name = "ESPLabel"; lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1; lbl.TextStrokeTransparency = 0.35; lbl.TextSize = 12; lbl.Font = Enum.Font.GothamBold; lbl.Parent = bb
		end
		local lbl = bb:FindFirstChild("ESPLabel"); if lbl then lbl.Text = plr.Name .. " [" .. tostring(math.floor((myHRP.Position - tHRP.Position).Magnitude)) .. "m]"; lbl.TextColor3 = Theme.Accent end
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
	FullBrightEnabled = not FullBrightEnabled; FBBtn.Text = "FullBright: " .. (FullBrightEnabled and "AÇIK" or "KAPALI")
	Lighting.Brightness = FullBrightEnabled and 2 or SavedLighting.Brightness; Lighting.ClockTime = FullBrightEnabled and 14 or SavedLighting.ClockTime; Lighting.GlobalShadows = FullBrightEnabled and false or SavedLighting.GlobalShadows
end)
CreateButton(VisualsTab, "FPS Boost (Düşük Grafik)", function()
	Lighting.GlobalShadows = false
	for _, v in ipairs(workspace:GetDescendants()) do if v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false end end
	Notify("FPS Boost uygulandı")
end)
CreateButton(VisualsTab, "Lighting Sıfırla", function()
	Lighting.Brightness = SavedLighting.Brightness; Lighting.ClockTime = SavedLighting.ClockTime; Lighting.GlobalShadows = SavedLighting.GlobalShadows
	Notify("Işıklandırma sıfırlandı")
end)
CreateSlider(VisualsTab, "Kamera FOV", 50, 120, Config.FOV, function(v) Config.FOV = v; workspace.CurrentCamera.FieldOfView = v end)
task.spawn(function() while task.wait(0.25) do if ESPEnabled or HighlightEnabled then for _, plr in ipairs(Players:GetPlayers()) do UpdateVisualsForPlayer(plr) end end end end)

-- ==================== 5. SUNUCU ====================
local ServerInfo = CreateInfoLabel(ServerTab, "Oyuncu: 0 | Yakın (50m): 0", 34)
task.spawn(function()
	while task.wait(1) do
		local myHRP = GetHRP(LocalPlayer); local near = 0
		if myHRP then for _, p in ipairs(Players:GetPlayers()) do if p ~= LocalPlayer then local h = GetHRP(p); if h and (h.Position - myHRP.Position).Magnitude <= 50 then near += 1 end end end end
		ServerInfo.Text = "Oyuncu: " .. tostring(#Players:GetPlayers()) .. "/" .. tostring(Players.MaxPlayers) .. " | Yakın (50m): " .. tostring(near)
	end
end)
CreateButton(ServerTab, "JobId Kopyala", function() Notify(CopyToClipboardSafe(tostring(game.JobId)) and "JobId kopyalandı!" or "Pano desteklenmiyor") end)
CreateButton(ServerTab, "PlaceId Kopyala", function() Notify(CopyToClipboardSafe(tostring(game.PlaceId)) and "PlaceId kopyalandı!" or "Pano desteklenmiyor") end)
CreateButton(ServerTab, "Sunucuya Yeniden Gir (Rejoin)", function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
CreateButton(ServerTab, "Başka Sunucuya Geç (Server Hop)", function()
	local ok, body = pcall(function() return game:HttpGet("https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=Asc&limit=100") end)
	if ok and body then
		local data = HttpService:JSONDecode(body)
		for _, srv in ipairs(data.data or {}) do if srv.playing < srv.maxPlayers and srv.id ~= game.JobId then TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, LocalPlayer); return end end
	end
	Notify("Uygun sunucu bulunamadı")
end)

-- ==================== 6. TEMA & İMZA ====================
CreateInfoLabel(ThemeTab, "Yerel resim (örn: ataturk_imza.png):", 22)
local FileBox = Instance.new("TextBox"); FileBox.Parent = ThemeTab; FileBox.Size = UDim2.new(1, 0, 0, 28); FileBox.BackgroundTransparency = 0.15; FileBox.BorderSizePixel = 0; FileBox.Text = tostring(Config.LocalFileName); FileBox.TextColor3 = Theme.Text; FileBox.Font = Enum.Font.Gotham; FileBox.TextSize = 11; FileBox.ClearTextOnFocus = false; FileBox.ZIndex = 26; AddCorner(FileBox, 7); table.insert(ThemedHeaders, FileBox)
CreateButton(ThemeTab, "Yerel Dosyadan Arka Plan Yükle", function() local _, msg = TryLoadLocalSignature(FileBox.Text); Notify(msg) end)

CreateInfoLabel(ThemeTab, "Alternatif: Roblox Asset ID gir:", 20)
local SigBox = Instance.new("TextBox"); SigBox.Parent = ThemeTab; SigBox.Size = UDim2.new(1, 0, 0, 28); SigBox.BackgroundTransparency = 0.15; SigBox.BorderSizePixel = 0; SigBox.Text = tostring(Config.SignatureAsset); SigBox.TextColor3 = Theme.Text; SigBox.Font = Enum.Font.Gotham; SigBox.TextSize = 11; SigBox.ClearTextOnFocus = false; SigBox.ZIndex = 26; AddCorner(SigBox, 7); table.insert(ThemedHeaders, SigBox)
CreateButton(ThemeTab, "İmza ID Uygula", function()
	local raw = string.gsub(SigBox.Text, "^%s*(.-)%s*$", "%1")
	local asset = string.match(raw, "^rbxassetid://") and raw or ("rbxassetid://" .. tostring(string.match(raw, "%d+") or ""))
	if asset ~= "rbxassetid://" then ApplySignatureAsset(asset); Notify("İmza güncellendi") else Notify("Geçerli ID gir") end
end)

local rSlider, gSlider, bSlider
local function ApplyPaletteByIndex(idx)
	local pal = Palettes[idx] or Palettes[1]; Config.PaletteIndex = idx
	Theme.BG, Theme.Header, Theme.Accent, Theme.Soft, Theme.Btn, Theme.Hover, Theme.Text = pal.BG, pal.Header, pal.Accent, pal.Soft, pal.Btn, pal.Hover, pal.Text
	Config.CustomAccent = {math.floor(pal.Accent.R * 255), math.floor(pal.Accent.G * 255), math.floor(pal.Accent.B * 255)}
	ApplyTheme()
	if rSlider then rSlider.SetValue(Config.CustomAccent[1]) end; if gSlider then gSlider.SetValue(Config.CustomAccent[2]) end; if bSlider then bSlider.SetValue(Config.CustomAccent[3]) end
end
for i, pal in ipairs(Palettes) do CreateButton(ThemeTab, "Palet: " .. pal.Name, function() ApplyPaletteByIndex(i); Notify("Tema: " .. pal.Name) end) end

local function syncCustomAccent() Theme.Accent = Color3.fromRGB(Config.CustomAccent[1], Config.CustomAccent[2], Config.CustomAccent[3]); ApplyTheme() end
rSlider = CreateSlider(ThemeTab, "Kırmızı (R)", 0, 255, Config.CustomAccent[1], function(v) Config.CustomAccent[1] = v; syncCustomAccent() end)
gSlider = CreateSlider(ThemeTab, "Yeşil (G)", 0, 255, Config.CustomAccent[2], function(v) Config.CustomAccent[2] = v; syncCustomAccent() end)
bSlider = CreateSlider(ThemeTab, "Mavi (B)", 0, 255, Config.CustomAccent[3], function(v) Config.CustomAccent[3] = v; syncCustomAccent() end)
CreateSlider(ThemeTab, "Arka Plan Şeffaflığı (%)", 0, 100, Config.BGTransparency, function(v) Config.BGTransparency = v; if BGImage then BGImage.ImageTransparency = v / 100 end end)
CreateSlider(ThemeTab, "Karartma Katmanı (%)", 0, 100, Config.OverlayTransparency, function(v) Config.OverlayTransparency = v; if BGOverlay then BGOverlay.BackgroundTransparency = v / 100 end end)

-- ==================== 7. AYARLAR ====================
CreateButton(ConfigTab, "Ayarları Kaydet (JSON)", SaveConfig)
CreateButton(ConfigTab, "Ayarları Yükle (JSON)", function()
	if pcall(LoadConfig) then
		ApplyPaletteByIndex(Config.PaletteIndex); syncCustomAccent()
		if not select(1, TryLoadLocalSignature(Config.LocalFileName)) then ApplySignatureAsset(Config.SignatureAsset) end
		SigBox.Text = Config.SignatureAsset; FileBox.Text = Config.LocalFileName; workspace.Gravity = Config.Gravity; workspace.CurrentCamera.FieldOfView = Config.FOV
		if BGImage then BGImage.ImageTransparency = Config.BGTransparency / 100 end; if BGOverlay then BGOverlay.BackgroundTransparency = Config.OverlayTransparency / 100 end
		Notify("Ayarlar yüklendi!")
	else Notify("Kayıtlı config bulunamadı") end
end)
local KBBtn = CreateButton(ConfigTab, "Kısayol Tuşları: " .. (Config.KeybindsEnabled and "AÇIK" or "KAPALI"), function() Config.KeybindsEnabled = not Config.KeybindsEnabled; KBBtn.Text = "Kısayol Tuşları: " .. (Config.KeybindsEnabled and "AÇIK" or "KAPALI") end)

-- ==================== 8. HAKKIMDA ====================
local AboutCard = Instance.new("Frame"); AboutCard.Parent = AboutTab; AboutCard.Size = UDim2.new(1, 0, 0, 150); AboutCard.BackgroundTransparency = 0.2; AboutCard.BorderSizePixel = 0; AboutCard.ZIndex = 26; AddCorner(AboutCard, 10); table.insert(ThemedHeaders, AboutCard)
local AboutLayout = Instance.new("UIListLayout"); AboutLayout.Parent = AboutCard; AboutLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center; AboutLayout.Padding = UDim.new(0, 10)
local AboutPad = Instance.new("UIPadding"); AboutPad.Parent = AboutCard; AboutPad.PaddingTop = UDim.new(0, 14); AboutPad.PaddingBottom = UDim.new(0, 12); AboutPad.PaddingLeft = UDim.new(0, 12); AboutPad.PaddingRight = UDim.new(0, 12)
local AboutLabel = Instance.new("TextLabel"); AboutLabel.Parent = AboutCard; AboutLabel.Size = UDim2.new(1, 0, 0, 22); AboutLabel.BackgroundTransparency = 1; AboutLabel.Text = "Roblox: AMATOR_TURK  |  1903"; AboutLabel.Font = Enum.Font.GothamBold; AboutLabel.TextSize = 14; AboutLabel.ZIndex = 27; table.insert(ThemedAccents, AboutLabel)
CreateButton(AboutCard, "Instagram: @utku.ss (Kopyala)", function() Notify(CopyToClipboardSafe("https://instagram.com/utku.ss") and "Instagram linki kopyalandı!" or "Pano desteklenmiyor") end)

-- FPS & Ping
local frameCount, elapsed = 0, 0
RunService.RenderStepped:Connect(function(dt)
	frameCount += 1; elapsed += dt
	if elapsed >= 0.5 then
		local fps = math.floor(frameCount / elapsed); local ping = 0
		pcall(function() ping = math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()) end)
		StatusPill.Text = tostring(fps) .. " FPS | " .. tostring(ping) .. "ms"; frameCount, elapsed = 0, 0
	end
end)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.F then MainFrame.Visible = not MainFrame.Visible
	elseif Config.KeybindsEnabled then
		if input.KeyCode == Enum.KeyCode.N then SetNoclip(not NoclipEnabled)
		elseif input.KeyCode == Enum.KeyCode.G then SetFly(not FlyEnabled)
		elseif input.KeyCode == Enum.KeyCode.R then local h = GetHumanoid(LocalPlayer); if h then h.Health = 0 end end
	end
end)

pcall(LoadConfig)
pcall(function()
	ApplyPaletteByIndex(Config.PaletteIndex)
	syncCustomAccent()
	if not select(1, TryLoadLocalSignature(Config.LocalFileName)) then ApplySignatureAsset(Config.SignatureAsset) end
end)
SigBox.Text = Config.SignatureAsset; FileBox.Text = Config.LocalFileName; workspace.CurrentCamera.FieldOfView = Config.FOV
MainFrame.Visible = true
Notify("Utku Mega Hub v6.4 + V9 Cloner hazır!")
