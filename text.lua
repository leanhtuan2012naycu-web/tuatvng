-- ============================================================================
-- Tuất VNG - 20 Tabs + Hệ thống Key Toán Lớp 6-8 (Chống lặp / 1 lần / Vĩnh viễn)
-- ============================================================================

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- Xóa GUI cũ nếu có
pcall(function()
    if CoreGui:FindFirstChild("TuatVNG20Tabs") then
        CoreGui.TuatVNG20Tabs:Destroy()
    end
end)

-- Tạo ScreenGui chính
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TuatVNG20Tabs"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ResetOnSpawn = false

local function thongBao(noiDung)
    pcall(function()
        local notif = Instance.new("TextLabel")
        notif.Parent = ScreenGui
        notif.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        notif.Position = UDim2.new(0.5, -135, 0.05, 0)
        notif.Size = UDim2.new(0, 270, 0, 35)
        notif.Font = Enum.Font.SourceSansBold
        notif.Text = noiDung
        notif.TextColor3 = Color3.fromRGB(255, 255, 255)
        notif.TextSize = 13
        
        local stroke = Instance.new("UIStroke", notif)
        stroke.Color = Color3.fromRGB(100, 150, 255)
        stroke.Thickness = 1.5

        TweenService:Create(notif, TweenInfo.new(0.5), {Position = UDim2.new(0.5, -135, 0.1, 0)}):Play()
        task.delay(2.5, function()
            if notif then notif:Destroy() end
        end)
    end)
end

-- ============================================================================
-- 0. HỆ THỐNG KEY TOÁN HỌC (LỚP 6-8) & KEY VĨNH VIỄN
-- ============================================================================
local KeySystemFrame = Instance.new("Frame")
KeySystemFrame.Name = "KeySystemFrame"
KeySystemFrame.Parent = ScreenGui
KeySystemFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
KeySystemFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
KeySystemFrame.Size = UDim2.new(0, 320, 0, 220)
KeySystemFrame.Active = true
KeySystemFrame.Draggable = true

local KeyStroke = Instance.new("UIStroke", KeySystemFrame)
KeyStroke.Color = Color3.fromRGB(100, 100, 100)
KeyStroke.Thickness = 1.5

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Parent = KeySystemFrame
KeyTitle.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
KeyTitle.Size = UDim2.new(1, 0, 0, 35)
KeyTitle.Font = Enum.Font.SourceSansBold
KeyTitle.Text = "HỆ THỐNG XÁC THỰC KEY (TOÁN LỚP 6-8)"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.TextSize = 13

-- Tạo bài toán lớp 6-8 ngẫu nhiên
math.randomseed(os.time())
local function taoBaiToan()
    local choice = math.random(1, 4)
    local qText, ans = "", 0
    if choice == 1 then
        local a, b, c, d = math.random(2, 9), math.random(5, 15), math.random(5, 15), math.random(10, 30)
        qText = a .. " × (" .. b .. " + " .. c .. ") - " .. d
        ans = a * (b + c) - d
    elseif choice == 2 then
        local d = math.random(2, 4)
        local c = d * math.random(2, 5)
        local a, b = math.random(10, 20), math.random(10, 20)
        qText = "(" .. a .. " + " .. b .. ") × " .. c .. " ÷ " .. d
        ans = (a + b) * c / d
    elseif choice == 3 then
        local d = math.random(2, 5)
        local c = d * math.random(2, 6)
        local a, b, e = math.random(3, 9), math.random(3, 9), math.random(10, 50)
        qText = a .. " × " .. b .. " - " .. c .. " ÷ " .. d .. " + " .. e
        ans = (a * b) - (c / d) + e
    else
        local a, b, c, d = math.random(4, 9), math.random(2, 5), math.random(2, 5), math.random(10, 40)
        qText = a .. "² - " .. b .. " × " .. c .. " + " .. d
        ans = (a * a) - (b * c) + d
    end
    return qText, math.floor(ans + 0.5)
end

local currentMathQuestion, currentMathAnswer = taoBaiToan()

local QuestionLabel = Instance.new("TextLabel")
QuestionLabel.Parent = KeySystemFrame
QuestionLabel.BackgroundTransparency = 1
QuestionLabel.Position = UDim2.new(0.05, 0, 0, 42)
QuestionLabel.Size = UDim2.new(0.9, 0, 0, 35)
QuestionLabel.Font = Enum.Font.SourceSansBold
QuestionLabel.Text = "Giải bài toán: " .. currentMathQuestion
QuestionLabel.TextColor3 = Color3.fromRGB(255, 220, 100)
QuestionLabel.TextSize = 12
QuestionLabel.TextWrapped = true

local KeyBox = Instance.new("TextBox")
KeyBox.Parent = KeySystemFrame
KeyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyBox.Position = UDim2.new(0.1, 0, 0, 85)
KeyBox.Size = UDim2.new(0.8, 0, 0, 35)
KeyBox.Font = Enum.Font.SourceSansBold
KeyBox.PlaceholderText = "Nhập đáp án hoặc Key của bạn..."
KeyBox.Text = ""
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
KeyBox.TextSize = 13

local SubmitBtn = Instance.new("TextButton")
SubmitBtn.Parent = KeySystemFrame
SubmitBtn.BackgroundColor3 = Color3.fromRGB(40, 120, 40)
SubmitBtn.Position = UDim2.new(0.1, 0, 0, 130)
SubmitBtn.Size = UDim2.new(0.8, 0, 0, 35)
SubmitBtn.Font = Enum.Font.SourceSansBold
SubmitBtn.Text = "XÁC NHẬN"
SubmitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitBtn.TextSize = 13

local NoteLabel = Instance.new("TextLabel")
NoteLabel.Parent = KeySystemFrame
NoteLabel.BackgroundTransparency = 1
NoteLabel.Position = UDim2.new(0.05, 0, 0, 175)
NoteLabel.Size = UDim2.new(0.9, 0, 0, 25)
NoteLabel.Font = Enum.Font.SourceSansItalic
NoteLabel.Text = "Sai đáp án tạo câu mới. 'lê anh tuấn' dùng vĩnh viễn."
NoteLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
NoteLabel.TextSize = 10

local ToggleBtn = Instance.new("TextButton")
local MainFrame = Instance.new("Frame")
ToggleBtn.Visible = false
MainFrame.Visible = false

local hasUsedOneTimeKey = false

SubmitBtn.MouseButton1Click:Connect(function()
    local nhapVao = string.lower(string.gsub(KeyBox.Text, "^%s*(.-)%s*$", "%1"))
    
    if nhapVao == "lê anh tuấn" then
        thongBao("Đăng nhập thành công (Key vĩnh viễn)!")
        KeySystemFrame:Destroy()
        ToggleBtn.Visible = true
        MainFrame.Visible = true
    elseif tonumber(nhapVao) == currentMathAnswer then
        if hasUsedOneTimeKey then
            thongBao("Thiết bị này đã dùng key 1 lần rồi! Hãy giải câu mới.")
            currentMathQuestion, currentMathAnswer = taoBaiToan()
            QuestionLabel.Text = "Giải bài toán mới: " .. currentMathQuestion
            KeyBox.Text = ""
        else
            hasUsedOneTimeKey = true
            thongBao("Đăng nhập thành công! Key này đã bị hủy cho lần sau.")
            KeySystemFrame:Destroy()
            ToggleBtn.Visible = true
            MainFrame.Visible = true
        end
    else
        thongBao("Sai đáp án! Đã tạo bài toán mới.")
        currentMathQuestion, currentMathAnswer = taoBaiToan()
        QuestionLabel.Text = "Giải bài toán: " .. currentMathQuestion
        KeyBox.Text = ""
    end
end)

-- ============================================================================
-- 1. NÚT BẬT/TẮT MENU NỔI
-- ============================================================================
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Parent = ScreenGui
ToggleBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
ToggleBtn.Position = UDim2.new(0, 10, 0.4, 0)
ToggleBtn.Size = UDim2.new(0, 75, 0, 30)
ToggleBtn.Font = Enum.Font.SourceSansBold
ToggleBtn.Text = "OFF"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
ToggleBtn.TextSize = 13
ToggleBtn.Active = true
ToggleBtn.Draggable = true

local ToggleStroke = Instance.new("UIStroke", ToggleBtn)
ToggleStroke.Color = Color3.fromRGB(100, 100, 100)
ToggleStroke.Thickness = 1.5

-- ============================================================================
-- 2. KHUNG MENU CHÍNH
-- ============================================================================
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Position = UDim2.new(0, 95, 0.3, 0)
MainFrame.Size = UDim2.new(0, 320, 0, 340)
MainFrame.Active = true
MainFrame.Draggable = true

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(100, 100, 100)
MainStroke.Thickness = 1.5

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    if MainFrame.Visible then
        ToggleBtn.Text = "OFF"
        ToggleBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
    else
        ToggleBtn.Text = "ON"
        ToggleBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
    end
end)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Parent = MainFrame
TitleLabel.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
TitleLabel.Size = UDim2.new(1, 0, 0, 30)
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Text = "TUẤT VNG - 20 TABS (VIP)"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 14

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TitleLabel
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
CloseBtn.Position = UDim2.new(1, -28, 0, 3)
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 12
CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    ToggleBtn.Text = "ON"
    ToggleBtn.TextColor3 = Color3.fromRGB(100, 255, 100)
end)

-- ============================================================================
-- 3. THANH TAB NGANG & 20 TABS
-- ============================================================================
local TabBarScroll = Instance.new("ScrollingFrame")
TabBarScroll.Name = "TabBarScroll"
TabBarScroll.Parent = MainFrame
TabBarScroll.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
TabBarScroll.Position = UDim2.new(0, 0, 0, 30)
TabBarScroll.Size = UDim2.new(1, 0, 0, 35)
TabBarScroll.CanvasSize = UDim2.new(0, 20 * 75, 0, 0)
TabBarScroll.ScrollBarThickness = 3

local UIListLayout_Tabs = Instance.new("UIListLayout")
UIListLayout_Tabs.Parent = TabBarScroll
UIListLayout_Tabs.FillDirection = Enum.FillDirection.Horizontal
UIListLayout_Tabs.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout_Tabs.Padding = UDim.new(0, 2)

local tabNames = {"Main", "Shaders", "blox kid", "đường ray", "99 đêm", "tsb"}
for i = 7, 20 do
    table.insert(tabNames, "Tab " .. i)
end

local ContentArea = Instance.new("Frame")
ContentArea.Name = "ContentArea"
ContentArea.Parent = MainFrame
ContentArea.BackgroundTransparency = 1
ContentArea.Position = UDim2.new(0, 0, 0, 65)
ContentArea.Size = UDim2.new(1, 0, 1, -65)

local tabButtons = {}
local tabContainers = {}

for i = 1, 20 do
    local tBtn = Instance.new("TextButton")
    tBtn.Name = "TabBtn_" .. i
    tBtn.Parent = TabBarScroll
    tBtn.BackgroundColor3 = (i == 1) and Color3.fromRGB(50, 20, 20) or Color3.fromRGB(30, 30, 30)
    tBtn.Size = UDim2.new(0, 73, 1, 0)
    tBtn.Font = Enum.Font.SourceSansBold
    tBtn.Text = tabNames[i]
    tBtn.TextColor3 = (i == 1) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180)
    tBtn.TextSize = 10
    table.insert(tabButtons, tBtn)

    local tCont = Instance.new("ScrollingFrame")
    tCont.Name = "TabContainer_" .. i
    tCont.Parent = ContentArea
    tCont.BackgroundTransparency = 1
    tCont.Size = UDim2.new(1, 0, 1, 0)
    tCont.CanvasSize = UDim2.new(0, 0, 0, 350)
    tCont.ScrollBarThickness = 4
    tCont.Visible = (i == 1)
    table.insert(tabContainers, tCont)

    tBtn.MouseButton1Click:Connect(function()
        for idx = 1, 20 do
            tabContainers[idx].Visible = (idx == i)
            tabButtons[idx].BackgroundColor3 = (idx == i) and Color3.fromRGB(50, 20, 20) or Color3.fromRGB(30, 30, 30)
            tabButtons[idx].TextColor3 = (idx == i) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180)
        end
    end)
end

-- ============================================================================
-- 4. NỘI DUNG CHI TIẾT CÁC TAB
-- ============================================================================

-- TAB 1: MAIN
local function taoNutTab1(tenNutHienThi, tenNutGoc, viTriY, callback)
    local Button = Instance.new("TextButton")
    Button.Name = tenNutGoc
    Button.Parent = tabContainers[1]
    Button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Button.Position = UDim2.new(0.05, 0, 0, viTriY)
    Button.Size = UDim2.new(0.9, 0, 0, 30)
    Button.Font = Enum.Font.SourceSansBold
    Button.Text = tenNutHienThi .. ": OFF"
    Button.TextColor3 = Color3.fromRGB(255, 100, 100)
    Button.TextSize = 12

    local trangThai = false
    Button.MouseButton1Click:Connect(function()
        trangThai = not trangThai
        if trangThai then
            Button.Text = tenNutHienThi .. ": ON"
            Button.TextColor3 = Color3.fromRGB(100, 255, 100)
            Button.BackgroundColor3 = Color3.fromRGB(50, 25, 25)
        else
            Button.Text = tenNutHienThi .. ": OFF"
            Button.TextColor3 = Color3.fromRGB(255, 100, 100)
            Button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        end
        callback(trangThai)
    end)
end

taoNutTab1("Night vision", "NhinDem", 10, function(state)
    if state then
        Lighting.Brightness = 2; Lighting.ClockTime = 14; Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
    else
        Lighting.Brightness = 1; Lighting.ClockTime = 12; Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    end
end)

local speedActive = false
taoNutTab1("Fast running & high jumping", "TocDoNhay", 45, function(state)
    speedActive = state
end)

RunService.RenderStepped:Connect(function()
    if speedActive then
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("Humanoid") then
            char.Humanoid.WalkSpeed = 35
            char.Humanoid.UseJumpPower = true
            char.Humanoid.JumpPower = 100
        end
    end
end)

local noclipActive = false
taoNutTab1("Noclip", "Noclip", 80, function(state)
    noclipActive = state
end)

RunService.Stepped:Connect(function()
    if noclipActive then
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end
end)

local FlyTriggerBtn = Instance.new("TextButton")
FlyTriggerBtn.Parent = tabContainers[1]
FlyTriggerBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 50)
FlyTriggerBtn.Position = UDim2.new(0.05, 0, 0, 115)
FlyTriggerBtn.Size = UDim2.new(0.9, 0, 0, 30)
FlyTriggerBtn.Font = Enum.Font.SourceSansBold
FlyTriggerBtn.Text = "Kích hoạt fly"
FlyTriggerBtn.TextColor3 = Color3.fromRGB(255, 150, 255)
FlyTriggerBtn.TextSize = 12

FlyTriggerBtn.MouseButton1Click:Connect(function()
    thongBao("Đang tải Fly...")
    pcall(function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Fly-v3-mxrtnttzflw7-82704"))()
    end)
end)

local rideActive = false
local currentTarget = nil
taoNutTab1("Dí pi tiên", "BiTien", 150, function(state)
    rideActive = state
    if not state then currentTarget = nil end
end)

RunService.RenderStepped:Connect(function()
    if rideActive then
        local char = LocalPlayer.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local rootPart = char.HumanoidRootPart

        if not currentTarget or not currentTarget.Character or not currentTarget.Character:FindFirstChild("HumanoidRootPart") then
            currentTarget = nil
            local minDst = math.huge
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local hum = p.Character:FindFirstChild("Humanoid")
                    if hum and hum.Health > 0 then
                        local dst = (rootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude
                        if dst < minDst then minDst = dst; currentTarget = p end
                    end
                end
            end
        end

        if currentTarget and currentTarget.Character and currentTarget.Character:FindFirstChild("HumanoidRootPart") then
            local targetHum = currentTarget.Character:FindFirstChild("Humanoid")
            if targetHum and targetHum.Health > 0 then
                rootPart.CFrame = currentTarget.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                rootPart.Velocity = Vector3.new(0, 0, 0)
            else
                currentTarget = nil
            end
        end
    end
end)

local espActive = false
local espTable = {}
taoNutTab1("ESP Người Chơi", "ESP", 185, function(state)
    espActive = state
    if not state then
        for _, h in pairs(espTable) do if h then h:Destroy() end end
        espTable = {}
    end
end)

RunService.RenderStepped:Connect(function()
    if espActive then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and not p.Character:FindFirstChild("AxiomESP") then
                local hl = Instance.new("Highlight")
                hl.Name = "AxiomESP"
                hl.Adornee = p.Character
                hl.FillColor = Color3.fromRGB(255, 0, 0)
                hl.Parent = p.Character
                table.insert(espTable, hl)
            end
        end
    end
end)

local aimbotActive = false
taoNutTab1("Aimbot", "Aimbot", 220, function(state)
    aimbotActive = state
end)

RunService.RenderStepped:Connect(function()
    if aimbotActive then
        local mucTieu, khoangCachMin = nil, math.huge
        local mouse = LocalPlayer:GetMouse()
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                local hum = p.Character:FindFirstChild("Humanoid")
                if hum and hum.Health > 0 then
                    local pos, onScreen = Camera:WorldToViewportPoint(p.Character.Head.Position)
                    if onScreen then
                        local mag = (Vector2.new(mouse.X, mouse.Y) - Vector2.new(pos.X, pos.Y)).Magnitude
                        if mag < khoangCachMin then khoangCachMin = mag; mucTieu = p.Character.Head end
                    end
                end
            end
        end
        if mucTieu then Camera.CFrame = CFrame.new(Camera.CFrame.Position, mucTieu.Position) end
    end
end)

-- TAB 2: SHADERS
local cc = Instance.new("ColorCorrectionEffect", Lighting); cc.Name = "TuatShader_CC"; cc.Enabled = false
local bloom = Instance.new("BloomEffect", Lighting); bloom.Name = "TuatShader_Bloom"; bloom.Enabled = false
local sunRays = Instance.new("SunRaysEffect", Lighting); sunRays.Name = "TuatShader_SunRays"; sunRays.Enabled = false

local function taoNutShaderTab(tenHienThi, viTriY, applyFunc)
    local sBtn = Instance.new("TextButton")
    sBtn.Parent = tabContainers[2]
    sBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    sBtn.Position = UDim2.new(0.05, 0, 0, viTriY)
    sBtn.Size = UDim2.new(0.9, 0, 0, 32)
    sBtn.Font = Enum.Font.SourceSansBold
    sBtn.Text = tenHienThi .. ": OFF"
    sBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
    sBtn.TextSize = 11

    local trangThai = false
    sBtn.MouseButton1Click:Connect(function()
        trangThai = not trangThai
        sBtn.Text = tenHienThi .. (trangThai and ": ON" or ": OFF")
        sBtn.TextColor3 = trangThai and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
        sBtn.BackgroundColor3 = trangThai and Color3.fromRGB(20, 50, 20) or Color3.fromRGB(30, 30, 30)
        applyFunc(trangThai)
    end)
end

taoNutShaderTab("Điện ảnh chân thực", 15, function(state)
    cc.Enabled = state; bloom.Enabled = state
    if state then cc.Brightness = 0.04; cc.Contrast = 0.28; cc.Saturati