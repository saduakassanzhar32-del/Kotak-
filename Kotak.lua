local platform = script.Parent

local function disappear()
    -- Игрок наступил: делаем блок прозрачным и отключаем коллизию
    platform.Transparency = 0.5
    task.wait(0.3) -- Ждем чуть-чуть перед полным исчезновением
    
    platform.Transparency = 1
    platform.CanCollide = false -- Сквозь блок теперь можно упасть
    
    task.wait(3) -- Сколько секунд блок будет отсутствовать
    
    -- Возвращаем блок на место
    platform.Transparency = 0
    platform.CanCollide = true
end

platform.Touched:Connect(disappear)
