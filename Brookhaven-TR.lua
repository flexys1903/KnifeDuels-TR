-- Roblox Hizmetleri
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- Var olan UI varsa temizle
for _, parentService in ipairs({PlayerGui, game:GetService("CoreGui")}) do
	local existing = parentService:FindFirstChild("UtkuBrookhavenGUI")
	if existing then
		existing:Destroy()
	end
end

-- ScreenGui Oluşturma
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UtkuBrookhavenGUI"
ScreenGui.Parent = PlayerGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

-- Renk Paleti (Gri & Bej - Utku Özel Tasarım)
local BG_COLOR = Color3.fromRGB(36, 36, 38)
local HEADER_COLOR = Color3.fromRGB(24, 24, 26)
local BEIGE_ACCENT = Color3.fromRGB(212, 194, 158)
local BEIGE_SOFT = Color3.fromRGB(165, 148, 118)
local BTN_COLOR = Color3.fromRGB(50, 50, 54)
local BTN_HOVER = Color3.fromRGB(64, 64, 69)
local TEXT_COLOR = Color3.fromRGB(245, 240, 232)
local MUTED_TEXT = Color3.fromRGB(175, 170, 160)

local function AddCorner(instance, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = instance
	return corner
end

local function AddStroke(instance, color, thickness, transparency)
	local stroke = Instance.new("UIStroke")
	stroke.Color = color
	stroke.Thickness = thickness or 1
	stroke.Transparency = transparency or 0.35
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = instance
	return stroke
end

-- 1. YÜZEN AÇ/KAPAT BUTONU (MOBİL & PC)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Parent = ScreenGui
ToggleBtn.BackgroundColor3 = HEADER_COLOR
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Position = UDim2.new(0.02, 0, 0.22, 0)
ToggleBtn.Size = UDim2.new(0, 62, 0, 38)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "MENU"
ToggleBtn.TextColor3 = BEIGE_ACCENT
ToggleBtn.TextSize = 13
ToggleBtn.Active = true
ToggleBtn.Draggable = true
AddCorner(ToggleBtn, 10)
AddStroke(ToggleBtn, BEIGE_ACCENT, 1.2, 0.3)

-- 2. ANA PENCERE (MAIN FRAME)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = BG_COLOR
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -205, 0.5, -170)
MainFrame.Size = UDim2.new(0, 410, 0, 340)
MainFrame.Active = true
MainFrame.Draggable = true
AddCorner(MainFrame, 12)
AddStroke(MainFrame, BEIGE_ACCENT, 1.2, 0.45)

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Parent = MainFrame
Header.BackgroundColor3 = HEADER_COLOR
Header.BorderSizePixel = 0
Header.Size = UDim2.new(1, 0, 0, 42)
AddCorner(Header, 12)

local HeaderFiller = Instance.new("Frame")
HeaderFiller.Parent = Header
HeaderFiller.BackgroundColor3 = HEADER_COLOR
HeaderFiller.BorderSizePixel = 0
HeaderFiller.Position = UDim2.new(0, 0, 0.5, 0)
HeaderFiller.Size = UDim2.new(1, 0, 0.5, 0)

local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Parent = Header
HeaderTitle.Size = UDim2.new(1, -50, 1, 0)
HeaderTitle.Position = UDim2.new(0, 14, 0, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "Brookhaven RP  |  Utku Mega Hub"
HeaderTitle.TextColor3 = BEIGE_ACCENT
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextSize = 14
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Header
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -14)
CloseBtn.BackgroundColor3 = BTN_COLOR
CloseBtn.Text = "×"
CloseBtn.TextColor3 = TEXT_COLOR
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
AddCorner(CloseBtn, 7)

CloseBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
end)

ToggleBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- 3. SEKMELER SİSTEMİ
local TabBar = Instance.new("Frame")
TabBar.Parent = MainFrame
TabBar.BackgroundColor3 = HEADER_COLOR
TabBar.BorderSizePixel = 0
TabBar.Position = UDim2.new(0, 8, 0, 50)
TabBar.Size = UDim2.new(0, 112, 1, -58)
AddCorner(TabBar, 10)

local TabListLayout = Instance.new("UIListLayout")
TabListLayout.Parent = TabBar
TabListLayout.Padding = UDim.new(0, 5)

local TabPadding = Instance.new("UIPadding")
TabPadding.Parent = TabBar
TabPadding.PaddingTop = UDim.new(0, 6)
TabPadding.PaddingBottom = UDim.new(0, 6)
TabPadding.PaddingLeft = UDim.new(0, 6)
TabPadding.PaddingRight = UDim.new(0, 6)

local ContentArea = Instance.new("Frame")
ContentArea.Parent = MainFrame
ContentArea.BackgroundColor3 = Color3.fromRGB(43, 43, 46)
ContentArea.BorderSizePixel = 0
ContentArea.Position = UDim2.new(0, 128, 0, 50)
ContentArea.Size = UDim2.new(1, -136, 1, -58)
AddCorner(ContentArea, 10)

local Tabs = {}

local function CreateTab(name)
	local TabBtn = Instance.new("TextButton")
	TabBtn.Parent = TabBar
	TabBtn.Size = UDim2.new(1, 0, 0, 34)
	TabBtn.BackgroundColor3 = BTN_COLOR
	TabBtn.BorderSizePixel = 0
	TabBtn.Text = name
	TabBtn.TextColor3 = TEXT_COLOR
	TabBtn.Font = Enum.Font.GothamSemibold
	TabBtn.TextSize = 12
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
	Container.ScrollBarImageColor3 = BEIGE_SOFT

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

	TabBtn.MouseButton1Click:Connect(function()
		for _, t in ipairs(Tabs) do
			t.Container.Visible = false
			t.Button.BackgroundColor3 = BTN_COLOR
			t.Button.TextColor3 = TEXT_COLOR
		end
		Container.Visible = true
		TabBtn.BackgroundColor3 = BEIGE_ACCENT
		TabBtn.TextColor3 = HEADER_COLOR
	end)

	table.insert(Tabs, {Button = TabBtn, Container = Container})

	if #Tabs == 1 then
		Container.Visible = true
		TabBtn.BackgroundColor3 = BEIGE_ACCENT
		TabBtn.TextColor3 = HEADER_COLOR
	end

	return Container
end

local function CreateButton(parent, text, callback)
	local btn = Instance.new("TextButton")
	btn.Parent = parent
	btn.Size = UDim2.new(1, 0, 0, 32)
	btn.BackgroundColor3 = BTN_COLOR
	btn.BorderSizePixel = 0
	btn.Text = text
	btn.TextColor3 = BEIGE_ACCENT
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 12
	AddCorner(btn, 7)
	AddStroke(btn, BEIGE_ACCENT, 1, 0.78)

	btn.MouseEnter:Connect(function()
		btn.BackgroundColor3 = BTN_HOVER
	end)
	btn.MouseLeave:Connect(function()
		btn.BackgroundColor3 = BTN_COLOR
	end)
	btn.MouseButton1Click:Connect(callback)
	return btn
end

local function CreateInfoLabel(parent, text, height)
	local lbl = Instance.new("TextLabel")
	lbl.Parent = parent
	lbl.Size = UDim2.new(1, 0, 0, height or 24)
	lbl.BackgroundTransparency = 1
	lbl.Text = text
	lbl.TextColor3 = MUTED_TEXT
	lbl.Font = Enum.Font.Gotham
	lbl.TextSize = 11
	lbl.TextWrapped = true
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	return lbl
end

-- SEKMELERİ OLUŞTUR
local TargetTab = CreateTab("Oyuncu Seç")
local ToolsTab = CreateTab("İşlemler")
local TPTab = CreateTab("Işınlanma")
local HouseTab = CreateTab("Ev / Ban")
local VisualsTab = CreateTab("Visuals")
local AboutTab = CreateTab("Hakkımda")

local SelectedTarget = nil
local SavedOwnAppearance = nil
local HasCopiedAvatar = false

local function GetHRP(player)
	local char = player and player.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetHumanoid(player)
	local char = player and player.Character
	return char and char:FindFirstChildOfClass("Humanoid")
end

local function CaptureCharacterSnapshot(char)
	if not char then return nil end

	local snapshot = {
		Accessories = {},
		ShirtTemplate = nil,
		PantsTemplate = nil,
		BodyColors = nil,
	}

	local shirt = char:FindFirstChildOfClass("Shirt")
	if shirt then
		snapshot.ShirtTemplate = shirt.ShirtTemplate
	end

	local pants = char:FindFirstChildOfClass("Pants")
	if pants then
		snapshot.PantsTemplate = pants.PantsTemplate
	end

	local bodyColors = char:FindFirstChildOfClass("BodyColors")
	if bodyColors then
		snapshot.BodyColors = bodyColors:Clone()
	end

	for _, item in ipairs(char:GetChildren()) do
		if item:IsA("Accessory") then
			table.insert(snapshot.Accessories, item:Clone())
		end
	end

	return snapshot
end

local function CaptureOwnAppearance()
	local char = LocalPlayer.Character
	if char then
		SavedOwnAppearance = CaptureCharacterSnapshot(char)
	end
end

local function ApplyAppearanceSnapshot(char, snapshot)
	if not char or not snapshot then return false end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end

	-- Mevcut aksesuarları temizle
	for _, item in ipairs(char:GetChildren()) do
		if item:IsA("Accessory") then
			pcall(function() item:Destroy() end)
		end
	end

	-- Shirt uygula
	local shirt = char:FindFirstChildOfClass("Shirt")
	if snapshot.ShirtTemplate and snapshot.ShirtTemplate ~= "" then
		if not shirt then
			shirt = Instance.new("Shirt")
			shirt.Parent = char
		end
		shirt.ShirtTemplate = snapshot.ShirtTemplate
	elseif shirt then
		shirt:Destroy()
	end

	-- Pants uygula
	local pants = char:FindFirstChildOfClass("Pants")
	if snapshot.PantsTemplate and snapshot.PantsTemplate ~= "" then
		if not pants then
			pants = Instance.new("Pants")
			pants.Parent = char
		end
		pants.PantsTemplate = snapshot.PantsTemplate
	elseif pants then
		pants:Destroy()
	end

	-- BodyColors uygula
	local oldBC = char:FindFirstChildOfClass("BodyColors")
	if oldBC then
		oldBC:Destroy()
	end
	if snapshot.BodyColors then
		local okBC, bcClone = pcall(function()
			return snapshot.BodyColors:Clone()
		end)
		if okBC and bcClone then
			bcClone.Parent = char
		end
	end

	-- Aksesuarları Humanoid:AddAccessory ile ekle
	for _, acc in ipairs(snapshot.Accessories) do
		pcall(function()
			local accClone = acc:Clone()
			if accClone and accClone:IsA("Accessory") then
				hum:AddAccessory(accClone)
			end
		end)
	end

	return true
end

task.spawn(function()
	task.wait(0.5)
	CaptureOwnAppearance()
end)

-- ==================== 0. OYUNCU SEÇME SEKMESİ ====================
local SelectedLabel = Instance.new("TextLabel")
SelectedLabel.Parent = TargetTab
SelectedLabel.Size = UDim2.new(1, 0, 0, 26)
SelectedLabel.BackgroundColor3 = HEADER_COLOR
SelectedLabel.BorderSizePixel = 0
SelectedLabel.Text = "  Seçilen Oyuncu: Yok"
SelectedLabel.TextColor3 = BEIGE_ACCENT
SelectedLabel.Font = Enum.Font.GothamBold
SelectedLabel.TextSize = 12
SelectedLabel.TextXAlignment = Enum.TextXAlignment.Left
AddCorner(SelectedLabel, 7)

local PlayersScroll = Instance.new("ScrollingFrame")
PlayersScroll.Parent = TargetTab
PlayersScroll.Size = UDim2.new(1, 0, 0, 175)
PlayersScroll.BackgroundColor3 = HEADER_COLOR
PlayersScroll.BorderSizePixel = 0
PlayersScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayersScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
PlayersScroll.ScrollBarThickness = 3
AddCorner(PlayersScroll, 8)

local PList = Instance.new("UIListLayout")
PList.Parent = PlayersScroll
PList.Padding = UDim.new(0, 4)

local PPad = Instance.new("UIPadding")
PPad.Parent = PlayersScroll
PPad.PaddingTop = UDim.new(0, 6)
PPad.PaddingBottom = UDim.new(0, 6)
PPad.PaddingLeft = UDim.new(0, 6)
PPad.PaddingRight = UDim.new(0, 6)

local function RefreshPlayerList()
	for _, child in ipairs(PlayersScroll:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			local isSelected = (SelectedTarget == plr)
			local pBtn = Instance.new("TextButton")
			pBtn.Parent = PlayersScroll
			pBtn.Size = UDim2.new(1, 0, 0, 28)
			pBtn.BackgroundColor3 = isSelected and BEIGE_ACCENT or BTN_COLOR
			pBtn.BorderSizePixel = 0
			pBtn.Text = (isSelected and "✓ " or "") .. plr.DisplayName .. " (@" .. plr.Name .. ")"
			pBtn.TextColor3 = isSelected and HEADER_COLOR or TEXT_COLOR
			pBtn.Font = Enum.Font.GothamSemibold
			pBtn.TextSize = 11
			pBtn.TextTruncate = Enum.TextTruncate.AtEnd
			AddCorner(pBtn, 6)

			pBtn.MouseButton1Click:Connect(function()
				SelectedTarget = plr
				SelectedLabel.Text = "  Seçilen Oyuncu: " .. plr.Name
				RefreshPlayerList()
			end)
		end
	end
end

CreateButton(TargetTab, "Listeyi Manuel Yenile", RefreshPlayerList)
RefreshPlayerList()

Players.PlayerAdded:Connect(RefreshPlayerList)
Players.PlayerRemoving:Connect(function(plr)
	if SelectedTarget == plr then
		SelectedTarget = nil
		SelectedLabel.Text = "  Seçilen Oyuncu: Yok"
	end
	RefreshPlayerList()
end)

-- ==================== 1. İŞLEMLER SEKMESİ (VIEW, TP & AVATAR) ====================
local Viewing = false
local ViewBtn

local function ResetCamera()
	Viewing = false
	local hum = GetHumanoid(LocalPlayer)
	if hum then
		workspace.CurrentCamera.CameraSubject = hum
	end
	if ViewBtn then
		ViewBtn.Text = "Seçilen Oyuncuyu İzle: KAPALI"
	end
end

local function CopyTargetAvatar(targetPlayer)
	if not targetPlayer then
		SelectedLabel.Text = "  Önce bir oyuncu seçin!"
		return
	end

	local myChar = LocalPlayer.Character
	local targetChar = targetPlayer.Character

	if not myChar or not targetChar then
		SelectedLabel.Text = "  Karakterler yüklenmedi!"
		return
	end

	if not SavedOwnAppearance and not HasCopiedAvatar then
		CaptureOwnAppearance()
	end

	local targetSnapshot = CaptureCharacterSnapshot(targetChar)
	local ok, err = pcall(function()
		ApplyAppearanceSnapshot(myChar, targetSnapshot)
	end)

	if ok then
		HasCopiedAvatar = true
		SelectedLabel.Text = "  Yerel görünüm kopyalandı: " .. targetPlayer.Name
	else
		SelectedLabel.Text = "  Kopyalama sırasında hata oluştu!"
		warn("[Utku Mega Hub] Yerel kopyalama hatası: " .. tostring(err))
	end
end

local function RestoreOwnAvatar()
	local myChar = LocalPlayer.Character
	if not myChar then
		SelectedLabel.Text = "  Karakterin yüklenmedi!"
		return
	end

	if not SavedOwnAppearance then
		SelectedLabel.Text = "  Kayıtlı kendi görünümün yok!"
		return
	end

	local ok, err = pcall(function()
		ApplyAppearanceSnapshot(myChar, SavedOwnAppearance)
	end)

	if ok then
		HasCopiedAvatar = false
		SelectedLabel.Text = "  Kendi görünümüne geri dönüldü!"
	else
		SelectedLabel.Text = "  Görünüm geri yüklenemedi!"
		warn("[Utku Mega Hub] Geri yükleme hatası: " .. tostring(err))
	end
end

ViewBtn = CreateButton(ToolsTab, "Seçilen Oyuncuyu İzle: KAPALI", function()
	if not Viewing then
		local targetHum = GetHumanoid(SelectedTarget)
		if targetHum then
			Viewing = true
			workspace.CurrentCamera.CameraSubject = targetHum
			ViewBtn.Text = "Seçilen Oyuncuyu İzle: AÇIK"
		else
			SelectedLabel.Text = "  Önce geçerli bir oyuncu seçin!"
		end
	else
		ResetCamera()
	end
end)

CreateButton(ToolsTab, "Seçilen Oyuncuya Işınlan", function()
	local myHRP = GetHRP(LocalPlayer)
	local targetHRP = GetHRP(SelectedTarget)
	if myHRP and targetHRP then
		myHRP.CFrame = targetHRP.CFrame * CFrame.new(0, 0, 3)
	end
end)

CreateButton(ToolsTab, "Seçilen Oyuncunun Avatarını Kopyala", function()
	CopyTargetAvatar(SelectedTarget)
end)

CreateButton(ToolsTab, "Kendi Avatarıma Dön", function()
	RestoreOwnAvatar()
end)

LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.35)
	if Viewing then
		ResetCamera()
	end
	if not HasCopiedAvatar then
		CaptureOwnAppearance()
	end
end)

-- ==================== 2. IŞINLANMA (TELEPORT) SEKMESİ ====================
local Locations = {
	{"Merkez / Spawn", Vector3.new(-12, 18, 120)},
	{"Karakol / Polis", Vector3.new(-140, 18, 180)},
	{"Hastane", Vector3.new(-220, 18, 50)},
	{"Banka", Vector3.new(-30, 18, -100)},
	{"Okul", Vector3.new(-330, 18, 200)},
	{"Kasa / Gizli Oda", Vector3.new(-50, 20, -110)}
}

for _, loc in ipairs(Locations) do
	local name, pos = loc[1], loc[2]
	CreateButton(TPTab, name .. "  →  Işınlan", function()
		local myHRP = GetHRP(LocalPlayer)
		if myHRP then
			myHRP.CFrame = CFrame.new(pos)
		end
	end)
end

-- ==================== 3. EV BAN KALDIRMA SEKMESİ ====================
CreateInfoLabel(HouseTab, "Not: Yerel çalışma alanındaki bilinen ban nesnelerini temizlemeyi dener.", 32)

CreateButton(HouseTab, "Ev Ban Engellerini Temizle", function()
	local removedCount = 0

	for _, obj in ipairs(workspace:GetDescendants()) do
		local lowerName = string.lower(obj.Name)
		if obj.Name == "BanBlock" or obj.Name == "BanBariyer" or obj.Name == "HouseBan" or string.find(lowerName, "ban") then
			if obj:IsA("BasePart") or obj:IsA("Folder") or obj:IsA("Model") or obj:IsA("BoolValue") or obj:IsA("StringValue") then
				pcall(function()
					obj:Destroy()
					removedCount += 1
				end)
			end
		end
	end

	if LocalPlayer.Character then
		for _, v in ipairs(LocalPlayer.Character:GetDescendants()) do
			if v.Name == "Ban" or v.Name == "HouseBan" then
				pcall(function()
					v:Destroy()
					removedCount += 1
				end)
			end
		end
	end

	warn("[Utku Mega Hub] Temizlenen nesne sayısı: " .. tostring(removedCount))
end)

-- ==================== 4. VISUALS (ESP) SEKMESİ ====================
local ESPEnabled = false
local ESPBtn

local function ClearAllESP()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr.Character then
			local head = plr.Character:FindFirstChild("Head")
			if head and head:FindFirstChild("UtkuESP") then
				head.UtkuESP:Destroy()
			end
		end
	end
end

local function UpdateESPForPlayer(plr)
	if not ESPEnabled or plr == LocalPlayer then return end
	local char = plr.Character
	local head = char and char:FindFirstChild("Head")
	local targetHRP = char and char:FindFirstChild("HumanoidRootPart")
	local myHRP = GetHRP(LocalPlayer)

	if not head or not targetHRP or not myHRP then return end

	local billboard = head:FindFirstChild("UtkuESP")
	if not billboard then
		billboard = Instance.new("BillboardGui")
		billboard.Name = "UtkuESP"
		billboard.AlwaysOnTop = true
		billboard.Size = UDim2.new(0, 140, 0, 28)
		billboard.StudsOffset = Vector3.new(0, 2.2, 0)
		billboard.Parent = head

		local textLabel = Instance.new("TextLabel")
		textLabel.Name = "ESPLabel"
		textLabel.Size = UDim2.new(1, 0, 1, 0)
		textLabel.BackgroundTransparency = 1
		textLabel.TextColor3 = BEIGE_ACCENT
		textLabel.TextStrokeTransparency = 0.35
		textLabel.TextSize = 12
		textLabel.Font = Enum.Font.GothamBold
		textLabel.Parent = billboard
	end

	local dist = math.floor((myHRP.Position - targetHRP.Position).Magnitude)
	local label = billboard:FindFirstChild("ESPLabel")
	if label then
		label.Text = plr.Name .. " [" .. tostring(dist) .. "m]"
	end
end

ESPBtn = CreateButton(VisualsTab, "Oyuncu ESP: KAPALI", function()
	ESPEnabled = not ESPEnabled
	if ESPEnabled then
		ESPBtn.Text = "Oyuncu ESP: AÇIK"
		task.spawn(function()
			while ESPEnabled do
				for _, plr in ipairs(Players:GetPlayers()) do
					UpdateESPForPlayer(plr)
				end
				task.wait(0.25)
			end
		end)
	else
		ESPBtn.Text = "Oyuncu ESP: KAPALI"
		ClearAllESP()
	end
end)

-- ==================== 5. HAKKIMDA SEKMESİ ====================
local AboutCard = Instance.new("Frame")
AboutCard.Parent = AboutTab
AboutCard.Size = UDim2.new(1, 0, 0, 225)
AboutCard.BackgroundColor3 = HEADER_COLOR
AboutCard.BorderSizePixel = 0
AddCorner(AboutCard, 10)

local AboutLayout = Instance.new("UIListLayout")
AboutLayout.Parent = AboutCard
AboutLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
AboutLayout.Padding = UDim.new(0, 10)

local AboutPad = Instance.new("UIPadding")
AboutPad.Parent = AboutCard
AboutPad.PaddingTop = UDim.new(0, 14)
AboutPad.PaddingBottom = UDim.new(0, 12)
AboutPad.PaddingLeft = UDim.new(0, 12)
AboutPad.PaddingRight = UDim.new(0, 12)

local AboutLabel = Instance.new("TextLabel")
AboutLabel.Parent = AboutCard
AboutLabel.Size = UDim2.new(1, 0, 0, 22)
AboutLabel.BackgroundTransparency = 1
AboutLabel.Text = "Roblox: AMATOR_TURK"
AboutLabel.TextColor3 = BEIGE_ACCENT
AboutLabel.Font = Enum.Font.GothamBold
AboutLabel.TextSize = 14

local AvatarImage = Instance.new("ImageLabel")
AvatarImage.Parent = AboutCard
AvatarImage.Size = UDim2.new(0, 96, 0, 96)
AvatarImage.BackgroundColor3 = BTN_COLOR
AvatarImage.BorderSizePixel = 0
AddCorner(AvatarImage, 48)
AddStroke(AvatarImage, BEIGE_ACCENT, 1.5, 0.25)

task.spawn(function()
	local ok, userId = pcall(function()
		return Players:GetUserIdFromNameAsync("AMATOR_TURK")
	end)
	if ok and userId then
		pcall(function()
			AvatarImage.Image = Players:GetUserThumbnailAsync(
				userId,
				Enum.ThumbnailType.HeadShot,
				Enum.ThumbnailSize.Size150x150
			)
		end)
	end
end)

local IGButton = Instance.new("TextButton")
IGButton.Parent = AboutCard
IGButton.Size = UDim2.new(1, 0, 0, 34)
IGButton.BackgroundColor3 = BTN_COLOR
IGButton.BorderSizePixel = 0
IGButton.Text = "Instagram: @utku.ss (Kopyala)"
IGButton.TextColor3 = BEIGE_ACCENT
IGButton.Font = Enum.Font.GothamSemibold
IGButton.TextSize = 12
AddCorner(IGButton, 7)
AddStroke(IGButton, BEIGE_ACCENT, 1, 0.7)

IGButton.MouseButton1Click:Connect(function()
	local copied = false
	pcall(function()
		if setclipboard then
			setclipboard("https://instagram.com/utku.ss")
			copied = true
		end
	end)
	if copied then
		IGButton.Text = "Link Kopyalandı!"
		task.wait(1.5)
		IGButton.Text = "Instagram: @utku.ss (Kopyala)"
	else
		IGButton.Text = "Bu executor setclipboard desteklemiyor"
		task.wait(1.5)
		IGButton.Text = "Instagram: @utku.ss (Kopyala)"
	end
end)

-- PC için F tuşu ile gizleme
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.F then
		MainFrame.Visible = not MainFrame.Visible
	end
end)
