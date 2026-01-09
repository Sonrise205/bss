local v0 = {};
local _ = require(game.ReplicatedStorage.BeeStats);
local v2 = require(game.ReplicatedStorage.BeeTypes);
local function v15(v3, v4, v5) --[[ Line: 15 ]] --[[ Name: addMod ]]
    local v6 = nil;
    for _, v8 in ipairs(v3) do
        if v4.Type == v8.Type and v4.Op == v8.Op then
            if v4.Params and v8.Params then
                local v9 = true;
                for v10, v11 in pairs(v4.Params) do
                    if v8.Params[v10] ~= v11 then
                        v9 = false;
                        break;
                    end;
                end;
                if v9 then
                    v6 = v8;
                    break;
                end;
            elseif not v4.Params and not v8.Params then
                v6 = v8;
                break;
            end;
        end;
    end;
    if v6 then
        if v6.Op == "Add" then
            v6.Value = v6.Value + v4.Value;
            return;
        else
            if v6.Op == "Mul" then
                v6.Value = v6.Value + (v4.Value - 1);
            end;
            return;
        end;
    else
        local v12 = {
            Transient = true, 
            Src = v5
        };
        for v13, v14 in pairs(v4) do
            v12[v13] = v14;
        end;
        table.insert(v3, v12);
        return;
    end;
end;
v0.GetModifiers = function(v16, v17) --[[ Line: 79 ]] --[[ Name: GetModifiers ]]
    -- upvalues: v2 (copy), v15 (copy)
    local l_Honeycomb_0 = v16.Honeycomb;
    if not l_Honeycomb_0 then
        return {};
    else
        local v19 = {};
        local v20 = require(game.ReplicatedStorage.HoneycombFileTools).GetGiftedMap(l_Honeycomb_0, v17);
        for v21, _ in pairs(v20) do
            local l_v2_Stat_0 = v2:GetStat(v21, "GiftedPerk");
            if l_v2_Stat_0 then
                if not l_v2_Stat_0.Type then
                    print("bee " .. v21 .. " has a faulty gifted bonus");
                end;
                v15(v19, l_v2_Stat_0, "Bees");
            else
                local l_v2_Stat_1 = v2:GetStat(v21, "GiftedPerks");
                if l_v2_Stat_1 then
                    for _, v26 in ipairs(l_v2_Stat_1) do
                        if not v26 or not v26.Type then
                            print("bee " .. v21 .. " has a faulty gifted bonus");
                        end;
                        v15(v19, v26, "Bees");
                    end;
                end;
            end;
        end;
        local v27 = require(game.ServerStorage.DigitalBeeUtils).GetGlitchedDriveEnhancementHiveBonus(v16);
        if v27 then
            v15(v19, v27, "Bees");
        end;
        return v19;
    end;
end;
v0.Update = function(v28, v29) --[[ Line: 152 ]] --[[ Name: Update ]]
    -- upvalues: v0 (copy)
    local v30 = require(game.ServerStorage.PlayerStatManager).GetStats(v28);
    if not v30 then
        return;
    else
        local v31 = require(game.ServerStorage.StatModManager);
        v31.FlagForRemovalBySource(v28, "Bees");
        v31.UpdatePlayer(v28);
        local v32 = v0.GetModifiers(v30, v29);
        for _, v34 in ipairs(v32) do
            v31.Apply(v28, v34);
        end;
        return;
    end;
end;
return v0;