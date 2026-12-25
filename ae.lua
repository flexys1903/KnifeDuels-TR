local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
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

for _, name in ipairs({ "DeltaAimbotMenu", "DeltaAimbotBtn", "DeltaAimbotESP", "DeltaSimpleMenu", "DeltaGlassMenu" }) do
	local old = parentGui:FindFirstChild(name)
	if old then pcall(function() old:Destroy() end) end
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

-- Menü GUI
local MenuGui = Instance.new("ScreenGui")
MenuGui.Name = "DeltaAimbotMenu"
MenuGui.ResetOnSpawn = false
MenuGui.IgnoreGuiInset = false
MenuGui.DisplayOrder = 100
MenuGui.Parent = parentGui

local ESPFolder = workspace:FindFirstChild("DeltaAimbotESP")
if not ESPFolder then
	ESPFolder = Instance.new("Folder")
	ESPFolder.Name = "DeltaAimbotESP"
	ESPFolder.Parent = workspace
end

local Menu = Instance.new("Frame")
Menu.Size = UDim2.new(0, 260, 0, 377)
Menu.Position = UDim2.new(0.5, -130, 0.5, -188)
Menu.BackgroundColor3 = Color3.fromRGB(20, 24, 34)
Menu.BorderSizePixel = 0
Menu.Active = true
Menu.Draggable = true
Menu.Visible = true
Menu.Parent = MenuGui

-- Hafif desen katmanı
local StripeA = Instance.new("Frame")
StripeA.Size = UDim2.new(1, 0, 1, 0)
StripeA.BackgroundColor3 = Color3.fromRGB(45, 75, 130)
StripeA.BackgroundTransparency = 0.82
StripeA.BorderSizePixel = 0
StripeA.Parent = Menu

local Grad = Instance.new("UIGradient")
Grad.Rotation = 45
Grad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 45, 75)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(16, 18, 26)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 35, 75)),
})
Grad.Parent = StripeA

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -16, 0, 34)
Title.Position = UDim2.new(0, 10, 0, 4)
Title.BackgroundTransparency = 1
Title.Text = "AIMBOT MENU"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 14
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Menu

local function makeBtn(index, text, onClick)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -20, 0, 34)
	b.Position = UDim2.new(0, 10, 0, 40 + (index - 1) * 41)
	b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	b.BackgroundTransparency = 0.78
	b.BorderSizePixel = 0
	b.Text = text
	b.TextColor3 = Color3.new(1, 1, 1)
	b.TextSize = 12
	b.Font = Enum.Font.GothamBold
	b.Parent = Menu

	local busy = false
	local function run()
		if busy then return end
		busy = true
		onClick(b)
		task.delay(0.12, function() busy = false end)
	end
	b.MouseButton1Click:Connect(run)
	b.Activated:Connect(run)
	return b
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
		if entry and entry.hl then
			pcall(function() entry.hl:Destroy() end)
		end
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
					h.OutlineColor = Color3.new(1, 1, 1)
					h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					h.Adornee = plr.Character
					h.Parent = ESPFolder
					return h
				end)
				if ok and hl then
					highlights[plr] = { char = plr.Character, hl = hl }
				end
			end
		end
	end
end

makeBtn(1, "Aimbot: KAPALI", function(b)
	State.Aimbot = not State.Aimbot
	b.Text = "Aimbot: " .. (State.Aimbot and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.Aimbot and Color3.fromRGB(60, 210, 140) or Color3.new(1, 1, 1)
	if not State.Aimbot then resetCamera() end
end)

makeBtn(2, "Mod: DİREKT", function(b)
	State.Snap = not State.Snap
	b.Text = "Mod: " .. (State.Snap and "DİREKT" or "YUMUŞAK")
end)

makeBtn(3, "Hedef: KAFA", function(b)
	if State.Part == "Head" then
		State.Part = "HumanoidRootPart"
		b.Text = "Hedef: GÖVDE"
	else
		State.Part = "Head"
		b.Text = "Hedef: KAFA"
	end
end)

local fovs = { 120, 220, 360, 9999 }
local fovIdx = 2
makeBtn(4, "FOV: 220", function(b)
	fovIdx = (fovIdx % #fovs) + 1
	State.FOV = fovs[fovIdx]
	b.Text = "FOV: " .. (State.FOV >= 9999 and "FULL" or tostring(State.FOV))
end)

makeBtn(5, "Team Check: KAPALI", function(b)
	State.TeamCheck = not State.TeamCheck
	b.Text = "Team Check: " .. (State.TeamCheck and "AÇIK" or "KAPALI")
end)

makeBtn(6, "Wall Check: AÇIK", function(b)
	State.WallCheck = not State.WallCheck
	b.Text = "Wall Check: " .. (State.WallCheck and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.WallCheck and Color3.fromRGB(60, 210, 140) or Color3.new(1, 1, 1)
end)

makeBtn(7, "ESP: KAPALI", function(b)
	State.ESP = not State.ESP
	b.Text = "ESP: " .. (State.ESP and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.ESP and Color3.fromRGB(60, 210, 140) or Color3.new(1, 1, 1)
	syncESP()
end)

makeBtn(8, "Auto Fire: KAPALI", function(b)
	State.AutoFire = not State.AutoFire
	b.Text = "Auto Fire: " .. (State.AutoFire and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.AutoFire and Color3.fromRGB(60, 210, 140) or Color3.new(1, 1, 1)
end)

-- Aç / Kapa Butonu
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 86, 0, 36)
ToggleBtn.Position = UDim2.new(0, 14, 0, 90)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 36, 52)
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Text = "KAPAT"
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
ToggleBtn.TextSize = 12
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = MenuGui

local tBusy = false
local function toggleMenu()
	if tBusy then return end
	tBusy = true
	Menu.Visible = not Menu.Visible
	ToggleBtn.Text = Menu.Visible and "KAPAT" or "MENU"
	task.delay(0.12, function() tBusy = false end)
end
ToggleBtn.MouseButton1Click:Connect(toggleMenu)
ToggleBtn.Activated:Connect(toggleMenu)

-- Mobil ateş butonu puanlayıcı (yanlış butona basmayı azaltır)
local FIRE_KEYWORDS = {
	fire = 10,
	shoot = 10,
	attack = 8,
	ates = 10,
	["ateş"] = 10,
	trigger = 8,
	gun = 6,
	m1 = 7,
}

local cachedFireBtn = nil
local lastScan = 0

local function scoreFireButton(obj)
	if not (obj:IsA("GuiButton") and obj.Visible) then return 0 end
	if obj.AbsoluteSize.X < 34 or obj.AbsoluteSize.Y < 34 then return 0 end

	local score = 0
	local name = string.lower(obj.Name)
	local text = obj:IsA("TextButton") and string.lower(obj.Text) or ""

	for kw, weight in pairs(FIRE_KEYWORDS) do
		if string.find(name, kw, 1, true) or string.find(text, kw, 1, true) then
			score += weight
		end
	end

	local cam = workspace.CurrentCamera
	if cam and obj.AbsolutePosition.X > cam.ViewportSize.X * 0.65 and obj.AbsolutePosition.Y > cam.ViewportSize.Y * 0.35 then
		score += 2
	end

	return score
end

local function findMobileFireButton()
	if cachedFireBtn and cachedFireBtn.Parent and cachedFireBtn.Visible then
		return cachedFireBtn
	end

	if os.clock() - lastScan < 0.75 then
		return nil
	end
	lastScan = os.clock()

	local bestBtn, bestScore = nil, 5
	local roots = { LocalPlayer:FindFirstChild("PlayerGui") }
	local okCore, coreGui = pcall(function() return game:GetService("CoreGui") end)
	if okCore and coreGui then table.insert(roots, coreGui) end

	for _, root in ipairs(roots) do
		if root then
			for _, gui in ipairs(root:GetChildren()) do
				if (gui:IsA("ScreenGui") or gui:IsA("Folder")) and gui ~= MenuGui then
					if not gui:IsA("ScreenGui") or gui.Enabled then
						for _, obj in ipairs(gui:GetDescendants()) do
							local s = scoreFireButton(obj)
							if s > bestScore then
								bestScore = s
								bestBtn = obj
							end
						end
					end
				end
			end
		end
	end

	cachedFireBtn = bestBtn
	return bestBtn
end

local isFiringBtn = false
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
						for _, c in ipairs(conns) do
							if c.Function then pcall(c.Function) end
						end
					end
				end
			end
		end)
		isFiringBtn = false
	end)
end

local lastFire = 0
local function tryAutoFire()
	if not State.AutoFire or not State.Aimbot then return end
	if os.clock() - lastFire < 0.16 then return end
	lastFire = os.clock()

	local fireBtn = findMobileFireButton()
	if fireBtn then
		fireGuiButton(fireBtn)
		return
	end

	local char = LocalPlayer.Character
	local tool = char and char:FindFirstChildOfClass("Tool")
	if tool then
		pcall(function() tool:Activate() end)
	end
end

-- Duvar Kontrolü
local function isVisible(cam, targetCharacter, targetPart)
	if not State.WallCheck then
		return true
	end

	local origin = cam.CFrame.Position
	local direction = targetPart.Position - origin
	local ignoreList = { ESPFolder }
	if LocalPlayer.Character then
		table.insert(ignoreList, LocalPlayer.Character)
	end

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.IgnoreWater = true

	for _ = 1, 5 do
		params.FilterDescendantsInstances = ignoreList
		local result = workspace:Raycast(origin, direction, params)
		if not result then
			return true
		end

		local hit = result.Instance
		if hit:IsDescendantOf(targetCharacter) then
			return true
		end

		local isTransparent = hit.Transparency >= 0.9
		local isNonSolid = (not hit.CanCollide) and (hit.Name ~= "Terrain")
		if isTransparent or isNonSolid then
			table.insert(ignoreList, hit)
		else
			return false
		end
	end

	return false
end

-- Hedef Bulma
local function getClosestTarget(cam)
	local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
	local best = nil
	local bestWorldDist = math.huge

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			if State.TeamCheck and plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then
				continue
			end
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local part = plr.Character:FindFirstChild(State.Part) or plr.Character:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and part then
				local pos, onScreen = cam:WorldToViewportPoint(part.Position)
				local screenDist = (Vector2.new(pos.X, pos.Y) - center).Magnitude
				local inFov = (State.FOV >= 9999) or (onScreen and pos.Z > 0 and screenDist <= State.FOV)
				if inFov and isVisible(cam, plr.Character, part) then
					local worldDist = (part.Position - cam.CFrame.Position).Magnitude
					if worldDist < bestWorldDist then
						bestWorldDist = worldDist
						best = part
					end
				end
			end
		end
	end
	return best
end

local function updateLoop()
	pcall(function()
		syncESP()

		if not State.Aimbot then
			resetCamera()
			return
		end

		local myChar = LocalPlayer.Character
		local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
		if not myHum or myHum.Health <= 0 then
			resetCamera()
			return
		end

		local cam = workspace.CurrentCamera
		if not cam then return end

		local target = getClosestTarget(cam)
		if not target then
			resetCamera()
			return
		end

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
			local goalSmooth = CFrame.lookAt(cam.CFrame.Position, target.Position)
			cam.CFrame = cam.CFrame:Lerp(goalSmooth, 0.25)
		end

		tryAutoFire()
	end)
end

pcall(function()
	RunService:UnbindFromRenderStep("DeltaAimbotLock")
end)
RunService:BindToRenderStep("DeltaAimbotLock", Enum.RenderPriority.Camera.Value + 200, updateLoop)

Players.PlayerRemoving:Connect(function(plr)
	if highlights[plr] then
		pcall(function() highlights[plr].hl:Destroy() end)
		highlights[plr] = nil
	end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
	cachedFireBtn = nil
	resetCamera()
	local hum = char:WaitForChild("Humanoid", 5)
	local cam = workspace.CurrentCamera
	if hum and cam then
		cam.CameraSubject = hum
	end
	task.wait(0.25)
	syncESP()
end)
