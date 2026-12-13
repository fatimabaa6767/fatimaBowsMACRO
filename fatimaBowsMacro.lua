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

-- Delay between the two snow shots
local snowShotDelay = 0.08

-- PC-style snow aim compensation for controller/iPad
-- Keeps the snow parallel while slightly compensating for projectile drop.
local snowAimX = 10
local snowAimY = -8

local canSnow = true
local canCombo = true
local canRPG = true
local canGrenade = true
local canTaser = true
local canRPGMacro = true

-- TAP POSITIONS
local function tapAtOffset(offsetX, offsetY)
    local camera = workspace.CurrentCamera
    local size = camera.ViewportSize

    local tapX = (size.X / 2) + offsetX
    local tapY = (size.Y / 2) + offsetY

    VIM:SendMouseButtonEvent(tapX, tapY, 0, true, game, 0)
    VIM:SendMouseButtonEvent(tapX, tapY, 0, false, game, 0)
end

local function tapCenter()
    tapAtOffset(0, 0)
end

local function pressKey(key)
    VIM:SendKeyEvent(true, key, false, game)
    VIM:SendKeyEvent(false, key, false, game)
end

UIS.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end

    -- SNOW
    -- WIDER PARALLEL
    -- SAME HEIGHT
    -- SHOOT SEPARATELY, ONE AFTER THE OTHER
    if input.KeyCode == snowButton and canSnow then
        canSnow = false

        task.spawn(function()
            -- BOTH SNOWS: fire with an ultra-short PC-style gap
            -- This gives slot 3 time to register while making the shots
            -- appear nearly simultaneous.
            pressKey(Enum.KeyCode.Three)
            tapAtOffset(-snowAimX, snowAimY)

            task.wait(0.01)

            pressKey(Enum.KeyCode.Four)
            tapAtOffset(snowAimX, snowAimY)

            -- RETURN TO NORMAL
            task.wait(0.05)

            pressKey(Enum.KeyCode.Two)
            tapCenter()

            task.wait(snowCooldown)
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