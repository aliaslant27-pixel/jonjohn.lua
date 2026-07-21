--===================================================--
--                    IKY MOD                         --
--              VIOLENCE DISTRICT                     --
--              KEY: CICILOPYU                        --
--            VERSION: 4.0 | ULTIMATE                 --
--===================================================--

(function()
    --====================[ SERVICES ]====================
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer
    local RS = game:GetService("RunService")
    local UIS = game:GetService("UserInputService")
    local TS = game:GetService("TweenService")
    local VU = game:GetService("VirtualUser")
    local Camera = workspace.CurrentCamera
    
    --====================[ VARIABLES ]====================
    local toggles = {}
    local sliders = {}
    local dropdowns = {}
    local gui = nil
    
    -- Aimbot Variables
    local currentTarget = nil
    local aimbotActive = false
    
    --====================[ CREATE GUI ]====================
    gui = Instance.new("ScreenGui")
    gui.Name = "IKY_MOD_V4"
    gui.ResetOnSpawn = false
    pcall(function() gui.Parent = LP:WaitForChild("PlayerGui") end)
    pcall(function() gui.Parent = game:GetService("CoreGui") end)
    
    -- Main Frame
    local main = Instance.new("Frame")
    main.Parent = gui
    main.Size = UDim2.new(0, 550, 0, 650)
    main.Position = UDim2.new(0.5, -275, 0.5, -325)
    main.BackgroundColor3 = Color3.fromRGB(10, 10, 18)
    main.BorderSizePx = 0
    main.ClipsDescendants = true
    
    local mainCorner = Instance.new("UICorner")
    mainCorner.Parent = main
    mainCorner.CornerRadius = UDim.new(0, 16)
    
    -- Header
    local header = Instance.new("Frame")
    header.Parent = main
    header.Size = UDim2.new(1, 0, 0, 75)
    header.BackgroundColor3 = Color3.fromRGB(255, 40, 90)
    header.BackgroundTransparency = 0.9
    header.BorderSizePx = 0
    
    local headerCorner = Instance.new("UICorner")
    headerCorner.Parent = header
    headerCorner.CornerRadius = UDim.new(0, 16)
    
    -- Logo
    local logo = Instance.new("TextLabel")
    logo.Parent = header
    logo.Size = UDim2.new(0, 50, 0, 50)
    logo.Position = UDim2.new(0, 15, 0.5, -25)
    logo.Text = "IKY"
    logo.Font = Enum.Font.GothamBold
    logo.TextSize = 24
    logo.TextColor3 = Color3.fromRGB(255, 255, 255)
    logo.BackgroundColor3 = Color3.fromRGB(255, 40, 90)
    logo.BackgroundTransparency = 0.3
    
    local logoCorner = Instance.new("UICorner")
    logoCorner.Parent = logo
    logoCorner.CornerRadius = UDim.new(1, 0)
    
    -- Title
    local title = Instance.new("TextLabel")
    title.Parent = header
    title.Size = UDim2.new(0, 250, 0, 30)
    title.Position = UDim2.new(0, 75, 0, 10)
    title.BackgroundTransparency = 1
    title.Text = "IKY MOD | ULTIMATE"
    title.Font = Enum.Font.GothamBold
    title.TextSize = 22
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Subtitle
    local subtitle = Instance.new("TextLabel")
    subtitle.Parent = header
    subtitle.Size = UDim2.new(0, 250, 0, 20)
    subtitle.Position = UDim2.new(0, 75, 0, 40)
    subtitle.BackgroundTransparency = 1
    subtitle.Text = "Violence District | AI Control"
    subtitle.Font = Enum.Font.Gotham
    subtitle.TextSize = 12
    subtitle.TextColor3 = Color3.fromRGB(200, 180, 220)
    subtitle.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Key Display
    local keyFrame = Instance.new("Frame")
    keyFrame.Parent = header
    keyFrame.Size = UDim2.new(0, 140, 0, 25)
    keyFrame.Position = UDim2.new(1, -155, 0.5, -12)
    keyFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    keyFrame.BackgroundTransparency = 0.5
    
    local keyCorner = Instance.new("UICorner")
    keyCorner.Parent = keyFrame
    keyCorner.CornerRadius = UDim.new(0, 8)
    
    local keyText = Instance.new("TextLabel")
    keyText.Parent = keyFrame
    keyText.Size = UDim2.new(1, 0, 1, 0)
    keyText.BackgroundTransparency = 1
    keyText.Text = "🔑 CICILOPYU"
    keyText.Font = Enum.Font.GothamBold
    keyText.TextSize = 11
    keyText.TextColor3 = Color3.fromRGB(255, 200, 100)
    
    -- Close/Minimize
    local closeBtn = Instance.new("TextButton")
    closeBtn.Parent = header
    closeBtn.Size = UDim2.new(0, 30, 0, 30)
    closeBtn.Position = UDim2.new(1, -40, 0, 22)
    closeBtn.Text = "✕"
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 16
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 50)
    closeBtn.BorderSizePx = 0
    
    local closeCorner = Instance.new("UICorner")
    closeCorner.Parent = closeBtn
    closeCorner.CornerRadius = UDim.new(0, 8)
    
    local minBtn = Instance.new("TextButton")
    minBtn.Parent = header
    minBtn.Size = UDim2.new(0, 30, 0, 30)
    minBtn.Position = UDim2.new(1, -80, 0, 22)
    minBtn.Text = "━"
    minBtn.Font = Enum.Font.GothamBold
    minBtn.TextSize = 16
    minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    minBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 75)
    minBtn.BorderSizePx = 0
    
    local minCorner = Instance.new("UICorner")
    minCorner.Parent = minBtn
    minCorner.CornerRadius = UDim.new(0, 8)
    
    -- Tab Menu
    local tabBar = Instance.new("Frame")
    tabBar.Parent = main
    tabBar.Size = UDim2.new(1, 0, 0, 40)
    tabBar.Position = UDim2.new(0, 0, 0, 75)
    tabBar.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
    tabBar.BackgroundTransparency = 0.5
    tabBar.BorderSizePx = 0
    
    -- Content Frame
    local content = Instance.new("Frame")
    content.Parent = main
    content.Size = UDim2.new(1, -10, 1, -130)
    content.Position = UDim2.new(0, 5, 0, 120)
    content.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
    content.BackgroundTransparency = 0.4
    
    local contentCorner = Instance.new("UICorner")
    contentCorner.Parent = content
    contentCorner.CornerRadius = UDim.new(0, 12)
    
    -- Scrolling Frame
    local scroll = Instance.new("ScrollingFrame")
    scroll.Parent = content
    scroll.Size = UDim2.new(1, -10, 1, -10)
    scroll.Position = UDim2.new(0, 5, 0, 5)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePx = 0
    scroll.CanvasSize = UDim2.new(0, 0, 0, 950)
    scroll.ScrollBarThickness = 4
    scroll.ScrollBarImageColor3 = Color3.fromRGB(255, 40, 90)
    
    -- Status Bar
    local statusBar = Instance.new("Frame")
    statusBar.Parent = main
    statusBar.Size = UDim2.new(1, 0, 0, 25)
    statusBar.Position = UDim2.new(0, 0, 1, -25)
    statusBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    statusBar.BackgroundTransparency = 0.6
    
    local statusText = Instance.new("TextLabel")
    statusText.Parent = statusBar
    statusText.Size = UDim2.new(1, -10, 1, 0)
    statusText.Position = UDim2.new(0, 10, 0, 0)
    statusText.BackgroundTransparency = 1
    statusText.Text = "✅ IKY MOD ULTIMATE | Press INSERT to Hide"
    statusText.Font = Enum.Font.Gotham
    statusText.TextSize = 10
    statusText.TextColor3 = Color3.fromRGB(100, 255, 100)
    statusText.TextXAlignment = Enum.TextXAlignment.Left
    
    --====================[ CREATE FUNCTIONS ]====================
    local y = 10
    local pages = {}
    local currentPage = "Survivor"
    
    local function createCategory(text, yPos, icon)
        local frame = Instance.new("Frame")
        frame.Parent = scroll
        frame.Size = UDim2.new(0, 500, 0, 32)
        frame.Position = UDim2.new(0.5, -250, 0, yPos)
        frame.BackgroundColor3 = Color3.fromRGB(255, 40, 90)
        frame.BackgroundTransparency = 0.85
        frame.BorderSizePx = 0
        
        local frameCorner = Instance.new("UICorner")
        frameCorner.Parent = frame
        frameCorner.CornerRadius = UDim.new(0, 6)
        
        local label = Instance.new("TextLabel")
        label.Parent = frame
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = icon .. "  " .. text
        label.Font = Enum.Font.GothamBold
        label.TextSize = 13
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        
        return frame, yPos + 38
    end
    
    local function createToggle(text, yPos, desc, icon)
        local frame = Instance.new("Frame")
        frame.Parent = scroll
        frame.Size = UDim2.new(0, 500, 0, 50)
        frame.Position = UDim2.new(0.5, -250, 0, yPos)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
        frame.BackgroundTransparency = 0.5
        frame.BorderSizePx = 0
        
        local frameCorner = Instance.new("UICorner")
        frameCorner.Parent = frame
        frameCorner.CornerRadius = UDim.new(0, 8)
        
        local iconLabel = Instance.new("TextLabel")
        iconLabel.Parent = frame
        iconLabel.Size = UDim2.new(0, 35, 0, 35)
        iconLabel.Position = UDim2.new(0, 8, 0.5, -17)
        iconLabel.BackgroundTransparency = 1
        iconLabel.Text = icon or "⚡"
        iconLabel.Font = Enum.Font.Gotham
        iconLabel.TextSize = 20
        
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Parent = frame
        titleLabel.Size = UDim2.new(0, 280, 0, 22)
        titleLabel.Position = UDim2.new(0, 50, 0, 6)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Text = text
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.TextSize = 13
        titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        
        local descLabel = Instance.new("TextLabel")
        descLabel.Parent = frame
        descLabel.Size = UDim2.new(0, 280, 0, 18)
        descLabel.Position = UDim2.new(0, 50, 0, 28)
        descLabel.BackgroundTransparency = 1
        descLabel.Text = desc or ""
        descLabel.Font = Enum.Font.Gotham
        descLabel.TextSize = 10
        descLabel.TextColor3 = Color3.fromRGB(150, 150, 180)
        descLabel.TextXAlignment = Enum.TextXAlignment.Left
        
        local toggleBtn = Instance.new("TextButton")
        toggleBtn.Parent = frame
        toggleBtn.Size = UDim2.new(0, 70, 0, 30)
        toggleBtn.Position = UDim2.new(1, -85, 0.5, -15)
        toggleBtn.Text = "OFF"
        toggleBtn.Font = Enum.Font.GothamBold
        toggleBtn.TextSize = 11
        toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        toggleBtn.BackgroundColor3 = Color3.fromRGB(55, 50, 75)
        toggleBtn.BorderSizePx = 0
        
        local toggleCorner = Instance.new("UICorner")
        toggleCorner.Parent = toggleBtn
        toggleCorner.CornerRadius = UDim.new(0, 6)
        
        local state = false
        toggleBtn.MouseButton1Click:Connect(function()
            state = not state
            if state then
                toggleBtn.Text = "ON"
                toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 100)
                frame.BackgroundColor3 = Color3.fromRGB(0, 100, 80)
                frame.BackgroundTransparency = 0.7
            else
                toggleBtn.Text = "OFF"
                toggleBtn.BackgroundColor3 = Color3.fromRGB(55, 50, 75)
                frame.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
                frame.BackgroundTransparency = 0.5
            end
        end)
        
        toggles[text] = function() return state end
        return frame, yPos + 56
    end
    
    local function createSlider(text, yPos, minVal, maxVal, defaultVal, desc, icon)
        local frame = Instance.new("Frame")
        frame.Parent = scroll
        frame.Size = UDim2.new(0, 500, 0, 65)
        frame.Position = UDim2.new(0.5, -250, 0, yPos)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
        frame.BackgroundTransparency = 0.5
        frame.BorderSizePx = 0
        
        local frameCorner = Instance.new("UICorner")
        frameCorner.Parent = frame
        frameCorner.CornerRadius = UDim.new(0, 8)
        
        local iconLabel = Instance.new("TextLabel")
        iconLabel.Parent = frame
        iconLabel.Size = UDim2.new(0, 35, 0, 35)
        iconLabel.Position = UDim2.new(0, 8, 0, 5)
        iconLabel.BackgroundTransparency = 1
        iconLabel.Text = icon or "🎚️"
        iconLabel.Font = Enum.Font.Gotham
        iconLabel.TextSize = 18
        
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Parent = frame
        titleLabel.Size = UDim2.new(0, 200, 0, 22)
        titleLabel.Position = UDim2.new(0, 50, 0, 5)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Text = text
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.TextSize = 13
        titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        
        local descLabel = Instance.new("TextLabel")
        descLabel.Parent = frame
        descLabel.Size = UDim2.new(0, 200, 0, 18)
        descLabel.Position = UDim2.new(0, 50, 0, 25)
        descLabel.BackgroundTransparency = 1
        descLabel.Text = desc or ""
        descLabel.Font = Enum.Font.Gotham
        descLabel.TextSize = 10
        descLabel.TextColor3 = Color3.fromRGB(150, 150, 180)
        descLabel.TextXAlignment = Enum.TextXAlignment.Left
        
        local valueLabel = Instance.new("TextLabel")
        valueLabel.Parent = frame
        valueLabel.Size = UDim2.new(0, 50, 0, 25)
        valueLabel.Position = UDim2.new(1, -130, 0, 5)
        valueLabel.BackgroundTransparency = 1
        valueLabel.Text = tostring(defaultVal)
        valueLabel.Font = Enum.Font.GothamBold
        valueLabel.TextSize = 13
        valueLabel.TextColor3 = Color3.fromRGB(255, 150, 100)
        valueLabel.TextXAlignment = Enum.TextXAlignment.Right
        
        local sliderFrame = Instance.new("Frame")
        sliderFrame.Parent = frame
        sliderFrame.Size = UDim2.new(0, 300, 0, 4)
        sliderFrame.Position = UDim2.new(0, 50, 0, 50)
        sliderFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        
        local sliderCorner = Instance.new("UICorner")
        sliderCorner.Parent = sliderFrame
        sliderCorner.CornerRadius = UDim.new(1, 0)
        
        local fill = Instance.new("Frame")
        fill.Parent = sliderFrame
        fill.Size = UDim2.new((defaultVal - minVal) / (maxVal - minVal), 0, 1, 0)
        fill.BackgroundColor3 = Color3.fromRGB(255, 40, 90)
        
        local fillCorner = Instance.new("UICorner")
        fillCorner.Parent = fill
        fillCorner.CornerRadius = UDim.new(1, 0)
        
        local knob = Instance.new("TextButton")
        knob.Parent = sliderFrame
        knob.Size = UDim2.new(0, 14, 0, 14)
        knob.Position = UDim2.new((defaultVal - minVal) / (maxVal - minVal), -7, 0.5, -7)
        knob.Text = ""
        knob.BackgroundColor3 = Color3.fromRGB(255, 80, 120)
        knob.AutoButtonColor = false
        
        local knobCorner = Instance.new("UICorner")
        knobCorner.Parent = knob
        knobCorner.CornerRadius = UDim.new(1, 0)
        
        local dragging = false
        local value = defaultVal
        
        local function updateSlider(inputPos)
            local relativeX = math.clamp(inputPos.X - sliderFrame.AbsolutePosition.X, 0, sliderFrame.AbsoluteSize.X)
            local percent = relativeX / sliderFrame.AbsoluteSize.X
            value = minVal + (maxVal - minVal) * percent
            value = math.floor(value * 10) / 10
            valueLabel.Text = tostring(value)
            fill.Size = UDim2.new(percent, 0, 1, 0)
            knob.Position = UDim2.new(percent, -7, 0.5, -7)
        end
        
        knob.MouseButton1Down:Connect(function()
            dragging = true
            updateSlider(UIS:GetMouseLocation())
        end)
        
        UIS.InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                updateSlider(input.Position)
            end
        end)
        
        UIS.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
        
        sliders[text] = function() return value end
        return frame, yPos + 71
    end
    
    local function createDropdown(text, yPos, options, default, icon)
        local frame = Instance.new("Frame")
        frame.Parent = scroll
        frame.Size = UDim2.new(0, 500, 0, 50)
        frame.Position = UDim2.new(0.5, -250, 0, yPos)
        frame.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
        frame.BackgroundTransparency = 0.5
        frame.BorderSizePx = 0
        
        local frameCorner = Instance.new("UICorner")
        frameCorner.Parent = frame
        frameCorner.CornerRadius = UDim.new(0, 8)
        
        local iconLabel = Instance.new("TextLabel")
        iconLabel.Parent = frame
        iconLabel.Size = UDim2.new(0, 35, 0, 35)
        iconLabel.Position = UDim2.new(0, 8, 0.5, -17)
        iconLabel.BackgroundTransparency = 1
        iconLabel.Text = icon or "📋"
        iconLabel.Font = Enum.Font.Gotham
        iconLabel.TextSize = 18
        
        local titleLabel = Instance.new("TextLabel")
        titleLabel.Parent = frame
        titleLabel.Size = UDim2.new(0, 150, 0, 25)
        titleLabel.Position = UDim2.new(0, 50, 0.5, -12)
        titleLabel.BackgroundTransparency = 1
        titleLabel.Text = text
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.TextSize = 13
        titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        
        local dropdownBtn = Instance.new("TextButton")
        dropdownBtn.Parent = frame
        dropdownBtn.Size = UDim2.new(0, 150, 0, 32)
        dropdownBtn.Position = UDim2.new(1, -160, 0.5, -16)
        dropdownBtn.Text = default or options[1]
        dropdownBtn.Font = Enum.Font.Gotham
        dropdownBtn.TextSize = 12
        dropdownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        dropdownBtn.BackgroundColor3 = Color3.fromRGB(40, 35, 60)
        dropdownBtn.BorderSizePx = 0
        
        local dropdownCorner = Instance.new("UICorner")
        dropdownCorner.Parent = dropdownBtn
        dropdownCorner.CornerRadius = UDim.new(0, 6)
        
        local selected = default or options[1]
        dropdownBtn.MouseButton1Click:Connect(function()
            local currentIdx = 1
            for i, opt in ipairs(options) do
                if opt == selected then
                    currentIdx = i
                    break
                end
            end
            local newIdx = currentIdx % #options + 1
            selected = options[newIdx]
            dropdownBtn.Text = selected
        end)
        
        dropdowns[text] = function() return selected end
        return frame, yPos + 56
    end
    
    --====================[ BUILD MENU ]====================
    
    -- ========== SURVIVOR SECTION ==========
    y = createCategory("🏃 SURVIVOR MODS", y, "🏃")
    y = createToggle("Auto Perfect Generator", y, "Auto sempurna di generator", "🔧")
    y = createToggle("Auto Parry", y, "Auto parry/block saat diserang", "🛡️")
    y = createToggle("Auto Farm (AI Control)", y, "AI mengendalikan karakter untuk farm", "🤖")
    y = createToggle("Auto Loot", y, "Ambil item secara otomatis", "🎁")
    y = createToggle("No Hit Cooldown", y, "Hilangkan cooldown setelah kena hit", "💪")
    y = createToggle("Infinite Sprint", y, "Sprint tanpa batas", "⚡")
    y = createToggle("Auto Heal", y, "Heal otomatis saat terluka", "💚")
    
    -- ========== KILLER SECTION ==========
    y = createCategory("💀 KILLER MODS", y, "💀")
    y = createToggle("Kill Instan", y, "One hit kill survivor", "🔪")
    y = createToggle("Teleport ke Generator", y, "Teleport ke generator terdekat", "🌀")
    y = createToggle("Kill Semua Survivor", y, "Langsung kill semua survivor", "💀")
    y = createToggle("No Attack Cooldown", y, "Attack tanpa cooldown", "⚔️")
    y = createToggle("Infinite Power", y, "Power killer tidak terbatas", "♾️")
    y = createToggle("Auto Hook", y, "Auto hook survivor", "🪝")
    
    -- ========== ESP SECTION ==========
    y = createCategory("👁️ ESP (WALLHACK)", y, "👁️")
    y = createToggle("ESP Survivor", y, "Lihat posisi survivor", "🏃")
    y = createToggle("ESP Killer", y, "Lihat posisi killer", "💀")
    y = createToggle("ESP Generator", y, "Lihat posisi generator", "🔧")
    y = createToggle("ESP Hook", y, "Lihat posisi hook", "🪝")
    y = createToggle("ESP Pallet", y, "Lihat posisi pallet", "🪵")
    y = createToggle("ESP Totem", y, "Lihat posisi totem", "🔥")
    y = createToggle("ESP Chest", y, "Lihat posisi chest", "📦")
    y = createToggle("ESP Exit Gate", y, "Lihat posisi exit gate", "🚪")
    y = createToggle("ESP Item", y, "Lihat item di map", "🎁")
    y = createToggle("ESP Player Info", y, "Lihat nama, jarak, health", "📊")
    y = createToggle("ESP Line", y, "Garis penghubung ke player", "📏")
    y = createToggle("3D Box ESP", y, "Box 3D di sekitar player", "📦")
    y = createToggle("Bone ESP", y, "Lihat tulang player", "🦴")
    y = createToggle("Snapline", y, "Garis ke crosshair", "🎯")
    
    -- ========== SETTINGS SECTION ==========
    y = createCategory("⚙️ SETTINGS", y, "⚙️")
    y = createSlider("Speed", y, 1, 50, 16, "Atur kecepatan jalan (1-50)", "🏃")
    y = createSlider("Jump Power", y, 30, 150, 50, "Atur kekuatan lompat", "🦘")
    y = createDropdown("FPS Mode", y, {"Normal", "Performance", "Ultra Performance"}, "Normal", "🎮")
    y = createToggle("Fog Remover", y, "Hilangkan fog di map", "🌫️")
    y = createToggle("Full Bright", y, "Buat map jadi terang", "💡")
    y = createToggle("No Grass", y, "Hilangkan rumput", "🌿")
    y = createToggle("Clear Vision", y, "Hilangkan efek visual", "👓")
    
    -- ========== AIMBOT SECTION ==========
    y = createCategory("🎯 AIMBOT", y, "🎯")
    y = createToggle("Aimbot", y, "Auto aim ke target", "🎯")
    y = createDropdown("Aimbot Target", y, {"Survivor", "Killer", "Zombie", "Semua"}, "Survivor", "👤")
    y = createDropdown("Aimbot Hitbox", y, {"Head", "Body", "Random"}, "Head", "🎯")
    y = createDropdown("Aimbot Mode", y, {"Silent Aim", "Normal Aim"}, "Silent Aim", "🤫")
    y = createSlider("Aimbot FOV", y, 50, 500, 200, "Field of View aimbot (50-500)", "🔭")
    y = createSlider("Aimbot Smoothness", y, 1, 20, 5, "Kehalusan aimbot (1-20)", "✨")
    y = createToggle("Show FOV Circle", y, "Tampilkan lingkaran FOV", "⭕")
    y = createToggle("Visible Check", y, "Hanya aim ke target yang terlihat", "👁️")
    y = createToggle("Wall Check", y, "Aimbot tembus tembok", "🧱")
    y = createToggle("Predict Movement", y, "Prediksi gerakan target", "📈")
    
    -- ========== CROSSHAIR SECTION ==========
    y = createCategory("🎯 CROSSHAIR", y, "🎯")
    y = createToggle("Crosshair", y, "Tampilkan crosshair di layar", "➕")
    y = createDropdown("Crosshair Color", y, {"Red", "Green", "Blue", "White", "Yellow", "Cyan"}, "Red", "🎨")
    y = createSlider("Crosshair Size", y, 10, 50, 20, "Ukuran crosshair", "📐")
    
    -- ========== VEIL / CHAMS ==========
    y = createCategory("👻 VEIL / CHAMS", y, "👻")
    y = createToggle("Veil Mode", y, "Mode tembus pandang", "👻")
    y = createToggle("Chams Player", y, "Warna khusus pada player", "🌈")
    y = createDropdown("Chams Color", y, {"Red", "Blue", "Green", "Purple", "Yellow", "Cyan"}, "Red", "🎨")
    y = createToggle("Chams Visible Only", y, "Chams hanya untuk yang terlihat", "👁️")
    y = createToggle("Chams Through Walls", y, "Chams tembus tembok", "🧱")
    
    -- ========== SURVIVOR VEIL ==========
    y = createCategory("👻 SURVIVOR VEIL", y, "👻")
    y = createToggle("Survivor Chams", y, "Warna khusus pada survivor", "🏃")
    y = createDropdown("Survivor Chams Color", y, {"Green", "Blue", "Cyan"}, "Green", "🎨")
    
    -- ========== KILLER VEIL ==========
    y = createCategory("👻 KILLER VEIL", y, "👻")
    y = createToggle("Killer Chams", y, "Warna khusus pada killer", "💀")
    y = createDropdown("Killer Chams Color", y, {"Red", "Purple", "Orange"}, "Red", "🎨")
    
    scroll.CanvasSize = UDim2.new(0, 0, 0, y + 20)
    
    --====================[ TAB BUTTONS ]====================
    local tabs = {"Survivor", "Killer", "ESP", "Aimbot", "Settings"}
    local tabButtons = {}
    local scrollPositions = {0, 350, 700, 1050, 1400}
    
    for i, tabName in ipairs(tabs) do
        local tabBtn = Instance.new("TextButton")
        tabBtn.Parent = tabBar
        tabBtn.Size = UDim2.new(0, 100, 1, 0)
        tabBtn.Position = UDim2.new(0, 20 + (i-1) * 105, 0, 0)
        tabBtn.Text = tabName
        tabBtn.Font = Enum.Font.GothamBold
        tabBtn.TextSize = 13
        tabBtn.TextColor3 = Color3.fromRGB(200, 200, 220)
        tabBtn.BackgroundTransparency = 1
        tabBtn.BorderSizePx = 0
        
        tabBtn.MouseButton1Click:Connect(function()
            for _, btn in pairs(tabButtons) do
                btn.TextColor3 = Color3.fromRGB(200, 200, 220)
                btn.BackgroundTransparency = 1
            end
            tabBtn.TextColor3 = Color3.fromRGB(255, 40, 90)
            local indicator = Instance.new("Frame")
            indicator.Parent = tabBtn
            indicator.Size = UDim2.new(1, 0, 0, 2)
            indicator.Position = UDim2.new(0, 0, 1, 0)
            indicator.BackgroundColor3 = Color3.fromRGB(255, 40, 90)
            indicator.BorderSizePx = 0
            task.wait(0.2)
            indicator:Destroy()
            scroll.CanvasPosition = Vector2.new(0, scrollPositions[i] or 0)
        end)
        
        table.insert(tabButtons, tabBtn)
    end
    
    if tabButtons[1] then
        tabButtons[1].TextColor3 = Color3.fromRGB(255, 40, 90)
    end
    
    --====================[ FEATURE LOGICS ]====================
    
    -- Speed Slider Logic
    task.spawn(function()
        while RS.RenderStepped:Wait() do
            local char = LP.Character
            if char and char:FindFirstChild("Humanoid") then
                local speed = sliders["Speed"] and sliders["Speed"]() or 16
                char.Humanoid.WalkSpeed = speed
                if toggles["Jump Power"] then
                    char.Humanoid.JumpPower = sliders["Jump Power"] and sliders["Jump Power"]() or 50
                end
            end
        end
    end)
    
    -- Aimbot Logic
    task.spawn(function()
        while RS.RenderStepped:Wait() do
            if toggles["Aimbot"] and toggles["Aimbot"]() then
                local fov = sliders["Aimbot FOV"] and sliders["Aimbot FOV"]() or 200
                local smooth = sliders["Aimbot Smoothness"] and sliders["Aimbot Smoothness"]() or 5
                local targetType = dropdowns["Aimbot Target"] and dropdowns["Aimbot Target"]() or "Survivor"
                local hitbox