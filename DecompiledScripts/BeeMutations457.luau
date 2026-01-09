local v0 = {};
local v1 = {
    ConvRateMul = {
        DisplayName = "Convert Amount", 
        Group = "Convert Rate", 
        BaseChance = 1, 
        Color = script.ColorConversion.Value, 
        StatName = "ConversionRateMultiplier", 
        Op = "Mul", 
        Interval = 0.01, 
        MinValue = {
            1.1, 
            1.1
        }, 
        MaxValue = {
            1.15, 
            1.3
        }
    }, 
    ConvRateAdd = {
        DisplayName = "Convert Amount", 
        Group = "Convert Rate", 
        BaseChance = 0.5, 
        Color = script.ColorConversion.Value, 
        StatName = "BaseConversionRate", 
        Op = "Add", 
        Interval = 1, 
        MinValue = {
            20, 
            20
        }, 
        MaxValue = {
            40, 
            80
        }
    }, 
    AttackMul = {
        DisplayName = "Attack", 
        Group = "Attack", 
        BaseChance = 1, 
        Color = script.ColorAttack.Value, 
        StatName = "AttackPowerMul", 
        Op = "Mul", 
        Interval = 0.01, 
        MinValue = {
            1.05, 
            1.05
        }, 
        MaxValue = {
            1.1, 
            1.2
        }
    }, 
    AttackAdd = {
        DisplayName = "Attack", 
        Group = "Attack", 
        BaseChance = 0.25, 
        Color = script.ColorAttack.Value, 
        StatName = "AttackPowerAdd", 
        Op = "Add", 
        Interval = 1, 
        MinValue = {
            1, 
            1
        }, 
        MaxValue = {
            1, 
            2
        }
    }, 
    GatherMul = {
        DisplayName = "Gather Amount", 
        Group = "Gather Amount", 
        BaseChance = 1, 
        Color = script.ColorGather.Value, 
        StatName = "GatherAmountMul", 
        Op = "Mul", 
        Interval = 0.01, 
        MinValue = {
            1.1, 
            1.1
        }, 
        MaxValue = {
            1.2, 
            1.3
        }
    }, 
    GatherAdd = {
        DisplayName = "Gather Amount", 
        Group = "Gather Amount", 
        BaseChance = 0.5, 
        Color = script.ColorGather.Value, 
        StatName = "GatherAmountAdd", 
        Op = "Add", 
        Interval = 1, 
        MinValue = {
            2, 
            2
        }, 
        MaxValue = {
            6, 
            10
        }
    }, 
    Energy = {
        DisplayName = "Energy", 
        Group = "Energy", 
        BaseChance = 1, 
        Color = script.ColorEnergy.Value, 
        StatName = "MaxEnergy", 
        Op = "Mul", 
        Interval = 0.01, 
        MinValue = {
            1.1, 
            1.1
        }, 
        MaxValue = {
            1.3, 
            1.4
        }
    }, 
    InstantConversion = {
        DisplayName = "Instant Conversion", 
        Group = "Instant Conversion", 
        BaseChance = 0.25, 
        Color = script.ColorInstantConversion.Value, 
        StatName = "InstantConversion", 
        Op = "Add", 
        Interval = 0.01, 
        MinValue = {
            0.08, 
            0.08
        }, 
        MaxValue = {
            0.14, 
            0.2
        }
    }, 
    Movespeed = {
        DisplayName = "Movespeed", 
        Group = "Movespeed", 
        BaseChance = 0.1, 
        Color = script.ColorMovespeed.Value, 
        StatName = "Movespeed", 
        Op = "Add", 
        Interval = 1, 
        MinValue = {
            2, 
            2
        }, 
        MaxValue = {
            4, 
            6
        }
    }, 
    CriticalChance = {
        DisplayName = "Critical Chance", 
        Group = "Critical Chance", 
        BaseChance = 0.1, 
        Color = script.ColorCriticalChance.Value, 
        StatName = "CriticalChance", 
        Op = "Add", 
        Interval = 0.01, 
        MinValue = {
            0.01, 
            0.01
        }, 
        MaxValue = {
            0.01, 
            0.03
        }
    }, 
    AbilityRate = {
        DisplayName = "Ability Rate", 
        Group = "Ability Rate", 
        BaseChance = 0.1, 
        Color = script.ColorAbilityRate.Value, 
        StatName = "AbilityRate", 
        Op = "Mul", 
        Interval = 0.01, 
        MinValue = {
            1.01, 
            1.01
        }, 
        MaxValue = {
            1.02, 
            1.05
        }
    }
};
v0.GetMutationDef = function(v2) --[[ Line: 163 ]] --[[ Name: GetMutationDef ]]
    -- upvalues: v1 (copy)
    return v1[v2];
end;
v0.GetMutationTypes = function() --[[ Line: 169 ]] --[[ Name: GetMutationTypes ]]
    -- upvalues: v1 (copy)
    return v1;
end;
local v3 = {};
for v4, v5 in pairs(v1) do
    v5.Name = v4;
    if v5.StatName then
        local v6 = v3[v5.StatName];
        if not v6 then
            v6 = {};
            v3[v5.StatName] = v6;
        end;
        table.insert(v6, v5);
    end;
end;
v0.GetType = function(v7) --[[ Line: 204 ]] --[[ Name: GetType ]]
    -- upvalues: v1 (copy)
    return v1[v7];
end;
v0.HasMutation = function(v8) --[[ Line: 214 ]] --[[ Name: HasMutation ]]
    if not v8.Mutas then
        return false;
    else
        for _, _ in pairs(v8.Mutas) do
            return true;
        end;
        return false;
    end;
end;
v0.GetMutations = function(v11) --[[ Line: 227 ]] --[[ Name: GetMutations ]]
    return v11.Mutas;
end;
v0.Get = function(v12, v13) --[[ Line: 236 ]] --[[ Name: Get ]]
    if not v12.Mutas then
        return nil;
    else
        return v12.Mutas[v13];
    end;
end;
v0.Set = function(v14, v15, v16) --[[ Line: 245 ]] --[[ Name: Set ]]
    if not v14.Mutas then
        v14.Mutas = {};
    end;
    v14.Mutas[v15] = v16;
end;
v0.CalculateStat = function(v17, v18, v19) --[[ Line: 256 ]] --[[ Name: CalculateStat ]]
    -- upvalues: v0 (copy), v3 (copy)
    local v20 = v0.GetMutations(v17);
    if not v20 then
        return v18;
    else
        local v21 = v3[v19];
        if not v21 then
            return v18;
        else
            if not v18 then
                v18 = 0;
            end;
            local l_v18_0 = v18;
            for _, v24 in ipairs(v21) do
                local v25 = v20[v24.Name];
                if v25 then
                    local l_Op_0 = v24.Op;
                    if l_Op_0 == "Add" then
                        l_v18_0 = l_v18_0 + v25;
                    elseif l_Op_0 == "Mul" then
                        l_v18_0 = l_v18_0 * v25;
                    else
                        error("invalid bee mutation operator " .. l_Op_0 .. " for stat " .. v19 .. " in mutaType " .. v24.Name);
                    end;
                end;
            end;
            return l_v18_0;
        end;
    end;
end;
v0.Description = function(v27, v28) --[[ Line: 319 ]] --[[ Name: Description ]]
    -- upvalues: v1 (copy)
    local v29 = v1[v27];
    if not v29 then
        return nil;
    elseif v29.Description then
        return v29.Description(v28);
    else
        local _ = nil;
        return (if v29.Op == "Mul" then "+" .. math.floor((v28 - 1) * 100 + 0.5) .. "%" else if v29.Op == "Add" then if v29.Interval < 0.1 then "+" .. math.floor(v28 * 100 + 0.5) .. "%" else "+" .. v28 else "error ") .. " " .. v29.DisplayName;
    end;
end;
v0.PretestMutation = function(v31) --[[ Line: 358 ]] --[[ Name: PretestMutation ]]
    if (v31 or 0) < math.random() then
        return false;
    else
        return true;
    end;
end;
v0.AttemptMutation = function(v32, v33) --[[ Line: 375 ]] --[[ Name: AttemptMutation ]]
    -- upvalues: v1 (copy), v0 (copy)
    if (v33 or 0) < math.random() then
        return false;
    else
        local v34 = 0;
        for _, v36 in pairs(v1) do
            v34 = v34 + (v36.BaseChance or 1);
        end;
        if v34 <= 0 then
            return false;
        else
            local v37 = math.random() * v34;
            local v38 = nil;
            for _, v40 in pairs(v1) do
                v37 = v37 - (v40.BaseChance or 1);
                if v37 <= 0 then
                    v38 = v40;
                    break;
                end;
            end;
            if not v38 then
                return false;
            else
                local l_MaxLevel_0 = require(game.ReplicatedStorage.BeeStats).MaxLevel;
                local v42 = ((v32.Lvl or 1) - 1) / (l_MaxLevel_0 - 1);
                local v43 = v38.MinValue[1] + (v38.MinValue[2] - v38.MinValue[1]) * v42;
                local v44 = v38.MaxValue[1] + (v38.MaxValue[2] - v38.MaxValue[1]) * v42;
                local v45 = math.floor(require(game.ReplicatedStorage.RandomBias)(v43, v44, v43, 0.5) / v38.Interval + 0.5) * v38.Interval;
                v32.Mutas = {};
                v0.Set(v32, v38.Name, v45);
                return true, v0.Description(v38.Name, v45);
            end;
        end;
    end;
end;
return v0;