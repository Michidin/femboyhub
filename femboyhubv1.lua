local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("FemboyHubGui") then
	playerGui.FemboyHubGui:Destroy()
end

if playerGui:FindFirstChild("FemboyHubFovOverlay") then
	playerGui.FemboyHubFovOverlay:Destroy()
end

if SoundService:FindFirstChild("FemboyHubMusic") then
	SoundService.FemboyHubMusic:Destroy()
end

local bgMusic = Instance.new("Sound")
bgMusic.Name = "FemboyHubMusic"
bgMusic.Looped = true
bgMusic.Volume = 0.45
bgMusic.Parent = SoundService

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FemboyHubGui"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Tela de Loading (aparece antes do menu)
local loadingFrame = Instance.new("Frame")
loadingFrame.Name = "LoadingFrame"
loadingFrame.Size = UDim2.new(0, 340, 0, 175)
loadingFrame.Position = UDim2.new(0.5, -170, 0.5, -87)
loadingFrame.BackgroundColor3 = Color3.fromRGB(28, 12, 22)
loadingFrame.BorderSizePixel = 0
loadingFrame.ZIndex = 20
loadingFrame.Parent = screenGui

Instance.new("UICorner", loadingFrame).CornerRadius = UDim.new(0, 14)

local loadingStroke = Instance.new("UIStroke")
loadingStroke.Color = Color3.fromRGB(255, 105, 180)
loadingStroke.Thickness = 1.8
loadingStroke.Transparency = 0.15
loadingStroke.Parent = loadingFrame

local loadingTitle = Instance.new("TextLabel")
loadingTitle.Size = UDim2.new(1, -24, 0, 30)
loadingTitle.Position = UDim2.new(0, 12, 0, 14)
loadingTitle.BackgroundTransparency = 1
loadingTitle.Text = "Femboy Hub"
loadingTitle.TextColor3 = Color3.fromRGB(255, 140, 200)
loadingTitle.TextSize = 20
loadingTitle.Font = Enum.Font.GothamBlack
loadingTitle.ZIndex = 21
loadingTitle.Parent = loadingFrame

local loadingAscii = Instance.new("TextLabel")
loadingAscii.Size = UDim2.new(1, -24, 0, 22)
loadingAscii.Position = UDim2.new(0, 12, 0, 44)
loadingAscii.BackgroundTransparency = 1
loadingAscii.Text = "♡  (｡•̀ᴗ-)✧  ★  pink.ui  ★  ♡"
loadingAscii.TextColor3 = Color3.fromRGB(255, 195, 226)
loadingAscii.TextSize = 12
loadingAscii.Font = Enum.Font.Code
loadingAscii.ZIndex = 21
loadingFrame.Parent = screenGui
loadingAscii.Parent = loadingFrame

local loadingStatus = Instance.new("TextLabel")
loadingStatus.Size = UDim2.new(1, -24, 0, 20)
loadingStatus.Position = UDim2.new(0, 12, 0, 76)
loadingStatus.BackgroundTransparency = 1
loadingStatus.Text = "Iniciando módulos..."
loadingStatus.TextColor3 = Color3.fromRGB(235, 185, 212)
loadingStatus.TextSize = 12
loadingStatus.Font = Enum.Font.GothamMedium
loadingStatus.ZIndex = 21
loadingStatus.Parent = loadingFrame

local barBg = Instance.new("Frame")
barBg.Size = UDim2.new(1, -36, 0, 16)
barBg.Position = UDim2.new(0, 18, 0, 106)
barBg.BackgroundColor3 = Color3.fromRGB(54, 22, 42)
barBg.BorderSizePixel = 0
barBg.ZIndex = 21
barBg.Parent = loadingFrame
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
barFill.BorderSizePixel = 0
barFill.ZIndex = 22
barFill.Parent = barBg
Instance.new("UICorner", barFill).CornerRadius = UDim.new(1, 0)

local barGrad = Instance.new("UIGradient")
barGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 58, 152)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 165, 214))
})
barGrad.Parent = barFill

local pctLabel = Instance.new("TextLabel")
pctLabel.Size = UDim2.new(1, -24, 0, 18)
pctLabel.Position = UDim2.new(0, 12, 0, 132)
pctLabel.BackgroundTransparency = 1
pctLabel.Text = "0%"
pctLabel.TextColor3 = Color3.fromRGB(255, 155, 208)
pctLabel.TextSize = 12
pctLabel.Font = Enum.Font.GothamBold
pctLabel.ZIndex = 21
pctLabel.Parent = loadingFrame

-- Overlay para FOV e Crosshair (não bloqueia cliques)
local fovOverlayGui = Instance.new("ScreenGui")
fovOverlayGui.Name = "FemboyHubFovOverlay"
fovOverlayGui.ResetOnSpawn = false
fovOverlayGui.IgnoreGuiInset = true
fovOverlayGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
fovOverlayGui.Parent = playerGui

local fovCircle = Instance.new("Frame")
fovCircle.Name = "FovCircle"
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
fovCircle.Size = UDim2.new(0, 300, 0, 300)
fovCircle.BackgroundTransparency = 1
fovCircle.Visible = false
fovCircle.Parent = fovOverlayGui

Instance.new("UICorner", fovCircle).CornerRadius = UDim.new(1, 0)

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(255, 78, 166)
fovStroke.Thickness = 2
fovStroke.Transparency = 0.15
fovStroke.Parent = fovCircle

local crosshairHolder = Instance.new("Frame")
crosshairHolder.Name = "CrosshairHolder"
crosshairHolder.AnchorPoint = Vector2.new(0.5, 0.5)
crosshairHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
crosshairHolder.Size = UDim2.new(0, 28, 0, 28)
crosshairHolder.BackgroundTransparency = 1
crosshairHolder.Visible = false
crosshairHolder.Parent = fovOverlayGui

local function makeCrossBar(size, pos)
	local bar = Instance.new("Frame")
	bar.Size = size
	bar.Position = pos
	bar.BackgroundColor3 = Color3.fromRGB(255, 78, 166)
	bar.BorderSizePixel = 0
	bar.Parent = crosshairHolder
	return bar
end

local chTop = makeCrossBar(UDim2.new(0, 2, 0, 7), UDim2.new(0.5, -1, 0, 0))
local chBottom = makeCrossBar(UDim2.new(0, 2, 0, 7), UDim2.new(0.5, -1, 1, -7))
local chLeft = makeCrossBar(UDim2.new(0, 7, 0, 2), UDim2.new(0, 0, 0.5, -1))
local chRight = makeCrossBar(UDim2.new(0, 7, 0, 2), UDim2.new(1, -7, 0.5, -1))
local chDot = makeCrossBar(UDim2.new(0, 2, 0, 2), UDim2.new(0.5, -1, 0.5, -1))

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 485, 0, 350)
mainFrame.Position = UDim2.new(0.5, -242, 0.5, -175)
mainFrame.BackgroundColor3 = Color3.fromRGB(28, 12, 22)
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.ClipsDescendants = true
mainFrame.Visible = false
mainFrame.Parent = screenGui

Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 14)

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(255, 105, 180)
mainStroke.Thickness = 1.6
mainStroke.Transparency = 0.2
mainStroke.Parent = mainFrame

local wallpaperImage = Instance.new("ImageLabel")
wallpaperImage.Name = "WallpaperImage"
wallpaperImage.Size = UDim2.new(1, 0, 1, -44)
wallpaperImage.Position = UDim2.new(0, 0, 0, 44)
wallpaperImage.BackgroundTransparency = 1
wallpaperImage.Image = ""
wallpaperImage.ImageTransparency = 0.72
wallpaperImage.ScaleType = Enum.ScaleType.Crop
wallpaperImage.ZIndex = 1
wallpaperImage.Parent = mainFrame

local asciiArt = [[
  . . .   *   .   . .   *   .   . .
   (  >‿< )   ♡   ♪   (  • ω • )   ✦
  /  |   |  \       /  |   |  \
 ~~~~~~~~~~~~~~~~~~★~~~~~~~~~~~~~~~~~~
  *   .   .   ♡   .   .   *   .   .
   /\_/\     ♪     /\_/\     ♡
  ( •.• )         ( ^.^ )
   > ^ <     ✦     > ^ <
 ~~~~~~~~~~~~~~~~~~☆~~~~~~~~~~~~~~~~~~
]]

local asciiWallpaper = Instance.new("TextLabel")
asciiWallpaper.Name = "AsciiWallpaper"
asciiWallpaper.Size = UDim2.new(1, 0, 1, -44)
asciiWallpaper.Position = UDim2.new(0, 0, 0, 44)
asciiWallpaper.BackgroundTransparency = 1
asciiWallpaper.Text = asciiArt
asciiWallpaper.TextColor3 = Color3.fromRGB(255, 130, 195)
asciiWallpaper.TextTransparency = 0.84
asciiWallpaper.TextSize = 12
asciiWallpaper.Font = Enum.Font.Code
asciiWallpaper.ZIndex = 1
asciiWallpaper.Parent = mainFrame

local topBar = Instance.new("Frame")
topBar.Name = "TopBar"
topBar.Size = UDim2.new(1, 0, 0, 44)
topBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
topBar.BorderSizePixel = 0
topBar.ZIndex = 3
topBar.Parent = mainFrame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 14)

local topFix = Instance.new("Frame")
topFix.Size = UDim2.new(1, 0, 0, 14)
topFix.Position = UDim2.new(0, 0, 1, -14)
topFix.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
topFix.BorderSizePixel = 0
topFix.ZIndex = 3
topFix.Parent = topBar

local topGradient = Instance.new("UIGradient")
topGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 58, 152)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 152, 206))
})
topGradient.Parent = topBar

local fixGradient = topGradient:Clone()
fixGradient.Parent = topFix

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(0, 145, 1, 0)
titleLabel.Position = UDim2.new(0, 14, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Femboy Hub"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 19
titleLabel.Font = Enum.Font.GothamBlack
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.ZIndex = 4
titleLabel.Parent = topBar

local badgeLabel = Instance.new("TextLabel")
badgeLabel.Size = UDim2.new(0, 62, 0, 20)
badgeLabel.Position = UDim2.new(0, 134, 0.5, -10)
badgeLabel.BackgroundColor3 = Color3.fromRGB(45, 15, 32)
badgeLabel.BackgroundTransparency = 0.25
badgeLabel.Text = "EXTRAS"
badgeLabel.TextColor3 = Color3.fromRGB(255, 215, 236)
badgeLabel.TextSize = 9
badgeLabel.Font = Enum.Font.GothamBold
badgeLabel.ZIndex = 4
badgeLabel.Parent = topBar
Instance.new("UICorner", badgeLabel).CornerRadius = UDim.new(1, 0)

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 28, 0, 28)
minBtn.Position = UDim2.new(1, -68, 0.5, -14)
minBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
minBtn.BackgroundTransparency = 0.78
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.TextSize = 18
minBtn.Font = Enum.Font.GothamBold
minBtn.ZIndex = 4
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 8)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -34, 0.5, -14)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.BackgroundTransparency = 0.78
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 18
closeBtn.Font = Enum.Font.GothamBold
closeBtn.ZIndex = 4
closeBtn.Parent = topBar
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)

local bodyFrame = Instance.new("Frame")
bodyFrame.Name = "BodyFrame"
bodyFrame.Size = UDim2.new(1, 0, 1, -44)
bodyFrame.Position = UDim2.new(0, 0, 0, 44)
bodyFrame.BackgroundTransparency = 1
bodyFrame.ZIndex = 2
bodyFrame.Parent = mainFrame

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 124, 1, -16)
sidebar.Position = UDim2.new(0, 10, 0, 8)
sidebar.BackgroundColor3 = Color3.fromRGB(48, 20, 37)
sidebar.BackgroundTransparency = 0.35
sidebar.BorderSizePixel = 0
sidebar.ZIndex = 2
sidebar.Parent = bodyFrame
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 10)

local contentArea = Instance.new("Frame")
contentArea.Size = UDim2.new(1, -150, 1, -16)
contentArea.Position = UDim2.new(0, 142, 0, 8)
contentArea.BackgroundColor3 = Color3.fromRGB(42, 17, 32)
contentArea.BackgroundTransparency = 0.42
contentArea.BorderSizePixel = 0
contentArea.ZIndex = 2
contentArea.Parent = bodyFrame
Instance.new("UICorner", contentArea).CornerRadius = UDim.new(0, 10)

local pages = {}
local function createPage(name, canvasHeight)
	local p = Instance.new("ScrollingFrame")
	p.Name = name
	p.Size = UDim2.new(1, 0, 1, 0)
	p.BackgroundTransparency = 1
	p.ScrollBarThickness = 4
	p.ScrollBarImageColor3 = Color3.fromRGB(255, 105, 180)
	p.CanvasSize = UDim2.new(0, 0, 0, canvasHeight or 280)
	p.Visible = false
	p.ZIndex = 3
	p.Parent = contentArea
	pages[name] = p
	return p
end

local tabMovePage = createPage("Movimento", 390)
local tabCombatPage = createPage("Combate", 460)
local tabExtrasPage = createPage("Extras", 320)
local tabVisualPage = createPage("Visual", 240)
local tabCustomPage = createPage("Custom", 260)
tabMovePage.Visible = true

local function createTabButton(text, posY, targetPage, activeDefault)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, -14, 0, 28)
	btn.Position = UDim2.new(0, 7, 0, posY)
	btn.BackgroundColor3 = activeDefault and Color3.fromRGB(255, 88, 168) or Color3.fromRGB(68, 30, 52)
	btn.Text = text
	btn.TextColor3 = Color3.fromRGB(255, 255, 255)
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamBold
	btn.ZIndex = 3
	btn.Parent = sidebar
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

	btn.MouseButton1Click:Connect(function()
		for _, pageObj in pairs(pages) do
			pageObj.Visible = (pageObj == targetPage)
		end
		for _, child in ipairs(sidebar:GetChildren()) do
			if child:IsA("TextButton") then
				child.BackgroundColor3 = (child == btn)
					and Color3.fromRGB(255, 88, 168)
					or Color3.fromRGB(68, 30, 52)
			end
		end
	end)

	return btn
end

createTabButton("Movimento", 6, tabMovePage, true)
createTabButton("Combate", 38, tabCombatPage, false)
createTabButton("Extras", 70, tabExtrasPage, false)
createTabButton("Visual", 102, tabVisualPage, false)
createTabButton("Custom", 134, tabCustomPage, false)

local sideFooter = Instance.new("TextLabel")
sideFooter.Size = UDim2.new(1, -10, 0, 44)
sideFooter.Position = UDim2.new(0, 5, 1, -50)
sideFooter.BackgroundTransparency = 1
sideFooter.Text = "♡  (｡•̀ᴗ-)✧  ♡\n★  pink.ui  ★"
sideFooter.TextColor3 = Color3.fromRGB(255, 175, 216)
sideFooter.TextTransparency = 0.25
sideFooter.TextSize = 11
sideFooter.Font = Enum.Font.Code
sideFooter.ZIndex = 3
sideFooter.Parent = sidebar

local function createToggleRow(parent, labelText, posY, onToggle)
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, -20, 0, 36)
	row.Position = UDim2.new(0, 10, 0, posY)
	row.BackgroundColor3 = Color3.fromRGB(62, 26, 47)
	row.BackgroundTransparency = 0.2
	row.BorderSizePixel = 0
	row.ZIndex = 3
	row.Parent = parent
	Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, -86, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = labelText
	lbl.TextColor3 = Color3.fromRGB(255, 234, 245)
	lbl.TextSize = 12
	lbl.Font = Enum.Font.GothamSemibold
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.ZIndex = 4
	lbl.Parent = row

	local pill = Instance.new("TextButton")
	pill.Size = UDim2.new(0, 62, 0, 22)
	pill.Position = UDim2.new(1, -72, 0.5, -11)
	pill.BackgroundColor3 = Color3.fromRGB(95, 48, 76)
	pill.Text = "OFF"
	pill.TextColor3 = Color3.fromRGB(255, 255, 255)
	pill.TextSize = 11
	pill.Font = Enum.Font.GothamBold
	pill.ZIndex = 4
	pill.Parent = row
	Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

	local state = false
	pill.MouseButton1Click:Connect(function()
		state = not state
		pill.Text = state and "ON" or "OFF"
		TweenService:Create(
			pill,
			TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ BackgroundColor3 = state and Color3.fromRGB(255, 72, 162) or Color3.fromRGB(95, 48, 76) }
		):Play()
		onToggle(state)
	end)
end

-- Aba Movimento
local speedHackEnabled = false
local selectedSpeed = 32
local jumpHackEnabled = false
local selectedJumpPower = 90
local flyEnabled = false
local flySpeed = 50
local noClipEnabled = false
local invisibleEnabled = false
local originalTransparencies = {}

local function applySpeed()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = speedHackEnabled and selectedSpeed or 16
	end
end

local function applyJump()
	local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
	if hum then
		if hum.UseJumpPower then
			hum.JumpPower = jumpHackEnabled and selectedJumpPower or 50
		else
			hum.JumpHeight = jumpHackEnabled and math.clamp(selectedJumpPower * 0.22, 7.2, 60) or 7.2
		end
	end
end

local function applyInvisible(active)
	local char = player.Character
	if not char then
		return
	end

	if active then
		for _, obj in ipairs(char:GetDescendants()) do
			if obj:IsA("BasePart") and obj.Name ~= "HumanoidRootPart" then
				if originalTransparencies[obj] == nil then
					originalTransparencies[obj] = obj.Transparency
				end
				obj.Transparency = 1
			elseif obj:IsA("Decal") then
				if originalTransparencies[obj] == nil then
					originalTransparencies[obj] = obj.Transparency
				end
				obj.Transparency = 1
			end
		end
	else
		for obj, prevVal in pairs(originalTransparencies) do
			if obj and obj.Parent then
				obj.Transparency = prevVal
			end
		end
		table.clear(originalTransparencies)
	end
end

local function stopFlyPhysics()
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.PlatformStand = false
	end
	if root then
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
end

createToggleRow(tabMovePage, "Speed Hack", 6, function(active)
	speedHackEnabled = active
	applySpeed()
end)

local speedRow = Instance.new("Frame")
speedRow.Size = UDim2.new(1, -20, 0, 32)
speedRow.Position = UDim2.new(0, 10, 0, 46)
speedRow.BackgroundColor3 = Color3.fromRGB(52, 22, 40)
speedRow.BackgroundTransparency = 0.25
speedRow.BorderSizePixel = 0
speedRow.ZIndex = 3
speedRow.Parent = tabMovePage
Instance.new("UICorner", speedRow).CornerRadius = UDim.new(0, 7)

local speedPresets = { 24, 32, 50 }
for idx, spd in ipairs(speedPresets) do
	local sBtn = Instance.new("TextButton")
	sBtn.Size = UDim2.new(0, 86, 0, 22)
	sBtn.Position = UDim2.new(0, 10 + (idx - 1) * 92, 0.5, -11)
	sBtn.BackgroundColor3 = (spd == selectedSpeed) and Color3.fromRGB(255, 78, 166) or Color3.fromRGB(82, 38, 65)
	sBtn.Text = "Vel: " .. tostring(spd)
	sBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	sBtn.TextSize = 10
	sBtn.Font = Enum.Font.GothamBold
	sBtn.ZIndex = 4
	sBtn.Parent = speedRow
	Instance.new("UICorner", sBtn).CornerRadius = UDim.new(0, 6)

	sBtn.MouseButton1Click:Connect(function()
		selectedSpeed = spd
		applySpeed()
		for _, child in ipairs(speedRow:GetChildren()) do
			if child:IsA("TextButton") then
				child.BackgroundColor3 = (child == sBtn)
					and Color3.fromRGB(255, 78, 166)
					or Color3.fromRGB(82, 38, 65)
			end
		end
	end)
end

createToggleRow(tabMovePage, "Jump Hack", 84, function(active)
	jumpHackEnabled = active
	applyJump()
end)

local jumpRow = Instance.new("Frame")
jumpRow.Size = UDim2.new(1, -20, 0, 32)
jumpRow.Position = UDim2.new(0, 10, 0, 124)
jumpRow.BackgroundColor3 = Color3.fromRGB(52, 22, 40)
jumpRow.BackgroundTransparency = 0.25
jumpRow.BorderSizePixel = 0
jumpRow.ZIndex = 3
jumpRow.Parent = tabMovePage
Instance.new("UICorner", jumpRow).CornerRadius = UDim.new(0, 7)

local jumpPresets = { 75, 90, 130 }
for idx, jmp in ipairs(jumpPresets) do
	local jBtn = Instance.new("TextButton")
	jBtn.Size = UDim2.new(0, 86, 0, 22)
	jBtn.Position = UDim2.new(0, 10 + (idx - 1) * 92, 0.5, -11)
	jBtn.BackgroundColor3 = (jmp == selectedJumpPower) and Color3.fromRGB(255, 78, 166) or Color3.fromRGB(82, 38, 65)
	jBtn.Text = "Pulo: " .. tostring(jmp)
	jBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	jBtn.TextSize = 10
	jBtn.Font = Enum.Font.GothamBold
	jBtn.ZIndex = 4
	jBtn.Parent = jumpRow
	Instance.new("UICorner", jBtn).CornerRadius = UDim.new(0, 6)

	jBtn.MouseButton1Click:Connect(function()
		selectedJumpPower = jmp
		applyJump()
		for _, child in ipairs(jumpRow:GetChildren()) do
			if child:IsA("TextButton") then
				child.BackgroundColor3 = (child == jBtn)
					and Color3.fromRGB(255, 78, 166)
					or Color3.fromRGB(82, 38, 65)
			end
		end
	end)
end

createToggleRow(tabMovePage, "Fly (WASD + Space/Ctrl)", 162, function(active)
	flyEnabled = active
	if not active then
		stopFlyPhysics()
	end
end)

createToggleRow(tabMovePage, "NoClip (Atravessar)", 202, function(active)
	noClipEnabled = active
end)

createToggleRow(tabMovePage, "Invisible Hack", 242, function(active)
	invisibleEnabled = active
	applyInvisible(active)
end)

local voidRow = Instance.new("Frame")
voidRow.Size = UDim2.new(1, -20, 0, 44)
voidRow.Position = UDim2.new(0, 10, 0, 284)
voidRow.BackgroundColor3 = Color3.fromRGB(62, 26, 47)
voidRow.BackgroundTransparency = 0.2
voidRow.BorderSizePixel = 0
voidRow.ZIndex = 3
voidRow.Parent = tabMovePage
Instance.new("UICorner", voidRow).CornerRadius = UDim.new(0, 8)

local voidBtn = Instance.new("TextButton")
voidBtn.Size = UDim2.new(1, -16, 0, 30)
voidBtn.Position = UDim2.new(0, 8, 0.5, -15)
voidBtn.BackgroundColor3 = Color3.fromRGB(255, 72, 162)
voidBtn.Text = "Teleport Void (Y = -500)"
voidBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
voidBtn.TextSize = 12
voidBtn.Font = Enum.Font.GothamBold
voidBtn.ZIndex = 4
voidBtn.Parent = voidRow
Instance.new("UICorner", voidBtn).CornerRadius = UDim.new(0, 7)

voidBtn.MouseButton1Click:Connect(function()
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root then
		local currentPos = root.Position
		root.CFrame = CFrame.new(currentPos.X, -500, currentPos.Z)
		root.AssemblyLinearVelocity = Vector3.zero
	end
end)

player.CharacterAdded:Connect(function()
	table.clear(originalTransparencies)
	task.wait(0.2)
	applySpeed()
	applyJump()
	if not flyEnabled then
		stopFlyPhysics()
	end
	if invisibleEnabled then
		applyInvisible(true)
	end
end)

-- Aba Combate
local aimbotEnabled = false
local silentAimEnabled = false
local spinBotEnabled = false
local wallCheckEnabled = true
local espEnabled = false
local aimFovRadius = 150
local aimSmoothness = 0.25
local spinSpeedRadPerSec = math.rad(360)

-- Aba Extras
local crosshairEnabled = false
local triggerBotEnabled = false
local antiRecoilEnabled = false
local lastTriggerTime = 0

local fovColors = {
	{ name = "Rosa", color = Color3.fromRGB(255, 78, 166) },
	{ name = "Lilás", color = Color3.fromRGB(195, 115, 255) },
	{ name = "Ciano", color = Color3.fromRGB(95, 235, 255) },
	{ name = "Branco", color = Color3.fromRGB(255, 255, 255) }
}
local currentFovColor = fovColors[1].color

local function syncThemeVisuals()
	local diameter = aimFovRadius * 2
	fovCircle.Size = UDim2.new(0, diameter, 0, diameter)
	fovStroke.Color = currentFovColor

	chTop.BackgroundColor3 = currentFovColor
	chBottom.BackgroundColor3 = currentFovColor
	chLeft.BackgroundColor3 = currentFovColor
	chRight.BackgroundColor3 = currentFovColor
	chDot.BackgroundColor3 = currentFovColor
end
syncThemeVisuals()

local espObjects = {}

local function clearEspForPlayer(targetPlayer)
	local entry = espObjects[targetPlayer]
	if entry then
		if entry.highlight then
			entry.highlight:Destroy()
		end
		if entry.billboard then
			entry.billboard:Destroy()
		end
		espObjects[targetPlayer] = nil
	end
end

local function clearAllEsp()
	for targetPlayer in pairs(espObjects) do
		clearEspForPlayer(targetPlayer)
	end
end

local function applyEspToCharacter(targetPlayer, character)
	clearEspForPlayer(targetPlayer)
	if not espEnabled or not character then
		return
	end

	local head = character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
	if not head then
		return
	end

	local highlight = Instance.new("Highlight")
	highlight.Name = "FemboyHubEspHighlight"
	highlight.Adornee = character
	highlight.FillColor = currentFovColor
	highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	highlight.FillTransparency = 0.65
	highlight.OutlineTransparency = 0.1
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = character

	local billboard = Instance.new("BillboardGui")
	billboard.Name = "FemboyHubEspTag"
	billboard.Adornee = head
	billboard.Size = UDim2.new(0, 140, 0, 32)
	billboard.StudsOffset = Vector3.new(0, 2.2, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = character

	local tagLbl = Instance.new("TextLabel")
	tagLbl.Size = UDim2.new(1, 0, 1, 0)
	tagLbl.BackgroundTransparency = 1
	tagLbl.Text = targetPlayer.DisplayName
	tagLbl.TextColor3 = currentFovColor
	tagLbl.TextStrokeTransparency = 0.25
	tagLbl.TextSize = 12
	tagLbl.Font = Enum.Font.GothamBold
	tagLbl.Parent = billboard

	espObjects[targetPlayer] = {
		highlight = highlight,
		billboard = billboard,
		label = tagLbl,
		root = character:FindFirstChild("HumanoidRootPart") or head
	}
end

local function refreshEsp()
	clearAllEsp()
	if not espEnabled then
		return
	end
	for _, otherPlayer in ipairs(Players:GetPlayers()) do
		if otherPlayer ~= player and otherPlayer.Character then
			applyEspToCharacter(otherPlayer, otherPlayer.Character)
		end
	end
end

for _, otherPlayer in ipairs(Players:GetPlayers()) do
	if otherPlayer ~= player then
		otherPlayer.CharacterAdded:Connect(function(char)
			task.wait(0.2)
			if espEnabled then
				applyEspToCharacter(otherPlayer, char)
			end
		end)
		otherPlayer.CharacterRemoving:Connect(function()
			clearEspForPlayer(otherPlayer)
		end)
	end
end

Players.PlayerRemoving:Connect(function(leftPlayer)
	clearEspForPlayer(leftPlayer)
end)

local function isTargetVisible(camera, targetPart, targetCharacter)
	if not wallCheckEnabled then
		return true
	end
	local origin = camera.CFrame.Position
	local direction = targetPart.Position - origin
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { player.Character, targetCharacter }

	local result = workspace:Raycast(origin, direction, params)
	return result == nil
end

local function getClosestTarget(camera, customRadius)
	local radius = customRadius or aimFovRadius
	local viewportSize = camera.ViewportSize
	local screenCenter = Vector2.new(viewportSize.X * 0.5, viewportSize.Y * 0.5)
	local bestPart = nil
	local bestDistance = radius

	for _, otherPlayer in ipairs(Players:GetPlayers()) do
		if otherPlayer ~= player then
			local char = otherPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local aimPart = char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))

			if hum and hum.Health > 0 and aimPart then
				local screenPos, onScreen = camera:WorldToViewportPoint(aimPart.Position)
				if onScreen and screenPos.Z > 0 then
					local distFromCenter = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
					if distFromCenter <= bestDistance and isTargetVisible(camera, aimPart, char) then
						bestDistance = distFromCenter
						bestPart = aimPart
					end
				end
			end
		end
	end

	return bestPart
end

createToggleRow(tabCombatPage, "Aimbot (Centro da Tela)", 6, function(active)
	aimbotEnabled = active
end)

createToggleRow(tabCombatPage, "Silent Aim (No Clique)", 46, function(active)
	silentAimEnabled = active
end)

createToggleRow(tabCombatPage, "SpinBot (Giro Horizontal)", 86, function(active)
	spinBotEnabled = active
end)

createToggleRow(tabCombatPage, "Checar Paredes (WallCheck)", 126, function(active)
	wallCheckEnabled = active
end)

createToggleRow(tabCombatPage, "Mostrar FOV na Tela", 166, function(active)
	fovCircle.Visible = active
	syncThemeVisuals()
end)

createToggleRow(tabCombatPage, "ESP (Highlight + Nome)", 206, function(active)
	espEnabled = active
	refreshEsp()
end)

local fovConfigRow = Instance.new("Frame")
fovConfigRow.Size = UDim2.new(1, -20, 0, 102)
fovConfigRow.Position = UDim2.new(0, 10, 0, 248)
fovConfigRow.BackgroundColor3 = Color3.fromRGB(62, 26, 47)
fovConfigRow.BackgroundTransparency = 0.2
fovConfigRow.BorderSizePixel = 0
fovConfigRow.ZIndex = 3
fovConfigRow.Parent = tabCombatPage
Instance.new("UICorner", fovConfigRow).CornerRadius = UDim.new(0, 8)

local fovLbl = Instance.new("TextLabel")
fovLbl.Size = UDim2.new(1, -16, 0, 18)
fovLbl.Position = UDim2.new(0, 10, 0, 4)
fovLbl.BackgroundTransparency = 1
fovLbl.Text = "Raio FOV: 150px  |  Cor do FOV, Mira & ESP"
fovLbl.TextColor3 = Color3.fromRGB(255, 225, 240)
fovLbl.TextSize = 11
fovLbl.Font = Enum.Font.GothamBold
fovLbl.TextXAlignment = Enum.TextXAlignment.Left
fovLbl.ZIndex = 4
fovLbl.Parent = fovConfigRow

local fovPresets = { 90, 150, 240 }
for idx, radius in ipairs(fovPresets) do
	local fBtn = Instance.new("TextButton")
	fBtn.Size = UDim2.new(0, 86, 0, 24)
	fBtn.Position = UDim2.new(0, 10 + (idx - 1) * 92, 0, 26)
	fBtn.BackgroundColor3 = (radius == aimFovRadius) and Color3.fromRGB(255, 78, 166) or Color3.fromRGB(88, 42, 69)
	fBtn.Text = tostring(radius) .. "px"
	fBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	fBtn.TextSize = 11
	fBtn.Font = Enum.Font.GothamBold
	fBtn.ZIndex = 4
	fBtn.Parent = fovConfigRow
	Instance.new("UICorner", fBtn).CornerRadius = UDim.new(0, 6)

	fBtn.MouseButton1Click:Connect(function()
		aimFovRadius = radius
		syncThemeVisuals()
		fovLbl.Text = "Raio FOV: " .. tostring(radius) .. "px  |  Cor do FOV, Mira & ESP"
		for _, child in ipairs(fovConfigRow:GetChildren()) do
			if child:IsA("TextButton") and child.Text:match("px$") then
				child.BackgroundColor3 = (child == fBtn)
					and Color3.fromRGB(255, 78, 166)
					or Color3.fromRGB(88, 42, 69)
			end
		end
	end)
end

for idx, cItem in ipairs(fovColors) do
	local cBtn = Instance.new("TextButton")
	cBtn.Size = UDim2.new(0, 64, 0, 24)
	cBtn.Position = UDim2.new(0, 10 + (idx - 1) * 69, 0, 58)
	cBtn.BackgroundColor3 = cItem.color
	cBtn.Text = cItem.name
	cBtn.TextColor3 = Color3.fromRGB(25, 10, 20)
	cBtn.TextSize = 10
	cBtn.Font = Enum.Font.GothamBlack
	cBtn.ZIndex = 4
	cBtn.Parent = fovConfigRow
	Instance.new("UICorner", cBtn).CornerRadius = UDim.new(0, 6)

	cBtn.MouseButton1Click:Connect(function()
		currentFovColor = cItem.color
		syncThemeVisuals()
		for _, entry in pairs(espObjects) do
			if entry.highlight then
				entry.highlight.FillColor = currentFovColor
			end
			if entry.label then
				entry.label.TextColor3 = currentFovColor
			end
		end
	end)
end

-- Aba Extras
createToggleRow(tabExtrasPage, "Crosshair Central", 10, function(active)
	crosshairEnabled = active
	crosshairHolder.Visible = active
	syncThemeVisuals()
end)

createToggleRow(tabExtrasPage, "TriggerBot (Alvo no Centro)", 54, function(active)
	triggerBotEnabled = active
end)

createToggleRow(tabExtrasPage, "Anti-Recoil Suave (Câmera)", 98, function(active)
	antiRecoilEnabled = active
end)

local extrasInfoCard = Instance.new("Frame")
extrasInfoCard.Size = UDim2.new(1, -20, 0, 96)
extrasInfoCard.Position = UDim2.new(0, 10, 0, 144)
extrasInfoCard.BackgroundColor3 = Color3.fromRGB(62, 26, 47)
extrasInfoCard.BackgroundTransparency = 0.2
extrasInfoCard.BorderSizePixel = 0
extrasInfoCard.ZIndex = 3
extrasInfoCard.Parent = tabExtrasPage
Instance.new("UICorner", extrasInfoCard).CornerRadius = UDim.new(0, 8)

local extrasInfoLbl = Instance.new("TextLabel")
extrasInfoLbl.Size = UDim2.new(1, -16, 1, -12)
extrasInfoLbl.Position = UDim2.new(0, 8, 0, 6)
extrasInfoLbl.BackgroundTransparency = 1
extrasInfoLbl.Text = "Dica de tiro (Studio):\n• TriggerBot dispara quando um alvo entra em 24px do centro.\n• Anti-Recoil suaviza subidas bruscas ao segurar clique.\n• Invisible Hack oculta partes locais do seu personagem."
extrasInfoLbl.TextColor3 = Color3.fromRGB(240, 200, 224)
extrasInfoLbl.TextSize = 11
extrasInfoLbl.Font = Enum.Font.GothamMedium
extrasInfoLbl.TextXAlignment = Enum.TextXAlignment.Left
extrasInfoLbl.TextYAlignment = Enum.TextYAlignment.Top
extrasInfoLbl.TextWrapped = true
extrasInfoLbl.ZIndex = 4
extrasInfoLbl.Parent = extrasInfoCard

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed or not silentAimEnabled then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		local camera = workspace.CurrentCamera
		if not camera then
			return
		end
		local targetPart = getClosestTarget(camera)
		if targetPart then
			local prevCFrame = camera.CFrame
			camera.CFrame = CFrame.lookAt(camera.CFrame.Position, targetPart.Position)
			task.defer(function()
				if workspace.CurrentCamera == camera then
					camera.CFrame = prevCFrame
				end
			end)
		end
	end
end)

RunService.Heartbeat:Connect(function(dt)
	if not spinBotEnabled then
		return
	end
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if root then
		root.CFrame = root.CFrame * CFrame.Angles(0, spinSpeedRadPerSec * dt, 0)
	end
end)

RunService.Stepped:Connect(function()
	if not noClipEnabled then
		return
	end
	local char = player.Character
	if not char then
		return
	end
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") then
			part.CanCollide = false
		end
	end
end)

RunService.RenderStepped:Connect(function()
	local camera = workspace.CurrentCamera
	if not camera then
		return
	end

	if invisibleEnabled then
		applyInvisible(true)
	end

	if flyEnabled then
		local char = player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if root and hum then
			hum.PlatformStand = true
			local moveDir = Vector3.zero
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				moveDir += camera.CFrame.LookVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				moveDir -= camera.CFrame.LookVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				moveDir += camera.CFrame.RightVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				moveDir -= camera.CFrame.RightVector
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				moveDir += Vector3.yAxis
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
				moveDir -= Vector3.yAxis
			end
			if moveDir.Magnitude > 0 then
				moveDir = moveDir.Unit
			end
			root.AssemblyLinearVelocity = moveDir * flySpeed
			root.AssemblyAngularVelocity = Vector3.zero
			local lookFlat = Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z)
			if lookFlat.Magnitude > 0.001 then
				root.CFrame = CFrame.lookAt(root.Position, root.Position + lookFlat.Unit)
			end
		end
	end

	if espEnabled then
		local myRoot = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		for targetPlayer, entry in pairs(espObjects) do
			if entry.label and entry.root and entry.root.Parent then
				local distText = ""
				if myRoot then
					local studs = math.floor((entry.root.Position - myRoot.Position).Magnitude + 0.5)
					distText = " [" .. tostring(studs) .. "m]"
				end
				entry.label.Text = targetPlayer.DisplayName .. distText
			else
				clearEspForPlayer(targetPlayer)
			end
		end
	end

	if aimbotEnabled then
		local targetPart = getClosestTarget(camera)
		if targetPart then
			local camPos = camera.CFrame.Position
			local desiredCFrame = CFrame.lookAt(camPos, targetPart.Position)
			camera.CFrame = camera.CFrame:Lerp(desiredCFrame, aimSmoothness)
		end
	end

	if triggerBotEnabled and not screenGui.Enabled then
		local centerTarget = getClosestTarget(camera, 24)
		local now = os.clock()
		if centerTarget and (now - lastTriggerTime) >= 0.12 then
			lastTriggerTime = now
			local vp = camera.ViewportSize
			local cx, cy = math.floor(vp.X * 0.5), math.floor(vp.Y * 0.5)
			pcall(function()
				VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, true, game, 0)
				task.delay(0.03, function()
					pcall(function()
						VirtualInputManager:SendMouseButtonEvent(cx, cy, 0, false, game, 0)
					end)
				end)
			end)
		end
	end

	if antiRecoilEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and not aimbotEnabled then
		local _, pitch, roll = camera.CFrame:ToEulerAnglesYXZ()
		if pitch > 0.02 then
			local yaw = select(2, camera.CFrame:ToEulerAnglesYXZ())
			local correctedPitch = math.max(0.02, pitch - 0.015)
			camera.CFrame = CFrame.new(camera.CFrame.Position) * CFrame.fromEulerAnglesYXZ(correctedPitch, yaw, roll)
		end
	end
end)

-- Aba Visual
local defaultFov = workspace.CurrentCamera.FieldOfView

createToggleRow(tabVisualPage, "Câmera Ampla (FOV 95)", 10, function(active)
	local cam = workspace.CurrentCamera
	if cam then
		TweenService:Create(
			cam,
			TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ FieldOfView = active and 95 or defaultFov }
		):Play()
	end
end)

local urlRow = Instance.new("Frame")
urlRow.Size = UDim2.new(1, -20, 0, 96)
urlRow.Position = UDim2.new(0, 10, 0, 56)
urlRow.BackgroundColor3 = Color3.fromRGB(62, 26, 47)
urlRow.BackgroundTransparency = 0.2
urlRow.BorderSizePixel = 0
urlRow.ZIndex = 3
urlRow.Parent = tabVisualPage
Instance.new("UICorner", urlRow).CornerRadius = UDim.new(0, 8)

local urlTitle = Instance.new("TextLabel")
urlTitle.Size = UDim2.new(1, -16, 0, 20)
urlTitle.Position = UDim2.new(0, 10, 0, 4)
urlTitle.BackgroundTransparency = 1
urlTitle.Text = "Wallpaper (URL imagem ou ID Roblox)"
urlTitle.TextColor3 = Color3.fromRGB(255, 225, 240)
urlTitle.TextSize = 11
urlTitle.Font = Enum.Font.GothamBold
urlTitle.TextXAlignment = Enum.TextXAlignment.Left
urlTitle.ZIndex = 4
urlTitle.Parent = urlRow

local urlBox = Instance.new("TextBox")
urlBox.Size = UDim2.new(1, -108, 0, 30)
urlBox.Position = UDim2.new(0, 10, 0, 28)
urlBox.BackgroundColor3 = Color3.fromRGB(36, 15, 28)
urlBox.Text = ""
urlBox.PlaceholderText = "https://.../img.png ou ID"
urlBox.TextColor3 = Color3.fromRGB(255, 255, 255)
urlBox.PlaceholderColor3 = Color3.fromRGB(185, 130, 160)
urlBox.TextSize = 11
urlBox.Font = Enum.Font.Code
urlBox.ClearTextOnFocus = false
urlBox.ZIndex = 4
urlBox.Parent = urlRow
Instance.new("UICorner", urlBox).CornerRadius = UDim.new(0, 6)

local applyImgBtn = Instance.new("TextButton")
applyImgBtn.Size = UDim2.new(0, 82, 0, 30)
applyImgBtn.Position = UDim2.new(1, -92, 0, 28)
applyImgBtn.BackgroundColor3 = Color3.fromRGB(255, 78, 166)
applyImgBtn.Text = "Carregar"
applyImgBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
applyImgBtn.TextSize = 11
applyImgBtn.Font = Enum.Font.GothamBold
applyImgBtn.ZIndex = 4
applyImgBtn.Parent = urlRow
Instance.new("UICorner", applyImgBtn).CornerRadius = UDim.new(0, 6)

local imgStatusLbl = Instance.new("TextLabel")
imgStatusLbl.Size = UDim2.new(1, -20, 0, 22)
imgStatusLbl.Position = UDim2.new(0, 10, 0, 64)
imgStatusLbl.BackgroundTransparency = 1
imgStatusLbl.Text = "Aguardando URL ou ID de imagem"
imgStatusLbl.TextColor3 = Color3.fromRGB(235, 185, 212)
imgStatusLbl.TextSize = 10
imgStatusLbl.Font = Enum.Font.GothamMedium
imgStatusLbl.TextXAlignment = Enum.TextXAlignment.Left
imgStatusLbl.TextTruncate = Enum.TextTruncate.AtEnd
imgStatusLbl.ZIndex = 4
imgStatusLbl.Parent = urlRow

local clearImgBtn = Instance.new("TextButton")
clearImgBtn.Size = UDim2.new(1, -20, 0, 26)
clearImgBtn.Position = UDim2.new(0, 10, 0, 160)
clearImgBtn.BackgroundColor3 = Color3.fromRGB(85, 42, 68)
clearImgBtn.Text = "Limpar Wallpaper (Manter ASCII)"
clearImgBtn.TextColor3 = Color3.fromRGB(255, 225, 240)
clearImgBtn.TextSize = 11
clearImgBtn.Font = Enum.Font.GothamSemibold
clearImgBtn.ZIndex = 4
clearImgBtn.Parent = tabVisualPage
Instance.new("UICorner", clearImgBtn).CornerRadius = UDim.new(0, 6)

applyImgBtn.MouseButton1Click:Connect(function()
	local trimmed = urlBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
	if trimmed == "" then
		imgStatusLbl.Text = "Digite uma URL ou ID válido."
		return
	end

	if trimmed:match("^https?://") then
		local canDownload = (typeof(writefile) == "function")
			and (typeof(getcustomasset) == "function")
			and (typeof(game.HttpGet) == "function")
		if canDownload then
			local ok, err = pcall(function()
				local bytes = game:HttpGet(trimmed)
				local fileName = "femboy_hub_wallpaper.png"
				writefile(fileName, bytes)
				wallpaperImage.Image = getcustomasset(fileName)
			end)
			imgStatusLbl.Text = ok and "Wallpaper carregado!" or ("Erro: " .. tostring(err))
		else
			imgStatusLbl.Text = "LocalScript do Studio não lê URL externa; use ID."
		end
		return
	end

	local numericId = trimmed:match("%d+")
	if numericId then
		wallpaperImage.Image = "rbxthumb://type=Asset&id=" .. numericId .. "&w=420&h=420"
		imgStatusLbl.Text = "ID aplicado: " .. numericId
	else
		imgStatusLbl.Text = "Formato inválido."
	end
end)

clearImgBtn.MouseButton1Click:Connect(function()
	wallpaperImage.Image = ""
	urlBox.Text = ""
	imgStatusLbl.Text = "Wallpaper removido."
end)

-- Aba Custom
local opacityRow = Instance.new("Frame")
opacityRow.Size = UDim2.new(1, -20, 0, 68)
opacityRow.Position = UDim2.new(0, 10, 0, 10)
opacityRow.BackgroundColor3 = Color3.fromRGB(62, 26, 47)
opacityRow.BackgroundTransparency = 0.2
opacityRow.BorderSizePixel = 0
opacityRow.ZIndex = 3
opacityRow.Parent = tabCustomPage
Instance.new("UICorner", opacityRow).CornerRadius = UDim.new(0, 8)

local opacityLbl = Instance.new("TextLabel")
opacityLbl.Size = UDim2.new(1, -16, 0, 20)
opacityLbl.Position = UDim2.new(0, 10, 0, 4)
opacityLbl.BackgroundTransparency = 1
opacityLbl.Text = "Opacidade da Janela (5%)"
opacityLbl.TextColor3 = Color3.fromRGB(255, 225, 240)
opacityLbl.TextSize = 11
opacityLbl.Font = Enum.Font.GothamBold
opacityLbl.TextXAlignment = Enum.TextXAlignment.Left
opacityLbl.ZIndex = 4
opacityLbl.Parent = opacityRow

local opacityPresets = {
	{ label = "100%", transp = 0.05 },
	{ label = "75%", transp = 0.25 },
	{ label = "50%", transp = 0.50 },
	{ label = "25%", transp = 0.75 }
}

local function setMenuOpacity(transp, pctLabel)
	mainFrame.BackgroundTransparency = transp
	sidebar.BackgroundTransparency = math.clamp(transp + 0.25, 0, 0.95)
	contentArea.BackgroundTransparency = math.clamp(transp + 0.30, 0, 0.95)
	opacityLbl.Text = "Opacidade da Janela (" .. pctLabel .. ")"
end

for idx, preset in ipairs(opacityPresets) do
	local pBtn = Instance.new("TextButton")
	pBtn.Size = UDim2.new(0, 62, 0, 26)
	pBtn.Position = UDim2.new(0, 10 + (idx - 1) * 68, 0, 32)
	pBtn.BackgroundColor3 = (idx == 1) and Color3.fromRGB(255, 78, 166) or Color3.fromRGB(88, 42, 69)
	pBtn.Text = preset.label
	pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	pBtn.TextSize = 11
	pBtn.Font = Enum.Font.GothamBold
	pBtn.ZIndex = 4
	pBtn.Parent = opacityRow
	Instance.new("UICorner", pBtn).CornerRadius = UDim.new(0, 6)

	pBtn.MouseButton1Click:Connect(function()
		setMenuOpacity(preset.transp, preset.label)
		for _, child in ipairs(opacityRow:GetChildren()) do
			if child:IsA("TextButton") then
				child.BackgroundColor3 = (child == pBtn)
					and Color3.fromRGB(255, 78, 166)
					or Color3.fromRGB(88, 42, 69)
			end
		end
	end)
end

local musicRow = Instance.new("Frame")
musicRow.Size = UDim2.new(1, -20, 0, 122)
musicRow.Position = UDim2.new(0, 10, 0, 86)
musicRow.BackgroundColor3 = Color3.fromRGB(62, 26, 47)
musicRow.BackgroundTransparency = 0.2
musicRow.BorderSizePixel = 0
musicRow.ZIndex = 3
musicRow.Parent = tabCustomPage
Instance.new("UICorner", musicRow).CornerRadius = UDim.new(0, 8)

local musicTitle = Instance.new("TextLabel")
musicTitle.Size = UDim2.new(1, -16, 0, 20)
musicTitle.Position = UDim2.new(0, 10, 0, 4)
musicTitle.BackgroundTransparency = 1
musicTitle.Text = "Música de Fundo (URL .mp3 ou ID de Áudio)"
musicTitle.TextColor3 = Color3.fromRGB(255, 225, 240)
musicTitle.TextSize = 11
musicTitle.Font = Enum.Font.GothamBold
musicTitle.TextXAlignment = Enum.TextXAlignment.Left
musicTitle.ZIndex = 4
musicTitle.Parent = musicRow

local musicBox = Instance.new("TextBox")
musicBox.Size = UDim2.new(1, -20, 0, 28)
musicBox.Position = UDim2.new(0, 10, 0, 26)
musicBox.BackgroundColor3 = Color3.fromRGB(36, 15, 28)
musicBox.Text = ""
musicBox.PlaceholderText = "https://.../musica.mp3 ou ID"
musicBox.TextColor3 = Color3.fromRGB(255, 255, 255)
musicBox.PlaceholderColor3 = Color3.fromRGB(185, 130, 160)
musicBox.TextSize = 11
musicBox.Font = Enum.Font.Code
musicBox.ClearTextOnFocus = false
musicBox.ZIndex = 4
musicBox.Parent = musicRow
Instance.new("UICorner", musicBox).CornerRadius = UDim.new(0, 6)

local playBtn = Instance.new("TextButton")
playBtn.Size = UDim2.new(0, 85, 0, 28)
playBtn.Position = UDim2.new(0, 10, 0, 60)
playBtn.BackgroundColor3 = Color3.fromRGB(255, 78, 166)
playBtn.Text = "Tocar"
playBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
playBtn.TextSize = 11
playBtn.Font = Enum.Font.GothamBold
playBtn.ZIndex = 4
playBtn.Parent = musicRow
Instance.new("UICorner", playBtn).CornerRadius = UDim.new(0, 6)

local stopBtn = Instance.new("TextButton")
stopBtn.Size = UDim2.new(0, 85, 0, 28)
stopBtn.Position = UDim2.new(0, 102, 0, 60)
stopBtn.BackgroundColor3 = Color3.fromRGB(95, 48, 76)
stopBtn.Text = "Parar"
stopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
stopBtn.TextSize = 11
stopBtn.Font = Enum.Font.GothamBold
stopBtn.ZIndex = 4
stopBtn.Parent = musicRow
Instance.new("UICorner", stopBtn).CornerRadius = UDim.new(0, 6)

local volBtn = Instance.new("TextButton")
volBtn.Size = UDim2.new(0, 78, 0, 28)
volBtn.Position = UDim2.new(0, 194, 0, 60)
volBtn.BackgroundColor3 = Color3.fromRGB(80, 38, 64)
volBtn.Text = "Vol: 45%"
volBtn.TextColor3 = Color3.fromRGB(255, 225, 240)
volBtn.TextSize = 11
volBtn.Font = Enum.Font.GothamBold
volBtn.ZIndex = 4
volBtn.Parent = musicRow
Instance.new("UICorner", volBtn).CornerRadius = UDim.new(0, 6)

local musicStatusLbl = Instance.new("TextLabel")
musicStatusLbl.Size = UDim2.new(1, -20, 0, 20)
musicStatusLbl.Position = UDim2.new(0, 10, 0, 94)
musicStatusLbl.BackgroundTransparency = 1
musicStatusLbl.Text = "Áudio parado"
musicStatusLbl.TextColor3 = Color3.fromRGB(235, 185, 212)
musicStatusLbl.TextSize = 10
musicStatusLbl.Font = Enum.Font.GothamMedium
musicStatusLbl.TextXAlignment = Enum.TextXAlignment.Left
musicStatusLbl.TextTruncate = Enum.TextTruncate.AtEnd
musicStatusLbl.ZIndex = 4
musicStatusLbl.Parent = musicRow

local volLevels = { 0.2, 0.45, 0.8, 1.0 }
local volIdx = 2
volBtn.MouseButton1Click:Connect(function()
	volIdx = (volIdx % #volLevels) + 1
	bgMusic.Volume = volLevels[volIdx]
	volBtn.Text = "Vol: " .. math.floor(bgMusic.Volume * 100 + 0.5) .. "%"
end)

playBtn.MouseButton1Click:Connect(function()
	local trimmed = musicBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
	if trimmed == "" then
		musicStatusLbl.Text = "Informe uma URL .mp3 ou ID de áudio."
		return
	end

	if trimmed:match("^https?://") then
		local canDownload = (typeof(writefile) == "function")
			and (typeof(getcustomasset) == "function")
			and (typeof(game.HttpGet) == "function")
		if canDownload then
			local ok, err = pcall(function()
				local bytes = game:HttpGet(trimmed)
				local fileName = "femboy_hub_music.mp3"
				writefile(fileName, bytes)
				bgMusic.SoundId = getcustomasset(fileName)
				bgMusic:Play()
			end)
			musicStatusLbl.Text = ok and "Tocando áudio via URL!" or ("Erro: " .. tostring(err))
		else
			musicStatusLbl.Text = "LocalScript do Studio não baixa URL externa; use ID."
		end
		return
	end

	local audioId = trimmed:match("%d+")
	if audioId then
		bgMusic.SoundId = "rbxassetid://" .. audioId
		bgMusic:Play()
		musicStatusLbl.Text = "Tocando ID: " .. audioId
	else
		musicStatusLbl.Text = "URL ou ID de áudio inválido."
	end
end)

stopBtn.MouseButton1Click:Connect(function()
	bgMusic:Stop()
	musicStatusLbl.Text = "Áudio parado"
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	bodyFrame.Visible = not minimized
	asciiWallpaper.Visible = not minimized
	wallpaperImage.Visible = not minimized
	minBtn.Text = minimized and "+" or "-"
	mainFrame.Size = minimized and UDim2.new(0, 485, 0, 44) or UDim2.new(0, 485, 0, 350)
end)

closeBtn.MouseButton1Click:Connect(function()
	screenGui.Enabled = false
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.RightShift then
		screenGui.Enabled = not screenGui.Enabled
	end
end)

-- Executa animação do Loading e abre o Femboy Hub
task.spawn(function()
	local steps = {
		{ pct = 25, text = "Carregando tema rosa e ASCII..." },
		{ pct = 60, text = "Preparando movimento, combate e extras..." },
		{ pct = 90, text = "Configurando overlays e áudio..." },
		{ pct = 100, text = "Pronto!" }
	}

	for _, step in ipairs(steps) do
		loadingStatus.Text = step.text
		pctLabel.Text = tostring(step.pct) .. "%"
		TweenService:Create(
			barFill,
			TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Size = UDim2.new(step.pct / 100, 0, 1, 0) }
		):Play()
		task.wait(0.36)
	end

	task.wait(0.15)
	mainFrame.Visible = true
	loadingFrame:Destroy()
end)
