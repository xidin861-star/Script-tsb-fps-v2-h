loadstring(game:HttpGet("https://raw.githubusercontent.com/xidin861-star/Script-tsb-boots-fps-k/refs/heads/main/Script.lua"))()

task.wait(2)

-- 🔥 REMOVE FACE + CLOTHES (CLIENT SIDE)

local function removeChar(char)
    for _,v in pairs(char:GetDescendants()) do
        
        -- 👕 ลบเสื้อผ้า
        if v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") then
            v:Destroy()
        end
        
        -- 😀 ลบหน้า (Decal บน Head)
        if v:IsA("Decal") and v.Name:lower() == "face" then
            v:Destroy()
        end
        
    end
end

-- 🔁 ลบของคนที่มีอยู่แล้ว
for _,plr in pairs(game.Players:GetPlayers()) do
    if plr.Character then
        removeChar(plr.Character)
    end
    
    -- 🆕 คนเกิดใหม่
    plr.CharacterAdded:Connect(function(char)
        task.wait(1)
        removeChar(char)
    end)
end

-- 🆕 คนเข้าใหม่
game.Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        task.wait(1)
        removeChar(char)
    end)
end)

print("🔥 REMOVE FACE + CLOTHES ALL (CLIENT)")
