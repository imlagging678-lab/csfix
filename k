local Players = game:GetService("Players")
local player = Players.LocalPlayer
local pGui = player:WaitForChild("PlayerGui")

-- Oyunun kendi GUI'lerini tarayıp en öne getirir
local function bringGuisToFront()
    for _, gui in pairs(pGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "CENTERED_PIXEL_SYSTEM" then
            gui.DisplayOrder = 5 -- En yüksek değer, pikselleri arkada bırakır
        end
    end
end

-- Yeni GUI eklendiğinde de çalışması için
pGui.ChildAdded:Connect(function(child)
    if child:IsA("ScreenGui") then
        child.DisplayOrder = 5
    end
end)

bringGuisToFront()
