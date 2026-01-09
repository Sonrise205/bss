local v0 = require(game.ReplicatedStorage.PetalTypes);
local v1 = {};
for v2, v3 in pairs(v0) do
    local l_Color_0 = v3.Color;
    local v5 = l_Color_0:Lerp(Color3.fromRGB(255, 255, 255), 0.5);
    v1[v2 .. " Petal"] = {
        Dur = 8, 
        Stack = "Combo", 
        MaxCombo = 100, 
        IconColor = l_Color_0, 
        Color = v5, 
        BackgroundTransparency = 0.5, 
        Transient = true, 
        Icon = "rbxassetid://79506050397237", 
        SparkleColor = v5, 
        Mods = v3.BuffMods
    };
end;
return v1;