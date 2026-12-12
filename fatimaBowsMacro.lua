```lua
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")

local snowButton = Enum.KeyCode.ButtonY
local comboButton = Enum.KeyCode.ButtonL3
local rpgButton = Enum.KeyCode.ButtonL1
local grenadeButton = Enum.KeyCode.DPadLeft
local taserButton = Enum.KeyCode.DPadRight
local rpgMacroButton = Enum.KeyCode.DPadDown

local snowCooldown = 0.15
local comboCooldown = 0.2
local rpgCooldown = 0.25
local grenadeCooldown = 0.25
local rpgMacroCooldown = 0.3

local canSnow = true
local canCombo = true
local canRPG = true
local canGrenade = true
local canTaser = true
local canRPGMacro = true

-- CLOSE + DIRECT + PARALLEL SNOW
-- All 3 are on the exact same Y level.
local function snowTap(xOffset, yOffset)
    local camera = workspace.CurrentCamera
    local size = camera.ViewportSize

    local x = (size.X / 2) + xOffset
    local y = (size.Y / 2) + yOffset

    VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
    VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
end

local function tapCenter()
    local camera = workspace.CurrentCamera
    local size = camera.ViewportSize

    local x = size.X / 2
    local y = size.Y / 2

    VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
    VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
end

local function pressKey(key)
    VIM:SendKeyEvent(true, key, false, game)
    VIM:SendKeyEvent(false, key, false, game)
end

UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    -- SNOW: CLOSE + DIRECT + PARALLEL
    if input.KeyCode == snowButton and canSnow then
        canSnow = false

        -- Left snow
        pressKey(Enum.KeyCode.Three)
        snowTap(-10, 0)

        task.wait(0.05)

        -- Right snow
        pressKey(Enum.KeyCode.Four)
        snowTap(10, 0)

        task.wait(0.05)

        -- Center snow
        pressKey(Enum.KeyCode.Two)
        snowTap(0, 0)

        task.delay(snowCooldown, function()
            canSnow = true
        end)
    end

    -- COMBO
    if input.KeyCode == comboButton and canCombo then
        canCombo = false

        pressKey(Enum.KeyCode.Five)
        tapCenter()

        task.wait(0.05)

        pressKey(Enum.KeyCode.Six)
        tapCenter()

        task.wait(0.05)

        pressKey(Enum.KeyCode.Seven)
        tapCenter()

        task.wait(0.05)

        pressKey(Enum.KeyCode.Eight)
        tapCenter()

        task.wait(0.05)

        pressKey(Enum.KeyCode.Two)
        tapCenter()

        task.delay(comboCooldown, function()
            canCombo = true
        end)
    end

    -- RPG
    if input.KeyCode == rpgButton and canRPG then
        canRPG = false

        pressKey(Enum.KeyCode.One)
        tapCenter()

        task.wait(0.05)

        pressKey(Enum.KeyCode.Two)
        tapCenter()

        task.delay(rpgCooldown, function()
            canRPG = true
        end)
    end

    -- GRENADE
    if input.KeyCode == grenadeButton and canGrenade then
        canGrenade = false

        pressKey(Enum.KeyCode.Nine)
        tapCenter()

        task.wait(0.05)

        tapCenter()

        pressKey(Enum.KeyCode.Two)
        tapCenter()

        task.delay(grenadeCooldown, function()
            canGrenade = true
        end)
    end

    -- TASER
    if input.KeyCode == taserButton and canTaser then
        canTaser = false

        pressKey(Enum.KeyCode.Zero)
        tapCenter()

        task.wait(0.05)

        tapCenter()

        pressKey(Enum.KeyCode.Two)
        tapCenter()

        task.delay(grenadeCooldown, function()
            canTaser = true
        end)
    end

    -- RPG MACRO
    if input.KeyCode == rpgMacroButton and canRPGMacro then
        canRPGMacro = false

        pressKey(Enum.KeyCode.Zero)
        tapCenter()

        task.wait(0.1)

        pressKey(Enum.KeyCode.R)

        task.wait(0.1)

        pressKey(Enum.KeyCode.Two)
        tapCenter()

        task.delay(rpgMacroCooldown, function()
            canRPGMacro = true
        end)
    end
end)
