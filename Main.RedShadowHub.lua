
-- RED SHADOW HUB V1.4
-- Interface mobile de demonstracao

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "RedShadowHub"
gui.ResetOnSpawn = false

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(280, 370)
main.Position = UDim2.new(0.5, -140, 0.5, -185)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
main.BorderSizePixel = 0
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(220, 25, 35)
stroke.Thickness = 2
stroke.Parent = main

-- TITULO
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -85, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(130, 10, 20)
title.Text = "RED SHADOW HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.Parent = main

-- MINIMIZAR
local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 35)
minimize.Position = UDim2.new(1, -78, 0, 5)
minimize.Text = "-"
minimize.TextSize = 22
minimize.TextColor3 = Color3.new(1,1,1)
minimize.BackgroundColor3 = Color3.fromRGB(60, 30, 30)
minimize.Parent = main

-- FECHAR
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -39, 0, 5)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(160, 10, 20)
close.Parent = main

local reopen = Instance.new("TextButton")
reopen.Size = UDim2.fromOffset(55, 45)
reopen.Position = UDim2.new(0, 15, 0.5, 0)
reopen.Text = "RS"
reopen.TextColor3 = Color3.new(1,1,1)
reopen.BackgroundColor3 = Color3.fromRGB(150, 10, 25)
reopen.Visible = false
reopen.Parent = gui

minimize.MouseButton1Click:Connect(function()
    main.Visible = false
    reopen.Visible = true
end)

reopen.MouseButton1Click:Connect(function()
    main.Visible = true
    reopen.Visible = false
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- ARRASTAR PELO CELULAR
local dragging = false
local dragStart
local startPosition

title.Active = true

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ABAS
local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -12, 0, 40)
tabBar.Position = UDim2.fromOffset(6, 52)
tabBar.BackgroundTransparency = 1
tabBar.Parent = main

local pages = {}

local function createPage(name)
    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, -20, 1, -155)
    page.Position = UDim2.fromOffset(10, 105)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = main
    pages[name] = page
    return page
end

local combat = createPage("Combat")
local visual = createPage("Visual")
local settings = createPage("Settings")

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
end

local function createTab(name, x)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1/3, -4, 1, 0)
    btn.Position = UDim2.new(x, 0, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(45, 35, 35)
    btn.Text = name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextSize = 12
    btn.Font = Enum.Font.GothamBold
    btn.Parent = tabBar

    btn.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

createTab("Combat", 0)
createTab("Visual", 1/3)
createTab("Settings", 2/3)

-- CONFIGURACOES DEMO
local config = {
    ["Aim Assist Demo"] = false,
    ["ESP NPC Demo"] = false,
    ["ESP Players Demo"] = false,
    ["Mostrar FOV"] = false
}

local buttons = {}

local function createButton(parent, name, y)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 38)
    btn.Position = UDim2.fromOffset(0, y)
    btn.BackgroundColor3 = Color3.fromRGB(45, 35, 35)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Text = name .. ": OFF"
    btn.Parent = parent

    buttons[name] = btn

    btn.MouseButton1Click:Connect(function()
        config[name] = not config[name]
        btn.Text = name .. (config[name] and ": ON" or ": OFF")
        btn.BackgroundColor3 = config[name]
            and Color3.fromRGB(150,20,30)
            or Color3.fromRGB(45,35,35)
    end)
end

createButton(combat, "Aim Assist Demo", 10)
createButton(visual, "ESP NPC Demo", 10)
createButton(visual, "ESP Players Demo", 55)
createButton(visual, "Mostrar FOV", 100)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 25)
status.Position = UDim2.new(0, 0, 1, -30)
status.BackgroundTransparency = 1
status.Text = "CONFIG READY"
status.TextColor3 = Color3.new(1,1,1)
status.Parent = main

local savedConfig

local function actionButton(name, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 38)
    btn.Position = UDim2.fromOffset(0, y)
    btn.BackgroundColor3 = Color3.fromRGB(130,10,20)
    btn.Text = name
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Parent = settings

    btn.MouseButton1Click:Connect(callback)
end

actionButton("SAVE CONFIG", 15, function()
    savedConfig = table.clone(config)
    status.Text = "CONFIG SAVED!"
end)

actionButton("LOAD CONFIG", 65, function()
    if not savedConfig then
        status.Text = "NO SAVED CONFIG!"
        return
    end

    for name, value in pairs(savedConfig) do
        config[name] = value
        buttons[name].Text = name .. (value and ": ON" or ": OFF")
        buttons[name].BackgroundColor3 = value
            and Color3.fromRGB(150,20,30)
            or Color3.fromRGB(45,35,35)
    end

    status.Text = "CONFIG LOADED!"
end)

showPage("Combat")

gui.Parent = player:WaitForChild("PlayerGui")

print("RED SHADOW HUB V1.4 carregado!")
