local v0 = {};
local v1 = require(script.BeeMutations);
local v2 = {
    0, 
    10, 
    50, 
    250, 
    1000, 
    5000, 
    20000, 
    80000, 
    350000, 
    800000, 
    2000000, 
    4000000, 
    8000000, 
    15000000, 
    30000000, 
    150000000, 
    600000000, 
    2500000000, 
    10000000000, 
    25000000000, 
    500000000000, 
    5000000000000, 
    100000000000000, 
    1000000000000000, 
    1.0E16
};
v0.LvlToTotalBond = function(v3) --[[ Line: 147 ]] --[[ Name: LvlToTotalBond ]]
    -- upvalues: v2 (copy)
    return v2[v3];
end;
v0.MaxLevel = #v2;
v0.LevelBondReqs = v2;
v0.New = function(v4) --[[ Line: 157 ]] --[[ Name: New ]]
    local v5 = require(game.ReplicatedStorage.BeeTypes);
    return {
        Type = v4, 
        Birth = os.time(), 
        Lvl = 1, 
        Mood = 0.5, 
        Bond = 0, 
        Energy = v5:GetStat(v4, "MaxEnergy"), 
        Traits = {}, 
        Equips = nil
    };
end;
v0.HasTrait = function(v6, v7) --[[ Line: 175 ]] --[[ Name: HasTrait ]]
    if v6 == nil then
        return false;
    else
        for _, v9 in ipairs(v6.Traits) do
            if v9 == v7 then
                return true;
            end;
        end;
        return false;
    end;
end;
v0.GiveTrait = function(v10, v11) --[[ Line: 184 ]] --[[ Name: GiveTrait ]]
    table.insert(v10.Traits, v11);
end;
v0.BonusesPerLevel = {
    Gather = 0.05, 
    Conversion = 0.1, 
    Energy = 0.05, 
    Movespeed = 0.03
};
v0.GiftedBonuses = {
    Gather = 0.5, 
    Conversion = 0.5, 
    Attack = 0.5
};
local _ = function(v12) --[[ Line: 209 ]] --[[ Name: getDefaultStatModFetcher ]]
    local v13 = require(game.ReplicatedStorage.StatModifiers);
    return function(v14, v15, _, _) --[[ Line: 213 ]]
        -- upvalues: v13 (copy), v12 (copy)
        local v18 = nil;
        v18 = if v15 then v13.ParamsTag(v15) else "_";
        return v13.Resolve(v12, nil, v14, v18);
    end;
end;
local v20 = nil;
local v21 = nil;
local v22 = require(game.ReplicatedStorage.BeeStats.BeeStatMods);
v20 = function(v23, v24, v25) --[[ Line: 237 ]]
    -- upvalues: v22 (copy)
    if not v22.TagToName(v25) then
        error("Invalid BeeStatMod tag " .. tostring(v25));
    end;
    local l_BeequipMods_0 = v23.BeequipMods;
    if not l_BeequipMods_0 then
        return v24;
    else
        local v27 = l_BeequipMods_0[v25];
        if not v27 then
            return v24;
        else
            return v24 * v27;
        end;
    end;
end;
v21 = function(v28, v29, v30) --[[ Line: 250 ]]
    -- upvalues: v22 (copy)
    if not v22.TagToName(v30) then
        error("Invalid BeeStatMod tag " .. tostring(v30));
    end;
    local l_BeequipMods_1 = v28.BeequipMods;
    if not l_BeequipMods_1 then
        return v29;
    else
        local v32 = l_BeequipMods_1[v30];
        if not v32 then
            return v29;
        else
            return v29 + v32;
        end;
    end;
end;
v0._ApplyBeequipMul = v20;
v0._ApplyBeequipAdd = v21;
v0._GetStatModFetcher = function() --[[ Line: 289 ]] --[[ Name: _GetStatModFetcher ]]

end;
v0.RollCrit = function(v33, v34, v35, v36, v37) --[[ Line: 294 ]] --[[ Name: RollCrit ]]
    -- upvalues: v0 (copy)
    if not v36 then
        local v38 = require(game.ReplicatedStorage.StatModifiers);
        local l_v38_0 = v38 --[[ copy: 5 -> 11 ]];
        v36 = function(v40, v41, _, _) --[[ Line: 213 ]]
            -- upvalues: l_v38_0 (copy), v35 (copy)
            local v44 = nil;
            v44 = if v41 then l_v38_0.ParamsTag(v41) else "_";
            return l_v38_0.Resolve(v35, nil, v40, v44);
        end;
    end;
    local v45 = false;
    local v46 = false;
    local v47 = v0.GetCriticalChance(v33, v35, v36);
    if v47 and v47 > 0 and math.random() < v47 then
        v45 = true;
        v34 = v34 * v0.GetCriticalPower(v33, v35, v36);
        local v48 = v0.GetSuperCritChance(v33, v35, v36);
        if v48 and v48 > 0 then
            v46 = math.random() < v48;
            if v46 then
                local v49 = v0.GetSuperCritPower(v33, v35, v36);
                if v37 and v49 > 1 then
                    v49 = 1 + (v49 - 1) * 0.33333;
                end;
                v34 = v34 * v49;
            end;
        end;
    end;
    return v34, v45, v46;
end;
v0.GetAttack = function(v50, v51, v52, v53, v54) --[[ Line: 334 ]] --[[ Name: GetAttack ]]
    -- upvalues: v1 (copy), v0 (copy)
    if not v53 then
        local v55 = require(game.ReplicatedStorage.StatModifiers);
        local l_v55_0 = v55 --[[ copy: 5 -> 19 ]];
        v53 = function(v57, v58, _, _) --[[ Line: 213 ]]
            -- upvalues: l_v55_0 (copy), v51 (copy)
            local v61 = nil;
            v61 = if v58 then l_v55_0.ParamsTag(v58) else "_";
            return l_v55_0.Resolve(v51, nil, v57, v61);
        end;
    end;
    if not v50 or not v50.Type then
        return 0;
    else
        local v62 = require(game.ReplicatedStorage.BeeTypes);
        local l_v62_Stat_0 = v62:GetStat(v50.Type, "AttackPower");
        if l_v62_Stat_0 == 0 then
            return 0;
        else
            l_v62_Stat_0 = v1.CalculateStat(v50, l_v62_Stat_0, "AttackPowerAdd");
            if v50.Type == "Buoyant" then
                local v64 = v53("BalloonBlessing") or 0;
                if v64 > 0 then
                    l_v62_Stat_0 = l_v62_Stat_0 * (1 + 2 * v64);
                end;
            elseif v50.Type == "Digital" and v51 then
                local v65 = require(game.ReplicatedStorage.DigitalBeeConstants);
                local v66 = math.min(v65.GetDriveEnhancementCount(v51, "RedDrive"), v65.MAX_DRIVE_ENHANCEMENTS);
                l_v62_Stat_0 = l_v62_Stat_0 + v65.STAT_BONUS_VALUE_PER_DRIVE.RedDrive * v66;
            end;
            l_v62_Stat_0 = v0._ApplyBeequipAdd(v50, l_v62_Stat_0, "AA");
            local v67 = v53("BeeAttack");
            if v67 then
                l_v62_Stat_0 = l_v62_Stat_0 + v67;
            end;
            local l_v62_Stat_1 = v62:GetStat(v50.Type, "ColorTag");
            local v69 = v53("BeeAttack", {
                Color = l_v62_Stat_1
            });
            if v69 then
                l_v62_Stat_0 = l_v62_Stat_0 + v69;
            end;
            local l_v62_Stat_2 = v62:GetStat(v50.Type, "Rarity");
            local v71 = v53("BeeAttack", {
                Rarity = l_v62_Stat_2
            });
            if v71 then
                l_v62_Stat_0 = l_v62_Stat_0 + v71;
            end;
            if v50.Type == "Gummy" then
                local v72 = v53("GummyPower");
                if v72 ~= nil and v72 > 0 then
                    l_v62_Stat_0 = l_v62_Stat_0 + v72 / 2 * 300;
                end;
            end;
            local v73 = v0.HasTrait(v50, "Gifted");
            if v73 then
                l_v62_Stat_0 = l_v62_Stat_0 * (1 + v0.GiftedBonuses.Attack);
            end;
            l_v62_Stat_0 = v1.CalculateStat(v50, l_v62_Stat_0, "AttackPowerMul");
            l_v62_Stat_0 = v0._ApplyBeequipMul(v50, l_v62_Stat_0, "AM") * v62:GetStat(v50.Type, "AttackMultiplier");
            if not v54 then
                local v74 = v53("BeeAttackMultiplier");
                if v74 then
                    l_v62_Stat_0 = l_v62_Stat_0 * v74;
                end;
                local v75 = v53("BeeAttackMultiplier", {
                    Color = l_v62_Stat_1
                });
                if v75 then
                    l_v62_Stat_0 = l_v62_Stat_0 * v75;
                end;
                local v76 = v53("BeeAttackMultiplier", {
                    Rarity = l_v62_Stat_2
                });
                if v76 then
                    l_v62_Stat_0 = l_v62_Stat_0 * v76;
                end;
                local _ = nil;
                l_v62_Stat_0 = l_v62_Stat_0 * ((if v73 then v53("BeeAttackMultiplier", {
                    Tag = "Gifted"
                }) else v53("BeeAttackMultiplier", {
                    Tag = "Ungifted"
                })) or 1);
            end;
            local v78 = false;
            local v79 = false;
            if v52 then
                local v80, v81, v82 = v0.RollCrit(v50, l_v62_Stat_0, v51, v53, true);
                l_v62_Stat_0 = v80;
                v78 = v81;
                v79 = v82;
            end;
            return l_v62_Stat_0, v78, v79;
        end;
    end;
end;
v0.GetConversionRate = function(v83, v84, v85, v86, v87) --[[ Line: 461 ]] --[[ Name: GetConversionRate ]]
    -- upvalues: v1 (copy), v0 (copy)
    if not v85 then
        local v88 = require(game.ReplicatedStorage.StatModifiers);
        local l_v88_0 = v88 --[[ copy: 5 -> 12 ]];
        v85 = function(v90, v91, _, _) --[[ Line: 213 ]]
            -- upvalues: l_v88_0 (copy), v84 (copy)
            local v94 = nil;
            v94 = if v91 then l_v88_0.ParamsTag(v91) else "_";
            return l_v88_0.Resolve(v84, nil, v90, v94);
        end;
    end;
    local v95 = require(game.ReplicatedStorage.BeeTypes);
    local l_v95_Stat_0 = v95:GetStat(v83.Type, "HoneyProductionAmount");
    if not l_v95_Stat_0 then
        print("no HoneyProductionAmount for " .. v83.Type);
    end;
    local v97 = v1.HasMutation(v83);
    if v97 then
        l_v95_Stat_0 = v1.CalculateStat(v83, l_v95_Stat_0, "BaseConversionRate");
    end;
    l_v95_Stat_0 = v0._ApplyBeequipAdd(v83, l_v95_Stat_0, "CA");
    if v86 then
        l_v95_Stat_0 = v0._ApplyBeequipAdd(v83, l_v95_Stat_0, "CAHA");
    end;
    if v83.Type == "Tabby" then
        local v98 = v85("TabbyPower");
        if v98 ~= nil then
            l_v95_Stat_0 = l_v95_Stat_0 * v98;
        end;
    elseif v83.Type == "Digital" and v84 then
        local v99 = require(game.ReplicatedStorage.DigitalBeeConstants);
        local v100 = math.min(v99.GetDriveEnhancementCount(v84, "BlueDrive"), v99.MAX_DRIVE_ENHANCEMENTS);
        l_v95_Stat_0 = l_v95_Stat_0 + v99.STAT_BONUS_VALUE_PER_DRIVE.BlueDrive * v100;
    end;
    local v101 = v85("BaseConversionRate");
    if v101 then
        l_v95_Stat_0 = l_v95_Stat_0 + v101;
    end;
    if v0.HasTrait(v83, "Gifted") then
        l_v95_Stat_0 = l_v95_Stat_0 * (1 + v0.GiftedBonuses.Conversion);
    end;
    local v102 = v85("BaseProductionRate") or 1;
    if v102 then
        l_v95_Stat_0 = l_v95_Stat_0 * v102;
    end;
    l_v95_Stat_0 = v0._ApplyBeequipMul(v83, l_v95_Stat_0, "CM");
    if v86 then
        l_v95_Stat_0 = v0._ApplyBeequipMul(v83, l_v95_Stat_0, "CAHM");
        local v103 = v85("ConversionAtHive");
        if v103 then
            l_v95_Stat_0 = l_v95_Stat_0 * v103;
        end;
    end;
    if v87 then
        local l_v95_Stat_1 = v95:GetStat(v83.Type, "BalloonConvertMul");
        if l_v95_Stat_1 > 1 then
            l_v95_Stat_0 = l_v95_Stat_0 * l_v95_Stat_1;
        end;
    end;
    if v97 then
        local v105 = v85("BaseProductionRate", {
            Tag = "Mutated Bee"
        });
        if v105 then
            l_v95_Stat_0 = l_v95_Stat_0 * v105;
        end;
        l_v95_Stat_0 = v1.CalculateStat(v83, l_v95_Stat_0, "ConversionRateMultiplier");
    end;
    local l_v95_Stat_2 = v95:GetStat(v83.Type, "ColorType");
    if l_v95_Stat_2 == "None" then
        l_v95_Stat_2 = "Colorless";
    end;
    local v107 = v85("BaseProductionRate", {
        Color = l_v95_Stat_2
    });
    if v107 and v107 > 1 then
        l_v95_Stat_0 = l_v95_Stat_0 * v107;
    end;
    return (math.floor(l_v95_Stat_0 + l_v95_Stat_0 * ((v83.Lvl - 1) * v0.BonusesPerLevel.Conversion) + 0.5));
end;
v0.GetConvertAmount = v0.GetConversionRate;
v0.GetConversionSpeed = function(v108, v109, v110) --[[ Line: 596 ]] --[[ Name: GetConversionSpeed ]]
    if not v110 then
        local v111 = require(game.ReplicatedStorage.StatModifiers);
        v110 = function(v112, v113, _, _) --[[ Line: 213 ]]
            -- upvalues: v111 (copy), v109 (copy)
            local v116 = nil;
            v116 = if v113 then v111.ParamsTag(v113) else "_";
            return v111.Resolve(v109, nil, v112, v116);
        end;
    end;
    local l_Stat_0 = require(game.ReplicatedStorage.BeeTypes):GetStat(v108.Type, "HoneyProductionTime");
    local v118 = v110("HoneymakingSpeed");
    if v118 ~= nil then
        l_Stat_0 = l_Stat_0 / v118;
    end;
    return l_Stat_0;
end;
v0.GetGatherAmounts = function(v119, v120, v121, v122) --[[ Line: 616 ]] --[[ Name: GetGatherAmounts ]]
    -- upvalues: v1 (copy), v0 (copy)
    if not v121 then
        local v123 = require(game.ReplicatedStorage.StatModifiers);
        local l_v123_0 = v123 --[[ copy: 4 -> 22 ]];
        v121 = function(v125, v126, _, _) --[[ Line: 213 ]]
            -- upvalues: l_v123_0 (copy), v120 (copy)
            local v129 = nil;
            v129 = if v126 then l_v123_0.ParamsTag(v126) else "_";
            return l_v123_0.Resolve(v120, nil, v125, v129);
        end;
    end;
    local v130 = require(game.ReplicatedStorage.BeeTypes);
    local l_v130_Stat_0 = v130:GetStat(v119.Type, "GatherPowers");
    local l_v130_Stat_1 = v130:GetStat(v119.Type, "GatherMultipliers");
    local v133 = {};
    for v134, v135 in pairs(l_v130_Stat_0) do
        v133[v134] = v135;
    end;
    local v136 = v1.CalculateStat(v119, 0, "GatherAmountAdd");
    if v136 > 0 then
        for v137, v138 in pairs(v133) do
            v133[v137] = v138 + v136;
        end;
    end;
    local v139 = v0._ApplyBeequipAdd(v119, 0, "GA");
    if v139 > 0 then
        for v140, v141 in pairs(v133) do
            local v142 = v0._ApplyBeequipAdd(v119, 0, "G" .. string.sub(v140, 1, 1) .. "A") * l_v130_Stat_1[v140];
            v133[v140] = math.floor(v141 + v139 + v142 + 0.5);
        end;
    end;
    local v143 = 1 * v1.CalculateStat(v119, 1, "GatherAmountMul");
    v143 = v0._ApplyBeequipMul(v119, v143, "GM") + (v119.Lvl - 1) * v0.BonusesPerLevel.Gather;
    if v0.HasTrait(v119, "Gifted") then
        v143 = v143 * (1 + v0.GiftedBonuses.Gather);
    end;
    if v119.Type == "Tabby" then
        local v144 = v121("TabbyPower");
        if v144 ~= nil then
            v143 = v143 * v144;
        end;
    elseif v119.Type == "Gummy" then
        local v145 = v121("GummyPower");
        if v145 ~= nil and v145 > 0 then
            v143 = v143 * v145 * 7.5;
        end;
    elseif v119.Type == "Digital" and v120 then
        local v146 = require(game.ReplicatedStorage.DigitalBeeConstants);
        local v147 = math.min(v146.GetDriveEnhancementCount(v120, "WhiteDrive"), v146.MAX_DRIVE_ENHANCEMENTS);
        local v148 = v146.STAT_BONUS_VALUE_PER_DRIVE.WhiteDrive * v147;
        for v149, v150 in pairs(v133) do
            v133[v149] = v150 + v148;
        end;
    end;
    if v122 then
        local v151 = v121("PollenBonus", {
            Tag = "Bee Gather"
        });
        if v151 ~= nil then
            v143 = v143 * v151;
        end;
    end;
    return v133, {
        White = v0._ApplyBeequipMul(v119, v143, "GWM"), 
        Blue = v0._ApplyBeequipMul(v119, v143, "GBM"), 
        Red = v0._ApplyBeequipMul(v119, v143, "GRM")
    };
end;
v0.GetGatherSpeed = function(v152, v153, v154) --[[ Line: 727 ]] --[[ Name: GetGatherSpeed ]]
    if not v154 then
        local v155 = require(game.ReplicatedStorage.StatModifiers);
        v154 = function(v156, v157, _, _) --[[ Line: 213 ]]
            -- upvalues: v155 (copy), v153 (copy)
            local v160 = nil;
            v160 = if v157 then v155.ParamsTag(v157) else "_";
            return v155.Resolve(v153, nil, v156, v160);
        end;
    end;
    local l_Stat_1 = require(game.ReplicatedStorage.BeeTypes):GetStat(v152.Type, "GatherTime");
    if v152.Type == "Gummy" then
        local v162 = v154("GummyPower");
        if v162 ~= nil and v162 > 0 then
            return 0;
        end;
    elseif v152.Type == "Spicy" then
        local v163 = v154("FlameHeat");
        if v163 and v163 > 0 then
            l_Stat_1 = l_Stat_1 * (1 - v163);
        end;
    end;
    return l_Stat_1;
end;
v0.GetMaxEnergy = function(v164, v165, v166) --[[ Line: 754 ]] --[[ Name: GetMaxEnergy ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v166 then
        local v167 = require(game.ReplicatedStorage.StatModifiers);
        v166 = function(v168, v169, _, _) --[[ Line: 213 ]]
            -- upvalues: v167 (copy), v165 (copy)
            local v172 = nil;
            v172 = if v169 then v167.ParamsTag(v169) else "_";
            return v167.Resolve(v165, nil, v168, v172);
        end;
    end;
    local l_Stat_2 = require(game.ReplicatedStorage.BeeTypes):GetStat(v164.Type, "MaxEnergy");
    l_Stat_2 = v0._ApplyBeequipAdd(v164, l_Stat_2, "EA");
    l_Stat_2 = v0._ApplyBeequipMul(v164, l_Stat_2, "EM");
    l_Stat_2 = v1.CalculateStat(v164, l_Stat_2, "MaxEnergy") * (1 + (v164.Lvl - 1) * v0.BonusesPerLevel.Energy);
    local v174 = v166("MaxBeeEnergy");
    if v174 then
        local _ = l_Stat_2;
        l_Stat_2 = l_Stat_2 * v174;
    end;
    return (math.floor(l_Stat_2 + 0.5));
end;
v0.GetMovespeed = function(v176, v177, v178) --[[ Line: 790 ]] --[[ Name: GetMovespeed ]]
    -- upvalues: v1 (copy), v0 (copy)
    if not v178 then
        local v179 = require(game.ReplicatedStorage.StatModifiers);
        v178 = function(v180, v181, _, _) --[[ Line: 213 ]]
            -- upvalues: v179 (copy), v177 (copy)
            local v184 = nil;
            v184 = if v181 then v179.ParamsTag(v181) else "_";
            return v179.Resolve(v177, nil, v180, v184);
        end;
    end;
    local l_Stat_3 = require(game.ReplicatedStorage.BeeTypes):GetStat(v176.Type, "Movespeed");
    if v176.Type == "Digital" then
        local l_GetDriveEnhancementCount_0 = require(game.ReplicatedStorage.DigitalBeeConstants).GetDriveEnhancementCount;
        if l_GetDriveEnhancementCount_0(v177, "GlitchedDrive") + l_GetDriveEnhancementCount_0(v177, "RedDrive") + l_GetDriveEnhancementCount_0(v177, "BlueDrive") + l_GetDriveEnhancementCount_0(v177, "WhiteDrive") >= 2000 then
            l_Stat_3 = l_Stat_3 + 10;
        end;
    end;
    l_Stat_3 = v1.CalculateStat(v176, l_Stat_3, "Movespeed");
    l_Stat_3 = v0._ApplyBeequipAdd(v176, l_Stat_3, "MA") * (1 + (v176.Lvl - 1) * v0.BonusesPerLevel.Movespeed);
    local v187 = v178("BeeMovespeedMultiplier");
    if v187 then
        l_Stat_3 = l_Stat_3 * v187;
    end;
    l_Stat_3 = v0._ApplyBeequipMul(v176, l_Stat_3, "MM");
    if v176.Type == "Gummy" then
        local v188 = v178("GummyPower");
        if v188 ~= nil and v188 > 0 then
            l_Stat_3 = l_Stat_3 * v188;
        end;
    elseif v176.Type == "Spicy" then
        local v189 = v178("FlameHeat");
        if v189 and v189 > 0 then
            l_Stat_3 = l_Stat_3 * (1 + v189);
        end;
    end;
    if l_Stat_3 < 0 then
        l_Stat_3 = 0;
    end;
    return l_Stat_3;
end;
v0.GetCriticalChance = function(v190, v191, v192) --[[ Line: 852 ]] --[[ Name: GetCriticalChance ]]
    -- upvalues: v1 (copy), v0 (copy)
    if not v192 then
        local v193 = require(game.ReplicatedStorage.StatModifiers);
        local l_v193_0 = v193 --[[ copy: 3 -> 7 ]];
        v192 = function(v195, v196, _, _) --[[ Line: 213 ]]
            -- upvalues: l_v193_0 (copy), v191 (copy)
            local v199 = nil;
            v199 = if v196 then l_v193_0.ParamsTag(v196) else "_";
            return l_v193_0.Resolve(v191, nil, v195, v199);
        end;
    end;
    local _, v201, v202 = v192("CriticalChance", nil, true, true);
    local v203 = (v201 or 0) + (require(game.ReplicatedStorage.BeeTypes):GetStat(v190.Type, "CriticalChance") or 0);
    v203 = v1.CalculateStat(v190, v203, "CriticalChance");
    return v0._ApplyBeequipAdd(v190, v203, "CRC") * (v202 or 1);
end;
v0.GetSuperCritChance = function(v204, v205, v206) --[[ Line: 877 ]] --[[ Name: GetSuperCritChance ]]
    -- upvalues: v0 (copy)
    if not v206 then
        local v207 = require(game.ReplicatedStorage.StatModifiers);
        local l_v207_0 = v207 --[[ copy: 3 -> 7 ]];
        v206 = function(v209, v210, _, _) --[[ Line: 213 ]]
            -- upvalues: l_v207_0 (copy), v205 (copy)
            local v213 = nil;
            v213 = if v210 then l_v207_0.ParamsTag(v210) else "_";
            return l_v207_0.Resolve(v205, nil, v209, v213);
        end;
    end;
    local _, v215, v216 = v206("SuperCritChance", nil, true, true);
    local v217 = (v215 or 0) + (require(game.ReplicatedStorage.BeeTypes):GetStat(v204.Type, "SuperCritChance") or 0);
    return v0._ApplyBeequipAdd(v204, v217, "SCC") * (v216 or 1);
end;
v0.GetCriticalPower = function(v218, v219, v220) --[[ Line: 900 ]] --[[ Name: GetCriticalPower ]]
    -- upvalues: v0 (copy)
    if not v220 then
        local v221 = require(game.ReplicatedStorage.StatModifiers);
        local l_v221_0 = v221 --[[ copy: 3 -> 7 ]];
        v220 = function(v223, v224, _, _) --[[ Line: 213 ]]
            -- upvalues: l_v221_0 (copy), v219 (copy)
            local v227 = nil;
            v227 = if v224 then l_v221_0.ParamsTag(v224) else "_";
            return l_v221_0.Resolve(v219, nil, v223, v227);
        end;
    end;
    local _, v229, v230 = v220("CriticalPower", nil, true, true);
    local v231 = v229 or 1;
    return v0._ApplyBeequipAdd(v218, v231, "CRP") * (v230 or 1);
end;
v0.GetSuperCritPower = function(v232, v233, v234) --[[ Line: 926 ]] --[[ Name: GetSuperCritPower ]]
    -- upvalues: v0 (copy)
    if not v234 then
        local v235 = require(game.ReplicatedStorage.StatModifiers);
        local l_v235_0 = v235 --[[ copy: 3 -> 6 ]];
        v234 = function(v237, v238, _, _) --[[ Line: 213 ]]
            -- upvalues: l_v235_0 (copy), v233 (copy)
            local v241 = nil;
            v241 = if v238 then l_v235_0.ParamsTag(v238) else "_";
            return l_v235_0.Resolve(v233, nil, v237, v241);
        end;
    end;
    local _, v243, v244 = v234("SuperCritPower", nil, true, true);
    return v0._ApplyBeequipAdd(v232, v243, "SCP") * (v244 or 1);
end;
v0.GetCooldownReduction = function(v245, v246, v247) --[[ Line: 945 ]] --[[ Name: GetCooldownReduction ]]
    -- upvalues: v0 (copy), v1 (copy)
    if not v247 then
        local v248 = require(game.ReplicatedStorage.StatModifiers);
        v247 = function(v249, v250, _, _) --[[ Line: 213 ]]
            -- upvalues: v248 (copy), v246 (copy)
            local v253 = nil;
            v253 = if v250 then v248.ParamsTag(v250) else "_";
            return v248.Resolve(v246, nil, v249, v253);
        end;
    end;
    local v254 = 1 + (v247("BeeAbilityRate") or 0);
    if v245.Type == "Digital" and v246 then
        local v255 = require(game.ReplicatedStorage.DigitalBeeConstants);
        local v256 = math.min(v255.GetDriveEnhancementCount(v246, "GlitchedDrive"), v255.MAX_DRIVE_ENHANCEMENTS);
        v254 = v254 + v255.STAT_BONUS_VALUE_PER_DRIVE.GlitchedDrive * v256;
    end;
    v254 = v0._ApplyBeequipMul(v245, v254, "AR");
    return (math.clamp(v1.CalculateStat(v245, v254, "AbilityRate") - 1, 0, 1));
end;
v0.GetGatherBubbleChance = function(v257, _, _) --[[ Line: 978 ]] --[[ Name: GetGatherBubbleChance ]]
    -- upvalues: v0 (copy)
    local v260 = require(game.ReplicatedStorage.BeeTypes);
    local l_v260_Stat_0 = v260:GetStat(v257.Type, "GatherBubbleChance");
    l_v260_Stat_0 = v0._ApplyBeequipAdd(v257, l_v260_Stat_0, "BUC");
    if v0.HasTrait(v257, "Gifted") then
        l_v260_Stat_0 = l_v260_Stat_0 + (v260:GetGiftedStat(v257.Type, "GatherBubbleChance") or 0);
    end;
    return l_v260_Stat_0;
end;
v0.GetGatherFlameSpireChance = function(v262, _, _) --[[ Line: 998 ]] --[[ Name: GetGatherFlameSpireChance ]]
    -- upvalues: v0 (copy)
    local v265 = require(game.ReplicatedStorage.BeeTypes);
    local v266 = v265:GetStat(v262.Type, "GatherFlameSpireChance") or 0;
    v266 = v0._ApplyBeequipAdd(v262, v266, "FLC");
    local v267 = v0.HasTrait(v262, "Gifted");
    if v267 then
        v266 = v266 + (v265:GetGiftedStat(v262.Type, "GatherFlameSpireChance") or 0);
    end;
    return v266, v267;
end;
v0.GetGatherPollinateChance = function(v268, _, _) --[[ Line: 1023 ]] --[[ Name: GetGatherPollinateChance ]]
    -- upvalues: v0 (copy)
    local v271 = require(game.ReplicatedStorage.BeeTypes):GetStat(v268.Type, "GatherPollinateChance") or 0;
    v271 = v0._ApplyBeequipAdd(v268, v271, "GPC");
    if v271 > 0 then
        v271 = v271 + (v268.Lvl - 1) * 0.01;
    end;
    return v271;
end;
v0.GetAbilityPollenMultiplier = function(v272) --[[ Line: 1048 ]] --[[ Name: GetAbilityPollenMultiplier ]]
    -- upvalues: v0 (copy)
    return (v0._ApplyBeequipMul(v272, 1, "ABP"));
end;
v0.GetMarkDurationMultiplier = function(v273) --[[ Line: 1063 ]] --[[ Name: GetMarkDurationMultiplier ]]
    -- upvalues: v0 (copy)
    return (v0._ApplyBeequipMul(v273, 1, "MD"));
end;
v0.GetPlanterGrowthMultiplier = function(v274) --[[ Line: 1076 ]] --[[ Name: GetPlanterGrowthMultiplier ]]
    return require(game.ReplicatedStorage.BeeTypes):GetStat(v274.Type, "PlanterGrowthMultiplier") or 1;
end;
v0.GetPlanterNectarMultiplier = function(v275) --[[ Line: 1089 ]] --[[ Name: GetPlanterNectarMultiplier ]]
    return require(game.ReplicatedStorage.BeeTypes):GetStat(v275.Type, "PlanterNectarMultiplier") or 1;
end;
v0.GetPlanterVisitMultiplier = function(v276) --[[ Line: 1104 ]] --[[ Name: GetPlanterVisitMultiplier ]]
    return require(game.ReplicatedStorage.BeeTypes):GetStat(v276.Type, "PlanterVisitMultiplier") or 1;
end;
v0.GetInstantConversion = function(v277) --[[ Line: 1119 ]] --[[ Name: GetInstantConversion ]]
    -- upvalues: v0 (copy), v1 (copy)
    local v278 = require(game.ReplicatedStorage.BeeTypes);
    local v279 = v278:GetStat(v277.Type, "InstantConversion") or 0;
    if v0.HasTrait(v277, "Gifted") then
        v279 = v279 + (v278:GetGiftedStat(v277.Type, "InstantConversion") or 0);
    end;
    v279 = v1.CalculateStat(v277, v279, "InstantConversion");
    return (v0._ApplyBeequipAdd(v277, v279, "IC"));
end;
v0.GetMutations = function(v280) --[[ Line: 1151 ]] --[[ Name: GetMutations ]]
    return require(script.BeeMutations).GetMutations(v280);
end;
v0.GetTags = function(v281) --[[ Line: 1170 ]] --[[ Name: GetTags ]]
    -- upvalues: v0 (copy)
    local v282 = require(game.ReplicatedStorage.BeeTypes);
    local v283 = v282.GetTags(v281.Type);
    if v0.HasTrait(v281, "Gifted") then
        table.insert(v283, "Gifted Bee");
    else
        table.insert(v283, "Ungifted Bee");
    end;
    if v281.Summon then
        table.insert(v283, "Summoned " .. v282:Get(v281.Type).Rarity .. " Bee");
    end;
    return v283;
end;
v0.GetBeequips = function(v284) --[[ Line: 1201 ]] --[[ Name: GetBeequips ]]
    if not v284.Equips then
        return {};
    else
        return v284.Equips;
    end;
end;
v0.GetBeequip = function(v285) --[[ Line: 1211 ]] --[[ Name: GetBeequip ]]
    if not v285.Equips then
        return nil;
    elseif #v285.Equips <= 0 then
        return nil;
    else
        return require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v285.Equips[1]);
    end;
end;
v0.GetTypeDef = function(v286) --[[ Line: 1232 ]] --[[ Name: GetTypeDef ]]
    if not v286 then
        return nil;
    else
        local l_Type_0 = v286.Type;
        return require(game.ReplicatedStorage.BeeTypes):Get(l_Type_0);
    end;
end;
return v0;