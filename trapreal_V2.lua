local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local gui = Instance.new("ScreenGui")
gui.Name = "DevelopmentPauseScreen"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999

local success = pcall(function()
    gui.Parent = gethui()
end)

if not success then
    gui.Parent = CoreGui
end

-- Background đen toàn màn hình
local background = Instance.new("Frame")
background.Size = UDim2.fromScale(1, 1)
background.Position = UDim2.fromScale(0, 0)
background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
background.BorderSizePixel = 0
background.Parent = gui

-- Tiêu đề
local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.9, 0, 0, 55)
title.Position = UDim2.new(0.05, 0, 0.28, 0)
title.BackgroundTransparency = 1
title.Text = "THÔNG BÁO"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 30
title.Font = Enum.Font.GothamBold
title.Parent = background

-- Nội dung tiếng Việt
local vietnamese = Instance.new("TextLabel")
vietnamese.Size = UDim2.new(0.82, 0, 0, 130)
vietnamese.Position = UDim2.new(0.09, 0, 0.39, 0)
vietnamese.BackgroundTransparency = 1
vietnamese.Text = "Xin lỗi vì sự thiếu trách nhiệm, nhưng thật sự một người rất khó có thể gánh vác và phát triển một hub trong thời gian dài. Vì vậy, chúng tôi xin tạm thời ngừng phát triển cho đến khi có tiến triển mới."
vietnamese.TextColor3 = Color3.fromRGB(230, 230, 230)
vietnamese.TextSize = 20
vietnamese.Font = Enum.Font.Gotham
vietnamese.TextWrapped = true
vietnamese.TextXAlignment = Enum.TextXAlignment.Center
vietnamese.TextYAlignment = Enum.TextYAlignment.Center
vietnamese.Parent = background

-- Nội dung tiếng Anh
local english = Instance.new("TextLabel")
english.Size = UDim2.new(0.82, 0, 0, 130)
english.Position = UDim2.new(0.09, 0, 0.57, 0)
english.BackgroundTransparency = 1
english.Text = "We apologize for the lack of responsibility, but the truth is that one person can hardly manage and maintain the long-term development of a hub alone. Therefore, development will be temporarily paused until further progress is made."
english.TextColor3 = Color3.fromRGB(160, 160, 160)
english.TextSize = 18
english.Font = Enum.Font.Gotham
english.TextWrapped = true
english.TextXAlignment = Enum.TextXAlignment.Center
english.TextYAlignment = Enum.TextYAlignment.Center
english.Parent = background
