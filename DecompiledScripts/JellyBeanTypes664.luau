local v0 = {};
local v1 = {};
local v2 = {
    "rbxassetid://3081464022", 
    "rbxassetid://3081469216", 
    "rbxassetid://3081472818", 
    "rbxassetid://3081472987", 
    "rbxassetid://3081473780"
};
v1.Red = {
    Color = Color3.fromRGB(237, 49, 22), 
    Mod = {
        Type = "PollenBonus", 
        Value = 0.25, 
        ValuePerStack = 0.125, 
        Op = "Add", 
        Params = {
            Color = "Red"
        }
    }, 
    Sound = v2[1], 
    Odds = 1
};
v1.Blue = {
    Color = Color3.fromRGB(121, 180, 240), 
    Mod = {
        Type = "PollenBonus", 
        Value = 0.25, 
        ValuePerStack = 0.125, 
        Op = "Add", 
        Params = {
            Color = "Blue"
        }
    }, 
    Sound = v2[2], 
    Odds = 1
};
v1.White = {
    Color = Color3.fromRGB(245, 239, 245), 
    Mod = {
        Type = "PollenBonus", 
        Value = 0.25, 
        ValuePerStack = 0.125, 
        Op = "Add", 
        Params = {
            Color = "White"
        }
    }, 
    Sound = v2[3], 
    Odds = 1
};
v1.Yellow = {
    Color = Color3.fromRGB(246, 244, 69), 
    Mod = {
        Type = "BaseProductionRate", 
        Value = 1.1, 
        ValuePerStack = 0.05, 
        Op = "Mul"
    }, 
    Sound = v2[4], 
    Odds = 0.3
};
v1.Green = {
    Color = Color3.fromRGB(26, 203, 23), 
    Mod = {
        Type = "CriticalChance", 
        Value = 0.03, 
        ValuePerStack = 0.01, 
        Op = "Add"
    }, 
    Sound = v2[4], 
    Odds = 0.3
};
v1.Pink = {
    Color = Color3.fromRGB(244, 115, 233), 
    Mod = {
        Type = "PollenConversion", 
        Value = 0.25, 
        ValuePerStack = 0.05, 
        Op = "Add", 
        Params = {
            Tag = "Bee Gather"
        }
    }, 
    Sound = v2[5], 
    Odds = 0.15
};
v1.Teal = {
    Color = Color3.fromRGB(74, 247, 186), 
    Mod = {
        Type = "PollenConversion", 
        Value = 0.25, 
        ValuePerStack = 0.05, 
        Op = "Add", 
        Params = {
            Tag = "Tool"
        }
    }, 
    Sound = v2[5], 
    Odds = 0.15
};
v1.Brown = {
    Color = Color3.fromRGB(147, 86, 53), 
    Mod = {
        Type = "PollenConversion", 
        Value = 0.25, 
        ValuePerStack = 0.05, 
        Op = "Add", 
        Params = {
            Tag = "Bomb"
        }
    }, 
    Sound = v2[5], 
    Odds = 0.15
};
v1.Black = {
    Color = Color3.fromRGB(50, 50, 50), 
    Mod = {
        Type = "PollenBonus", 
        Value = 0.25, 
        ValuePerStack = 0.125, 
        Op = "Add", 
        Params = {
            Tag = "Bomb"
        }
    }, 
    Sound = v2[5], 
    Odds = 0.15
};
v1.Navy = {
    Color = Color3.fromRGB(45, 46, 145), 
    Mod = {
        Type = "PollenConversion", 
        Value = 0.1, 
        ValuePerStack = 0.025, 
        Op = "Add", 
        Params = {
            Color = "Blue"
        }
    }, 
    Sound = v2[5], 
    Glow = true, 
    Odds = 0.03
};
v1.Maroon = {
    Color = Color3.fromRGB(157, 34, 54), 
    Mod = {
        Type = "PollenConversion", 
        Value = 0.1, 
        ValuePerStack = 0.025, 
        Op = "Add", 
        Params = {
            Color = "Red"
        }
    }, 
    Sound = v2[5], 
    Glow = true, 
    Odds = 0.03
};
v1.Slate = {
    Color = Color3.fromRGB(163, 186, 202), 
    Mod = {
        Type = "PollenConversion", 
        Value = 0.1, 
        ValuePerStack = 0.025, 
        Op = "Add", 
        Params = {
            Color = "White"
        }
    }, 
    Sound = v2[5], 
    Glow = true, 
    Odds = 0.03
};
v1.Periwinkle = {
    Color = Color3.fromRGB(183, 162, 219), 
    Mod = {
        Type = "PollenBonus", 
        Value = 0.25, 
        ValuePerStack = 0.125, 
        Op = "Add"
    }, 
    Sound = v2[5], 
    Glow = true, 
    Odds = 0.01
};
v1.Merigold = {
    Color = Color3.fromRGB(218, 168, 28), 
    Mod = {
        Type = "PollenConversion", 
        Value = 0.1, 
        ValuePerStack = 0.025, 
        Op = "Add"
    }, 
    Sound = v2[5], 
    Glow = true, 
    Odds = 0.01
};
v1.Spoiled = {
    Color = Color3.fromRGB(209, 255, 211), 
    Mod = {
        Type = "BeeMovespeedMultiplier", 
        Value = -0.3, 
        ValuePerStack = -0.2, 
        Op = "Add"
    }, 
    Sound = v2[5], 
    Glow = true, 
    MaxCombo = 1, 
    Odds = 0.001
};
local v3 = 0;
local v4 = 0;
for _, v6 in pairs(v1) do
    if not v6.MaxCombo then
        v6.MaxCombo = 3;
    end;
    v3 = v3 + v6.Odds;
    if v6.Glow then
        v4 = v4 + v6.Odds;
    end;
end;
v0.GetTypes = function() --[[ Line: 151 ]] --[[ Name: GetTypes ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.GetType = function(v7) --[[ Line: 156 ]] --[[ Name: GetType ]]
    -- upvalues: v1 (copy)
    return v1[v7];
end;
v0.RandomPick = function() --[[ Line: 161 ]] --[[ Name: RandomPick ]]
    -- upvalues: v1 (copy)
    local v8 = 0;
    for _, v10 in pairs(v1) do
        v8 = v8 + v10.Odds;
    end;
    local v11 = math.random() * v8;
    for v12, v13 in pairs(v1) do
        v11 = v11 - v13.Odds;
        if v11 <= 0 then
            return v12;
        end;
    end;
    return "Red";
end;
return v0;