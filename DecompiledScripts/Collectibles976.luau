local v0 = {};
local _ = game:GetService("TweenService");
local v2 = {};
v0.GetPlayerCollectiblePositionsByTag = function(v3) --[[ Line: 12 ]] --[[ Name: GetPlayerCollectiblePositionsByTag ]]
    -- upvalues: v2 (copy)
    return v2[v3];
end;
local v4 = {};
local v5 = {
    "Validate", 
    "Effect", 
    "Description", 
    "Visuals", 
    "Sound"
};
local function v6() --[[ Line: 20 ]] --[[ Name: nilCall ]]
    return nil;
end;
local l_script_Children_0 = script:GetChildren();
for _, v9 in ipairs(l_script_Children_0) do
    if v9:IsA("ModuleScript") then
        local v10 = require(v9);
        v10.Name = v9.Name;
        for _, v12 in ipairs(v5) do
            if v10[v12] == nil then
                v10[v12] = v6;
            end;
        end;
        v4[v9.Name] = v10;
    end;
end;
v0.CategoryOf = function(v13) --[[ Line: 49 ]] --[[ Name: CategoryOf ]]
    -- upvalues: v4 (copy)
    if v13.Type then
        return v4[v13.Type];
    else
        for _, v15 in pairs(v4) do
            if v15.Validate(v13) then
                return v15;
            end;
        end;
        return nil;
    end;
end;
for _, v17 in ipairs(v5) do
    v0[v17] = function(v18, v19) --[[ Line: 65 ]]
        -- upvalues: v0 (copy), v17 (copy)
        local v20 = v0.CategoryOf(v18);
        if v20 == nil then
            return nil;
        else
            return v20[v17](v18, v19);
        end;
    end;
end;
local v21 = {};
local v22 = 0;
local function v25(v23) --[[ Line: 93 ]] --[[ Name: cTargets ]]
    local l_Targets_0 = v23.Targets;
    if not l_Targets_0 then
        if v23.Target then
            return {
                v23.Target
            };
        else
            l_Targets_0 = require(game.ServerStorage.PlayerTools).GetPlayers();
        end;
    end;
    return l_Targets_0;
end;
v0.GetTargets = function(v26) --[[ Line: 108 ]] --[[ Name: GetTargets ]]
    -- upvalues: v25 (copy)
    return (v25(v26));
end;
v0.GetVisuals = function(v27) --[[ Line: 113 ]] --[[ Name: GetVisuals ]]
    -- upvalues: v0 (copy)
    local v28 = v0.CategoryOf(v27);
    if v28 == nil then
        return nil;
    else
        return v28.Visuals(v27);
    end;
end;
v0.Make = function(v29) --[[ Line: 125 ]] --[[ Name: Make ]]
    -- upvalues: v0 (copy), v22 (ref), v25 (copy), v21 (ref)
    local v30 = v0.CategoryOf(v29);
    if v30 == nil then
        return nil;
    else
        local v31 = {
            IsActive = true, 
            ID = v22, 
            Def = v29, 
            Target = v29.Target, 
            Targets = v29.Targets, 
            Collected = false, 
            OnCollect = v29.OnCollect, 
            Start = tick(), 
            GetTargets = v25
        };
        v22 = v22 + 1;
        for v32, v33 in pairs(v29) do
            v31[v32] = v33;
        end;
        if not v31.Permanent then
            if not v31.Dur then
                v31.Dur = 10;
            end;
            v31.DespawnTime = tick() + v31.Dur;
        end;
        if v31.Item then
            if v31.Item.Category == "Eggs" then
                local v34 = require(game.ReplicatedStorage.EggTypes).Get(v31.Item.Type);
                if v34 then
                    local v35 = true;
                    if not v31.Tags then
                        v31.Tags = {};
                    else
                        for _, v37 in ipairs(v31.Tags) do
                            if v37 == v34.DisplayName then
                                v35 = false;
                                break;
                            end;
                        end;
                    end;
                    if v35 then
                        table.insert(v31.Tags, v34.DisplayName);
                    end;
                end;
            elseif v31.Item.Category == "Sticker" then
                if not v31.Tags then
                    v31.Tags = {};
                end;
                local v38 = true;
                for _, v40 in ipairs(v31.Tags) do
                    if v40 == "Sticker" then
                        v38 = false;
                        break;
                    end;
                end;
                if v38 then
                    table.insert(v31.Tags, "Sticker");
                end;
            end;
            if v31.Item.TreasureID ~= nil then
                v31.TreasureID = v31.Item.TreasureID;
            end;
            if v31.Item.Tags then
                if not v31.Tags then
                    v31.Tags = {};
                end;
                for _, v42 in ipairs(v31.Item.Tags) do
                    table.insert(v31.Tags, v42);
                end;
            end;
            if v31.Item.AlwaysCollect then
                v31.AlwaysCollect = true;
            end;
        end;
        local l_Color_0 = v29.Color;
        local l_Icon_0 = v29.Icon;
        local l_IconColor_0 = v29.IconColor;
        if l_Color_0 == nil or l_Icon_0 == nil or l_IconColor_0 == nil then
            local v46, v47, v48, v49, v50 = v30.Visuals(v29);
            if l_Color_0 == nil then
                l_Color_0 = v46;
            end;
            if l_Icon_0 == nil then
                l_Icon_0 = v47;
            end;
            if l_IconColor_0 == nil then
                l_IconColor_0 = v48;
            end;
            if v49 then
                v31.Glow = true;
            end;
            if v50 then
                v31.Sparkles = true;
            end;
        end;
        if l_Color_0 == nil then
            l_Color_0 = Color3.new(0, 0, 0);
        end;
        if l_Icon_0 == nil then
            l_Icon_0 = "rbxassetid://107187190";
        end;
        local v51 = {
            ID = v31.ID, 
            Pos = v31.Pos, 
            SpawnTime = tick(), 
            Dur = v31.Dur, 
            Color = l_Color_0, 
            Icon = l_Icon_0, 
            IconColor = l_IconColor_0, 
            Glow = v31.Glow or nil, 
            Sparkles = v31.Sparkles or nil, 
            SilentSpawn = v31.SilentSpawn or nil
        };
        if v31.Rainbow or v31.Item and v31.Item.Category == "Sticker" then
            v51.Rainbow = true;
        end;
        if v31.Item and v31.Item.Type == "GamesEventShine" then
            v51.Transparent = true;
        end;
        if v31.TreasureID then
            v51.TreasureID = v31.TreasureID;
        end;
        v31.SpawnParams = v51;
        local v52 = v25(v31);
        local v53 = require(game.ReplicatedStorage.Events);
        for _, v55 in ipairs(v52) do
            if v55.Parent then
                v53.ServerCall("CollectibleEvent", v55, "Spawn", v51);
            end;
        end;
        table.insert(v21, v31);
        return v31;
    end;
end;
v0.Destroy = function(v56, v57) --[[ Line: 310 ]] --[[ Name: Destroy ]]
    -- upvalues: v0 (copy), v25 (copy)
    if not v56.IsActive then
        return;
    else
        if v56.AlwaysCollect then
            print("DESTROYING an ALWAYS COLLECT collectible", v56);
        end;
        if v56.AlwaysCollect and not v56.Collected and (v56.Target or v56.Targets and #v56.Targets >= 1) then
            print("forcing player to collect ", v56);
            v0.Collect(v56, v25(v56)[1]);
            return;
        else
            v56.IsActive = false;
            local v58 = v25(v56);
            if not v57 then
                local v59 = require(game.ReplicatedStorage.Events);
                for _, v61 in ipairs(v58) do
                    if v61.Parent then
                        v59.ServerCall("CollectibleEvent", v61, "Destroy", v56.ID);
                    end;
                end;
            end;
            if v56.RespawnDelay then
                local l_Def_0 = v56.Def;
                spawn(function() --[[ Line: 341 ]]
                    -- upvalues: l_Def_0 (copy), v0 (ref)
                    wait(l_Def_0.RespawnDelay);
                    v0.Make(l_Def_0);
                end);
            end;
            return;
        end;
    end;
end;
v0.GetLastCollectedPositionByTag = function(v63, v64) --[[ Line: 353 ]] --[[ Name: GetLastCollectedPositionByTag ]]
    -- upvalues: v2 (copy)
    local v65 = v2[v63];
    if not v65 then
        return nil;
    else
        return v65[v64];
    end;
end;
v0.Collect = function(v66, v67) --[[ Line: 361 ]] --[[ Name: Collect ]]
    return require(game.ServerStorage.CollectiblesServer).Collect(v66, v67);
end;
v0.FetchForTarget = function(v68) --[[ Line: 370 ]] --[[ Name: FetchForTarget ]]
    -- upvalues: v21 (ref)
    local v69 = {};
    for _, v71 in ipairs(v21) do
        local l_Targets_1 = v71.Targets;
        if v71.Target == v68 or l_Targets_1 ~= nil and #l_Targets_1 == 1 and l_Targets_1[1] == v68 then
            table.insert(v69, v71);
        end;
    end;
    return v69;
end;
v0.GetActiveCollectibles = function() --[[ Line: 388 ]] --[[ Name: GetActiveCollectibles ]]
    -- upvalues: v21 (ref)
    return v21;
end;
v0.FetchValidForTarget = function(v73) --[[ Line: 395 ]] --[[ Name: FetchValidForTarget ]]
    -- upvalues: v21 (ref)
    local v74 = {};
    for _, v76 in ipairs(v21) do
        local l_Targets_2 = v76.Targets;
        local v78 = l_Targets_2 == nil;
        if not v78 then
            for _, v80 in ipairs(l_Targets_2) do
                if v80 == v73 then
                    v78 = true;
                    break;
                end;
            end;
        end;
        if v78 then
            table.insert(v74, v76);
        end;
    end;
    return v74;
end;
local function v100() --[[ Line: 428 ]] --[[ Name: privateUpdate ]]
    -- upvalues: v21 (ref), v25 (copy), v0 (copy)
    if #v21 <= 0 then
        return;
    else
        local v81 = {};
        local v82 = 0;
        local v83, v84 = require(game.ServerStorage.PlayerTools).GetPositions();
        local _ = tick();
        for _, v87 in ipairs(v21) do
            if v87.IsActive then
                local v88 = v25(v87);
                if v88 == nil then
                    v88 = v84;
                end;
                local v89 = false;
                local v90 = nil;
                local l_Pos_0 = v87.Pos;
                for _, v93 in ipairs(v88) do
                    local v94 = v83[v93];
                    if v94 then
                        v89 = true;
                        local v95 = v94 - l_Pos_0;
                        if v95:Dot(v95) < 25 then
                            if not v90 then
                                v90 = {
                                    v93
                                };
                            else
                                table.insert(v90, v93);
                            end;
                        end;
                    end;
                end;
                if v90 then
                    local v96 = nil;
                    v96 = if #v90 > 1 then v90[math.random(#v90)] else v90[1];
                    local v97 = v83[v96];
                    local v98 = false;
                    if v97 then
                        v98 = require(game.ServerStorage.CollectiblesServer).RegisterCollect(v96, v97, nil, v87);
                    end;
                    if v98 then
                        v0.Collect(v87, v96);
                    end;
                end;
                if not v87.Collected then
                    if not v89 and not v87.Permanent then
                        v0.Destroy(v87);
                    else
                        local v99 = true;
                        if not v87.Permanent and tick() - v87.Start >= v87.Dur then
                            v0.Destroy(v87, true);
                            v99 = false;
                        end;
                        if v99 then
                            v82 = v82 + 1;
                            v81[v82] = v87;
                        end;
                    end;
                end;
            end;
        end;
        v21 = v81;
        return;
    end;
end;
v0.Update = function() --[[ Line: 540 ]] --[[ Name: Update ]]
    -- upvalues: v100 (copy)
    local l_status_0, l_result_0 = pcall(v100);
    if not l_status_0 then
        warn(l_result_0);
    end;
end;
v0.InitPlayer = function(v103) --[[ Line: 558 ]] --[[ Name: InitPlayer ]]
    -- upvalues: v2 (copy)
    v2[v103] = {};
end;
v0.InitModelsForPlayer = function(v104) --[[ Line: 566 ]] --[[ Name: InitModelsForPlayer ]]
    -- upvalues: v21 (ref)
    task.spawn(function() --[[ Line: 570 ]]
        -- upvalues: v104 (copy), v21 (ref)
        if not require(game.ServerStorage.PlayerTools).IsActive(v104) then
            return;
        else
            local v105 = require(game.ReplicatedStorage.Events);
            for _, v107 in ipairs(v21) do
                if v107.Targets == nil or #v107.Targets == 1 and v107.Targets[1] == v104 then
                    v105.ServerCall("CollectibleEvent", v104, "Spawn", v107.SpawnParams);
                end;
            end;
            return;
        end;
    end);
end;
v0.RemovePlayer = function(v108) --[[ Line: 602 ]] --[[ Name: RemovePlayer ]]
    -- upvalues: v0 (copy), v2 (copy)
    local v109 = v0.FetchForTarget(v108);
    if #v109 > 0 then
        for _, v111 in ipairs(v109) do
            if v111.AlwaysCollect then
                v0.Collect(v111, v108);
            end;
        end;
    end;
    v2[v108] = nil;
end;
v0.DestroyBeeAbilitiesForPlayer = function(v112) --[[ Line: 623 ]] --[[ Name: DestroyBeeAbilitiesForPlayer ]]
    -- upvalues: v0 (copy)
    local v113 = v0.FetchForTarget(v112);
    if #v113 > 0 then
        for _, v115 in ipairs(v113) do
            if v115.FromBeeAbility then
                v0.Destroy(v115);
            end;
        end;
    end;
end;
return v0;