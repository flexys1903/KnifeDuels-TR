local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local function getGuiParent()
	local ok, gui = pcall(function()
		if typeof(gethui) == "function" then
			return gethui()
		end
		return game:GetService("CoreGui")
	end)
	if ok and gui then
		return gui
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local parentGui = getGuiParent()

for _, name in ipairs({ "GlassTribalMenu", "DeltaAimbotMenu", "DeltaAimbotBtn", "DeltaAimbotESP" }) do
	local old = parentGui:FindFirstChild(name)
	if old then pcall(function() old:Destroy() end) end
	local pg = LocalPlayer:FindFirstChild("PlayerGui")
	if pg then
		local pgOld = pg:FindFirstChild(name)
		if pgOld then pcall(function() pgOld:Destroy() end) end
	end
	local wsOld = workspace:FindFirstChild(name)
	if wsOld then pcall(function() wsOld:Destroy() end) end
end

local State = {
	Aimbot = false,
	Snap = true,
	Part = "Head", -- "Head" veya "HumanoidRootPart"
	FOV = 220,
	ESP = false,
	TeamCheck = false,
	WallCheck = true,
	AutoFire = false,
}

local ESPFolder = workspace:FindFirstChild("DeltaAimbotESP")
if not ESPFolder then
	ESPFolder = Instance.new("Folder")
	ESPFolder.Name = "DeltaAimbotESP"
	ESPFolder.Parent = workspace
end

-- Ana ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GlassTribalMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = false
ScreenGui.DisplayOrder = 120
ScreenGui.Parent = parentGui

-- Mobil Aç / Kapa Tuşu
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 96, 0, 38)
ToggleBtn.Position = UDim2.new(0, 14, 0, 86)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(15, 22, 34)
ToggleBtn.BackgroundTransparency = 0.25
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Text = "KAPAT"
ToggleBtn.TextColor3 = Color3.fromRGB(240, 248, 255)
ToggleBtn.TextSize = 12
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.ZIndex = 20
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim2.new(0, 10)

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(140, 210, 255)
toggleStroke.Transparency = 0.35
toggleStroke.Thickness = 1.4
toggleStroke.Parent = ToggleBtn

-- Cam Efektli Ana Çerçeve
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 270, 0, 416)
MainFrame.Position = UDim2.new(0.5, -135, 0.5, -208)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 22, 34)
MainFrame.BackgroundTransparency = 0.32
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.ZIndex = 5
MainFrame.Parent = ScreenGui

Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 16)

local OuterStroke = Instance.new("UIStroke")
OuterStroke.Color = Color3.fromRGB(140, 210, 255)
OuterStroke.Transparency = 0.35
OuterStroke.Thickness = 1.6
OuterStroke.Parent = MainFrame

local GlassGrad = Instance.new("UIGradient")
GlassGrad.Rotation = 125
GlassGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.35, Color3.fromRGB(110, 175, 235)),
	ColorSequenceKeypoint.new(0.7, Color3.fromRGB(25, 35, 55)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 220, 255)),
})
GlassGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.65),
	NumberSequenceKeypoint.new(0.4, 0.88),
	NumberSequenceKeypoint.new(0.8, 0.82),
	NumberSequenceKeypoint.new(1, 0.60),
})
GlassGrad.Parent = MainFrame

-- Tribal Desen Katmanı
local TribalFolder = Instance.new("Folder")
TribalFolder.Name = "TribalArt"
TribalFolder.Parent = MainFrame

local function addTribalShard(size, pos, rot, trans, color)
	local shard = Instance.new("Frame")
	shard.Size = size
	shard.Position = pos
	shard.Rotation = rot
	shard.BackgroundColor3 = color or Color3.fromRGB(170, 225, 255)
	shard.BackgroundTransparency = trans or 0.84
	shard.BorderSizePixel = 0
	shard.ZIndex = 1
	shard.Parent = TribalFolder

	Instance.new("UICorner", shard).CornerRadius = UDim.new(1, 0)

	local g = Instance.new("UIGradient")
	g.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.1),
		NumberSequenceKeypoint.new(0.5, 0.4),
		NumberSequenceKeypoint.new(1, 1),
	})
	g.Parent = shard
end

addTribalShard(UDim2.new(0, 190, 0, 14), UDim2.new(0, -45, 0, 22), 32, 0.80)
addTribalShard(UDim2.new(0, 150, 0, 9),  UDim2.new(0, -35, 0, 42), 24, 0.83)
addTribalShard(UDim2.new(0, 110, 0, 6),  UDim2.new(0, -20, 0, 58), 16, 0.86)
addTribalShard(UDim2.new(0, 95, 0, 12),  UDim2.new(0, 35, 0, -10), 65, 0.84)

addTribalShard(UDim2.new(0, 210, 0, 15), UDim2.new(1, -145, 1, -40), -148, 0.78)
addTribalShard(UDim2.new(0, 165, 0, 10), UDim2.new(1, -125, 1, -60), -156, 0.82)
addTribalShard(UDim2.new(0, 120, 0, 6),  UDim2.new(1, -100, 1, -76), -164, 0.85)
addTribalShard(UDim2.new(0, 100, 0, 12), UDim2.new(1, -90, 1, -15), -115, 0.83)
addTribalShard(UDim2.new(0, 280, 0, 5),  UDim2.new(0.5, -140, 0.5, 0), -42, 0.88)

-- Başlık Alanı
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, -24, 0, 38)
Header.Position = UDim2.new(0, 12, 0, 8)
Header.BackgroundTransparency = 1
Header.ZIndex = 4
Header.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "TRIBAL GLASS AIM"
Title.TextColor3 = Color3.fromRGB(240, 248, 255)
Title.TextSize = 15
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.ZIndex = 4
Title.Parent = Header

local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(1, -24, 0, 1)
Divider.Position = UDim2.new(0, 12, 0, 46)
Divider.BackgroundColor3 = Color3.fromRGB(180, 225, 255)
Divider.BackgroundTransparency = 0.65
Divider.BorderSizePixel = 0
Divider.ZIndex = 4
Divider.Parent = MainFrame

local function createGlassButton(index, text, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -24, 0, 35)
	btn.Position = UDim2.new(0, 12, 0, 56 + (index - 1) * 42)
	btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	btn.BackgroundTransparency = 0.86
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(245, 250, 255)
	btn.TextSize = 13
	btn.Font = Enum.Font.GothamBold
	btn.ZIndex = 4
	btn.Parent = MainFrame

	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

	local btnStroke = Instance.new("UIStroke")
	btnStroke.Color = Color3.fromRGB(190, 230, 255)
	btnStroke.Transparency = 0.65
	btnStroke.Thickness = 1
	btnStroke.Parent = btn

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundTransparency = 0.76 }):Play()
		TweenService:Create(btnStroke, TweenInfo.new(0.15), { Transparency = 0.3 }):Play()
	end)

	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundTransparency = 0.86 }):Play()
		TweenService:Create(btnStroke, TweenInfo.new(0.15), { Transparency = 0.65 }):Play()
	end)

	local busy = false
	local function fire()
		if busy then return end
		busy = true
		if callback then callback(btn) end
		task.delay(0.12, function() busy = false end)
	end
	btn.MouseButton1Click:Connect(fire)
	btn.Activated:Connect(fire)

	return btn
end

local function resetCamera()
	local cam = workspace.CurrentCamera
	if cam and cam.CameraType == Enum.CameraType.Scriptable then
		cam.CameraType = Enum.CameraType.Custom
	end
end

local highlights = {}
local function clearESP()
	for _, entry in pairs(highlights) do
		if entry and entry.hl then pcall(function() entry.hl:Destroy() end) end
	end
	table.clear(highlights)
end

local function syncESP()
	if not State.ESP then
		if next(highlights) then clearESP() end
		return
	end
	for plr, entry in pairs(highlights) do
		if not plr.Parent or not plr.Character or entry.char ~= plr.Character then
			if entry and entry.hl then pcall(function() entry.hl:Destroy() end) end
			highlights[plr] = nil
		end
	end
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and not highlights[plr] then
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				local ok, hl = pcall(function()
					local h = Instance.new("Highlight")
					h.FillTransparency = 0.7
					h.OutlineColor = Color3.fromRGB(140, 210, 255)
					h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					h.Adornee = plr.Character
					h.Parent = ESPFolder
					return h
				end)
				if ok and hl then highlights[plr] = { char = plr.Character, hl = hl } end
			end
		end
	end
end

createGlassButton(1, "Aimbot: KAPALI", function(b)
	State.Aimbot = not State.Aimbot
	b.Text = "Aimbot: " .. (State.Aimbot and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.Aimbot and Color3.fromRGB(90, 210, 255) or Color3.fromRGB(255, 255, 255)
	if not State.Aimbot then resetCamera() end
end)

createGlassButton(2, "Mod: DİREKT", function(b)
	State.Snap = not State.Snap
	b.Text = "Mod: " .. (State.Snap and "DİREKT" or "YUMUŞAK")
end)

createGlassButton(3, "Hedef: KAFA", function(b)
	State.Part = (State.Part == "Head") and "HumanoidRootPart" or "Head"
	b.Text = "Hedef: " .. (State.Part == "Head" and "KAFA" or "GÖVDE")
end)

local fovs = { 120, 220, 360, 9999 }
local fovIdx = 2
createGlassButton(4, "FOV: 220", function(b)
	fovIdx = (fovIdx % #fovs) + 1
	State.FOV = fovs[fovIdx]
	b.Text = "FOV: " .. (State.FOV >= 9999 and "FULL" or tostring(State.FOV))
end)

createGlassButton(5, "Team Check: KAPALI", function(b)
	State.TeamCheck = not State.TeamCheck
	b.Text = "Team Check: " .. (State.TeamCheck and "AÇIK" or "KAPALI")
end)

createGlassButton(6, "Wall Check: AÇIK", function(b)
	State.WallCheck = not State.WallCheck
	b.Text = "Wall Check: " .. (State.WallCheck and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.WallCheck and Color3.fromRGB(90, 210, 255) or Color3.fromRGB(255, 255, 255)
end)

createGlassButton(7, "ESP: KAPALI", function(b)
	State.ESP = not State.ESP
	b.Text = "ESP: " .. (State.ESP and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.ESP and Color3.fromRGB(90, 210, 255) or Color3.fromRGB(255, 255, 255)
	syncESP()
end)

createGlassButton(8, "Auto Fire: KAPALI", function(b)
	State.AutoFire = not State.AutoFire
	b.Text = "Auto Fire: " .. (State.AutoFire and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.AutoFire and Color3.fromRGB(90, 210, 255) or Color3.fromRGB(255, 255, 255)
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

-- Mobil ateş butonu bulucu + tetikleyici
local FIRE_KEYWORDS = { fire = 10, shoot = 10, attack = 8, ates = 10, ["ateş"] = 10, trigger = 8, gun = 6, m1 = 7 }
local cachedFireBtn, lastScan, isFiringBtn, lastFire = nil, 0, false, 0

local function scoreFireButton(obj)
	if not (obj:IsA("GuiButton") and obj.Visible) then return 0 end
	if obj.AbsoluteSize.X < 34 or obj.AbsoluteSize.Y < 34 then return 0 end
	local score = 0
	local name = string.lower(obj.Name)
	local text = obj:IsA("TextButton") and string.lower(obj.Text) or ""
	for kw, weight in pairs(FIRE_KEYWORDS) do
		if string.find(name, kw, 1, true) or string.find(text, kw, 1, true) then score += weight end
	end
	local cam = workspace.CurrentCamera
	if cam and obj.AbsolutePosition.X > cam.ViewportSize.X * 0.65 and obj.AbsolutePosition.Y > cam.ViewportSize.Y * 0.35 then
		score += 2
	end
	return score
end

local function findMobileFireButton()
	if cachedFireBtn and cachedFireBtn.Parent and cachedFireBtn.Visible then return cachedFireBtn end
	if os.clock() - lastScan < 0.75 then return nil end
	lastScan = os.clock()
	local bestBtn, bestScore = nil, 5
	local roots = { LocalPlayer:FindFirstChild("PlayerGui") }
	local okCore, coreGui = pcall(function() return game:GetService("CoreGui") end)
	if okCore and coreGui then table.insert(roots, coreGui) end
	for _, root in ipairs(roots) do
		if root then
			for _, gui in ipairs(root:GetChildren()) do
				if (gui:IsA("ScreenGui") or gui:IsA("Folder")) and gui ~= ScreenGui then
					if not gui:IsA("ScreenGui") or gui.Enabled then
						for _, obj in ipairs(gui:GetDescendants()) do
							local s = scoreFireButton(obj)
							if s > bestScore then bestScore, bestBtn = s, obj end
						end
					end
				end
			end
		end
	end
	cachedFireBtn = bestBtn
	return bestBtn
end

local function fireGuiButton(btn)
	if isFiringBtn then return end
	isFiringBtn = true
	task.spawn(function()
		pcall(function()
			if typeof(firesignal) == "function" then
				if btn.MouseButton1Down then firesignal(btn.MouseButton1Down) end
				if btn.InputBegan then firesignal(btn.InputBegan, Enum.UserInputType.Touch) end
				if btn.Activated then firesignal(btn.Activated) end
				if btn.MouseButton1Click then firesignal(btn.MouseButton1Click) end
				task.wait(0.05)
				if btn.MouseButton1Up then firesignal(btn.MouseButton1Up) end
				if btn.InputEnded then firesignal(btn.InputEnded, Enum.UserInputType.Touch) end
			elseif typeof(getconnections) == "function" then
				for _, sigName in ipairs({ "MouseButton1Down", "Activated", "MouseButton1Click" }) do
					local ok, conns = pcall(function() return getconnections(btn[sigName]) end)
					if ok and type(conns) == "table" then
						for _, c in ipairs(conns) do if c.Function then pcall(c.Function) end end
					end
				end
			end
		end)
		isFiringBtn = false
	end)
end

local function tryAutoFire()
	if not State.AutoFire or not State.Aimbot then return end
	if os.clock() - lastFire < 0.16 then return end
	lastFire = os.clock()
	local fireBtn = findMobileFireButton()
	if fireBtn then fireGuiButton(fireBtn); return end
	local char = LocalPlayer.Character
	local tool = char and char:FindFirstChildOfClass("Tool")
	if tool then pcall(function() tool:Activate() end) end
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

local function getClosestTarget(cam)
	local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
	local best, bestWorldDist = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			if State.TeamCheck and plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then continue end
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local part = plr.Character:FindFirstChild(State.Part) or plr.Character:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and part then
				local pos, onScreen = cam:WorldToViewportPoint(part.Position)
				local screenDist = (Vector2.new(pos.X, pos.Y) - center).Magnitude
				local inFov = (State.FOV >= 9999) or (onScreen and pos.Z > 0 and screenDist <= State.FOV)
				if inFov and isVisible(cam, plr.Character, part) then
					local worldDist = (part.Position - cam.CFrame.Position).Magnitude
					if worldDist < bestWorldDist then bestWorldDist, best = worldDist, part end
				end
			end
		end
	end
	return best
end

local function updateLoop()
	pcall(function()
		syncESP()
		if not State.Aimbot then resetCamera(); return end
		local myChar = LocalPlayer.Character
		local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
		if not myHum or myHum.Health <= 0 then resetCamera(); return end
		local cam = workspace.CurrentCamera
		if not cam then return end
		local target = getClosestTarget(cam)
		if not target then resetCamera(); return end
		if State.Snap then
			local root = myChar:FindFirstChild("HumanoidRootPart")
			local head = myChar:FindFirstChild("Head")
			local camPos = (head and (head.Position + Vector3.new(0, 0.35, 0)))
				or (root and (root.Position + Vector3.new(0, 1.8, 0)))
				or cam.CFrame.Position
			if cam.CameraSubject ~= myHum then cam.CameraSubject = myHum end
			cam.CameraType = Enum.CameraType.Scriptable
			cam.CFrame = CFrame.lookAt(camPos, target.Position)
		else
			resetCamera()
			cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, target.Position), 0.25)
		end
		tryAutoFire()
	end)
end

pcall(function() RunService:UnbindFromRenderStep("GlassTribalAimLock") end)
RunService:BindToRenderStep("GlassTribalAimLock", Enum.RenderPriority.Camera.Value + 200, updateLoop)

Players.PlayerRemoving:Connect(function(plr)
	if highlights[plr] then pcall(function() highlights[plr].hl:Destroy() end); highlights[plr] = nil end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
	cachedFireBtn = nil
	resetCamera()
	local hum = char:WaitForChild("Humanoid", 5)
	local cam = workspace.CurrentCamera
	if hum and cam then cam.CameraSubject = hum end
	task.wait(0.25)
	syncESP()
end)
