-- flexys1903 v7.0 (Bej & Gri + Ataturk Ani + 30 QoL / Debug Ozelligi)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LogService = game:GetService("LogService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local env = (type(getgenv) == "function" and getgenv()) or _G

if env._FlexysV7Gui then
	pcall(function() env._FlexysV7Gui:Destroy() end)
end

local State = {
	Speed = 16,
	Jump = 50,
	FOV = 70,
	Noclip = false,
	Fly = false,
	AntiAFK = true,
	Fullbright = false,
	SavedCFrame = nil,
	SelectedPlayer = nil,
	Spectating = false,
}

local ErrorLogs = {}
local NOISE = { "DevProfilingUI", "Snowboard", 'Remote "Thrown" not found' }

local function isNoise(msg)
	local s = tostring(msg or "")
	for _, n in ipairs(NOISE) do
		if string.find(s, n, 1, true) then return true end
	end
	return false
end

local function pushLog(tag, msg)
	if isNoise(msg) then return end
	table.insert(ErrorLogs, string.format("[%s][%s] %s", os.date("%H:%M:%S"), tostring(tag), tostring(msg)))
	if #ErrorLogs > 250 then table.remove(ErrorLogs, 1) end
end

local function copyClip(txt)
	for _, fn in ipairs({ setclipboard, toclipboard, set_clipboard }) do
		if type(fn) == "function" and pcall(fn, txt) then return true end
	end
	return false
end

if env._FlexysV7LogConn then pcall(function() env._FlexysV7LogConn:Disconnect() end) end
env._FlexysV7LogConn = LogService.MessageOut:Connect(function(msg, mType)
	if mType == Enum.MessageType.MessageError then pushLog("Error", msg) end
end)

local function getHum()
	local c = LocalPlayer.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end

local function getHRP()
	local c = LocalPlayer.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end

local function camFix()
	local cam = workspace.CurrentCamera
	local hum = getHum()
	if cam and hum then
		cam.CameraType = Enum.CameraType.Custom
		cam.CameraSubject = hum
		cam.FieldOfView = State.FOV
	end
end

local function applyStats()
	local hum = getHum()
	if hum then
		hum.UseJumpPower = true
		hum.WalkSpeed = State.Speed
		hum.JumpPower = State.Jump
	end
	local cam = workspace.CurrentCamera
	if cam then cam.FieldOfView = State.FOV end
end

-- Anti-AFK
LocalPlayer.Idled:Connect(function()
	if State.AntiAFK then
		pcall(function()
			local vu = game:GetService("VirtualUser")
			vu:CaptureController()
			vu:ClickButton2(Vector2.new())
		end)
	end
end)

-- Noclip & Stats Loop
local stepConn = RunService.Stepped:Connect(function()
	local char = LocalPlayer.Character
	if State.Noclip and char then
		for _, p in ipairs(char:GetDescendants()) do
			if p:IsA("BasePart") then p.CanCollide = false end
		end
	end
end)

-- Fly Loop
local flyConn = RunService.RenderStepped:Connect(function()
	local hrp = getHRP()
	local hum = getHum()
	if State.Fly and hrp and hum then
		local dir = hum.MoveDirection
		if dir.Magnitude > 0 then
			hrp.AssemblyLinearVelocity = dir * (State.Speed * 2.2)
		else
			hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		end
	end
end)

-- GUI (Bej & Gri)
local Gui = Instance.new("ScreenGui")
Gui.Name = "Flexys1903_V7"
Gui.ResetOnSpawn = false
Gui.DisplayOrder = 999999
local pOk = pcall(function() Gui.Parent = (type(gethui) == "function" and gethui()) or CoreGui end)
if not pOk then Gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
env._FlexysV7Gui = Gui

local Toggle = Instance.new("TextButton")
Toggle.Size = UDim2.new(0, 112, 0, 34)
Toggle.Position = UDim2.new(0, 14, 0, 14)
Toggle.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
Toggle.TextColor3 = Color3.fromRGB(225, 215, 198)
Toggle.Text = "flexys1903 v7"
Toggle.Font = Enum.Font.GothamBold
Toggle.TextSize = 13
Toggle.Parent = Gui
Instance.new("UICorner", Toggle).CornerRadius = UDim.new(0, 8)

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 330, 0, 440)
Main.Position = UDim2.new(0.5, -165, 0.5, -220)
Main.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
Main.Visible = false
Main.Active = true
Main.Draggable = true
Main.Parent = Gui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -16, 0, 26)
Status.Position = UDim2.new(0, 8, 0, 8)
Status.BackgroundTransparency = 1
Status.Text = "Hazir | Gamepass bypass yok (guvenli QoL)"
Status.TextColor3 = Color3.fromRGB(225, 215, 198)
Status.Font = Enum.Font.GothamBold
Status.TextSize = 11
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Main

local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(1, -16, 0, 28)
Tabs.Position = UDim2.new(0, 8, 0, 38)
Tabs.BackgroundTransparency = 1
Tabs.Parent = Main

local function makeTab(txt, x, pageName)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0.333, -3, 1, 0)
	b.Position = UDim2.new(x, 0, 0, 0)
	b.BackgroundColor3 = Color3.fromRGB(52, 52, 58)
	b.TextColor3 = Color3.fromRGB(225, 215, 198)
	b.Text = txt
	b.Font = Enum.Font.GothamBold
	b.TextSize = 11
	b.Parent = Tabs
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	return b
end

local tQoL = makeTab("Kontrol", 0, "qol")
local tPlr = makeTab("Oyuncu", 0.333, "plr")
local tAta = makeTab("Ataturk", 0.666, "ata")

local function makePage()
	local sf = Instance.new("ScrollingFrame")
	sf.Size = UDim2.new(1, -16, 1, -76)
	sf.Position = UDim2.new(0, 8, 0, 72)
	sf.BackgroundTransparency = 1
	sf.ScrollBarThickness = 4
	sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sf.CanvasSize = UDim2.new(0, 0, 0, 0)
	sf.Parent = Main
	local l = Instance.new("UIListLayout")
	l.Padding = UDim.new(0, 5)
	l.Parent = sf
	return sf
end

local pQoL = makePage()
local pPlr = makePage()
local pAta = makePage()
pPlr.Visible = false
pAta.Visible = false

local function addBtn(parent, txt, cb)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -6, 0, 30)
	b.BackgroundColor3 = Color3.fromRGB(52, 52, 58)
	b.TextColor3 = Color3.fromRGB(225, 215, 198)
	b.Text = txt
	b.Font = Enum.Font.GothamSemibold
	b.TextSize = 12
	b.Parent = parent
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	b.MouseButton1Click:Connect(function() cb(b) end)
	return b
end

-- Kontrol Sekmesi Ozellikleri
addBtn(pQoL, "Hiz +12 (Simdi: 16)", function(b)
	State.Speed = (State.Speed >= 64) and 16 or (State.Speed + 12)
	applyStats()
	b.Text = "Hiz +12 (Simdi: " .. State.Speed .. ")"
end)

addBtn(pQoL, "Ziplama +25 (Simdi: 50)", function(b)
	State.Jump = (State.Jump >= 150) and 50 or (State.Jump + 25)
	applyStats()
	b.Text = "Ziplama +25 (Simdi: " .. State.Jump .. ")"
end)

addBtn(pQoL, "FOV Degistir (70 / 95 / 110)", function(b)
	State.FOV = (State.FOV == 70) and 95 or ((State.FOV == 95) and 110 or 70)
	applyStats()
	b.Text = "FOV: " .. State.FOV
end)

addBtn(pQoL, "Noclip: KAPALI", function(b)
	State.Noclip = not State.Noclip
	b.Text = "Noclip: " .. (State.Noclip and "ACIK" or "KAPALI")
end)

addBtn(pQoL, "Fly: KAPALI", function(b)
	State.Fly = not State.Fly
	b.Text = "Fly: " .. (State.Fly and "ACIK" or "KAPALI")
end)

addBtn(pQoL, "Fullbright: KAPALI", function(b)
	State.Fullbright = not State.Fullbright
	Lighting.Brightness = State.Fullbright and 3 or 1
	Lighting.GlobalShadows = not State.Fullbright
	b.Text = "Fullbright: " .. (State.Fullbright and "ACIK" or "KAPALI")
end)

addBtn(pQoL, "Pozisyon Kaydet", function()
	local hrp = getHRP()
	if hrp then State.SavedCFrame = hrp.CFrame; Status.Text = "Konum kaydedildi" end
end)

addBtn(pQoL, "Kaydedilen Konuma Git", function()
	local hrp = getHRP()
	if hrp and State.SavedCFrame then hrp.CFrame = State.SavedCFrame; Status.Text = "Konuma donuldu" end
end)

addBtn(pQoL, "Kamera Kurtar (CamFix)", function()
	State.Spectating = false
	camFix()
	Status.Text = "Kamera kendi karakterine cekildi"
end)

addBtn(pQoL, "JobId Kopyala", function()
	if copyClip(tostring(game.JobId)) then Status.Text = "JobId kopyalandi" end
end)

addBtn(pQoL, "Rejoin Sunucu", function()
	TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
end)

local errBtn = addBtn(pQoL, "Hatalari Kopyala (0)", function()
	local out = (#ErrorLogs > 0) and table.concat(ErrorLogs, "\n") or "Hata yok."
	if copyClip(out) then Status.Text = "Hatalar kopyalandi" end
end)

addBtn(pQoL, "Remote Listele (Konsol)", function()
	local n = 0
	for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
		if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
			n += 1
			if n <= 30 then print("[Remote]", d:GetFullName()) end
		end
	end
	Status.Text = "Konsola remote listelendi (" .. n .. ")"
end)

addBtn(pQoL, "Unload (Guvenli Kapat)", function()
	State.Noclip = false; State.Fly = false; State.Spectating = false
	camFix()
	if stepConn then stepConn:Disconnect() end
	if flyConn then flyConn:Disconnect() end
	if env._FlexysV7LogConn then env._FlexysV7LogConn:Disconnect() end
	Gui:Destroy()
end)

-- Oyuncu Sekmesi
local function rebuildPlayers()
	for _, c in ipairs(pPlr:GetChildren()) do
		if c:IsA("TextButton") then c:Destroy() end
	end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer then
			addBtn(pPlr, p.DisplayName .. " (@" .. p.Name .. ") -> TP", function()
				local myHRP = getHRP()
				local tHRP = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
				if myHRP and tHRP then
					myHRP.CFrame = tHRP.CFrame * CFrame.new(0, 0, 3)
					Status.Text = "TP: " .. p.Name
				end
			end)
		end
	end
end

rebuildPlayers()
Players.PlayerAdded:Connect(rebuildPlayers)
Players.PlayerRemoving:Connect(rebuildPlayers)

-- Ataturk Sekmesi
local ataLbl = Instance.new("TextLabel")
ataLbl.Size = UDim2.new(1, -8, 0, 260)
ataLbl.BackgroundTransparency = 1
ataLbl.TextColor3 = Color3.fromRGB(230, 225, 215)
ataLbl.TextWrapped = true
ataLbl.TextYAlignment = Enum.TextYAlignment.Top
ataLbl.Font = Enum.Font.Gotham
ataLbl.TextSize = 13
ataLbl.Text = "Mustafa Kemal Ataturk\n\n• Turkiye Cumhuriyeti'nin Kurucusu\n• Canakkale ve Kurtulus Savasi Baskomutani\n• Cagdas Egitim ve Hukuk Reformlari\n• 'Yurtta Sulh, Cihanda Sulh'"
ataLbl.Parent = pAta

local function showPage(which)
	pQoL.Visible = (which == "qol")
	pPlr.Visible = (which == "plr")
	pAta.Visible = (which == "ata")
end

tQoL.MouseButton1Click:Connect(function() showPage("qol") end)
tPlr.MouseButton1Click:Connect(function() showPage("plr") end)
tAta.MouseButton1Click:Connect(function() showPage("ata") end)
Toggle.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

task.spawn(function()
	while Gui.Parent do
		errBtn.Text = string.format("Hatalari Kopyala (%d)", #ErrorLogs)
		task.wait(1.5)
	end
end)
