local v0 = require(game.ReplicatedStorage.JellyBeanTypes);
local v1 = {};
for v2, v3 in pairs(v0.GetTypes()) do
    local v4 = {};
    for v5, v6 in pairs(v3.Mod) do
        v4[v5] = v6;
    end;
    local l_Color_0 = v3.Color;
    local v8 = l_Color_0:Lerp(Color3.fromRGB(255, 255, 255), 0.5);
    v1[v2 .. " Jelly Bean"] = {
        Dur = 60, 
        Stack = "Combo", 
        MaxCombo = v3.MaxCombo, 
        Color = v8, 
        BackgroundTransparency = 0.5, 
        Transient = false, 
        Icon = "rbxassetid://3080529618", 
        SparkleColor = l_Color_0, 
        IconColor = l_Color_0, 
        Mods = {
            v4
        }
    };
end;
return v1;