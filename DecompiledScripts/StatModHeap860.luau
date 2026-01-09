local v0 = {};
v0.__index = v0;
v0.new = function(v1) --[[ Line: 11 ]] --[[ Name: new ]]
    -- upvalues: v0 (copy)
    if not v1 then
        v1 = {};
    end;
    local v2 = {
        IsTransient = v1.IsTransient or v1.Transient, 
        Src = v1.Src or v1.Source, 
        Dur = v1.Dur, 
        BuffName = v1.BuffName, 
        SortOnAdd = v1.SortOnAdd, 
        ModSortFunction = nil, 
        Modifiers = {}
    };
    setmetatable(v2, v0);
    return v2;
end;
local function v13(v3, v4) --[[ Line: 28 ]] --[[ Name: checkMatch ]]
    if v3.Type ~= v4.Type then
        return false;
    elseif v3.Op ~= v4.Op then
        return false;
    else
        local v5 = v3.Params ~= nil;
        local v6 = v4.Params ~= nil;
        if v5 ~= v6 then
            return false;
        elseif not v5 and not v6 then
            return true;
        else
            local v7 = 0;
            for v8, v9 in pairs(v3.Params) do
                v7 = v7 + 1;
                if v4.Params[v8] ~= v9 then
                    return false;
                end;
            end;
            local v10 = 0;
            for _, _ in pairs(v4.Params) do
                v10 = v10 + 1;
            end;
            return v10 == v7;
        end;
    end;
end;
v0.GetExistingModifier = function(v14, v15) --[[ Line: 52 ]] --[[ Name: GetExistingModifier ]]
    -- upvalues: v13 (copy)
    for _, v17 in ipairs(v14.Modifiers) do
        if v13(v15, v17) then
            return v17;
        end;
    end;
    return nil;
end;
v0.Add = function(v18, v19, v20) --[[ Line: 61 ]] --[[ Name: Add ]]
    if v19.Type == nil then
        for _, v22 in pairs(v19) do
            v18:Add(v22);
        end;
        return;
    else
        local l_v18_ExistingModifier_0 = v18:GetExistingModifier(v19);
        if l_v18_ExistingModifier_0 then
            if l_v18_ExistingModifier_0.Op == "Add" then
                l_v18_ExistingModifier_0.Value = l_v18_ExistingModifier_0.Value + v19.Value;
                return;
            else
                if l_v18_ExistingModifier_0.Op == "Mul" then
                    l_v18_ExistingModifier_0.Value = l_v18_ExistingModifier_0.Value + (v19.Value - 1);
                end;
                return;
            end;
        else
            local v24 = {
                Transient = v18.IsTransient, 
                Src = v20 or v18.Src
            };
            for v25, v26 in pairs(v19) do
                v24[v25] = v26;
            end;
            table.insert(v18.Modifiers, v24);
            return;
        end;
    end;
end;
v0.CloneModifiers = function(v27) --[[ Line: 97 ]] --[[ Name: CloneModifiers ]]
    local v28 = table.create(#v27.Modifiers);
    local v29 = os.time();
    for v30, v31 in ipairs(v27.Modifiers) do
        local v32 = {};
        for v33, v34 in pairs(v31) do
            v32[v33] = v34;
        end;
        v32.Start = v29;
        v32.Dur = v27.Dur;
        v32.Transient = v27.IsTransient;
        v32.Src = v27.Src;
        v28[v30] = v32;
    end;
    return v28;
end;
v0.RemoveFromPlayer = function(v35, v36) --[[ Line: 115 ]] --[[ Name: RemoveFromPlayer ]]
    if not require(game.ServerStorage.PlayerTools).GetStats(v36) then
        return false;
    elseif not v35.Src then
        return false;
    else
        local v37 = require(game.ServerStorage.StatModManager);
        v37.FlagForRemovalBySource(v36, v35.Src);
        v37.UpdatePlayer(v36);
        return true;
    end;
end;
v0.ApplyToPlayer = function(v38, v39) --[[ Line: 129 ]] --[[ Name: ApplyToPlayer ]]
    if not require(game.ServerStorage.PlayerTools).GetStats(v39) then
        return;
    else
        v38:RemoveFromPlayer(v39);
        local v40 = require(game.ServerStorage.StatModManager);
        local v41 = v38:CloneModifiers();
        for _, v43 in ipairs(v41) do
            v40.Apply(v39, v43);
        end;
        return;
    end;
end;
v0.ApplyAsBuff = function(v44, v45, v46, v47) --[[ Line: 146 ]] --[[ Name: ApplyAsBuff ]]
    print("apply as BUFF");
    if not require(game.ServerStorage.PlayerTools).GetStats(v45) then
        return;
    else
        local v48 = v46 or v44.BuffName;
        local v49 = require(game.ReplicatedStorage.Buffs);
        v49.RemoveByName(v48, v45, nil, true);
        print("remove buff by name", v48);
        v44:SortModifiers();
        local v50 = v44:CloneModifiers();
        local _ = v49.Get(v48);
        if v47 then
            v50[1].VisualCombo = v47;
        end;
        print("applying buff with mods[1]", v50[1]);
        v49.Apply(v48, v45, v50);
        return;
    end;
end;
v0.SortModifiers = function(v52) --[[ Line: 182 ]] --[[ Name: SortModifiers ]]
    -- upvalues: v0 (copy)
    local v53 = v52.ModSortFunction or v0.StandardModSort;
    table.sort(v52.Modifiers, v53);
end;
v0.GetDesc = function(v54) --[[ Line: 193 ]] --[[ Name: GetDesc ]]
    -- upvalues: v0 (copy)
    local v55 = require(game.ReplicatedStorage.StatModifiers);
    local v56 = {};
    local v57 = {};
    for _, v59 in pairs(v54.Modifiers) do
        local v60, v61 = v55.Description(v59, nil, 10000);
        v56[v59] = {
            Desc = v60, 
            IsNegative = v61
        };
        table.insert(v57, v59);
    end;
    if not v54.SortOnAdd then
        local v62 = v54.ModSortFunction or v0.StandardModSort;
        table.sort(v57, v62);
    end;
    local v63 = "";
    for v64, v65 in ipairs(v57) do
        local v66 = v56[v65];
        if v66 then
            if not v66.Desc or v66.Desc == "nil" then
                print("NO desc ", v65);
            end;
            v63 = v63 .. v66.Desc;
            if v64 < #v57 then
                v63 = v63 .. "\n";
            end;
        end;
    end;
    return v63;
end;
local v67 = {
    ContainerSpace = 1, 
    BaseProductionRate = 3, 
    ConversionAtHive = 3.1, 
    ContainerSpaceMultiplier = 4, 
    PollenBonus = 6, 
    PollenValue = 8.5, 
    HoneyAtHive = 9, 
    CriticalChance = 9.1, 
    SuperCritChance = 9.2, 
    CriticalPower = 9.3, 
    SuperCritPower = 9.4, 
    HoneyFromTokens = 15, 
    AbilityTokenLifespan = 18, 
    BeeAttackMultiplier = 24, 
    BeeMovespeedMultiplier = 21, 
    DodgeChance = 27
};
local v68 = {
    ["Bee Gather"] = 1, 
    Tool = 1.01, 
    ["Movement Collection"] = 1.05, 
    Bomb = 1.06, 
    ["Buzz Bomb"] = 1.07, 
    ["Red Bomb"] = 1.08, 
    ["Blue Bomb"] = 1.09, 
    ["Bee Ability"] = 1.1, 
    ["Duped Ability"] = 1.15, 
    ["Event Bee Ability"] = 1.2, 
    ["Colorless Bee Ability"] = 1.3, 
    ["Red Bee Ability"] = 1.4, 
    ["Blue Bee Ability"] = 1.5, 
    ["Mark Ability"] = 1.6, 
    Flame = 1.7, 
    Bubble = 1.8, 
    Scratch = 1.82, 
    Tornado = 1.84, 
    Fetch = 1.86
};
local function v71(v69) --[[ Line: 275 ]] --[[ Name: paramsToSubPriority ]]
    -- upvalues: v68 (copy)
    local l_Params_0 = v69.Params;
    if not l_Params_0 then
        return 0;
    elseif l_Params_0.Color then
        return ({
            White = 0.1, 
            Red = 0.2, 
            Blue = 0.3
        })[l_Params_0.Color] or 0.99;
    elseif l_Params_0.Tag then
        return 1 + (v68[l_Params_0.Tag] or 0.99);
    elseif l_Params_0.Zone then
        return nil;
    else
        return 2;
    end;
end;
v0.StandardModSort = function(v72, v73) --[[ Line: 301 ]] --[[ Name: StandardModSort ]]
    -- upvalues: v67 (copy), v71 (copy)
    local v74 = v67[v72.Type] or 1000;
    local v75 = v67[v73.Type] or 1000;
    if v74 ~= v75 then
        return v74 < v75;
    elseif v72.Type == "PollenBonus" or v72.Type == "ContainerSpaceMultiplier" then
        local v76 = v71(v72);
        local v77 = v71(v73);
        if v76 == nil and v77 == nil then
            return v72.Params.Zone < v73.Params.Zone;
        else
            return (v76 or 1000) < (v77 or 1000);
        end;
    else
        return tostring(v72) < tostring(v73);
    end;
end;
return v0;