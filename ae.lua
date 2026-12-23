local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local parentGui = (typeof(gethui) == "function" and gethui()) or CoreGui

for _, name in ipairs({ "DeltaAimbotMenu", "DeltaAimbotESP" }) do
	local old = parentGui:FindFirstChild(name)
	if old then old:Destroy() end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DeltaAimbotMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = parentGui

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "DeltaAimbotESP"
ESPFolder.Parent = parentGui

local State = {
	Aimbot = false,
	Snap = true, -- true: anında kilitle, false: yumuşak
	Part = "Head", -- "Head" veya "HumanoidRootPart"
	FOV = 220,
	ESP = false,
	TeamCheck = false,
}

-- Aç/Kapa Butonu
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 76, 0, 34)
ToggleBtn.Position = UDim2.new(0, 14, 0, 60)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(28, 30, 38)
ToggleBtn.Text = "MENU"
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
ToggleBtn.TextSize = 12
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim2.new(0, 8)

-- Ana Menü
local Menu = Instance.new("Frame")
Menu.Size = UDim2.new(0, 265, 0, 275)
Menu.Position = UDim2.new(0.5, -132, 0.5, -137)
Menu.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
Menu.BorderSizePixel = 0
Menu.Active = true
Menu.Draggable = true
Menu.Visible = true
Menu.Parent = ScreenGui
Instance.new("UICorner", Menu).CornerRadius = UDim2.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(255, 255, 255)
Stroke.Transparency = 0.75
Stroke.Parent = Menu

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -16, 0, 34)
Title.Position = UDim2.new(0, 12, 0, 4)
Title.BackgroundTransparency = 1
Title.Text = "AIMBOT MENU"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 14
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Menu

local List = Instance.new("Frame")
List.Size = UDim2.new(1, -24, 1, -48)
List.Position = UDim2.new(0, 12, 0, 40)
List.BackgroundTransparency = 1
List.Parent = Menu

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim2.new(0, 7)
Layout.Parent = List

local function makeBtn(text, onClick)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 34)
	b.BackgroundColor3 = Color3.fromRGB(34, 38, 48)
	b.Text = text
	b.TextColor3 = Color3.new(1, 1, 1)
	b.TextSize = 12
	b.Font = Enum.Font.GothamSemibold
	b.Parent = List
	Instance.new("UICorner", b).CornerRadius = UDim2.new(0, 7)
	b.MouseButton1Click:Connect(function() onClick(b) end)
	return b
end

-- 1) Aimbot Aç/Kapa
makeBtn("Aimbot: KAPALI", function(b)
	State.Aimbot = not State.Aimbot
	b.Text = "Aimbot: " .. (State.Aimbot and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.Aimbot and Color3.fromRGB(40, 130, 90) or Color3.fromRGB(34, 38, 48)
end)

-- 2) Mod: Direkt / Yumuşak
makeBtn("Mod: DİREKT", function(b)
	State.Snap = not State.Snap
	b.Text = "Mod: " .. (State.Snap and "DİREKT" or "YUMUŞAK")
end)

-- 3) Hedef: Kafa / Gövde
makeBtn("Hedef: KAFA", function(b)
	if State.Part == "Head" then
		State.Part = "HumanoidRootPart"
		b.Text = "Hedef: GÖVDE"
	else
		State.Part = "Head"
		b.Text = "Hedef: KAFA"
	end
end)

-- 4) FOV
local fovs = { 120, 220, 360, 9999 }
local fovIdx = 2
makeBtn("FOV: 220", function(b)
	fovIdx = (fovIdx % #fovs) + 1
	State.FOV = fovs[fovIdx]
	b.Text = "FOV: " .. (State.FOV >= 9999 and "FULL" or tostring(State.FOV))
end)

-- 5) Takım Kontrolü
makeBtn("Team Check: KAPALI", function(b)
	State.TeamCheck = not State.TeamCheck
	b.Text = "Team Check: " .. (State.TeamCheck and "AÇIK" or "KAPALI")
end)

-- 6) ESP
local highlights = {}
local function clearESP()
	for _, h in pairs(highlights) do if h then h:Destroy() end end
	table.clear(highlights)
end

makeBtn("ESP: KAPALI", function(b)
	State.ESP = not State.ESP
	b.Text = "ESP: " .. (State.ESP and "AÇIK" or "KAPALI")
	b.BackgroundColor3 = State.ESP and Color3.fromRGB(40, 130, 90) or Color3.fromRGB(34, 38, 48)
	if not State.ESP then clearESP() end
end)

local function getClosestTarget()
	local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
	local best, bestDist = nil, State.FOV

	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character then
			if State.TeamCheck and plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then
				continue
			end
			local hum = plr.Character:FindFirstChildOfClass("Humanoid")
			local part = plr.Character:FindFirstChild(State.Part) or plr.Character:FindFirstChild("HumanoidRootPart")
			if hum and hum.Health > 0 and part then
				local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
				if onScreen and pos.Z > 0 then
					local d = (Vector2.new(pos.X, pos.Y) - center).Magnitude
					if d < bestDist then
						bestDist = d
						best = part
					end
				end
			end
		end
	end
	return best
end

RunService:BindToRenderStep("DeltaHardAimbot", Enum.RenderPriority.Camera.Value + 1, function()
	if State.ESP then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= LocalPlayer and plr.Character and not highlights[plr] then
				local h = Instance.new("Highlight")
				h.FillTransparency = 0.7
				h.OutlineColor = Color3.new(1, 1, 1)
				h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				h.Adornee = plr.Character
				h.Parent = ESPFolder
				highlights[plr] = h
			end
		end
	end

	if State.Aimbot then
		local target = getClosestTarget()
		if target then
			local goal = CFrame.lookAt(Camera.CFrame.Position, target.Position)
			Camera.CFrame = State.Snap and goal or Camera.CFrame:Lerp(goal, 0.25)
		end
	end
end)

ToggleBtn.MouseButton1Click:Connect(function()
	Menu.Visible = not Menu.Visible
end)
