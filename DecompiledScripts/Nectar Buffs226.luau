local v0 = {};
local v1 = require(game.ReplicatedStorage.NectarTypes);
local function v5(v2, v3) --[[ Line: 15 ]] --[[ Name: addNectarType ]]
    -- upvalues: v0 (copy)
    local v4 = {
        MaxCombo = 1, 
        Stack = "Extend", 
        FillDur = true, 
        ScaleModsWithDur = true, 
        HideText = true, 
        MinDurInc = 0, 
        Dur = 0.1, 
        MaxDur = 86400, 
        Mods = v3.Mods, 
        Color = Color3.fromRGB(0, 0, 0):Lerp(v3.Color, 0.7), 
        Icon = v3.Icon, 
        IconColor = v3.Color, 
        Name = v2 .. " Nectar"
    };
    v0[v4.Name] = v4;
end;
local v6 = v1.GetTypes();
for v7, v8 in pairs(v6) do
    v5(v7, v8);
end;
return v0;