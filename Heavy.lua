-- Heavy 愛 Hub (Versão Final - Botão desaparecer/reaparecer)
-- Créditos: by k1ng  •  Discord: https://discord.gg/WjByHXuR2U

-- ========== CONFIG ==========
local HUB_NAME = "愛 Heavy Hub"
local CREDIT_TEXT = "by k1ng"
local DISCORD_LINK = "https://discord.gg/WjByHXuR2U"
local BRAZIL_OFFSET_SECONDS = -3 * 3600
-- ============================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SetClipboard = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set)

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local existing = playerGui:FindFirstChild("HeavyLoveHub_GUI")
if existing then existing:Destroy() end

local function new(class, props)
	local obj = Instance.new(class)
	for k,v in pairs(props or {}) do obj[k] = v end
	return obj
end

-- CORES
local COLOR_BG = Color3.fromRGB(8, 6, 10)
local COLOR_PANEL = Color3.fromRGB(20, 12, 30)
local COLOR_ACCENT = Color3.fromRGB(160, 60, 210)
local COLOR_ACCENT_ALT = Color3.fromRGB(120,180,255)
local COLOR_TEXT = Color3.fromRGB(220, 230, 240)

-- GUI
local screenGui = new("ScreenGui", {
	Name = "HeavyLoveHub_GUI",
	Parent = playerGui,
	DisplayOrder = 9999,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
})

-- BOTÃO ABRIR HUB
local openBtn = new("TextButton", {
	Parent = screenGui,
	Name = "AbrirHubButton",
	Size = UDim2.new(0, 160, 0, 36),
	Position = UDim2.new(1, -180, 0, 12),
	BackgroundColor3 = COLOR_PANEL,
	BorderSizePixel = 0,
	Text = "Abrir Hub ►",
	TextColor3 = COLOR_TEXT,
	Font = Enum.Font.GothamBold,
	TextSize = 14,
	ZIndex = 1001,
	Active = true
})
new("UICorner", {Parent = openBtn, CornerRadius = UDim.new(0,8)})
new("UIStroke", {Parent = openBtn, Color = COLOR_ACCENT, Thickness = 1, Transparency = 0.4})

-- JANELA PRINCIPAL
local mainFrame = new("Frame", {
	Parent = screenGui,
	Name = "MainHub",
	Size = UDim2.new(0, 560, 0, 420),
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 0),
	BackgroundColor3 = COLOR_BG,
	BorderSizePixel = 0,
	ZIndex = 1002,
	Visible = false,
	Active = true
})
new("UICorner", {Parent = mainFrame, CornerRadius = UDim.new(0,12)})
new("UIStroke", {Parent = mainFrame, Color = COLOR_ACCENT, Thickness = 1.6, Transparency = 0.35})

-- TÍTULO E CABEÇALHO
local titleBar = new("Frame", {
	Parent = mainFrame,
	Size = UDim2.new(1, 0, 0, 64),
	BackgroundTransparency = 1,
})

local titleLabel = new("TextLabel", {
	Parent = titleBar,
	Position = UDim2.new(0, 16, 0, 12),
	Size = UDim2.new(0.6, 0, 0, 40),
	Text = HUB_NAME,
	Font = Enum.Font.GothamBlack,
	TextSize = 20,
	TextColor3 = COLOR_ACCENT,
	BackgroundTransparency = 1,
	TextXAlignment = Enum.TextXAlignment.Left,
})

local creditLabel = new("TextLabel", {
	Parent = titleBar,
	Position = UDim2.new(0, 16, 0, 40),
	Size = UDim2.new(1, -32, 0, 20),
	Text = CREDIT_TEXT .. "  •  " .. DISCORD_LINK,
	Font = Enum.Font.Gotham,
	TextSize = 12,
	TextColor3 = Color3.fromRGB(190,200,210),
	BackgroundTransparency = 1,
	TextXAlignment = Enum.TextXAlignment.Left,
})

-- BOTÃO COPIAR LINK
local copyBtn = new("TextButton", {
	Parent = titleBar,
	Position = UDim2.new(0, 16, 0, 62),
	Size = UDim2.new(0, 200, 0, 28),
	Text = "📋 Copiar link do Discord",
	Font = Enum.Font.GothamBold,
	TextSize = 13,
	TextColor3 = Color3.fromRGB(18,18,20),
	BackgroundColor3 = COLOR_ACCENT,
})
new("UICorner", {Parent = copyBtn, CornerRadius = UDim.new(0,8)})
new("UIStroke", {Parent = copyBtn, Color = COLOR_ACCENT_ALT, Thickness = 1, Transparency = 0.4})
copyBtn.MouseButton1Click:Connect(function()
	if SetClipboard then
		SetClipboard(DISCORD_LINK)
		copyBtn.Text = "✅ Link copiado!"
		task.wait(2)
		copyBtn.Text = "📋 Copiar link do Discord"
	else
		copyBtn.Text = "❌ Executor não suporta copiar"
	end
end)

-- BOTÃO ❌ FECHAR
local closeBtn = new("TextButton", {
	Parent = mainFrame,
	AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -12, 0, 12),
	Size = UDim2.new(0, 32, 0, 32),
	Text = "❌",
	Font = Enum.Font.GothamBold,
	TextSize = 20,
	TextColor3 = COLOR_TEXT,
	BackgroundColor3 = COLOR_ACCENT,
})
new("UICorner", {Parent = closeBtn, CornerRadius = UDim.new(0,8)})
new("UIStroke", {Parent = closeBtn, Color = COLOR_ACCENT_ALT, Thickness = 1, Transparency = 0.4})

-- FUNÇÃO DE ARRASTO
local function makeDraggable(dragFrame, targetFrame)
	local dragging, dragStart, startPos = false
	local function update(input)
		local delta = input.Position - dragStart
		targetFrame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end
	dragFrame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			dragStart = input.Position
			startPos = targetFrame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)
	dragFrame.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			update(input)
		end
	end)
end
makeDraggable(openBtn, openBtn)
makeDraggable(titleBar, mainFrame)

-- TEMPO USANDO
local startTime = os.clock()
local timerLabel = new("TextLabel", {
	Parent = mainFrame,
	Size = UDim2.new(1, 0, 0, 28),
	Position = UDim2.new(0, 16, 0, 100),
	Text = "Tempo usando: 00:00:00",
	Font = Enum.Font.GothamBold,
	TextSize = 16,
	TextColor3 = COLOR_ACCENT_ALT,
	BackgroundTransparency = 1,
	TextXAlignment = Enum.TextXAlignment.Left,
})

local function formatTime(sec)
	local h = math.floor(sec/3600)
	local m = math.floor((sec%3600)/60)
	local s = math.floor(sec%60)
	return string.format("%02d:%02d:%02d", h, m, s)
end

RunService.RenderStepped:Connect(function()
	local elapsed = os.clock() - startTime
	timerLabel.Text = "Tempo usando: " .. formatTime(elapsed)
end)

-- BOTÕES DE FUNÇÕES
local optionsFrame = new("Frame", {
	Parent = mainFrame,
	Size = UDim2.new(1, -32, 0, 196),
	Position = UDim2.new(0, 16, 0, 150),
	BackgroundTransparency = 1,
})

local function makeRow(parent, y, labelText, buttonText, callback)
	local row = new("Frame", {
		Parent = parent,
		Size = UDim2.new(1, 0, 0, 54),
		Position = UDim2.new(0, 0, 0, y),
		BackgroundTransparency = 1,
	})
	new("TextLabel", {
		Parent = row,
		Size = UDim2.new(0.72, 0, 1, 0),
		Text = labelText,
		Font = Enum.Font.Gotham,
		TextSize = 15,
		TextColor3 = COLOR_TEXT,
		BackgroundTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextWrapped = true,
	})
	local btn = new("TextButton", {
		Parent = row,
		Size = UDim2.new(0, 110, 0, 38),
		Position = UDim2.new(1, -118, 0, 8),
		BackgroundColor3 = COLOR_ACCENT,
		Text = buttonText,
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextColor3 = Color3.fromRGB(18,18,20),
	})
	new("UICorner", {Parent = btn, CornerRadius = UDim.new(0,10)})
	new("UIStroke", {Parent = btn, Color = COLOR_ACCENT_ALT, Thickness = 1, Transparency = 0.5})
	btn.MouseButton1Click:Connect(callback)
end

makeRow(optionsFrame, 0, "FARM V1: É o melhor, mas pode bugar.", "ATIVAR", function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/MM2Nebula/MM2/refs/heads/main/halloween"))()
end)
makeRow(optionsFrame, 66, "FARM V2: Alternativo estável.", "ATIVAR", function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/Tps-bit/auto/refs/heads/main/farm"))()
end)
makeRow(optionsFrame, 132, "ANTI AFK 1.0:", "ATIVAR", function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/gkinzxz/KingAFKScript1.0/refs/heads/main/kingafkv1.0.lua"))()
end)

-- ABRIR / FECHAR HUB (desaparecer botão)
openBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = true
	openBtn.Visible = false
	mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
end)

closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
	openBtn.Visible = true
end)

print("[Heavy 愛 Hub] carregado com sistema de abrir/fechar botão.")
