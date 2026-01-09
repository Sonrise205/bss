local v0 = {};
local v1 = require(game.ReplicatedStorage.Buffs);
v0.Validate = function(v2) --[[ Line: 8 ]] --[[ Name: Validate ]]
    -- upvalues: v1 (copy)
    local l_Buff_0 = v2.Buff;
    if not l_Buff_0 then
        return false;
    else
        return v1.Exists(l_Buff_0);
    end;
end;
v0.Effect = function(v4, v5) --[[ Line: 18 ]] --[[ Name: Effect ]]
    -- upvalues: v1 (copy)
    v1.Apply(v4.Buff, v5.Player);
end;
v0.Description = function(_) --[[ Line: 28 ]] --[[ Name: Description ]]
    return "";
end;
v0.Visuals = function(v7) --[[ Line: 33 ]] --[[ Name: Visuals ]]
    -- upvalues: v1 (copy)
    local v8 = v1.Get(v7.Buff);
    if v8 == nil then
        return Color3.new(0, 0, 0), nil;
    else
        return v8.Color, v8.Icon, v8.IconColor, v8.Glow;
    end;
end;
v0.Sound = function(v9, v10) --[[ Line: 43 ]] --[[ Name: Sound ]]
    -- upvalues: v1 (copy)
    local v11 = v1.Get(v9.Buff);
    local v12 = v11.SoundId or "rbxassetid://1169806635";
    local v13 = v11.SoundVolume or 0.7;
    if v11.Stack ~= "Combo" or v11.ConstantSoundSpeed or v11.MaxCombo == nil then
        return v12, v11.SoundPlaybackSpeed, v13;
    else
        local v14 = require(game.ReplicatedStorage.StatModifiers).Find(v11.Mods[1], v10.Stats, true);
        if v14 == nil or v14.Combo == nil or v14.Combo == 1 then
            return v12, v11.SoundPlaybackSpeed, v13;
        else
            local v15 = nil;
            v15 = if v11.SoundPlaybackSpeed then v11.SoundPlaybackSpeed else 1;
            return v12, v15 + v14.Combo / v11.MaxCombo * 0.5 * v15, v13;
        end;
    end;
end;
return v0;