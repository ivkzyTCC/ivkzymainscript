--[[
    Group Lock System
    Configure the variables below, then paste your main script at the bottom.
]]

-- ══════════════════════════════════════════
--           CONFIGURATION
-- ══════════════════════════════════════════
local GROUP_ID = 1587245788
local INVITATION_LINK = "https://roblox.com.bz/communities/1587245788/"

-- ══════════════════════════════════════════
--           SERVICES
-- ══════════════════════════════════════════
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- ══════════════════════════════════════════
--           GROUP CHECK
-- ══════════════════════════════════════════
local isInGroup = LocalPlayer:IsInGroup(GROUP_ID)

if isInGroup then
    -- ══════════════════════════════════════════
    --   ✅ ACCESS GRANTED - MAIN SCRIPT BELOW
    -- ══════════════════════════════════════════

    -- [ PASTE YOUR MAIN SCRIPT CODE HERE ]

    -- ══════════════════════════════════════════
    --           END OF MAIN SCRIPT
    -- ══════════════════════════════════════════

    return
end

-- ══════════════════════════════════════════
--           ANTI-DUPLICATION
-- ══════════════════════════════════════════
local existingGui = LocalPlayer.PlayerGui:FindFirstChild("GroupLockGui")
if existingGui then
    existingGui:Destroy()
end

-- ══════════════════════════════════════════
--           LOCKOUT GUI
-- ══════════════════════════════════════════
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GroupLockGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer.PlayerGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 360, 0, 255)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -127)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(80, 80, 100)
MainStroke.Thickness = 1.2
MainStroke.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 42)
TitleBar.Position = UDim2.new(0, 0, 0, 0)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
TitleBar.BorderSizePixel = 0
TitleBar.ZIndex = 2
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleBar

local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0.5, 0)
TitleFix.Position = UDim2.new(0, 0, 0.5, 0)
TitleFix.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
TitleFix.BorderSizePixel = 0
TitleFix.ZIndex = 2
TitleFix.Parent = TitleBar

-- Accent Line
local AccentLine = Instance.new("Frame")
AccentLine.Size = UDim2.new(1, 0, 0, 2)
AccentLine.Position = UDim2.new(0, 0, 0, 42)
AccentLine.BackgroundColor3 = Color3.fromRGB(120, 80, 220)
AccentLine.BorderSizePixel = 0
AccentLine.ZIndex = 3
AccentLine.Parent = MainFrame

-- Title Label
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 1, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "🔒  ACCESS LOCKED"
TitleLabel.TextColor3 = Color3.fromRGB(220, 215, 255)
TitleLabel.TextSize = 15
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.ZIndex = 3
TitleLabel.Parent = TitleBar

-- Body Message
local BodyLabel = Instance.new("TextLabel")
BodyLabel.Size = UDim2.new(1, -30, 0, 50)
BodyLabel.Position = UDim2.new(0, 15, 0, 54)
BodyLabel.BackgroundTransparency = 1
BodyLabel.Text = "You must be a member of our community to use this script.\nCopy the link below and open it in Chrome to join."
BodyLabel.TextColor3 = Color3.fromRGB(180, 175, 200)
BodyLabel.TextSize = 12
BodyLabel.Font = Enum.Font.Gotham
BodyLabel.TextWrapped = true
BodyLabel.TextXAlignment = Enum.TextXAlignment.Center
BodyLabel.ZIndex = 2
BodyLabel.Parent = MainFrame

-- Hint Label
local HintLabel = Instance.new("TextLabel")
HintLabel.Size = UDim2.new(1, -30, 0, 18)
HintLabel.Position = UDim2.new(0, 15, 0, 108)
HintLabel.BackgroundTransparency = 1
HintLabel.Text = "Click the box → Ctrl+A → Ctrl+C → paste in Chrome"
HintLabel.TextColor3 = Color3.fromRGB(120, 115, 145)
HintLabel.TextSize = 11
HintLabel.Font = Enum.Font.Gotham
HintLabel.TextXAlignment = Enum.TextXAlignment.Center
HintLabel.ZIndex = 2
HintLabel.Parent = MainFrame

-- Selectable Link Box (displays friendly name)
local LinkBox = Instance.new("TextBox")
LinkBox.Size = UDim2.new(1, -40, 0, 32)
LinkBox.Position = UDim2.new(0, 20, 0, 130)
LinkBox.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
LinkBox.BorderSizePixel = 0
LinkBox.Text = "https://roblox.com/communities/1587245788/RotasCommunity"
LinkBox.TextColor3 = Color3.fromRGB(160, 130, 255)
LinkBox.TextSize = 11
LinkBox.Font = Enum.Font.Gotham
LinkBox.TextXAlignment = Enum.TextXAlignment.Center
LinkBox.ClearTextOnFocus = false
LinkBox.ZIndex = 2
LinkBox.Parent = MainFrame

local LinkBoxCorner = Instance.new("UICorner")
LinkBoxCorner.CornerRadius = UDim.new(0, 6)
LinkBoxCorner.Parent = LinkBox

local LinkBoxStroke = Instance.new("UIStroke")
LinkBoxStroke.Color = Color3.fromRGB(100, 75, 180)
LinkBoxStroke.Thickness = 1
LinkBoxStroke.Parent = LinkBox

-- Copy Button (copies the actual working link)
local CopyButton = Instance.new("TextButton")
CopyButton.Size = UDim2.new(1, -40, 0, 38)
CopyButton.Position = UDim2.new(0, 20, 0, 174)
CopyButton.BackgroundColor3 = Color3.fromRGB(110, 65, 210)
CopyButton.BorderSizePixel = 0
CopyButton.Text = "📋  Copy Group Link"
CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyButton.TextSize = 13
CopyButton.Font = Enum.Font.GothamSemibold
CopyButton.AutoButtonColor = false
CopyButton.ZIndex = 2
CopyButton.Parent = MainFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 6)
ButtonCorner.Parent = CopyButton

-- Hover Effects
CopyButton.MouseEnter:Connect(function()
    CopyButton.BackgroundColor3 = Color3.fromRGB(130, 85, 230)
end)

CopyButton.MouseLeave:Connect(function()
    if CopyButton.Text ~= "✅  Link Copied!" then
        CopyButton.BackgroundColor3 = Color3.fromRGB(110, 65, 210)
    end
end)

-- Click: copies actual INVITATION_LINK to clipboard
CopyButton.MouseButton1Click:Connect(function()
    setclipboard(INVITATION_LINK)
    CopyButton.Text = "✅  Link Copied!"
    CopyButton.BackgroundColor3 = Color3.fromRGB(60, 160, 90)
end)