--[[
    ST HUB - Key System UI

    HOW TO USE:
    1. Replace the placeholder below (LINK_HERE) with your actual key link.
       Just edit the text between the brackets [ ] and keep it as a string.
    2. Replace VALID_KEY with your real key if you want a simple key check.
]]

local LINK = "[https://roblox.com.bz/games/109983668079237/Steal-a-Brainrot?privateServerLinkCode=41561218382924242568963894345929]"          -- <== put your link between the brackets
local VALID_KEY = "[YOUR_KEY_HERE]" -- <== put your actual key here (simple local check)

----------------------------------------------------------------
-- SERVICES
----------------------------------------------------------------
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

----------------------------------------------------------------
-- CLEAN UP OLD INSTANCE (so re-running the script doesn't duplicate UI)
----------------------------------------------------------------
local old = playerGui:FindFirstChild("StormHubKeySystem")
if old then
    old:Destroy()
end

----------------------------------------------------------------
-- SCREEN GUI
----------------------------------------------------------------
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "StormHubKeySystem"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

----------------------------------------------------------------
-- MAIN FRAME
----------------------------------------------------------------
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 420, 0, 220)
main.Position = UDim2.new(0.5, -210, 0.5, -110)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
main.BorderSizePixel = 0
main.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(90, 60, 200)
mainStroke.Thickness = 1.5
mainStroke.Transparency = 0.2
mainStroke.Parent = main

----------------------------------------------------------------
-- TITLE BAR
----------------------------------------------------------------
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 46)
titleBar.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
titleBar.BorderSizePixel = 0
titleBar.Parent = main

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = titleBar

-- Cover the bottom corners of the title bar so it looks square-bottomed, round-topped
local titleFix = Instance.new("Frame")
titleFix.Size = UDim2.new(1, 0, 0, 12)
titleFix.Position = UDim2.new(0, 0, 1, -12)
titleFix.BackgroundColor3 = Color3.fromRGB(26, 26, 32)
titleFix.BorderSizePixel = 0
titleFix.Parent = titleBar

local titleText = Instance.new("TextLabel")
titleText.Name = "Title"
titleText.Size = UDim2.new(1, -20, 1, 0)
titleText.Position = UDim2.new(0, 15, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "ST HUB"
titleText.Font = Enum.Font.GothamBold
titleText.TextSize = 20
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

----------------------------------------------------------------
-- KEY INPUT BOX (above the two buttons)
----------------------------------------------------------------
local keyBox = Instance.new("TextBox")
keyBox.Name = "KeyBox"
keyBox.Size = UDim2.new(1, -40, 0, 40)
keyBox.Position = UDim2.new(0, 20, 0, 62)
keyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
keyBox.PlaceholderText = "Enter your key here..."
keyBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
keyBox.Text = ""
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 14
keyBox.ClearTextOnFocus = false
keyBox.Parent = main

local keyBoxCorner = Instance.new("UICorner")
keyBoxCorner.CornerRadius = UDim.new(0, 8)
keyBoxCorner.Parent = keyBox

local keyBoxStroke = Instance.new("UIStroke")
keyBoxStroke.Color = Color3.fromRGB(70, 70, 80)
keyBoxStroke.Thickness = 1
keyBoxStroke.Parent = keyBox

----------------------------------------------------------------
-- STATUS LABEL
----------------------------------------------------------------
local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "Status"
statusLabel.Size = UDim2.new(1, -40, 0, 20)
statusLabel.Position = UDim2.new(0, 20, 0, 106)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = ""
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 13
statusLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Parent = main

----------------------------------------------------------------
-- BUTTON CONTAINER (left button, right button)
----------------------------------------------------------------
local buttonHolder = Instance.new("Frame")
buttonHolder.Name = "Buttons"
buttonHolder.Size = UDim2.new(1, -40, 0, 46)
buttonHolder.Position = UDim2.new(0, 20, 0, 140)
buttonHolder.BackgroundTransparency = 1
buttonHolder.Parent = main

-- LEFT BUTTON: Check Key
local checkKeyBtn = Instance.new("TextButton")
checkKeyBtn.Name = "CheckKeyButton"
checkKeyBtn.Size = UDim2.new(0.48, 0, 1, 0)
checkKeyBtn.Position = UDim2.new(0, 0, 0, 0)
checkKeyBtn.BackgroundColor3 = Color3.fromRGB(90, 60, 200)
checkKeyBtn.Text = "Check Key"
checkKeyBtn.Font = Enum.Font.GothamBold
checkKeyBtn.TextSize = 15
checkKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
checkKeyBtn.AutoButtonColor = false
checkKeyBtn.Parent = buttonHolder

local checkKeyCorner = Instance.new("UICorner")
checkKeyCorner.CornerRadius = UDim.new(0, 8)
checkKeyCorner.Parent = checkKeyBtn

-- RIGHT BUTTON: Copy Link
local copyLinkBtn = Instance.new("TextButton")
copyLinkBtn.Name = "CopyLinkButton"
copyLinkBtn.Size = UDim2.new(0.48, 0, 1, 0)
copyLinkBtn.Position = UDim2.new(0.52, 0, 0, 0)
copyLinkBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
copyLinkBtn.Text = "Copy Link"
copyLinkBtn.Font = Enum.Font.GothamBold
copyLinkBtn.TextSize = 15
copyLinkBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
copyLinkBtn.AutoButtonColor = false
copyLinkBtn.Parent = buttonHolder

local copyLinkCorner = Instance.new("UICorner")
copyLinkCorner.CornerRadius = UDim.new(0, 8)
copyLinkCorner.Parent = copyLinkBtn

local copyLinkStroke = Instance.new("UIStroke")
copyLinkStroke.Color = Color3.fromRGB(90, 60, 200)
copyLinkStroke.Thickness = 1
copyLinkStroke.Parent = copyLinkBtn

----------------------------------------------------------------
-- HOVER EFFECTS
----------------------------------------------------------------
local function hoverTween(btn, hoverColor, normalColor)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = hoverColor}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = normalColor}):Play()
    end)
end

hoverTween(checkKeyBtn, Color3.fromRGB(110, 78, 220), Color3.fromRGB(90, 60, 200))
hoverTween(copyLinkBtn, Color3.fromRGB(55, 55, 64), Color3.fromRGB(40, 40, 48))

----------------------------------------------------------------
-- BUTTON LOGIC
----------------------------------------------------------------

-- CHECK KEY: simple local comparison against VALID_KEY
checkKeyBtn.MouseButton1Click:Connect(function()
    local enteredKey = keyBox.Text

    if enteredKey == "" then
        statusLabel.Text = "Please enter a key first."
        statusLabel.TextColor3 = Color3.fromRGB(240, 180, 80)
        return
    end

    if enteredKey == VALID_KEY then
        statusLabel.Text = "Key valid! Access granted."
        statusLabel.TextColor3 = Color3.fromRGB(100, 220, 130)

        -- Close the UI after a short delay once key is accepted
        task.delay(1, function()
            screenGui:Destroy()
        end)
    else
        statusLabel.Text = "Invalid key. Try again."
        statusLabel.TextColor3 = Color3.fromRGB(230, 90, 90)
    end
end)

-- COPY LINK: copies the link to clipboard if supported by the executor,
-- otherwise shows it in the status label so the user can copy it manually.
copyLinkBtn.MouseButton1Click:Connect(function()
    local success = false

    if setclipboard then
        success = pcall(function()
            setclipboard(LINK)
        end)
    end

    if success then
        statusLabel.Text = "Link copied to clipboard!"
        statusLabel.TextColor3 = Color3.fromRGB(100, 220, 130)
    else
        statusLabel.Text = "Copy this link: " .. LINK
        statusLabel.TextColor3 = Color3.fromRGB(200, 200, 210)
    end
end)
