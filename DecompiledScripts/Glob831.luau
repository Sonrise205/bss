local v0 = {};
local l_Icon_0 = script:WaitForChild("Icon");
local l_Texture_0 = l_Icon_0.Texture;
local l_Color3_0 = l_Icon_0.Color3;
v0.Validate = function(v4) --[[ Line: 10 ]] --[[ Name: Validate ]]
    return v4.Type == "Glob";
end;
v0.Sound = function(_) --[[ Line: 16 ]] --[[ Name: Sound ]]
    return script.Sound:Clone();
end;
v0.Effect = function(v6, _) --[[ Line: 22 ]] --[[ Name: Effect ]]
    local v8 = require(game.ReplicatedStorage.BeeStats).HasTrait(v6.Bee.File, "Gifted");
    local v9 = nil;
    local v10 = nil;
    local v11 = nil;
    if v8 then
        v9 = Color3.fromRGB(33, 255, 172);
        v10 = 24;
        v11 = 0.6;
    else
        v9 = Color3.fromRGB(242, 129, 255);
        v10 = 16;
        v11 = 0.5;
    end;
    require(game.ReplicatedStorage.LocalFX).ServerRun("OrbExplode", {
        Pos = v6.Pos, 
        Radius = v10, 
        Color = v9, 
        Dur = v11
    });
    local v12 = nil;
    v12 = v8 and "Circle5" or "Circle4";
    require(game.ServerStorage.FlowerGoo).ApplyStamp(v12, v6.Pos - Vector3.new(0, 2, 0, 0));
end;
v0.Description = function(_) --[[ Line: 72 ]] --[[ Name: Description ]]
    return "";
end;
v0.Visuals = function(_) --[[ Line: 78 ]] --[[ Name: Visuals ]]
    -- upvalues: l_Texture_0 (copy), l_Color3_0 (copy)
    return script.BombColor.Value, l_Texture_0, l_Color3_0;
end;
return v0;