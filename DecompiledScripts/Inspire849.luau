local _ = game:GetService("TweenService");
local v1 = {};
local l_Icon_0 = script:WaitForChild("Icon");
local l_Texture_0 = l_Icon_0.Texture;
local l_Color3_0 = l_Icon_0.Color3;
v1.Validate = function(v5) --[[ Line: 11 ]] --[[ Name: Validate ]]
    return v5.Type == "Inspire";
end;
v1.Sound = function(_) --[[ Line: 17 ]] --[[ Name: Sound ]]
    return script.Sound:Clone();
end;
local _ = function(_, _) --[[ Line: 25 ]] --[[ Name: trigger ]]

end;
local _ = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local _ = CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
local _ = {
    Rotation = Vector3.new(0, 360, 0, 0)
};
local _ = TweenInfo.new(3, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false);
local _ = TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
local _ = TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false);
local function v22(v16, v17) --[[ Line: 50 ]] --[[ Name: spawnStar ]]
    local v18 = require(game.ReplicatedStorage.StatModifiers);
    local v19 = require(game.ReplicatedStorage.Buffs).Get("Inspire");
    local v20 = v18.Find(v19.Mods[1], v17, true);
    local v21 = nil;
    v21 = if v20 then if v20.Combo then v20.Combo else 1 else 0;
    require(game.ReplicatedStorage.LocalFX).ServerRun("InspireStar", {
        Pos = v16, 
        Combo = v21 or 1
    });
end;
v1.Effect = function(v23, v24) --[[ Line: 98 ]] --[[ Name: Effect ]]
    -- upvalues: v22 (copy)
    v22(v23.Pos, v24.Stats);
    require(game.ReplicatedStorage.Buffs).Apply("Inspire", v24.Player);
end;
v1.Description = function(_) --[[ Line: 115 ]] --[[ Name: Description ]]
    return "";
end;
v1.Visuals = function(_) --[[ Line: 121 ]] --[[ Name: Visuals ]]
    -- upvalues: l_Texture_0 (copy), l_Color3_0 (copy)
    return script.BombColor.Value, l_Texture_0, l_Color3_0;
end;
return v1;