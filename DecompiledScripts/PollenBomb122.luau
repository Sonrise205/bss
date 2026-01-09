local v0 = {};
local l_Texture_0 = script:WaitForChild("Icon").Texture;
local l_Texture_1 = script:WaitForChild("IconPlus").Texture;
local _ = script:WaitForChild("Orb");
local v4 = {
    Buzz = Color3.fromRGB(255, 255, 255), 
    Red = Color3.fromRGB(240, 80, 80), 
    Blue = Color3.fromRGB(80, 80, 240)
};
v0.Validate = function(v5) --[[ Line: 20 ]] --[[ Name: Validate ]]
    return v5.Bomb ~= nil;
end;
v0.Sound = function(v6) --[[ Line: 26 ]] --[[ Name: Sound ]]
    local l_Bomb_0 = v6.Bomb;
    local l_Sound_0 = Instance.new("Sound");
    l_Sound_0.SoundId = script.Sound.SoundId;
    l_Sound_0.Volume = 1;
    if l_Bomb_0.Plus then
        l_Sound_0.PlaybackSpeed = 1;
        return l_Sound_0;
    else
        l_Sound_0.PlaybackSpeed = 1.5;
        return l_Sound_0;
    end;
end;
local v9 = {
    Buzz = "BPZ", 
    Red = "BPR", 
    Blue = "BPB"
};
v0.Effect = function(v10, v11) --[[ Line: 51 ]] --[[ Name: Effect ]]
    -- upvalues: v9 (copy), v4 (copy)
    local v12 = require(game.ServerStorage.CollectorActions);
    local l_Bomb_1 = v10.Bomb;
    local v14 = nil;
    if not l_Bomb_1 or not l_Bomb_1.Powers then
        v14 = {
            Red = 1, 
            White = 1, 
            Blue = 1
        };
    else
        v14 = {};
        for v15, v16 in pairs(l_Bomb_1.Powers) do
            v14[v15] = v16;
        end;
    end;
    local v17 = require(game.ServerStorage.StatModManager);
    local v18 = v17.Get(v11.Player, "BombPower");
    if v18 then
        for v19, v20 in pairs(v14) do
            v14[v19] = math.floor(v20 * v18 + 0.5);
        end;
    end;
    if l_Bomb_1.Color ~= "Buzz" then
        local v21 = v17.Get(v11.Player, "BombColorSync", {
            Color = l_Bomb_1.Color
        });
        if v21 and v21 > 0 then
            v14.White = v14[l_Bomb_1.Color];
            local v22 = nil;
            v22 = l_Bomb_1.Color == "Red" and "Blue" or "Red";
            local v23 = v17.Get(v11.Player, "BombColorSync", {
                Color = v22
            });
            if v23 and v23 > 0 then
                v14[v22] = v14[l_Bomb_1.Color];
            end;
        end;
    end;
    local v24 = nil;
    v24 = if l_Bomb_1 and l_Bomb_1.Stamp then l_Bomb_1.Stamp else "Square3";
    local v25 = l_Bomb_1.Color .. " Bomb";
    if l_Bomb_1.Plus then
        v25 = v25 .. "+";
    end;
    local v26 = {
        "Bomb", 
        l_Bomb_1.Color .. " Bomb"
    };
    if l_Bomb_1.Color ~= "Buzz" then
        table.insert(v26, l_Bomb_1.Color .. " Ability");
    end;
    local v27 = nil;
    local l_Bee_0 = v10.Bee;
    local v29 = nil;
    local l_DupedAbility_0 = v10.DupedAbility;
    if l_Bee_0 and l_Bee_0.File then
        l_DupedAbility_0 = l_DupedAbility_0 or l_Bee_0.Duped;
        v29 = l_Bee_0.File;
        v27 = 1 + 0.1 * (l_Bee_0.File.Lvl - 1);
        local v31 = require(game.ReplicatedStorage.BeeStats);
        v27 = v31._ApplyBeequipMul(l_Bee_0.File, v27, "BP");
        if l_Bomb_1.Color then
            local v32 = v9[l_Bomb_1.Color];
            v27 = v31._ApplyBeequipMul(l_Bee_0.File, v27, v32);
        end;
        v27 = {
            Red = v27, 
            White = v27, 
            Blue = v27
        };
        table.insert(v26, "Bee Ability");
        local v33 = v31.GetTypeDef(l_Bee_0);
        if v33 and v33.Rarity == "Event" then
            table.insert(v26, "Event Bee Ability");
        end;
        if v33 then
            local v34 = require(game.ReplicatedStorage.BeeStats).GetTags(v29);
            for _, v36 in ipairs(v34) do
                table.insert(v26, v36);
            end;
            table.insert(v26, v33.ColorTag .. " Bee Ability");
        end;
    end;
    if l_DupedAbility_0 then
        table.insert(v26, "Duped Ability");
    end;
    local _, v38 = v12.StampCollect(v11.Player, v10.Pos - Vector3.new(0, 2, 0, 0), v24, v14, Vector3.new(0, 8, 0, 0), nil, v25, v27, nil, nil, nil, v26, nil, nil, nil, v29);
    if v38 and v38[1].Zone.PollenHaze then
        for _, v40 in ipairs(v38) do
            v40:Pollinate(0.8);
        end;
    end;
    local v41 = nil;
    local v42 = nil;
    if l_Bomb_1.Plus then
        v41 = 18;
        v42 = 0.9;
    else
        v41 = 13;
        v42 = 0.8;
    end;
    local v43 = v4[l_Bomb_1.Color] or Color3.fromRGB(0, 255, 0);
    require(game.ReplicatedStorage.LocalFX).ServerRun("OrbExplode", {
        Pos = v10.Pos, 
        Color = v43, 
        Radius = v41, 
        Dur = v42
    });
    require(game.ReplicatedStorage.Buffs).Apply("Bomb Combo", v11.Player);
end;
v0.Description = function(_) --[[ Line: 280 ]] --[[ Name: Description ]]
    return "";
end;
v0.Visuals = function(v45) --[[ Line: 286 ]] --[[ Name: Visuals ]]
    -- upvalues: l_Texture_0 (copy), l_Texture_1 (copy)
    local l_Bomb_2 = v45.Bomb;
    local l_Value_0 = script.BombColor.Value;
    local v48 = Color3.fromRGB(250, 250, 250);
    local l_l_Texture_0_0 = l_Texture_0;
    if l_Bomb_2 then
        local l_Powers_0 = l_Bomb_2.Powers;
        if l_Bomb_2.Plus then
            l_l_Texture_0_0 = l_Texture_1;
            l_Value_0 = script.BombPlusColor.Value;
        end;
        if l_Powers_0 then
            local l_White_0 = l_Powers_0.White;
            local l_Red_0 = l_Powers_0.Red;
            local l_Blue_0 = l_Powers_0.Blue;
            if l_Blue_0 < l_Red_0 and l_White_0 < l_Red_0 then
                v48 = Color3.fromRGB(248, 73, 40);
            elseif l_White_0 < l_Blue_0 then
                v48 = Color3.fromRGB(70, 126, 251);
            end;
        end;
    end;
    return l_Value_0, l_l_Texture_0_0, v48;
end;
return v0;