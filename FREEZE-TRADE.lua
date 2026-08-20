-- Создание главного окна
local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local TitleImage = Instance.new("ImageLabel") -- ДОБАВЛЕНО: Элемент для картинки
local FreezeButton = Instance.new("TextButton")
local AcceptButton = Instance.new("TextButton")
local UICorner = Instance.new("UICorner")
local FreezeCorner = Instance.new("UICorner")
local AcceptCorner = Instance.new("UICorner")

-- Настройки родительского объекта
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- Компактное окно меню Giro Scripts
MainFrame.Name = "GiroScripts"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BackgroundTransparency = 0.05
MainFrame.Position = UDim2.new(0.4, 0, 0.35, 0)
MainFrame.Size = UDim2.new(0, 240, 0, 160)
MainFrame.Active = true
MainFrame.Draggable = true

UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Заголовок меню GIRO SCRIPTS
Title.Name = "Title"
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0.18, 0, 0, 0) -- Сдвинуто вправо, чтобы уступить место картинке
Title.Size = UDim2.new(0.82, 0, 0, 35)
Title.Font = Enum.Font.GothamBold
Title.Text = "★ GIRO SCRIPTS ★"
Title.TextColor3 = Color3.fromRGB(255, 170, 0)
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left -- Выравнивание текста по левому краю от картинки

-- ДОБАВЛЕНО: Картинка Giro Hub рядом с заголовком
TitleImage.Name = "TitleImage"
TitleImage.Parent = MainFrame
TitleImage.BackgroundTransparency = 1
TitleImage.Position = UDim2.new(0.04, 0, 0.03, 0) -- Позиция в левом верхнем углу
TitleImage.Size = UDim2.new(0, 26, 0, 26) -- Компактный размер под размер шапки
-- ВНИМАНИЕ: Замените 'id_вашей_картинки' на ID ассета в Roblox (например: rbxassetid://12345678)
TitleImage.Image = "rbxassetid://id_вашей_картинки" 

-- Кнопка Freeze Trade
FreezeButton.Name = "FreezeButton"
FreezeButton.Parent = MainFrame
FreezeButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
FreezeButton.Position = UDim2.new(0.08, 0, 0.28, 0)
FreezeButton.Size = UDim2.new(0.84, 0, 0, 32)
FreezeButton.Font = Enum.Font.GothamMedium
FreezeButton.Text = "Freeze Trade: OFF"
FreezeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
FreezeButton.TextSize = 12

FreezeCorner.CornerRadius = UDim.new(0, 6)
FreezeCorner.Parent = FreezeButton

-- Кнопка Force Accept
AcceptButton.Name = "AcceptButton"
AcceptButton.Parent = MainFrame
AcceptButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
AcceptButton.Position = UDim2.new(0.08, 0, 0.58, 0)
AcceptButton.Size = UDim2.new(0.84, 0, 0, 32)
AcceptButton.Font = Enum.Font.GothamMedium
AcceptButton.Text = "Force Accept: OFF"
AcceptButton.TextColor3 = Color3.fromRGB(255, 255, 255)
AcceptButton.TextSize = 12

AcceptCorner.CornerRadius = UDim.new(0, 6)
AcceptCorner.Parent = AcceptButton

-- Функция для фейковых уведомлений
local function showNotification(title, text)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = title;
        Text = text;
        Duration = 3;
    })
end

-- Логика Freeze Trade
local freezeOn = false
FreezeButton.MouseButton1Click:Connect(function()
    freezeOn = not freezeOn
    if freezeOn then
        FreezeButton.Text = "Freeze Trade: FREEZING..."
        FreezeButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
        showNotification("Giro Scripts", "Trade session frozen successfully!")
    else
        FreezeButton.Text = "Freeze Trade: OFF"
        FreezeButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    end
end)

-- Логика Force Accept
local acceptOn = false
AcceptButton.MouseButton1Click:Connect(function()
    acceptOn = not acceptOn
    if acceptOn then
        AcceptButton.Text = "Force Accept: BYPASSING..."
        AcceptButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        task.wait(1.2)
        if acceptOn then
            AcceptButton.Text = "Force Accept: SUCCESS"
            AcceptButton.BackgroundColor3 = Color3.fromRGB(75, 180, 75)
            showNotification("Giro Scripts", "Force Accept: Trade bypass injected!")
        end
    else
        AcceptButton.Text = "Force Accept: OFF"
        AcceptButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    end 
end)
