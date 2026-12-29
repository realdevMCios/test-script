-- ===== TRAPREAL KAITUN NOTICE (FULL BLACK SCREEN) =====
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local guiParent = (gethui and gethui()) or player:WaitForChild("PlayerGui")

-- Dọn bản cũ nếu chạy lại
for _, container in ipairs({ guiParent, player:WaitForChild("PlayerGui") }) do
	local old = container:FindFirstChild("TrapRealKaitunNotice")
	if old then old:Destroy() end
end

-- ===== CONFIG =====
local CONFIG = {
	Title = "TRAPREAL HUB • THÔNG BÁO / NOTICE",

	MainText = "TẠM THỜI DỪNG UPDATE",
	MainTextEN = "TEMPORARILY PAUSED UPDATES",

	SubText = "Menu Kaitun vẫn hoạt động bình thường.",
	SubTextEN = "The Kaitun menu is still working normally.",

	ExtraText = "Vui lòng sử dụng bản ổn định hiện tại.\nXin lỗi anh em vì sự bất tiện!",
	ExtraTextEN = "Please use the current stable version.\nSorry for the inconvenience!",

	ButtonText = "TIẾP TỤC / CONTINUE",
	MiniButtonText = "TRAPREAL • KAITUN",
}

-- ===== HELPERS =====
local function new(class, props, parent)
	local inst = Instance.new(class)
	for k, v in pairs(props or {}) do
		inst[k] = v
	end
	inst.Parent = parent
	return inst
end

local function tween(inst, time, props, style, dir)
	local tw = TweenService:Create(
		inst,
		TweenInfo.new(time or 0.25, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out),
		props
	)
	tw:Play()
	return tw
end

local function bindClick(btn, fn)
	local last = 0
	local function fire()
		local now = os.clock()
		if now - last < 0.15 then return end
		last = now
		fn()
	end
	btn.MouseButton1Click:Connect(fire)
	if btn.TouchTap then
		btn.TouchTap:Connect(fire)
	end
end

-- ===== ROOT GUI =====
local gui = new("ScreenGui", {
	Name = "TrapRealKaitunNotice",
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 999999,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, guiParent)

local scale = new("UIScale", { Scale = 1 }, gui)
local function fit()
	local cam = workspace.CurrentCamera
	if not cam then return end
	local v = cam.ViewportSize
	scale.Scale = math.clamp(math.min(v.X / 700, v.Y / 520), 0.72, 1.15)
end
fit()
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)

-- ===== FULL BLACK OVERLAY =====
local overlay = new("Frame", {
	Name = "BlackScreen",
	Size = UDim2.fromScale(1, 1),
	Position = UDim2.fromScale(0, 0),
	BackgroundColor3 = Color3.fromRGB(0, 0, 0),
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	Active = true,
	ZIndex = 10,
}, gui)

-- Viền đỏ mờ quanh mép cho đỡ cảm giác đơ
local edgeGlow = new("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	ZIndex = 11,
}, overlay)
new("UIStroke", {
	Color = Color3.fromRGB(230, 45, 55),
	Thickness = 2,
	Transparency = 0.55,
	ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, edgeGlow)

-- ===== CENTER CONTENT =====
local center = new("Frame", {
	Name = "Center",
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(640, 380),
	BackgroundTransparency = 1,
	ZIndex = 20,
}, overlay)

-- Thanh accent đỏ trên cùng
local topLine = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 6),
	Size = UDim2.fromOffset(140, 4),
	BackgroundColor3 = Color3.fromRGB(235, 50, 60),
	BorderSizePixel = 0,
	ZIndex = 21,
}, center)
new("UICorner", { CornerRadius = UDim.new(1, 0) }, topLine)

local title = new("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 22),
	Size = UDim2.new(1, -40, 0, 20),
	BackgroundTransparency = 1,
	Text = CONFIG.Title,
	TextColor3 = Color3.fromRGB(170, 172, 180),
	TextSize = 12,
	Font = Enum.Font.GothamBold,
	ZIndex = 21,
}, center)

-- Tiêu đề chính
local mainText = new("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 54),
	Size = UDim2.new(1, -30, 0, 46),
	BackgroundTransparency = 1,
	Text = CONFIG.MainText,
	TextColor3 = Color3.fromRGB(255, 75, 85),
	TextSize = 34,
	Font = Enum.Font.GothamBlack,
	TextScaled = false,
	ZIndex = 21,
}, center)

local mainTextEN = new("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 102),
	Size = UDim2.new(1, -30, 0, 22),
	BackgroundTransparency = 1,
	Text = CONFIG.MainTextEN,
	TextColor3 = Color3.fromRGB(190, 190, 198),
	TextSize = 14,
	Font = Enum.Font.GothamBold,
	ZIndex = 21,
}, center)

-- Badge xanh báo Kaitun vẫn chạy
local badge = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 140),
	Size = UDim2.fromOffset(420, 34),
	BackgroundColor3 = Color3.fromRGB(18, 26, 22),
	BorderSizePixel = 0,
	ZIndex = 21,
}, center)
new("UICorner", { CornerRadius = UDim.new(1, 0) }, badge)
new("UIStroke", {
	Color = Color3.fromRGB(55, 200, 135),
	Thickness = 1.2,
	Transparency = 0.25,
}, badge)

local dot = new("Frame", {
	AnchorPoint = Vector2.new(0, 0.5),
	Position = UDim2.new(0, 16, 0.5, 0),
	Size = UDim2.fromOffset(8, 8),
	BackgroundColor3 = Color3.fromRGB(60, 230, 160),
	BorderSizePixel = 0,
	ZIndex = 22,
}, badge)
new("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)

new("TextLabel", {
	Size = UDim2.new(1, -40, 1, 0),
	Position = UDim2.fromOffset(32, 0),
	BackgroundTransparency = 1,
	Text = CONFIG.SubText .. "  |  " .. CONFIG.SubTextEN,
	TextColor3 = Color3.fromRGB(200, 250, 225),
	TextSize = 11,
	Font = Enum.Font.GothamBold,
	TextXAlignment = Enum.TextXAlignment.Left,
	ZIndex = 22,
}, badge)

-- Ghi chú thêm VN + EN
local extraVN = new("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 192),
	Size = UDim2.new(1, -40, 0, 40),
	BackgroundTransparency = 1,
	Text = CONFIG.ExtraText,
	TextColor3 = Color3.fromRGB(210, 212, 218),
	TextSize = 13,
	Font = Enum.Font.GothamMedium,
	TextWrapped = true,
	ZIndex = 21,
}, center)

local extraEN = new("TextLabel", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 236),
	Size = UDim2.new(1, -40, 0, 36),
	BackgroundTransparency = 1,
	Text = CONFIG.ExtraTextEN,
	TextColor3 = Color3.fromRGB(140, 142, 150),
	TextSize = 12,
	Font = Enum.Font.GothamMedium,
	TextWrapped = true,
	ZIndex = 21,
}, center)

-- Nút TIẾP TỤC / CONTINUE
local continueBtn = new("TextButton", {
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 294),
	Size = UDim2.fromOffset(260, 46),
	BackgroundColor3 = Color3.fromRGB(235, 50, 60),
	Text = CONFIG.ButtonText,
	TextColor3 = Color3.fromRGB(255, 255, 255),
	TextSize = 14,
	Font = Enum.Font.GothamBlack,
	AutoButtonColor = false,
	ZIndex = 22,
}, center)
new("UICorner", { CornerRadius = UDim.new(0, 12) }, continueBtn)
new("UIStroke", {
	Color = Color3.fromRGB(255, 120, 128),
	Thickness = 1.2,
	Transparency = 0.25,
}, continueBtn)

continueBtn.MouseEnter:Connect(function()
	tween(continueBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(255, 68, 78) })
end)
continueBtn.MouseLeave:Connect(function()
	tween(continueBtn, 0.12, { BackgroundColor3 = Color3.fromRGB(235, 50, 60) })
end)

-- ===== NÚT NỔI NHỎ SAU KHI TẮT MÀN ĐEN =====
local miniBtn = new("TextButton", {
	Name = "TrapRealKaitunMini",
	AnchorPoint = Vector2.new(0.5, 0),
	Position = UDim2.new(0.5, 0, 0, 12),
	Size = UDim2.fromOffset(190, 34),
	BackgroundColor3 = Color3.fromRGB(14, 16, 22),
	Text = CONFIG.MiniButtonText,
	TextColor3 = Color3.fromRGB(235, 223, 181),
	TextSize = 11,
	Font = Enum.Font.GothamBold,
	AutoButtonColor = false,
	Visible = false,
	ZIndex = 50,
}, gui)
new("UICorner", { CornerRadius = UDim.new(1, 0) }, miniBtn)
new("UIStroke", {
	Color = Color3.fromRGB(235, 50, 60),
	Thickness = 1.2,
	Transparency = 0.2,
}, miniBtn)

-- Kéo thả nút nổi cho mobile
do
	local dragging, dragInput, startPos, startPosBtn
	miniBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragInput = input
			startPos = input.Position
			startPosBtn = miniBtn.Position

			local conn
			conn = input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
					if conn then conn:Disconnect() end
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and input == dragInput
			and (input.UserInputType == Enum.UserInputType.MouseMovement
				or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - startPos
			if delta.Magnitude > 6 then
				miniBtn.Position = UDim2.new(
					startPosBtn.X.Scale,
					startPosBtn.X.Offset + delta.X,
					startPosBtn.Y.Scale,
					startPosBtn.Y.Offset + delta.Y
				)
			end
		end
	end)
end

-- ===== LOGIC ẨN / HIỆN =====
local function showNotice()
	overlay.Visible = true
	overlay.BackgroundTransparency = 1
	center.Position = UDim2.fromScale(0.5, 0.56)
	miniBtn.Visible = false

	tween(overlay, 0.28, { BackgroundTransparency = 0 })
	tween(center, 0.32, { Position = UDim2.fromScale(0.5, 0.5) }, Enum.EasingStyle.Back)
end

local function hideNotice()
	tween(overlay, 0.22, { BackgroundTransparency = 1 })
	task.delay(0.22, function()
		overlay.Visible = false
		miniBtn.Visible = true
	end)
end

bindClick(continueBtn, hideNotice)
bindClick(miniBtn, showNotice)

-- Hiệu ứng mở đầu nhẹ
overlay.BackgroundTransparency = 1
task.defer(function()
	showNotice()
end)
