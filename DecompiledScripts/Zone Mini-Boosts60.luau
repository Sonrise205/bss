local v0 = {};
local l_Children_0 = game:GetService("Workspace"):WaitForChild("FlowerZones"):GetChildren();
for _, v3 in ipairs(l_Children_0) do
    local l_FirstChild_0 = game.ReplicatedStorage.SmallFieldIcons:FindFirstChild(v3.Name);
    if l_FirstChild_0 then
        l_FirstChild_0 = l_FirstChild_0.Texture;
    end;
    v0[v3.ShortName.Value .. " Mini-Boost"] = {
        Dur = 60, 
        Stack = "Extend", 
        MaxCombo = 5, 
        Color = Color3.fromRGB(128, 255, 35), 
        BackgroundTransparency = 0.5, 
        Transient = true, 
        Icon = l_FirstChild_0, 
        IconColor = Color3.fromRGB(207, 237, 250), 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul", 
                Params = {
                    Zone = v3.Name
                }
            }
        }
    };
end;
return v0;