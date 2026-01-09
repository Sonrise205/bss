local _ = require(game.ReplicatedStorage.BeeTypes);
local v1 = {};
local v2 = {
    Blue = Color3.fromRGB(0, 33, 251), 
    Red = Color3.fromRGB(252, 0, 44)
};
local v3 = {
    Blue = "Cobalt", 
    Red = "Crimson"
};
local v4 = {
    Blue = v3.Red, 
    Red = v3.Blue
};
local v5 = {
    Blue = "Red", 
    Red = "Blue"
};
v1.Validate = function(v6) --[[ Line: 30 ]] --[[ Name: Validate ]]
    return v6.Type == "Pulse";
end;
v1.Sound = function(_) --[[ Line: 36 ]] --[[ Name: Sound ]]
    return nil;
end;
v1.Effect = function(v8, v9) --[[ Line: 53 ]] --[[ Name: Effect ]]
    -- upvalues: v4 (copy), v5 (copy)
    local v10 = require(game.ReplicatedStorage.GameEffects);
    v10.Run({
        Type = "Pulse", 
        Player = v9.Player, 
        Color = v8.ColorType, 
        Pos = v8.Pos
    });
    local v11 = v4[v8.ColorType];
    if require(game.ReplicatedStorage.StatReqs).Check(v9.Stats, {
        Type = "Have Bees", 
        BeeType = v11, 
        Amount = 1
    }) then
        v10.Run({
            Type = "Pulse", 
            Player = v9.Player, 
            Color = v5[v8.ColorType], 
            Pos = v8.Pos, 
            DupedAbility = v8.DupedAbility
        });
    end;
end;
v1.Description = function(_) --[[ Line: 93 ]] --[[ Name: Description ]]
    return "";
end;
v1.Visuals = function(v13) --[[ Line: 99 ]] --[[ Name: Visuals ]]
    -- upvalues: v2 (copy)
    local l_Icon_0 = script.Icon;
    return v2[v13.ColorType], l_Icon_0.Texture, l_Icon_0.Color3;
end;
return v1;