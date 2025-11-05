```lua
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local itemName = "ShadowScraper" -- El nombre que tendrá tu nuevo godly

-- Intenta encontrar un modelo de arma existente para copiar sus propiedades
local templateItem = ReplicatedStorage:FindFirstChild("Weapons"):FindFirstChild("ShadowScraper") 
-- NOTA IMPORTANTE: La ruta "Weapons" es una suposición común. Podría ser diferente.

local function giveGodlyTemplate(name)
    if not templateItem then
        print("Advertencia: No se encontró el ítem plantilla. Usando Tool básica.")
        -- Si no encuentra la plantilla, vuelve al método simple
        local newItem = Instance.new("Tool")
        newItem.Name = name
        newItem.Parent = player:WaitForChild("Backpack")
        return
    end
    
    -- Clonar el objeto si se encuentra la plantilla
    local newGodly = templateItem:Clone()
    newGodly.Name = name
    
    -- Asegurarse de que esté en el Backpack para ser visible
    newGodly.Parent = player:WaitForChild("Backpack")
    
    print("Ítem '" .. name .. "' generado por clonación y visible.")
end

giveGodlyTemplate(itemName)
```
