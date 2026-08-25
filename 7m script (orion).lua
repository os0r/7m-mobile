--!native
--!optimize 2

local game = game
local workspace = workspace
local getgenv = getgenv
local getrawmetatable = getrawmetatable
local setreadonly = setreadonly
local hookfunction = hookfunction
local hookmetamethod = hookmetamethod
local getnamecallmethod = getnamecallmethod
local checkcaller = checkcaller
local getcallingscript = getcallingscript
local getgc = getgc or get_gc_objects

local Drawing = Drawing
local Instance = Instance
local Vector2 = Vector2
local Vector3 = Vector3
local CFrame = CFrame
local Color3 = Color3
local Ray = Ray
local RaycastParams = RaycastParams
local Enum = Enum

local math = math
local table = table
local string = string
local task = task
local tick = tick
local os = os
local pcall = pcall
local typeof = typeof
local tonumber = tonumber
local tostring = tostring
local pairs = pairs
local ipairs = ipairs
local select = select

local math_floor = math.floor
local math_clamp = math.clamp
local math_rad = math.rad
local math_sin = math.sin
local math_cos = math.cos
local math_atan2 = math.atan2
local math_abs = math.abs
local math_random = math.random
local math_huge = math.huge

local Vector2_new = Vector2.new
local Vector3_new = Vector3.new
local CFrame_new = CFrame.new
local Color3_fromRGB = Color3.fromRGB

local table_insert = table.insert
local table_clear = table.clear
local string_format = string.format

local task_spawn = task.spawn
local task_wait = task.wait
local task_delay = task.delay
local os_clock = os.clock

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

local Connections = {}
local function trackConnection(conn)
    table_insert(Connections, conn)
    return conn
end

local Flags = {
    -- Ragebot
    SilentAim = true,
    HitChance = 100,
    TargetPart = "Head",
    WallCheck = true,
    TeamCheck = true,
    IgnoreForceField = true,
    TargetPrediction = true,
    PredictionScale = 0.135,
    NoSpread = true,
    NoRecoil = true,
    AlwaysHeadshot = false,
    NoDamageDropoff = true,
    ForceHipFire = true,
    MaxRange = true,
    RpmMultiplier = 1,
    HitmarkerEnabled = true,
    HitmarkerColor = Color3_fromRGB(255, 255, 255),
    HitmarkerSound = true,
    HitsoundChoice = "Skeet / Gamesense",
    HitsoundVolume = 100,

    -- Legitbot
    CameraAimbot = false,
    MobileAimbotAlways = false,
    AimbotKeyHeld = false,
    AimbotSmoothness = 5,
    ShowSnapline = false,
    SnaplineColor = Color3_fromRGB(255, 50, 50),
    TriggerBot = false,
    TriggerDelay = 0.05,
    RapidFire = false,
    RapidFireDelay = 0.05,
    AutoReload = true,

    -- Visuals (ESP)
    MasterEsp = true,
    BoxEsp = true,
    BoxStyle = "Full Box",
    BoxColor = Color3_fromRGB(255, 255, 255),
    BoxFillEsp = true,
    BoxFillColor = Color3_fromRGB(255, 40, 80),
    HealthBarEsp = true,
    HealthTextEsp = false,
    NameEsp = true,
    NameColor = Color3_fromRGB(255, 255, 255),
    UseDisplayName = false,
    DistanceEsp = true,
    DistanceColor = Color3_fromRGB(200, 200, 200),
    WeaponEsp = true,
    WeaponColor = Color3_fromRGB(255, 215, 0),
    SkeletonEsp = false,
    SkeletonColor = Color3_fromRGB(0, 255, 200),
    HeadDotEsp = false,
    HeadDotColor = Color3_fromRGB(255, 50, 50),
    TracerEsp = false,
    TracerColor = Color3_fromRGB(255, 255, 255),
    TracerOrigin = "Bottom of Screen",
    OffscreenArrows = false,
    ArrowColor = Color3_fromRGB(255, 80, 80),
    HighlightEsp = true,
    FillColor = Color3_fromRGB(255, 40, 80),
    OutlineColor = Color3_fromRGB(255, 255, 255),
    ShowFov = true,
    FovColor = Color3_fromRGB(0, 255, 140),
    FovRadius = 150,
    MaxEspDistance = 1500,

    -- Movement
    WalkSpeed = 16,
    InfiniteJump = false,
    NoAimSlowdown = true,
    SprintShoot = true,
    VehicleShoot = true,
    AnimSpeedMultiplier = 1,
    InstantEquip = false,
    AlwaysReadyPose = true
}

local Hook = {}
local cachedHooks = {}

function Hook.Attach(hookID, uniqueID, func)
    if not cachedHooks[hookID] then
        cachedHooks[hookID] = {}
    end
    cachedHooks[hookID][uniqueID] = func
end

function Hook.Call(hookID, ...)
    if cachedHooks[hookID] then
        local valueToReturn
        for _, v in pairs(cachedHooks[hookID]) do
            local returnValue = v(...)
            if returnValue ~= nil and valueToReturn == nil then
                valueToReturn = returnValue
            end
        end
        return valueToReturn
    end
end

local OrionLib = nil
local orionUrls = {
    'https://raw.githubusercontent.com/thanhdat4461/OrionMoblie/main/source',
    'https://raw.githubusercontent.com/Giangplay/Script/main/Orion_Library_Mobile_V.2.lua',
    'https://raw.githubusercontent.com/jensonhirst/Orion/main/source',
}

for _, url in ipairs(orionUrls) do
    local ok, res = pcall(function()
        return loadstring(game:HttpGet(url))()
    end)
    if ok and res and typeof(res) == "table" and res.MakeWindow then
        OrionLib = res
        break
    end
end

if not OrionLib then
    OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/thanhdat4461/OrionMoblie/main/source'))()
end

local Window = OrionLib:MakeWindow({
    Name = "Bronx.cc | 7M Mobile Edition",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "BronxHubOrion",
    IntroText = "Bronx.cc 7M Mobile",
    IntroEnabled = true
})

local RageTab = Window:MakeTab({ Name = "Ragebot", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local LegitTab = Window:MakeTab({ Name = "Legitbot", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local VisualsTab = Window:MakeTab({ Name = "Visuals", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local MovementTab = Window:MakeTab({ Name = "Movement", Icon = "rbxassetid://4483345998", PremiumOnly = false })
local SettingsTab = Window:MakeTab({ Name = "Settings", Icon = "rbxassetid://4483345998", PremiumOnly = false })

local SilentSection = RageTab:AddSection({ Name = "Silent Aim" })

SilentSection:AddToggle({
    Name = "Enable Silent Aim",
    Default = true,
    Callback = function(v) Flags.SilentAim = v end
})

SilentSection:AddSlider({
    Name = "Hitchance (%)",
    Min = 1,
    Max = 100,
    Default = 100,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "%",
    Callback = function(v) Flags.HitChance = v end
})

SilentSection:AddDropdown({
    Name = "Hitbox Priority",
    Default = "Head",
    Options = { "Head", "UpperTorso", "Nearest to Crosshair", "HumanoidRootPart", "Randomized" },
    Callback = function(v) Flags.TargetPart = v end
})

SilentSection:AddToggle({
    Name = "Wall Check (Visible Only)",
    Default = true,
    Callback = function(v) Flags.WallCheck = v end
})

SilentSection:AddToggle({
    Name = "Team Check",
    Default = true,
    Callback = function(v) Flags.TeamCheck = v end
})

SilentSection:AddToggle({
    Name = "Ignore Spawn Shields (ForceField)",
    Default = true,
    Callback = function(v) Flags.IgnoreForceField = v end
})

local PredictionSection = RageTab:AddSection({ Name = "Target Prediction" })

PredictionSection:AddToggle({
    Name = "Enable Prediction Lead",
    Default = true,
    Callback = function(v) Flags.TargetPrediction = v end
})

PredictionSection:AddSlider({
    Name = "Lead Factor (x1000)",
    Min = 50,
    Max = 500,
    Default = 135,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "",
    Callback = function(v) Flags.PredictionScale = v / 1000 end
})

local TuningSection = RageTab:AddSection({ Name = "Weapon Tuning" })

TuningSection:AddToggle({
    Name = "No Spread (100% Accuracy)",
    Default = true,
    Callback = function(v) Flags.NoSpread = v end
})

TuningSection:AddToggle({
    Name = "No Recoil (Zero Sway)",
    Default = true,
    Callback = function(v) Flags.NoRecoil = v end
})

TuningSection:AddToggle({
    Name = "Magic Bullet (Always Headshot)",
    Default = false,
    Callback = function(v) Flags.AlwaysHeadshot = v end
})

TuningSection:AddToggle({
    Name = "No Damage Falloff",
    Default = true,
    Callback = function(v) Flags.NoDamageDropoff = v end
})

TuningSection:AddToggle({
    Name = "Force Hipfire",
    Default = true,
    Callback = function(v) Flags.ForceHipFire = v end
})

TuningSection:AddToggle({
    Name = "Infinite Range",
    Default = true,
    Callback = function(v) Flags.MaxRange = v end
})

TuningSection:AddSlider({
    Name = "Fire Rate Multiplier",
    Min = 1,
    Max = 5,
    Default = 1,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "x",
    Callback = function(v) Flags.RpmMultiplier = v end
})

local HitmarkerSection = RageTab:AddSection({ Name = "Hitmarker & Hitsounds" })

HitmarkerSection:AddToggle({
    Name = "Hitmarker Cross",
    Default = true,
    Callback = function(v) Flags.HitmarkerEnabled = v end
})

HitmarkerSection:AddColorpicker({
    Name = "Hitmarker Color",
    Default = Color3_fromRGB(255, 255, 255),
    Callback = function(v) Flags.HitmarkerColor = v end
})

HitmarkerSection:AddToggle({
    Name = "Hitsound Audio",
    Default = true,
    Callback = function(v) Flags.HitmarkerSound = v end
})

HitmarkerSection:AddDropdown({
    Name = "Hitsound Effect",
    Default = "Skeet / Gamesense",
    Options = { "Skeet / Gamesense", "Rust Hitmarker", "Neverlose Bell", "COD Hitmarker", "Bubble / Pop", "Minecraft / Oof" },
    Callback = function(v) Flags.HitsoundChoice = v end
})

HitmarkerSection:AddSlider({
    Name = "Hitsound Volume (%)",
    Min = 10,
    Max = 200,
    Default = 100,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 5,
    ValueName = "%",
    Callback = function(v) Flags.HitsoundVolume = v end
})

local AimbotSection = LegitTab:AddSection({ Name = "Camera Aimbot" })

AimbotSection:AddToggle({
    Name = "Enable Camera Aimbot",
    Default = false,
    Callback = function(v) Flags.CameraAimbot = v end
})

AimbotSection:AddToggle({
    Name = "Always Track (Mobile Touch Mode)",
    Default = false,
    Callback = function(v) Flags.MobileAimbotAlways = v end
})

AimbotSection:AddBind({
    Name = "Aim Keybind",
    Default = Enum.KeyCode.E,
    Hold = true,
    Callback = function(v) Flags.AimbotKeyHeld = v end
})

AimbotSection:AddSlider({
    Name = "Aim Smoothness",
    Min = 1,
    Max = 25,
    Default = 5,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "",
    Callback = function(v) Flags.AimbotSmoothness = v end
})

AimbotSection:AddToggle({
    Name = "Target Snapline",
    Default = false,
    Callback = function(v) Flags.ShowSnapline = v end
})

AimbotSection:AddColorpicker({
    Name = "Snapline Color",
    Default = Color3_fromRGB(255, 50, 50),
    Callback = function(v) Flags.SnaplineColor = v end
})

local AutoSection = LegitTab:AddSection({ Name = "Triggerbot & Automations" })

AutoSection:AddToggle({
    Name = "Auto Triggerbot",
    Default = false,
    Callback = function(v) Flags.TriggerBot = v end
})

AutoSection:AddSlider({
    Name = "Trigger Reaction Delay (ms)",
    Min = 0,
    Max = 500,
    Default = 50,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 10,
    ValueName = "ms",
    Callback = function(v) Flags.TriggerDelay = v / 1000 end
})

AutoSection:AddToggle({
    Name = "Hold Full Auto (Rapid Fire)",
    Default = false,
    Callback = function(v) Flags.RapidFire = v end
})

AutoSection:AddSlider({
    Name = "Rapid Fire Interval (ms)",
    Min = 10,
    Max = 300,
    Default = 50,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 10,
    ValueName = "ms",
    Callback = function(v) Flags.RapidFireDelay = v / 1000 end
})

AutoSection:AddToggle({
    Name = "Auto Reload on Empty",
    Default = true,
    Callback = function(v) Flags.AutoReload = v end
})

local EspMainSection = VisualsTab:AddSection({ Name = "2D Player ESP" })

EspMainSection:AddToggle({
    Name = "Enable Player ESP",
    Default = true,
    Callback = function(v) Flags.MasterEsp = v end
})

EspMainSection:AddToggle({
    Name = "Bounding Box",
    Default = true,
    Callback = function(v) Flags.BoxEsp = v end
})

EspMainSection:AddDropdown({
    Name = "Box Style",
    Default = "Full Box",
    Options = { "Full Box", "Corner Box" },
    Callback = function(v) Flags.BoxStyle = v end
})

EspMainSection:AddColorpicker({
    Name = "Box Color",
    Default = Color3_fromRGB(255, 255, 255),
    Callback = function(v) Flags.BoxColor = v end
})

EspMainSection:AddToggle({
    Name = "Box Fill (Inner Glow)",
    Default = true,
    Callback = function(v) Flags.BoxFillEsp = v end
})

EspMainSection:AddColorpicker({
    Name = "Box Fill Color",
    Default = Color3_fromRGB(255, 40, 80),
    Callback = function(v) Flags.BoxFillColor = v end
})

EspMainSection:AddToggle({
    Name = "Health Bar",
    Default = true,
    Callback = function(v) Flags.HealthBarEsp = v end
})

EspMainSection:AddToggle({
    Name = "Health Text (HP Number)",
    Default = false,
    Callback = function(v) Flags.HealthTextEsp = v end
})

EspMainSection:AddToggle({
    Name = "Player Names",
    Default = true,
    Callback = function(v) Flags.NameEsp = v end
})

EspMainSection:AddColorpicker({
    Name = "Name Color",
    Default = Color3_fromRGB(255, 255, 255),
    Callback = function(v) Flags.NameColor = v end
})

EspMainSection:AddToggle({
    Name = "Use Display Names",
    Default = false,
    Callback = function(v) Flags.UseDisplayName = v end
})

EspMainSection:AddToggle({
    Name = "Distance Tags (Studs)",
    Default = true,
    Callback = function(v) Flags.DistanceEsp = v end
})

EspMainSection:AddColorpicker({
    Name = "Distance Color",
    Default = Color3_fromRGB(200, 200, 200),
    Callback = function(v) Flags.DistanceColor = v end
})

EspMainSection:AddToggle({
    Name = "Equipped Weapon Tag",
    Default = true,
    Callback = function(v) Flags.WeaponEsp = v end
})

EspMainSection:AddColorpicker({
    Name = "Weapon Color",
    Default = Color3_fromRGB(255, 215, 0),
    Callback = function(v) Flags.WeaponColor = v end
})

local EspExtraSection = VisualsTab:AddSection({ Name = "Skeletons, Tracers & Chams" })

EspExtraSection:AddToggle({
    Name = "Skeleton ESP (Bone Tracker)",
    Default = false,
    Callback = function(v) Flags.SkeletonEsp = v end
})

EspExtraSection:AddColorpicker({
    Name = "Skeleton Color",
    Default = Color3_fromRGB(0, 255, 200),
    Callback = function(v) Flags.SkeletonColor = v end
})

EspExtraSection:AddToggle({
    Name = "Head Point Dot",
    Default = false,
    Callback = function(v) Flags.HeadDotEsp = v end
})

EspExtraSection:AddColorpicker({
    Name = "Head Dot Color",
    Default = Color3_fromRGB(255, 50, 50),
    Callback = function(v) Flags.HeadDotColor = v end
})

EspExtraSection:AddToggle({
    Name = "Player Tracers",
    Default = false,
    Callback = function(v) Flags.TracerEsp = v end
})

EspExtraSection:AddColorpicker({
    Name = "Tracer Color",
    Default = Color3_fromRGB(255, 255, 255),
    Callback = function(v) Flags.TracerColor = v end
})

EspExtraSection:AddDropdown({
    Name = "Tracer Origin",
    Default = "Bottom of Screen",
    Options = { "Bottom of Screen", "Center of Screen", "Top of Screen" },
    Callback = function(v) Flags.TracerOrigin = v end
})

EspExtraSection:AddToggle({
    Name = "Off-Screen Target Arrows",
    Default = false,
    Callback = function(v) Flags.OffscreenArrows = v end
})

EspExtraSection:AddColorpicker({
    Name = "Arrow Color",
    Default = Color3_fromRGB(255, 80, 80),
    Callback = function(v) Flags.ArrowColor = v end
})

local EspFolder = Instance.new("Folder")
EspFolder.Name = "Bronx_ESP_Highlights_Orion"
EspFolder.Parent = Workspace

EspExtraSection:AddToggle({
    Name = "Player Chams (Highlight Mesh)",
    Default = true,
    Callback = function(v)
        Flags.HighlightEsp = v
        if not v and EspFolder then EspFolder:ClearAllChildren() end
    end
})

EspExtraSection:AddColorpicker({
    Name = "Chams Fill Color",
    Default = Color3_fromRGB(255, 40, 80),
    Callback = function(v) Flags.FillColor = v end
})

EspExtraSection:AddColorpicker({
    Name = "Chams Outline Color",
    Default = Color3_fromRGB(255, 255, 255),
    Callback = function(v) Flags.OutlineColor = v end
})

local ScreenOverlaysSection = VisualsTab:AddSection({ Name = "Screen Overlays" })

ScreenOverlaysSection:AddToggle({
    Name = "FOV Circle Indicator",
    Default = true,
    Callback = function(v) Flags.ShowFov = v end
})

ScreenOverlaysSection:AddColorpicker({
    Name = "FOV Circle Color",
    Default = Color3_fromRGB(0, 255, 140),
    Callback = function(v) Flags.FovColor = v end
})

ScreenOverlaysSection:AddSlider({
    Name = "FOV Radius",
    Min = 20,
    Max = 800,
    Default = 150,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 5,
    ValueName = "px",
    Callback = function(v) Flags.FovRadius = v end
})

ScreenOverlaysSection:AddSlider({
    Name = "Max ESP Distance",
    Min = 100,
    Max = 5000,
    Default = 1500,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 50,
    ValueName = " studs",
    Callback = function(v) Flags.MaxEspDistance = v end
})

local MovementModsSection = MovementTab:AddSection({ Name = "Movement Mods" })

MovementModsSection:AddSlider({
    Name = "WalkSpeed Multiplier",
    Min = 16,
    Max = 150,
    Default = 16,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "",
    Callback = function(v)
        Flags.WalkSpeed = v
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v end
    end
})

MovementModsSection:AddToggle({
    Name = "Infinite Jump",
    Default = false,
    Callback = function(v) Flags.InfiniteJump = v end
})

MovementModsSection:AddToggle({
    Name = "No Aim Slowdown",
    Default = true,
    Callback = function(v) Flags.NoAimSlowdown = v end
})

MovementModsSection:AddToggle({
    Name = "Run & Gun (Sprint Shoot)",
    Default = true,
    Callback = function(v) Flags.SprintShoot = v end
})

MovementModsSection:AddToggle({
    Name = "Drive-By (Vehicle Shoot)",
    Default = true,
    Callback = function(v) Flags.VehicleShoot = v end
})

local StanceSection = MovementTab:AddSection({ Name = "Character & Animations" })

StanceSection:AddSlider({
    Name = "Animation Speed Multiplier",
    Min = 1,
    Max = 5,
    Default = 1,
    Color = Color3_fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = "x",
    Callback = function(v) Flags.AnimSpeedMultiplier = v end
})

StanceSection:AddToggle({
    Name = "Instant Draw / Equip",
    Default = false,
    Callback = function(v) Flags.InstantEquip = v end
})

StanceSection:AddToggle({
    Name = "Ready Stance (Raised Weapon)",
    Default = true,
    Callback = function(v) Flags.AlwaysReadyPose = v end
})

local ConfigSection = SettingsTab:AddSection({ Name = "Configuration" })

ConfigSection:AddButton({
    Name = "Unload Hub",
    Callback = function()
        for _, conn in ipairs(Connections) do
            pcall(function() conn:Disconnect() end)
        end
        table_clear(Connections)

        if Drawings and Drawings.ESP then
            for player, _ in pairs(Drawings.ESP) do
                RemoveESP(player)
            end
            table_clear(Drawings.ESP)
        end
        table_clear(CharCache)

        if FovCircle then pcall(function() FovCircle:Remove() end) end
        if Snapline then pcall(function() Snapline:Remove() end) end
        if EspFolder then pcall(function() EspFolder:Destroy() end) end
        for _, l in ipairs(hitmarkerLines) do pcall(function() l:Remove() end) end

        OrionLib:Destroy()
    end
})

local function safeRequire(path)
    local success, result = pcall(function()
        return require(path)
    end)
    if success and result then
        return result
    end
    return nil
end

local Modules = {
    WeaponRemotes = nil,
    RecoilController = nil,
    ViewState = nil,
    AimAssist = nil,
    WeaponReloadLogic = nil,
    WeaponRegistry = nil,
    WeaponController = nil,
    WeaponRuntime = nil,
    WeaponAnimator = nil,
    WeaponLocomotion = nil,
    WeaponMath = nil,
    CharacterPose = nil,
    MovementConfig = nil,
    ActiveWeapon = nil,
}

local function resolveModules()
    if ReplicatedStorage:FindFirstChild("App") then
        local app = ReplicatedStorage.App
        if app:FindFirstChild("Remotes") and app.Remotes:FindFirstChild("WeaponRemotes") then
            Modules.WeaponRemotes = safeRequire(app.Remotes.WeaponRemotes)
        end
        if app:FindFirstChild("Config") and app.Config:FindFirstChild("WeaponRegistry") then
            Modules.WeaponRegistry = safeRequire(app.Config.WeaponRegistry)
        end
        if app:FindFirstChild("Config") and app.Config:FindFirstChild("MovementConfig") then
            Modules.MovementConfig = safeRequire(app.Config.MovementConfig)
        end
        if app:FindFirstChild("Modules") then
            local repMods = app.Modules
            if repMods:FindFirstChild("Character") then
                if repMods.Character:FindFirstChild("ViewState") then
                    Modules.ViewState = safeRequire(repMods.Character.ViewState)
                end
                if repMods.Character:FindFirstChild("CharacterPose") then
                    Modules.CharacterPose = safeRequire(repMods.Character.CharacterPose)
                end
            end
            if repMods:FindFirstChild("Weapon") and repMods.Weapon:FindFirstChild("WeaponMath") then
                Modules.WeaponMath = safeRequire(repMods.Weapon.WeaponMath)
            end
        end
    end

    local playerScripts = LocalPlayer:FindFirstChild("PlayerScripts") or game:GetService("StarterPlayer"):FindFirstChild("StarterPlayerScripts")
    if playerScripts and playerScripts:FindFirstChild("App") then
        local app = playerScripts.App
        if app:FindFirstChild("Modules") and app.Modules:FindFirstChild("Weapon") then
            local w = app.Modules.Weapon
            Modules.RecoilController = safeRequire(w:FindFirstChild("RecoilController"))
            Modules.AimAssist = safeRequire(w:FindFirstChild("AimAssist"))
            Modules.WeaponReloadLogic = safeRequire(w:FindFirstChild("WeaponReloadLogic"))
            Modules.WeaponRuntime = safeRequire(w:FindFirstChild("WeaponRuntime"))
            Modules.WeaponAnimator = safeRequire(w:FindFirstChild("WeaponAnimator"))
            Modules.WeaponLocomotion = safeRequire(w:FindFirstChild("WeaponLocomotion"))
            if not Modules.WeaponMath and w:FindFirstChild("WeaponMath") then
                Modules.WeaponMath = safeRequire(w.WeaponMath)
            end
        end
        if app:FindFirstChild("Controllers") and app.Controllers:FindFirstChild("WeaponController") then
            Modules.WeaponController = safeRequire(app.Controllers.WeaponController)
        end
    end
end

resolveModules()

local FovCircle = Drawing and Drawing.new("Circle") or nil
if FovCircle then
    FovCircle.Thickness = 1.5
    FovCircle.NumSides = 64
    FovCircle.Radius = 150
    FovCircle.Filled = false
    FovCircle.Color = Color3_fromRGB(0, 255, 140)
    FovCircle.Transparency = 1
    FovCircle.Visible = false
end

local Snapline = Drawing and Drawing.new("Line") or nil
if Snapline then
    Snapline.Thickness = 1.5
    Snapline.Color = Color3_fromRGB(255, 50, 50)
    Snapline.Transparency = 1
    Snapline.Visible = false
end

local hitmarkerLines = {}
local hitmarkerState = { active = false, timer = 0 }

local function createHitmarkerLines()
    if #hitmarkerLines == 4 then return hitmarkerLines end
    if not Drawing then return {} end
    for _ = 1, 4 do
        local line = Drawing.new('Line')
        line.Thickness = 2
        line.Visible = false
        line.Color = Color3_fromRGB(255, 255, 255)
        line.Transparency = 1
        table_insert(hitmarkerLines, line)
    end
    return hitmarkerLines
end

local hitSoundInstance = nil
local hitsoundMap = {
    ['Skeet / Gamesense'] = 'rbxassetid://4817809188',
    ['Rust Hitmarker'] = 'rbxassetid://5043539502',
    ['Neverlose Bell'] = 'rbxassetid://6534547432',
    ['COD Hitmarker'] = 'rbxassetid://9119710528',
    ['Bubble / Pop'] = 'rbxassetid://9114223180',
    ['Minecraft / Oof'] = 'rbxassetid://5153734236',
}

local function playHitsound()
    if not Flags.HitmarkerSound then return end
    local choice = tostring(Flags.HitsoundChoice or 'Skeet / Gamesense')
    local soundId = hitsoundMap[choice] or 'rbxassetid://4817809188'
    local volume = math_clamp((tonumber(Flags.HitsoundVolume) or 100) / 100, 0.1, 5.0)

    pcall(function()
        if not hitSoundInstance or not hitSoundInstance.Parent then
            local s = Instance.new("Sound")
            s.Name = "BronxHitmarkerSoundOrion"
            s.Parent = SoundService
            hitSoundInstance = s
        end
        if hitSoundInstance.SoundId ~= soundId then
            hitSoundInstance.SoundId = soundId
        end
        hitSoundInstance.Volume = volume
        hitSoundInstance.TimePosition = 0
        hitSoundInstance:Play()
    end)
end

local function showHitmarker()
    if not Flags.HitmarkerEnabled or not Drawing then return end
    createHitmarkerLines()
    hitmarkerState.active = true
    hitmarkerState.timer = 0.4
    playHitsound()
end

local function updateHitmarkerVisuals(dt)
    if not Drawing then return end
    local lines = createHitmarkerLines()
    if not hitmarkerState.active or not Flags.HitmarkerEnabled then
        for _, line in ipairs(lines) do line.Visible = false end
        return
    end

    hitmarkerState.timer = hitmarkerState.timer - dt
    if hitmarkerState.timer <= 0 then
        hitmarkerState.active = false
        for _, line in ipairs(lines) do line.Visible = false end
        return
    end

    local color = Flags.HitmarkerColor or Color3_fromRGB(255, 255, 255)
    local center = Vector2_new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
    local size = 9
    local gap = 4

    lines[1].From = center + Vector2_new(-gap, -gap)
    lines[1].To = center + Vector2_new(-gap - size, -gap - size)

    lines[2].From = center + Vector2_new(gap, -gap)
    lines[2].To = center + Vector2_new(gap + size, -gap - size)

    lines[3].From = center + Vector2_new(-gap, gap)
    lines[3].To = center + Vector2_new(-gap - size, gap + size)

    lines[4].From = center + Vector2_new(gap, gap)
    lines[4].To = center + Vector2_new(gap + size, gap + size)

    for _, line in ipairs(lines) do
        line.Color = color
        line.Visible = true
    end
end

Hook.Attach("OnShotFired", "TriggerHitmarkerOrion", function(origin, hitPos, hitPart)
    if hitPart and typeof(hitPart) == "Instance" and hitPart:IsA("BasePart") then
        local model = hitPart:FindFirstAncestorOfClass("Model")
        if model and Players:GetPlayerFromCharacter(model) and Players:GetPlayerFromCharacter(model) ~= LocalPlayer then
            showHitmarker()
        end
    end
end)

local function bypassGunScript(tool)
    if not tool or not tool:IsA("Tool") then return end
    task_spawn(function()
        task_wait(0.2)
        local hookFunc = hookfunction or detour_function
        if getgc and hookFunc then
            for _, v in ipairs(getgc()) do
                if typeof(v) == "function" then
                    local name = nil
                    if debug and debug.info then
                        local ok, n = pcall(debug.info, v, "n")
                        if ok then name = n end
                    end
                    if name == "detectAimbot" or name == "Check" then
                        pcall(function()
                            hookFunc(v, function() return end)
                        end)
                    end
                end
            end
        end
    end)
end

if LocalPlayer.Character then
    LocalPlayer.Character.ChildAdded:Connect(bypassGunScript)
    for _, child in ipairs(LocalPlayer.Character:GetChildren()) do
        bypassGunScript(child)
    end
end
trackConnection(LocalPlayer.CharacterAdded:Connect(function(char)
    char.ChildAdded:Connect(bypassGunScript)
end))

local WallRayParams = RaycastParams.new()
WallRayParams.FilterType = Enum.RaycastFilterType.Exclude
WallRayParams.IgnoreWater = true

local CharCache = {}

local function updatePlayerCache(player)
    local char = player.Character
    if not char then
        CharCache[player] = nil
        return
    end

    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    local head = char:FindFirstChild("Head")

    if not hum or not root or not head then
        CharCache[player] = nil
        return
    end

    local limbs = {
        Head = head,
        HumanoidRootPart = root,
        Humanoid = hum,
        Character = char,
        UpperTorso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"),
        LowerTorso = char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso"),
        LeftUpperArm = char:FindFirstChild("LeftUpperArm") or char:FindFirstChild("Left Arm"),
        LeftLowerArm = char:FindFirstChild("LeftLowerArm"),
        LeftHand = char:FindFirstChild("LeftHand"),
        RightUpperArm = char:FindFirstChild("RightUpperArm") or char:FindFirstChild("Right Arm"),
        RightLowerArm = char:FindFirstChild("RightLowerArm"),
        RightHand = char:FindFirstChild("RightHand"),
        LeftUpperLeg = char:FindFirstChild("LeftUpperLeg") or char:FindFirstChild("Left Leg"),
        LeftLowerLeg = char:FindFirstChild("LeftLowerLeg"),
        LeftFoot = char:FindFirstChild("LeftFoot"),
        RightUpperLeg = char:FindFirstChild("RightUpperLeg") or char:FindFirstChild("Right Leg"),
        RightLowerLeg = char:FindFirstChild("RightLowerLeg"),
        RightFoot = char:FindFirstChild("RightFoot"),
    }

    CharCache[player] = limbs
end

local function isAlive(player)
    local cache = CharCache[player]
    return cache and cache.Humanoid and cache.Humanoid.Health > 0 and cache.Character.Parent ~= nil
end

local function isTeamMate(player)
    if not Flags.TeamCheck then return false end
    local myTeam = LocalPlayer.Team
    return myTeam ~= nil and player.Team == myTeam
end

local function isVisible(targetPart)
    if not Flags.WallCheck then return true end
    local origin = Camera.CFrame.Position
    local direction = targetPart.Position - origin
    WallRayParams.FilterDescendantsInstances = { LocalPlayer.Character, Camera }
    local hit = workspace:Raycast(origin, direction, WallRayParams)
    if hit and hit.Instance and hit.Instance:IsDescendantOf(targetPart.Parent) then
        return true
    end
    return hit == nil
end

local TargetPartOrder = { "Head", "UpperTorso", "LowerTorso", "HumanoidRootPart", "LeftUpperArm", "RightUpperArm" }

local function getTargetPart(player)
    local cache = CharCache[player]
    if not cache then return nil end

    local selectedPart = Flags.TargetPart or "Head"
    if selectedPart == "Nearest to Crosshair" then
        local center = Vector2_new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
        local bestPart = cache.Head or cache.HumanoidRootPart
        local closestDist = math_huge

        for i = 1, #TargetPartOrder do
            local p = cache[TargetPartOrder[i]]
            if p then
                local screenPos, onScreen = Camera:WorldToViewportPoint(p.Position)
                if onScreen then
                    local dist = (Vector2_new(screenPos.X, screenPos.Y) - center).Magnitude
                    if dist < closestDist then
                        closestDist = dist
                        bestPart = p
                    end
                end
            end
        end
        return bestPart
    elseif selectedPart == "Randomized" then
        local randIdx = math_random(1, 3)
        if randIdx == 1 then return cache.Head or cache.HumanoidRootPart end
        if randIdx == 2 then return cache.UpperTorso or cache.Head end
        return cache.HumanoidRootPart or cache.Head
    end

    return cache[selectedPart] or cache.Head or cache.HumanoidRootPart
end

local function getClosestTarget()
    local bestTarget = nil
    local shortestDist = Flags.FovRadius or 150
    local center = Vector2_new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
    local checkFF = Flags.IgnoreForceField
    local doPred = Flags.TargetPrediction
    local predScale = Flags.PredictionScale or 0.135

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and isAlive(player) and not isTeamMate(player) then
            local cache = CharCache[player]
            if cache and cache.Character then
                if checkFF and cache.Character:FindFirstChildOfClass("ForceField") then
                    continue
                end

                local part = getTargetPart(player)
                if part and isVisible(part) then
                    local targetPosition = part.Position
                    if doPred and cache.HumanoidRootPart then
                        targetPosition = targetPosition + (cache.HumanoidRootPart.Velocity * predScale)
                    end

                    local screenPos, onScreen = Camera:WorldToViewportPoint(targetPosition)
                    if onScreen then
                        local dist = (Vector2_new(screenPos.X, screenPos.Y) - center).Magnitude
                        if dist < shortestDist then
                            bestTarget = {
                                Player = player,
                                Character = cache.Character,
                                Part = part,
                                PredictedPosition = targetPosition,
                                Distance = dist,
                                ScreenPos = Vector2_new(screenPos.X, screenPos.Y)
                            }
                            shortestDist = dist
                        end
                    end
                end
            end
        end
    end

    return bestTarget
end

local function hookWeaponMath()
    if not Modules.WeaponMath then return end
    local WM = Modules.WeaponMath

    if typeof(WM.applyCone) == "function" and not WM._hookedApplyCone then
        local oldApplyCone = WM.applyCone
        WM.applyCone = function(a1, a2, a3)
            if Flags.NoSpread then return a1.Unit end
            return oldApplyCone(a1, a2, a3)
        end
        WM._hookedApplyCone = true
    end

    if typeof(WM.spreadAngle) == "function" and not WM._hookedSpreadAngle then
        local oldSpreadAngle = WM.spreadAngle
        WM.spreadAngle = function(a1, a2, a3)
            if Flags.NoSpread then return 0 end
            return oldSpreadAngle(a1, a2, a3)
        end
        WM._hookedSpreadAngle = true
    end

    if typeof(WM.rangeScale) == "function" and not WM._hookedRangeScale then
        local oldRangeScale = WM.rangeScale
        WM.rangeScale = function(a1, a2)
            if Flags.NoDamageDropoff then return 1 end
            return oldRangeScale(a1, a2)
        end
        WM._hookedRangeScale = true
    end

    if typeof(WM.isHeadPart) == "function" and not WM._hookedIsHeadPart then
        local oldIsHeadPart = WM.isHeadPart
        WM.isHeadPart = function(a1)
            if Flags.AlwaysHeadshot then return true end
            return oldIsHeadPart(a1)
        end
        WM._hookedIsHeadPart = true
    end

    if typeof(WM.shotInterval) == "function" and not WM._hookedShotInterval then
        local oldShotInterval = WM.shotInterval
        WM.shotInterval = function(a1)
            local mult = Flags.RpmMultiplier or 1
            if mult > 1 then
                return 60 / (a1.rpm * mult)
            end
            return oldShotInterval(a1)
        end
        WM._hookedShotInterval = true
    end
end

hookWeaponMath()

if Modules.AimAssist and typeof(Modules.AimAssist.pull) == "function" then
    local originalPull = Modules.AimAssist.pull
    Modules.AimAssist.pull = function(origin, direction)
        if Flags.SilentAim then
            local hitChance = Flags.HitChance or 100
            if math_random(1, 100) <= hitChance then
                local target = getClosestTarget()
                if target then
                    return ((target.PredictedPosition or target.Part.Position) - origin).Unit
                end
            end
        end
        if Flags.NoSpread then
            return direction.Unit
        end
        return originalPull(origin, direction)
    end
end

local isInternalRaycast = false
if hookfunction and typeof(hookfunction) == "function" then
    local oldRaycast
    oldRaycast = hookfunction(workspace.Raycast, function(self, origin, direction, params)
        if not isInternalRaycast and not checkcaller() then
            local callingScript = getcallingscript and getcallingscript()
            local isGunScript = true
            if callingScript then
                local sName = tostring(callingScript.Name or "")
                if sName == "CameraModule" or sName == "PlayerModule" or sName == "ControlScript" then
                    isGunScript = false
                end
            end

            if isGunScript and Flags.SilentAim and direction and direction.Magnitude >= 30 then
                local target = getClosestTarget()
                if target and target.Part then
                    local hitChance = Flags.HitChance or 100
                    if math_random(1, 100) <= hitChance then
                        direction = ((target.PredictedPosition or target.Part.Position) - origin).Unit * direction.Magnitude
                    end
                end
            end
        end

        local result = oldRaycast(self, origin, direction, params)

        if not isInternalRaycast and not checkcaller() and result and direction and direction.Magnitude >= 30 then
            Hook.Call("OnShotFired", origin, result.Position, result.Instance)
        end

        return result
    end)
end

local oldNamecall = nil
if hookmetamethod then
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        local args = { ... }

        if not checkcaller() then
            if (method == "UnequipTools" or method == "unequipTools") and Flags.VehicleShoot then
                return nil
            end

            if method == "FireServer" or method == "fireServer" then
                local remoteName = tostring(self)
                local isFireRemote = remoteName == "Fire" or (Modules.WeaponRemotes and Modules.WeaponRemotes.Fire and self == Modules.WeaponRemotes.Fire)
                
                if isFireRemote then
                    local origin = args[1]
                    local originVec = typeof(origin) == "Vector3" and origin or nil

                    if Flags.SilentAim and originVec then
                        local hitChance = Flags.HitChance or 100
                        if math_random(1, 100) <= hitChance then
                            local target = getClosestTarget()
                            if target then
                                args[2] = ((target.PredictedPosition or target.Part.Position) - originVec).Unit
                                return oldNamecall(self, unpack(args))
                            end
                        end
                    end

                    if Flags.NoSpread and originVec then
                        local lookRay = Camera:ViewportPointToRay(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
                        args[2] = lookRay.Direction.Unit
                        return oldNamecall(self, unpack(args))
                    end
                end
            end
        end

        return oldNamecall(self, ...)
    end)
end

if hookfunction and Modules.WeaponRemotes and Modules.WeaponRemotes.Fire then
    local fireRemote = Modules.WeaponRemotes.Fire
    if typeof(fireRemote) == "Instance" and fireRemote:IsA("RemoteEvent") then
        local originalFireServer = fireRemote.FireServer
        hookfunction(fireRemote.FireServer, function(self, origin, direction, sequence, timestamp)
            if not checkcaller() then
                if Flags.SilentAim then
                    local hitChance = Flags.HitChance or 100
                    if math_random(1, 100) <= hitChance then
                        local target = getClosestTarget()
                        if target and typeof(origin) == "Vector3" then
                            direction = ((target.PredictedPosition or target.Part.Position) - origin).Unit
                        end
                    end
                elseif Flags.NoSpread then
                    local lookRay = Camera:ViewportPointToRay(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5)
                    direction = lookRay.Direction.Unit
                end
            end
            return originalFireServer(self, origin, direction, sequence, timestamp)
        end)
    end
end

local function hookWeaponRegistry()
    if Modules.WeaponRegistry and typeof(Modules.WeaponRegistry.forTool) == "function" and not Modules.WeaponRegistry._hooked then
        local oldForTool = Modules.WeaponRegistry.forTool
        Modules.WeaponRegistry.forTool = function(tool)
            local config = oldForTool(tool)
            if config and typeof(config) == "table" then
                if Flags.ForceHipFire then config.allowHipFire = true end
                if Flags.NoSpread then
                    config.spread = 0
                    config.minSpread = 0
                    config.maxSpread = 0
                    config.spreadRecovery = 99999
                    config.inaccuracy = 0
                    config.hipSpread = 0
                    config.aimSpread = 0
                end
                if Flags.MaxRange then config.maxRange = 99999 end
                config.allowReloadInterrupt = true
            end
            return config
        end
        Modules.WeaponRegistry._hooked = true
    end
end
hookWeaponRegistry()

if Modules.WeaponRuntime and typeof(Modules.WeaponRuntime.create) == "function" then
    local originalCreate = Modules.WeaponRuntime.create
    Modules.WeaponRuntime.create = function(...)
        local runtimeInstance = originalCreate(...)
        Modules.ActiveWeapon = runtimeInstance
        return runtimeInstance
    end
end

local Drawings = { ESP = {} }

local SkeletonBonePairs = {
    { "Head", "UpperTorso" },
    { "UpperTorso", "LowerTorso" },
    { "LowerTorso", "HumanoidRootPart" },
    { "UpperTorso", "LeftUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" },
    { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" },
    { "RightUpperArm", "RightLowerArm" },
    { "RightLowerArm", "RightHand" },
    { "LowerTorso", "LeftUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" },
    { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" },
    { "RightUpperLeg", "RightLowerLeg" },
    { "RightLowerLeg", "RightFoot" },
}

local function CreateESP(player)
    if not Drawing or Drawings.ESP[player] then return end

    local box = {
        Full = Drawing.new("Square"),
        Outline = Drawing.new("Square"),
        Fill = Drawing.new("Square"),
        Corners = {},
    }

    box.Full.Thickness = 1
    box.Full.Filled = false
    box.Full.Visible = false

    box.Outline.Thickness = 3
    box.Outline.Color = Color3_fromRGB(0, 0, 0)
    box.Outline.Filled = false
    box.Outline.Visible = false

    box.Fill.Filled = true
    box.Fill.Transparency = 0.25
    box.Fill.Visible = false

    for _ = 1, 8 do
        local c = Drawing.new("Line")
        c.Thickness = 1.5
        c.Visible = false
        table_insert(box.Corners, c)
    end

    local healthBar = {
        Bg = Drawing.new("Line"),
        Fill = Drawing.new("Line"),
        Text = Drawing.new("Text"),
    }

    healthBar.Bg.Thickness = 4
    healthBar.Bg.Color = Color3_fromRGB(0, 0, 0)
    healthBar.Bg.Visible = false

    healthBar.Fill.Thickness = 2
    healthBar.Fill.Visible = false

    healthBar.Text.Size = 12
    healthBar.Text.Center = true
    healthBar.Text.Outline = true
    healthBar.Text.Visible = false

    local info = {
        Name = Drawing.new("Text"),
        Distance = Drawing.new("Text"),
        Weapon = Drawing.new("Text"),
    }

    local function setupText(t)
        t.Size = 13
        t.Center = true
        t.Outline = true
        t.Font = 2
        t.Visible = false
    end

    setupText(info.Name)
    setupText(info.Distance)
    setupText(info.Weapon)

    local tracer = Drawing.new("Line")
    tracer.Thickness = 1.5
    tracer.Visible = false

    local headDot = Drawing.new("Circle")
    headDot.Radius = 4
    headDot.Filled = true
    headDot.NumSides = 16
    headDot.Visible = false

    local arrow = Drawing.new("Triangle")
    arrow.Filled = true
    arrow.Visible = false

    local skeleton = {}
    for _ = 1, #SkeletonBonePairs do
        local l = Drawing.new("Line")
        l.Thickness = 1.5
        l.Visible = false
        table_insert(skeleton, l)
    end

    Drawings.ESP[player] = {
        Box = box,
        HealthBar = healthBar,
        Info = info,
        Tracer = tracer,
        HeadDot = headDot,
        Arrow = arrow,
        Skeleton = skeleton,
        CachedDistStr = "",
        CachedWeapon = "Holstered",
    }
end

local function RemoveESP(player)
    local esp = Drawings.ESP[player]
    if esp then
        local function safeRemove(obj)
            if obj then pcall(function() obj:Remove() end) end
        end

        safeRemove(esp.Box.Full)
        safeRemove(esp.Box.Outline)
        safeRemove(esp.Box.Fill)
        for _, c in ipairs(esp.Box.Corners) do safeRemove(c) end

        safeRemove(esp.HealthBar.Bg)
        safeRemove(esp.HealthBar.Fill)
        safeRemove(esp.HealthBar.Text)

        safeRemove(esp.Info.Name)
        safeRemove(esp.Info.Distance)
        safeRemove(esp.Info.Weapon)

        safeRemove(esp.Tracer)
        safeRemove(esp.HeadDot)
        safeRemove(esp.Arrow)

        for _, l in ipairs(esp.Skeleton) do safeRemove(l) end

        Drawings.ESP[player] = nil
    end

    CharCache[player] = nil

    if EspFolder and player then
        local hl = EspFolder:FindFirstChild(player.Name)
        if hl then hl:Destroy() end
    end
end

local function HideESP(esp)
    if not esp then return end
    esp.Box.Full.Visible = false
    esp.Box.Outline.Visible = false
    esp.Box.Fill.Visible = false
    for _, c in ipairs(esp.Box.Corners) do c.Visible = false end
    esp.HealthBar.Bg.Visible = false
    esp.HealthBar.Fill.Visible = false
    esp.HealthBar.Text.Visible = false
    esp.Info.Name.Visible = false
    esp.Info.Distance.Visible = false
    esp.Info.Weapon.Visible = false
    esp.Tracer.Visible = false
    esp.HeadDot.Visible = false
    esp.Arrow.Visible = false
    for _, l in ipairs(esp.Skeleton) do l.Visible = false end
end

local function DisableAllESP()
    for _, esp in pairs(Drawings.ESP) do
        HideESP(esp)
    end
end

for _, p in ipairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then
        CreateESP(p)
        updatePlayerCache(p)
        trackConnection(p.CharacterAdded:Connect(function()
            task_wait(0.1)
            updatePlayerCache(p)
        end))
    end
end

trackConnection(Players.PlayerAdded:Connect(function(p)
    if p ~= LocalPlayer then
        CreateESP(p)
        updatePlayerCache(p)
        trackConnection(p.CharacterAdded:Connect(function()
            task_wait(0.1)
            updatePlayerCache(p)
        end))
    end
end))

trackConnection(Players.PlayerRemoving:Connect(RemoveESP))

local isHoldingFire = false
trackConnection(UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.UserInputType == Enum.UserInputType.MouseButton1 then
        isHoldingFire = true
        if Flags.RapidFire then
            task_spawn(function()
                while isHoldingFire and Flags.RapidFire do
                    if Modules.ActiveWeapon and Modules.ActiveWeapon.fireInput then
                        Modules.ActiveWeapon.fireInput(true)
                        task_wait(Flags.RapidFireDelay or 0.05)
                        if Modules.ActiveWeapon and Modules.ActiveWeapon.fireInput then
                            Modules.ActiveWeapon.fireInput(false)
                        end
                    end
                    task_wait(0.01)
                end
            end)
        end
    end
end))

trackConnection(UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        isHoldingFire = false
    end
end))

trackConnection(UserInputService.JumpRequest:Connect(function()
    if Flags.InfiniteJump then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end))

task_spawn(function()
    while true do
        task_wait(0.4)
        if Flags.HighlightEsp and EspFolder then
            local fillCol = Flags.FillColor or Color3_fromRGB(255, 40, 80)
            local outlineCol = Flags.OutlineColor or Color3_fromRGB(255, 255, 255)

            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and isAlive(player) and not isTeamMate(player) then
                    local cache = CharCache[player]
                    if cache and cache.Character then
                        local hl = EspFolder:FindFirstChild(player.Name)
                        if not hl then
                            hl = Instance.new("Highlight")
                            hl.Name = player.Name
                            hl.Parent = EspFolder
                        end
                        hl.Adornee = cache.Character
                        hl.FillColor = fillCol
                        hl.OutlineColor = outlineCol
                        hl.FillTransparency = 0.5
                        hl.OutlineTransparency = 0
                    end
                else
                    local hl = EspFolder:FindFirstChild(player.Name)
                    if hl then hl:Destroy() end
                end
            end
        end
    end
end)

local lastTriggerShot = 0
local lastSlowUpdate = 0

trackConnection(RunService.RenderStepped:Connect(function(dt)
    local now = os_clock()

    updateHitmarkerVisuals(dt)

    local isCamAim = Flags.CameraAimbot
    local isSnap = Flags.ShowSnapline
    local isTrig = Flags.TriggerBot
    local aimKeyHeld = (isCamAim and (Flags.AimbotKeyHeld or Flags.MobileAimbotAlways))

    local currentTarget = nil
    if aimKeyHeld or isSnap or isTrig then
        currentTarget = getClosestTarget()
    end

    local viewportSize = Camera.ViewportSize
    local screenCenter = Vector2_new(viewportSize.X * 0.5, viewportSize.Y * 0.5)

    if FovCircle then
        local showFov = Flags.ShowFov
        FovCircle.Visible = showFov
        if showFov then
            FovCircle.Position = screenCenter
            FovCircle.Radius = Flags.FovRadius or 150
            FovCircle.Color = Flags.FovColor or Color3_fromRGB(0, 255, 140)
        end
    end

    if Snapline then
        if isSnap and currentTarget and currentTarget.ScreenPos then
            Snapline.Visible = true
            Snapline.From = screenCenter
            Snapline.To = currentTarget.ScreenPos
            Snapline.Color = Flags.SnaplineColor or Color3_fromRGB(255, 50, 50)
        else
            Snapline.Visible = false
        end
    end

    if aimKeyHeld and currentTarget then
        local targetPos = currentTarget.PredictedPosition or currentTarget.Part.Position
        local targetCFrame = CFrame_new(Camera.CFrame.Position, targetPos)
        local smoothness = Flags.AimbotSmoothness or 5
        Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, 1 / math_clamp(smoothness, 1, 50))
    end

    if Modules.RecoilController and Flags.NoRecoil then
        if not Modules.RecoilController._hookedKick and typeof(Modules.RecoilController.kick) == "function" then
            Modules.RecoilController.kick = function() end
            Modules.RecoilController._hookedKick = true
        end
        if not Modules.RecoilController._hookedUpdate and typeof(Modules.RecoilController.update) == "function" then
            Modules.RecoilController.update = function() end
            Modules.RecoilController._hookedUpdate = true
        end
    end

    if Modules.ActiveWeapon then
        local active = Modules.ActiveWeapon
        local cfg = active.config
        if cfg and typeof(cfg) == "table" then
            if Flags.NoSpread then
                cfg.spread = 0
                cfg.minSpread = 0
                cfg.maxSpread = 0
                cfg.inaccuracy = 0
                cfg.spreadRecovery = 99999
                cfg.hipSpread = 0
                cfg.aimSpread = 0
            end
            if Flags.ForceHipFire then cfg.allowHipFire = true end
            if Flags.MaxRange then cfg.maxRange = 99999 end
            cfg.allowReloadInterrupt = true
        end

        if Flags.AutoReload and active.magazine and active.magazine <= 0 then
            if active.reloadInput then
                active.reloadInput()
            elseif Modules.WeaponReloadLogic then
                Modules.WeaponReloadLogic.request(active)
            end
        end
    end

    if Modules.ViewState and Modules.ViewState.state then
        local state = Modules.ViewState.state
        if Flags.SprintShoot then state.sprintBlocksFire = false end
        if Flags.VehicleShoot then
            state.inVehicle = false
            state.enteringVehicle = false
        end
        if Flags.NoAimSlowdown then state.requestedSpeed = nil end
    end

    if Flags.AlwaysReadyPose and Modules.CharacterPose then
        Modules.CharacterPose.set("RightShoulder", "Lowered", nil)
    end

    if isTrig and (now - lastTriggerShot >= (Flags.TriggerDelay or 0.05)) then
        if currentTarget and currentTarget.Part then
            lastTriggerShot = now
            if Modules.ActiveWeapon and Modules.ActiveWeapon.fireInput then
                Modules.ActiveWeapon.fireInput(true)
                task_delay(0.05, function()
                    if Modules.ActiveWeapon and Modules.ActiveWeapon.fireInput then
                        Modules.ActiveWeapon.fireInput(false)
                    end
                end)
            end
        end
    end

    if not Flags.MasterEsp then
        DisableAllESP()
        return
    end

    local isSlowTick = (now - lastSlowUpdate) >= 0.1
    if isSlowTick then
        lastSlowUpdate = now
    end

    local isBox = Flags.BoxEsp
    local boxStyle = isBox and (Flags.BoxStyle or 'Full Box') or nil
    local isBoxFill = isBox and Flags.BoxFillEsp
    local isHealthBar = Flags.HealthBarEsp
    local isHealthText = isHealthBar and Flags.HealthTextEsp
    local isName = Flags.NameEsp
    local isDisplayName = isName and Flags.UseDisplayName
    local isDist = Flags.DistanceEsp
    local isWeap = Flags.WeaponEsp
    local isHeadDot = Flags.HeadDotEsp
    local isTracer = Flags.TracerEsp
    local isSkel = Flags.SkeletonEsp
    local isArrow = Flags.OffscreenArrows

    local boxCol = isBox and (Flags.BoxColor or Color3_fromRGB(255, 255, 255)) or nil
    local boxFillCol = isBoxFill and (Flags.BoxFillColor or Color3_fromRGB(255, 40, 80)) or nil
    local nameCol = isName and (Flags.NameColor or Color3_fromRGB(255, 255, 255)) or nil
    local distCol = isDist and (Flags.DistanceColor or Color3_fromRGB(200, 200, 200)) or nil
    local weapCol = isWeap and (Flags.WeaponColor or Color3_fromRGB(255, 215, 0)) or nil
    local headDotCol = isHeadDot and (Flags.HeadDotColor or Color3_fromRGB(255, 50, 50)) or nil
    local tracerCol = isTracer and (Flags.TracerColor or Color3_fromRGB(255, 255, 255)) or nil
    local skelCol = isSkel and (Flags.SkeletonColor or Color3_fromRGB(0, 255, 200)) or nil
    local arrowCol = isArrow and (Flags.ArrowColor or Color3_fromRGB(255, 80, 80)) or nil

    local originChoice = isTracer and (Flags.TracerOrigin or "Bottom of Screen") or nil
    local tracerOrigin = Vector2_new(screenCenter.X, viewportSize.Y)
    if originChoice == "Center of Screen" then
        tracerOrigin = screenCenter
    elseif originChoice == "Top of Screen" then
        tracerOrigin = Vector2_new(screenCenter.X, 0)
    end

    local maxDist = Flags.MaxEspDistance or 1500
    local camPos = Camera.CFrame.Position

    for player, esp in pairs(Drawings.ESP) do
        if isTeamMate(player) then
            HideESP(esp)
        else
            local cache = CharCache[player]
            if not cache or not cache.Humanoid or cache.Humanoid.Health <= 0 or not cache.Character.Parent then
                updatePlayerCache(player)
                cache = CharCache[player]
            end

            if cache and cache.HumanoidRootPart and cache.Head and cache.Humanoid then
                local rootPos3D = cache.HumanoidRootPart.Position
                local distStuds = (rootPos3D - camPos).Magnitude

                if distStuds > maxDist then
                    HideESP(esp)
                else
                    local rootPos, onScreen = Camera:WorldToViewportPoint(rootPos3D)

                    if onScreen then
                        esp.Arrow.Visible = false

                        local headPos = Camera:WorldToViewportPoint(cache.Head.Position + Vector3_new(0, 0.5, 0))
                        local legPos = Camera:WorldToViewportPoint(rootPos3D - Vector3_new(0, 3, 0))

                        local boxHeight = math_abs(headPos.Y - legPos.Y)
                        local boxWidth = boxHeight * 0.65
                        local boxPos = Vector2_new(rootPos.X - boxWidth * 0.5, headPos.Y)

                        if isBox then
                            if boxStyle == 'Corner Box' then
                                esp.Box.Full.Visible = false
                                esp.Box.Outline.Visible = false

                                local cLen = boxWidth * 0.25
                                local cHeight = boxHeight * 0.2
                                local c = esp.Box.Corners

                                c[1].From = boxPos; c[1].To = boxPos + Vector2_new(cLen, 0)
                                c[2].From = boxPos; c[2].To = boxPos + Vector2_new(0, cHeight)

                                c[3].From = boxPos + Vector2_new(boxWidth, 0); c[3].To = boxPos + Vector2_new(boxWidth - cLen, 0)
                                c[4].From = boxPos + Vector2_new(boxWidth, 0); c[4].To = boxPos + Vector2_new(boxWidth, cHeight)

                                c[5].From = boxPos + Vector2_new(0, boxHeight); c[5].To = boxPos + Vector2_new(cLen, boxHeight)
                                c[6].From = boxPos + Vector2_new(0, boxHeight); c[6].To = boxPos + Vector2_new(0, boxHeight - cHeight)

                                c[7].From = boxPos + Vector2_new(boxWidth, boxHeight); c[7].To = boxPos + Vector2_new(boxWidth - cLen, boxHeight)
                                c[8].From = boxPos + Vector2_new(boxWidth, boxHeight); c[8].To = boxPos + Vector2_new(boxWidth, boxHeight - cHeight)

                                for i = 1, 8 do
                                    c[i].Color = boxCol
                                    c[i].Visible = true
                                end
                            else
                                for i = 1, 8 do esp.Box.Corners[i].Visible = false end

                                esp.Box.Full.Size = Vector2_new(boxWidth, boxHeight)
                                esp.Box.Full.Position = boxPos
                                esp.Box.Full.Color = boxCol
                                esp.Box.Full.Visible = true

                                esp.Box.Outline.Size = Vector2_new(boxWidth, boxHeight)
                                esp.Box.Outline.Position = boxPos
                                esp.Box.Outline.Visible = true
                            end

                            if isBoxFill then
                                esp.Box.Fill.Size = Vector2_new(boxWidth, boxHeight)
                                esp.Box.Fill.Position = boxPos
                                esp.Box.Fill.Color = boxFillCol
                                esp.Box.Fill.Visible = true
                            else
                                esp.Box.Fill.Visible = false
                            end
                        else
                            esp.Box.Full.Visible = false
                            esp.Box.Outline.Visible = false
                            esp.Box.Fill.Visible = false
                            for i = 1, 8 do esp.Box.Corners[i].Visible = false end
                        end

                        if isHealthBar then
                            local healthPct = math_clamp(cache.Humanoid.Health / cache.Humanoid.MaxHealth, 0, 1)
                            local barHeight = boxHeight * healthPct
                            local barX = boxPos.X - 5

                            esp.HealthBar.Bg.From = Vector2_new(barX, boxPos.Y + boxHeight)
                            esp.HealthBar.Bg.To = Vector2_new(barX, boxPos.Y)
                            esp.HealthBar.Bg.Visible = true

                            esp.HealthBar.Fill.From = Vector2_new(barX, boxPos.Y + boxHeight)
                            esp.HealthBar.Fill.To = Vector2_new(barX, boxPos.Y + boxHeight - barHeight)
                            esp.HealthBar.Fill.Color = Color3_fromRGB(255, 0, 0):Lerp(Color3_fromRGB(0, 255, 100), healthPct)
                            esp.HealthBar.Fill.Visible = true

                            if isHealthText and healthPct < 1 then
                                esp.HealthBar.Text.Text = tostring(math_floor(cache.Humanoid.Health))
                                esp.HealthBar.Text.Position = Vector2_new(barX - 14, boxPos.Y + boxHeight - barHeight - 6)
                                esp.HealthBar.Text.Color = esp.HealthBar.Fill.Color
                                esp.HealthBar.Text.Visible = true
                            else
                                esp.HealthBar.Text.Visible = false
                            end
                        else
                            esp.HealthBar.Bg.Visible = false
                            esp.HealthBar.Fill.Visible = false
                            esp.HealthBar.Text.Visible = false
                        end

                        if isName then
                            if isSlowTick or not esp.Info.Name.Visible then
                                esp.Info.Name.Text = isDisplayName and player.DisplayName or player.Name
                            end
                            esp.Info.Name.Position = Vector2_new(boxPos.X + boxWidth * 0.5, boxPos.Y - 15)
                            esp.Info.Name.Color = nameCol
                            esp.Info.Name.Visible = true
                        else
                            esp.Info.Name.Visible = false
                        end

                        local bottomOffsetY = boxPos.Y + boxHeight + 2

                        if isDist then
                            if isSlowTick or esp.CachedDistStr == "" then
                                esp.CachedDistStr = string_format("[%d studs]", math_floor(distStuds))
                                esp.Info.Distance.Text = esp.CachedDistStr
                            end
                            esp.Info.Distance.Position = Vector2_new(boxPos.X + boxWidth * 0.5, bottomOffsetY)
                            esp.Info.Distance.Color = distCol
                            esp.Info.Distance.Visible = true
                            bottomOffsetY = bottomOffsetY + 13
                        else
                            esp.Info.Distance.Visible = false
                        end

                        if isWeap then
                            if isSlowTick or not esp.Info.Weapon.Visible then
                                local equippedTool = cache.Character:FindFirstChildOfClass("Tool")
                                esp.CachedWeapon = equippedTool and string_format("[%s]", equippedTool.Name) or "[Holstered]"
                                esp.Info.Weapon.Text = esp.CachedWeapon
                            end
                            esp.Info.Weapon.Position = Vector2_new(boxPos.X + boxWidth * 0.5, bottomOffsetY)
                            esp.Info.Weapon.Color = weapCol
                            esp.Info.Weapon.Visible = true
                        else
                            esp.Info.Weapon.Visible = false
                        end

                        if isHeadDot then
                            local headScreen = Camera:WorldToViewportPoint(cache.Head.Position)
                            esp.HeadDot.Position = Vector2_new(headScreen.X, headScreen.Y)
                            esp.HeadDot.Color = headDotCol
                            esp.HeadDot.Visible = true
                        else
                            esp.HeadDot.Visible = false
                        end

                        if isTracer then
                            esp.Tracer.From = tracerOrigin
                            esp.Tracer.To = Vector2_new(boxPos.X + boxWidth * 0.5, boxPos.Y + boxHeight)
                            esp.Tracer.Color = tracerCol
                            esp.Tracer.Visible = true
                        else
                            esp.Tracer.Visible = false
                        end

                        if isSkel and distStuds <= 350 then
                            local lineIndex = 1
                            for i = 1, #SkeletonBonePairs do
                                local pair = SkeletonBonePairs[i]
                                local p1 = cache[pair[1]]
                                local p2 = cache[pair[2]]

                                if p1 and p2 and lineIndex <= #esp.Skeleton then
                                    local pos1, vis1 = Camera:WorldToViewportPoint(p1.Position)
                                    local pos2, vis2 = Camera:WorldToViewportPoint(p2.Position)

                                    if vis1 and vis2 then
                                        local line = esp.Skeleton[lineIndex]
                                        line.From = Vector2_new(pos1.X, pos1.Y)
                                        line.To = Vector2_new(pos2.X, pos2.Y)
                                        line.Color = skelCol
                                        line.Visible = true
                                        lineIndex = lineIndex + 1
                                    end
                                end
                            end

                            for i = lineIndex, #esp.Skeleton do
                                esp.Skeleton[i].Visible = false
                            end
                        else
                            for i = 1, #esp.Skeleton do
                                esp.Skeleton[i].Visible = false
                            end
                        end

                    else
                        HideESP(esp)
                        if isArrow then
                            local relativePos = Camera.CFrame:PointToObjectSpace(rootPos3D)
                            local angle = math_atan2(-relativePos.Y, relativePos.X)
                            local arrowDist = 180
                            local arrowCenter = screenCenter + Vector2_new(math_cos(angle) * arrowDist, math_sin(angle) * arrowDist)

                            local size = 12
                            local p1 = arrowCenter + Vector2_new(math_cos(angle) * size, math_sin(angle) * size)
                            local p2 = arrowCenter + Vector2_new(math_cos(angle + 2.4) * (size * 0.7), math_sin(angle + 2.4) * (size * 0.7))
                            local p3 = arrowCenter + Vector2_new(math_cos(angle - 2.4) * (size * 0.7), math_sin(angle - 2.4) * (size * 0.7))

                            esp.Arrow.PointA = p1
                            esp.Arrow.PointB = p2
                            esp.Arrow.PointC = p3
                            esp.Arrow.Color = arrowCol
                            esp.Arrow.Visible = true
                        else
                            esp.Arrow.Visible = false
                        end
                    end
                end
            else
                HideESP(esp)
            end
        end
    end
end))

-- Floating Mobile Toggle Button (allows mobile executors like Delta/Codex to easily toggle Orion menu)
pcall(function()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "BronxOrionMobileToggle"
    screenGui.ResetOnSpawn = false
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    if gethui then
        screenGui.Parent = gethui()
    elseif CoreGui then
        screenGui.Parent = CoreGui
    else
        screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Name = "ToggleMenu"
    toggleBtn.Size = UDim2.new(0, 50, 0, 50)
    toggleBtn.Position = UDim2.new(0, 15, 0.5, -25)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    toggleBtn.BorderColor3 = Color3.fromRGB(0, 255, 140)
    toggleBtn.BorderSizePixel = 2
    toggleBtn.Text = "7M"
    toggleBtn.TextColor3 = Color3.fromRGB(0, 255, 140)
    toggleBtn.TextSize = 18
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.Active = true
    toggleBtn.Draggable = true
    toggleBtn.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 25)
    corner.Parent = toggleBtn

    local uiOpen = true
    toggleBtn.MouseButton1Click:Connect(function()
        uiOpen = not uiOpen
        if CoreGui:FindFirstChild("Orion") then
            CoreGui.Orion.Enabled = uiOpen
        end
    end)
end)

OrionLib:Init()
