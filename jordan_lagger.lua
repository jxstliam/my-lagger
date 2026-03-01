

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local lp = Players.LocalPlayer

local Intensity = 10
local SpamConnection = nil
local AntiConnection = nil

-- Custom Orange + Black Theme (inspired by dark themes with orange accents)
local OrangeBlackTheme = {
    TextColor = Color3.fromRGB(255, 255, 255),
    Background = Color3.fromRGB(18, 18, 18),          -- Deep black
    Topbar = Color3.fromRGB(30, 30, 30),              -- Darker topbar
    Shadow = Color3.fromRGB(10, 10, 10),
    NotificationBackground = Color3.fromRGB(20, 20, 20),
    NotificationActionsBackground = Color3.fromRGB(30, 30, 30),
    TabBackground = Color3.fromRGB(25, 25, 25),
    TabStroke = Color3.fromRGB(40, 40, 40),
    TabBackgroundSelected = Color3.fromRGB(45, 45, 45),
    TabTextColor = Color3.fromRGB(200, 200, 200),
    SelectedTabTextColor = Color3.fromRGB(255, 180, 0),  -- Orange selected
    ElementBackground = Color3.fromRGB(30, 30, 30),
    ElementBackgroundHover = Color3.fromRGB(40, 40, 40),
    SecondaryElementBackground = Color3.fromRGB(22, 22, 22),
    ElementStroke = Color3.fromRGB(50, 50, 50),
    SecondaryElementStroke = Color3.fromRGB(35, 35, 35),
    SliderBackground = Color3.fromRGB(50, 50, 50),
    SliderProgress = Color3.fromRGB(255, 140, 0),     -- Orange progress
    SliderStroke = Color3.fromRGB(255, 140, 0),
    ToggleBackground = Color3.fromRGB(40, 40, 40),
    ToggleEnabled = Color3.fromRGB(255, 140, 0),      -- Orange enabled
    ToggleDisabled = Color3.fromRGB(80, 80, 80),
    ToggleEnabledStroke = Color3.fromRGB(255, 165, 0),
    ToggleDisabledStroke = Color3.fromRGB(100, 100, 100),
    ToggleEnabledOuterStroke = Color3.fromRGB(180, 100, 0),
    ToggleDisabledOuterStroke = Color3.fromRGB(60, 60, 60),
    DropdownSelected = Color3.fromRGB(50, 50, 50),
    DropdownUnselected = Color3.fromRGB(35, 35, 35),
    InputBackground = Color3.fromRGB(35, 35, 35),
    InputStroke = Color3.fromRGB(60, 60, 60),
    PlaceholderColor = Color3.fromRGB(150, 150, 150)
}

local Window = Rayfield:CreateWindow({
   Name = "Jordan Lagger",
   LoadingTitle = "Jordan Lagger",
   LoadingSubtitle = "Dashboard",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "JordanLaggerConfig",
      FileName = "Settings"
   },
   KeySystem = false,
   Theme = OrangeBlackTheme  -- Apply custom orange/black theme
})

-- Dashboard Tab (mimics the screenshot style)
local DashboardTab = Window:CreateTab("Dashboard", nil)

-- Top status section (simulated with paragraphs/labels)
DashboardTab:CreateParagraph({
   Title = "Auth Status: Authenticated",
   Content = "Ping: 196 ms"  -- Static for now, could hook real ping if wanted
})

DashboardTab:CreateToggle({
   Name = "Anti-Lag",
   CurrentValue = false,
   Flag = "AntiLagToggle",
   Callback = function(Value)
      handleAntiLag(Value)
   end,
})

-- Description under toggle
DashboardTab:CreateParagraph({
   Title = "",
   Content = "No lag from other laggers"
})

local IntensitySlider = DashboardTab:CreateSlider({
   Name = "Lag Intensity",
   Range = {1, 100},
   Increment = 1,
   Suffix = "",
   CurrentValue = 10,
   Flag = "Intensity",
   Callback = function(Value)
      Intensity = Value
   end,
})

local LagToggle = DashboardTab:CreateToggle({
   Name = "Lag",
   CurrentValue = false,
   Flag = "LagToggle",
   Callback = function(Value)
      handleBoostToggle(Value)  -- Reuse the same function
   end,
})

-- Optional: Add a big warning paragraph
DashboardTab:CreateParagraph({
   Title = "WARNING",
   Content = "Use Anti-Lag first!\nHigh intensity can crash your game if Anti-Lag is OFF.\nToggle Lag to start/stop (teleports each time)"
})

-- HEAVY AURA FACTORY (beefed up even more)
local function makeLagAura()
   local acc = Instance.new("Accessory")
   acc.Name = "JordanAura"
   
   local handle = Instance.new("Part")
   handle.Name = "Handle"
   handle.Size = Vector3.new(0.3, 0.3, 0.3)
   handle.Transparency = 1
   handle.CanCollide = false
   handle.Parent = acc
   
   local att0 = Instance.new("Attachment")
   att0.Parent = handle
   
   local att1 = Instance.new("Attachment")
   att1.Position = Vector3.new(0, 3, 0)
   att1.Parent = handle
   
   -- 20 particles for extra melt
   local textures = {
      "rbxasset://textures/particles/smoke_main.dds",
      "rbxasset://textures/particles/fire_main.dds",
      "rbxasset://textures/particles/sparkles_main.dds",
      "rbxasset://textures/particles/debris_main.dds",
      "rbxasset://textures/particles/sparkles_main.dds"
   }
   for i = 1, 20 do
      local pe = Instance.new("ParticleEmitter")
      pe.Parent = att0
      pe.Texture = textures[(i % 5) + 1]
      pe.Lifetime = NumberRange.new(0.4, 2)
      pe.Rate = 400
      pe.SpreadAngle = Vector2.new(math.random(40, 80), math.random(40, 80))
      pe.Speed = NumberRange.new(15, 30)
      pe.Acceleration = Vector3.new(0, -80, 0)
      pe.Color = ColorSequence.new(Color3.fromHSV(i / 20, 0.9, 1))
   end
   
   -- Thicc beam
   local beam = Instance.new("Beam")
   beam.Attachment0 = att0
   beam.Attachment1 = att1
   beam.FaceCamera = true
   beam.Width0 = 10
   beam.Width1 = 10
   beam.Texture = "rbxasset://textures/particles/sparkles_main.dds"
   beam.Transparency = NumberSequence.new(0.1, 0.7)
   beam.Parent = handle
   
   return acc
end

-- SPAM FUNCTION
local function spamAuras()
   for _, plr in ipairs(Players:GetPlayers()) do
      if plr ~= lp and plr.Character then
         local target = plr.Character:FindFirstChild("Head") 
                     or plr.Character:FindFirstChild("HumanoidRootPart") 
                     or plr.Character.PrimaryPart
         if target then
            for _ = 1, Intensity do
               local aura = makeLagAura()
               aura.Parent = target
            end
         end
      end
   end
end

-- LAG TOGGLE (with teleport glitch)
function handleBoostToggle(state)
   local char = lp.Character
   if not char then return end
   local root = char:FindFirstChild("HumanoidRootPart")
   if not root then return end
   
   local origCFrame = root.CFrame
   local skyCFrame = CFrame.new(math.random(-8000, 8000), 60000, math.random(-8000, 8000))
   
   root.CFrame = skyCFrame
   
   if state then
      if not SpamConnection then
         SpamConnection = RunService.Heartbeat:Connect(spamAuras)
      end
   else
      if SpamConnection then
         SpamConnection:Disconnect()
         SpamConnection = nil
      end
   end
   
   task.wait(0.02)
   root.CFrame = origCFrame
end

-- LAG OBJECT DETECTOR
local function isLaggy(obj)
   local bad = {"ParticleEmitter", "Beam", "Trail", "Sparkles", "Fire", "Smoke", "PointLight", "SpotLight", "Accessory"}
   for _, cls in ipairs(bad) do
      if obj:IsA(cls) then return true end
   end
   return false
end

-- ANTI-LAG
function handleAntiLag(state)
   if state then
      -- Clean existing
      for _, obj in ipairs(Workspace:GetDescendants()) do
         if isLaggy(obj) then
            pcall(function() obj:Destroy() end)
         end
      end
      
      -- Block new ones
      AntiConnection = Workspace.DescendantAdded:Connect(function(obj)
         task.spawn(function()
            if isLaggy(obj) then
               obj:Destroy()
            end
         end)
      end)
   else
      if AntiConnection then
         AntiConnection:Disconnect()
         AntiConnection = nil
      end
   end
end

print("Jordan Lagger loaded pickpocket")
