-- Roblox Hizmetleri
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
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
local BG_IMAGE_ASSET = "rbxassetid://18130106154"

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

-- Ortak Pano Kopyalama Yardımcısı
local function CopyToClipboardSafe(text)
	if typeof(text) ~= "string" or text == "" then
		return false
	end

	local candidates = {
		setclipboard,
		toclipboard,
		set_clipboard,
		syn and syn.write_clipboard,
		Clipboard and Clipboard.set,
	}

	for _, fn in ipairs(candidates) do
		if type(fn) == "function" then
			local ok = pcall(function()
				fn(text)
			end)
			if ok then
				return true
			end
		end
	end

	return false
end

-- Pano çalışmazsa metni seçip kopyalamak için yedek modal pencere
local function ShowCopyFallbackModal(titleText, contentText)
	local oldModal = ScreenGui:FindFirstChild("CopyFallbackModal")
	if oldModal then
		oldModal:Destroy()
	end

	local modal = Instance.new("Frame")
	modal.Name = "CopyFallbackModal"
	modal.Parent = ScreenGui
	modal.Size = UDim2.new(0, 360, 0, 220)
	modal.Position = UDim2.new(0.5, -180, 0.5, -110)
	modal.BackgroundColor3 = HEADER_COLOR
	modal.BorderSizePixel = 0
	modal.ZIndex = 20
	AddCorner(modal, 10)
	AddStroke(modal, BEIGE_ACCENT, 1.3, 0.25)

	local topLbl = Instance.new("TextLabel")
	topLbl.Parent = modal
	topLbl.Size = UDim2.new(1, -44, 0, 32)
	topLbl.Position = UDim2.new(0, 10, 0, 4)
	topLbl.BackgroundTransparency = 1
	topLbl.Text = titleText
	topLbl.TextColor3 = BEIGE_ACCENT
	topLbl.Font = Enum.Font.GothamBold
	topLbl.TextSize = 12
	topLbl.TextXAlignment = Enum.TextXAlignment.Left
	topLbl.ZIndex = 21

	local closeModalBtn = Instance.new("TextButton")
	closeModalBtn.Parent = modal
	closeModalBtn.Size = UDim2.new(0, 26, 0, 26)
	closeModalBtn.Position = UDim2.new(1, -34, 0, 7)
	closeModalBtn.BackgroundColor3 = BTN_COLOR
	closeModalBtn.Text = "×"
	closeModalBtn.TextColor3 = TEXT_COLOR
	closeModalBtn.Font = Enum.Font.GothamBold
	closeModalBtn.TextSize = 16
	closeModalBtn.ZIndex = 21
	AddCorner(closeModalBtn, 6)

	closeModalBtn.MouseButton1Click:Connect(function()
		modal:Destroy()
	end)

	local box = Instance.new("TextBox")
	box.Parent = modal
	box.Size = UDim2.new(1, -20, 1, -46)
	box.Position = UDim2.new(0, 10, 0, 38)
	box.BackgroundColor3 = BG_COLOR
	box.BorderSizePixel = 0
	box.Text = contentText
	box.TextColor3 = TEXT_COLOR
	box.Font = Enum.Font.Code
	box.TextSize = 10
	box.TextXAlignment = Enum.TextXAlignment.Left
	box.TextYAlignment = Enum.TextYAlignment.Top
	box.MultiLine = true
	box.ClearTextOnFocus = false
	box.TextEditable = false
	box.ZIndex = 21
	AddCorner(box, 7)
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
MainFrame.ClipsDescendants = true
AddCorner(MainFrame, 12)
AddStroke(MainFrame, BEIGE_ACCENT, 1.2, 0.45)

-- Arka Plan Görseli (Hafif Şeffaf)
local BGImage = Instance.new("ImageLabel")
BGImage.Name = "BGImage"
BGImage.Parent = MainFrame
BGImage.Size = UDim2.new(1, 0, 1, 0)
BGImage.Position = UDim2.new(0, 0, 0, 0)
BGImage.BackgroundTransparency = 1
BGImage.Image = BG_IMAGE_ASSET
BGImage.ImageTransparency = 0.78
BGImage.ScaleType = Enum.ScaleType.Crop
BGImage.ZIndex = 0

-- Karartma Katmanı (Okunabilirlik için)
local BGOverlay = Instance.new("Frame")
BGOverlay.Name = "BGOverlay"
BGOverlay.Parent = MainFrame
BGOverlay.Size = UDim2.new(1, 0, 1, 0)
BGOverlay.Position = UDim2.new(0, 0, 0, 0)
BGOverlay.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
BGOverlay.BackgroundTransparency = 0.42
BGOverlay.BorderSizePixel = 0
BGOverlay.ZIndex = 1

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Parent = MainFrame
Header.BackgroundColor3 = HEADER_COLOR
Header.BorderSizePixel = 0
Header.Size = UDim2.new(1, 0, 0, 42)
Header.ZIndex = 2
AddCorner(Header, 12)

local HeaderFiller = Instance.new("Frame")
HeaderFiller.Parent = Header
HeaderFiller.BackgroundColor3 = HEADER_COLOR
HeaderFiller.BorderSizePixel = 0
HeaderFiller.Position = UDim2.new(0, 0, 0.5, 0)
HeaderFiller.Size = UDim2.new(1, 0, 0.5, 0)
HeaderFiller.ZIndex = 2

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
HeaderTitle.ZIndex = 3

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Header
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -14)
CloseBtn.BackgroundColor3 = BTN_COLOR
CloseBtn.Text = "×"
CloseBtn.TextColor3 = TEXT_COLOR
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.ZIndex = 3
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
TabBar.BackgroundTransparency = 0.18
TabBar.BorderSizePixel = 0
TabBar.Position = UDim2.new(0, 8, 0, 50)
TabBar.Size = UDim2.new(0, 112, 1, -58)
TabBar.ZIndex = 2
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
ContentArea.BackgroundTransparency = 0.25
ContentArea.BorderSizePixel = 0
ContentArea.Position = UDim2.new(0, 128, 0, 50)
ContentArea.Size = UDim2.new(1, -136, 1, -58)
ContentArea.ZIndex = 2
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
	TabBtn.ZIndex = 3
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
	btn.BackgroundTransparency = 0.12
	btn.BorderSizePixel = 0
	btn.Text = text
	btn.TextColor3 = BEIGE_ACCENT
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 12
	btn.ZIndex = 4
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
	lbl.ZIndex = 4
	return lbl
end

local function GetGameRemote(remoteName)
	local remotesFolder = ReplicatedStorage:FindFirstChild("Remotes")
	if not remotesFolder then return nil end
	return remotesFolder:FindFirstChild(remoteName)
end

local function FireGameRemote(remoteName, ...)
	local remote = GetGameRemote(remoteName)
	if not remote then
		return false, "Bulunamadı"
	end

	local args = {...}
	local ok, res = pcall(function()
		if remote:IsA("RemoteEvent") then
			remote:FireServer(table.unpack(args))
			return true
		elseif remote:IsA("RemoteFunction") then
			return remote:InvokeServer(table.unpack(args))
		end
	end)
	return ok, res
end

local function ExtractAssetIdFromUrl(urlStr)
	if type(urlStr) ~= "string" then return nil end
	local idMatch = string.match(urlStr, "id=(%d+)") or string.match(urlStr, "(%d+)$")
	return idMatch and tonumber(idMatch) or nil
end

-- SEKMELERİ OLUŞTUR
local TargetTab = CreateTab("Oyuncu Seç")
local ToolsTab = CreateTab("İşlemler")
local TPTab = CreateTab("Işınlanma")
local HouseTab = CreateTab("Ev / Ban")
local VisualsTab = CreateTab("Visuals")
local AboutTab = CreateTab("Hakkımda")

local SelectedTarget = nil

local function GetHRP(player)
	local char = player and player.Character
	return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetHumanoid(player)
	local char = player and player.Character
	return char and char:FindFirstChildOfClass("Humanoid")
end

-- ==================== 0. OYUNCU SEÇME SEKMESİ ====================
local SelectedLabel = Instance.new("TextLabel")
SelectedLabel.Parent = TargetTab
SelectedLabel.Size = UDim2.new(1, 0, 0, 26)
SelectedLabel.BackgroundColor3 = HEADER_COLOR
SelectedLabel.BackgroundTransparency = 0.2
SelectedLabel.BorderSizePixel = 0
SelectedLabel.Text = "  Seçilen Oyuncu: Yok"
SelectedLabel.TextColor3 = BEIGE_ACCENT
SelectedLabel.Font = Enum.Font.GothamBold
SelectedLabel.TextSize = 12
SelectedLabel.TextXAlignment = Enum.TextXAlignment.Left
SelectedLabel.ZIndex = 4
AddCorner(SelectedLabel, 7)

local PlayersScroll = Instance.new("ScrollingFrame")
PlayersScroll.Parent = TargetTab
PlayersScroll.Size = UDim2.new(1, 0, 0, 175)
PlayersScroll.BackgroundColor3 = HEADER_COLOR
PlayersScroll.BackgroundTransparency = 0.25
PlayersScroll.BorderSizePixel = 0
PlayersScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PlayersScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
PlayersScroll.ScrollBarThickness = 3
PlayersScroll.ZIndex = 4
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
			pBtn.BackgroundTransparency = isSelected and 0 or 0.12
			pBtn.BorderSizePixel = 0
			pBtn.Text = (isSelected and "✓ " or "") .. plr.DisplayName .. " (@" .. plr.Name .. ")"
			pBtn.TextColor3 = isSelected and HEADER_COLOR or TEXT_COLOR
			pBtn.Font = Enum.Font.GothamSemibold
			pBtn.TextSize = 11
			pBtn.TextTruncate = Enum.TextTruncate.AtEnd
			pBtn.ZIndex = 5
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

-- ==================== 1. İŞLEMLER SEKMESİ (VIEW, TP, NOCLIP, FLY & AVATAR) ====================
local Viewing = false
local NoclipEnabled = false
local FlyEnabled = false

local ViewBtn
local NoclipBtn
local FlyBtn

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

local function SetNoclipState(enabled)
	NoclipEnabled = enabled
	if enabled then
		if FireGameRemote("NoClip") then
			SelectedLabel.Text = "  NoClip aktif edildi!"
		else
			SelectedLabel.Text = "  NoClip remote bulunamadı!"
		end
		if NoclipBtn then
			NoclipBtn.Text = "Noclip: AÇIK"
		end
	else
		FireGameRemote("UnNoClip")
		SelectedLabel.Text = "  NoClip kapatıldı!"
		if NoclipBtn then
			NoclipBtn.Text = "Noclip: KAPALI"
		end
	end
end

local function SetFlyState(enabled)
	FlyEnabled = enabled
	if enabled then
		if FireGameRemote("StartFly") then
			SelectedLabel.Text = "  Fly aktif edildi!"
		else
			SelectedLabel.Text = "  StartFly remote bulunamadı!"
		end
		if FlyBtn then
			FlyBtn.Text = "Fly: AÇIK"
		end
	else
		FireGameRemote("StopFly")
		SelectedLabel.Text = "  Fly kapatıldı!"
		if FlyBtn then
			FlyBtn.Text = "Fly: KAPALI"
		end
	end
end

local function CopyAvatarViaRemotes(targetPlayer)
	if not targetPlayer then
		SelectedLabel.Text = "  Önce bir oyuncu seçin!"
		return
	end

	local okDirect, resDirect = FireGameRemote("ChangePlayerToAvatar", targetPlayer.UserId)
	print("[AvatarCopy] ChangePlayerToAvatar(UserId):", tostring(okDirect), tostring(resDirect))
	if okDirect and resDirect ~= false then
		SelectedLabel.Text = "  Avatar kopyalandı: " .. targetPlayer.Name
		return
	end

	local okInfo, appInfo = FireGameRemote("GetCharacterAppearanceInfo", targetPlayer.UserId)
	print("[AvatarCopy] GetCharacterAppearanceInfo:", tostring(okInfo), typeof(appInfo))
	if okInfo and appInfo then
		local okUpd = FireGameRemote("UpdateCharacterAppearance", appInfo)
		print("[AvatarCopy] UpdateCharacterAppearance:", tostring(okUpd))
		if okUpd then
			SelectedLabel.Text = "  Avatar güncellendi: " .. targetPlayer.Name
			return
		end
	end

	local targetChar = targetPlayer.Character
	if not targetChar then
		SelectedLabel.Text = "  Hedef karakter yüklenmedi!"
		return
	end

	local triedCount = 0
	local successCount = 0

	local shirt = targetChar:FindFirstChildOfClass("Shirt")
	local shirtId = shirt and ExtractAssetIdFromUrl(shirt.ShirtTemplate)
	if shirtId then
		triedCount += 1
		local ok = FireGameRemote("WearShirt", shirtId) or FireGameRemote("Wear", shirtId)
		if ok then successCount += 1 end
		print("[AvatarCopy] ShirtId:", shirtId, "->", tostring(ok))
	end

	local pants = targetChar:FindFirstChildOfClass("Pants")
	local pantsId = pants and ExtractAssetIdFromUrl(pants.PantsTemplate)
	if pantsId then
		triedCount += 1
		local ok = FireGameRemote("WearPants", pantsId) or FireGameRemote("Wear", pantsId)
		if ok then successCount += 1 end
		print("[AvatarCopy] PantsId:", pantsId, "->", tostring(ok))
	end

	local bc = targetChar:FindFirstChildOfClass("BodyColors")
	if bc then
		triedCount += 1
		local ok = FireGameRemote("ChangeBodyColor", bc.TorsoColor3)
		if ok then successCount += 1 end
		print("[AvatarCopy] BodyColor ->", tostring(ok))
	end

	SelectedLabel.Text = "  Parça denendi (" .. tostring(successCount) .. "/" .. tostring(triedCount) .. ")"
end

local function LogRemotes()
	local entries = {}
	local count = 0

	for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
		if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then
			count += 1
			local line = obj.ClassName .. " -> " .. obj:GetFullName()
			table.insert(entries, line)
			print("[Remote] " .. line)
		end
	end

	local fullText = table.concat(entries, "\n")

	if count == 0 then
		SelectedLabel.Text = "  Hiç Remote bulunamadı!"
		return
	end

	local copied = CopyToClipboardSafe(fullText)
	if copied then
		SelectedLabel.Text = "  " .. tostring(count) .. " Remote panoya kopyalandı!"
	else
		SelectedLabel.Text = "  Pano kapalı, pencere açıldı!"
		ShowCopyFallbackModal("Remote Listesi (" .. tostring(count) .. ")", fullText)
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

NoclipBtn = CreateButton(ToolsTab, "Noclip: KAPALI", function()
	SetNoclipState(not NoclipEnabled)
end)

FlyBtn = CreateButton(ToolsTab, "Fly: KAPALI", function()
	SetFlyState(not FlyEnabled)
end)

CreateButton(ToolsTab, "Avatar Kopyala (Remote)", function()
	CopyAvatarViaRemotes(SelectedTarget)
end)

CreateButton(ToolsTab, "Oyun Remote'larını Tara (F9)", LogRemotes)

LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.35)
	if Viewing then
		ResetCamera()
	end
	if NoclipEnabled then
		SetNoclipState(false)
	end
	if FlyEnabled then
		SetFlyState(false)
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
AboutCard.BackgroundTransparency = 0.2
AboutCard.BorderSizePixel = 0
AboutCard.ZIndex = 4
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
AboutLabel.ZIndex = 5

local AvatarImage = Instance.new("ImageLabel")
AvatarImage.Parent = AboutCard
AvatarImage.Size = UDim2.new(0, 96, 0, 96)
AvatarImage.BackgroundColor3 = BTN_COLOR
AvatarImage.BorderSizePixel = 0
AvatarImage.ZIndex = 5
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
IGButton.ZIndex = 5
AddCorner(IGButton, 7)
AddStroke(IGButton, BEIGE_ACCENT, 1, 0.7)

IGButton.MouseButton1Click:Connect(function()
	local copied = CopyToClipboardSafe("https://instagram.com/utku.ss")
	if copied then
		IGButton.Text = "Link Kopyalandı!"
		task.wait(1.5)
		IGButton.Text = "Instagram: @utku.ss (Kopyala)"
	else
		IGButton.Text = "Pano kapalı, pencere açıldı!"
		ShowCopyFallbackModal("Instagram Linki", "https://instagram.com/utku.ss")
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
