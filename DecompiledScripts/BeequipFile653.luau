local v0 = {};
v0.__index = v0;
local v1 = require(script.Parent);
local v2 = require(script.Parent.BeequipTypes);
local v3 = require(game.ReplicatedStorage.RQValue);
local v4 = Random.new();
v0.new = function(v5, v6, v7) --[[ Line: 36 ]] --[[ Name: new ]]
    -- upvalues: v2 (copy), v0 (copy)
    if not v2.Get(v5) then
        warn("there is no beequip type named " .. tostring(v5));
        return nil;
    else
        if type(v6) == "table" then
            if v6[4] then
                v6 = require(game.ReplicatedStorage.RandomBias)(unpack(v6));
            else
                local v8 = math.random();
                if v6[3] then
                    v8 = math.pow(v8, v6[3]);
                end;
                v6 = (v6[2] - v6[1]) * v8 + v6[1];
            end;
        end;
        local v9 = {
            T = v5, 
            Q = v6 or math.random(), 
            S = nil, 
            OS = nil, 
            IDs = {
                0, 
                0, 
                0, 
                0
            }, 
            UC = nil, 
            RC = nil, 
            W = nil, 
            TC = nil
        };
        setmetatable(v9, v0);
        v9:SetCreationTime(os.time());
        v9:GenerateSeed();
        v9:GenerateRandomID();
        if v7 then
            v9:AssignCreator(v7);
        end;
        return v9;
    end;
end;
v0.NewEmpty = function() --[[ Line: 122 ]] --[[ Name: NewEmpty ]]
    -- upvalues: v0 (copy)
    local v10 = {
        T = nil, 
        Q = nil, 
        S = nil, 
        IDs = {
            0, 
            0, 
            0, 
            0
        }, 
        W = nil, 
        IT = nil
    };
    setmetatable(v10, v0);
    return v10;
end;
v0.FromData = function(v11) --[[ Line: 158 ]] --[[ Name: FromData ]]
    -- upvalues: v0 (copy)
    setmetatable(v11, v0);
    return v11;
end;
v0.SetUserID = function(v12, v13) --[[ Line: 167 ]] --[[ Name: SetUserID ]]
    v12.IDs[1] = v13;
end;
v0.GetUserID = function(v14) --[[ Line: 171 ]] --[[ Name: GetUserID ]]
    return v14.IDs[1];
end;
v0.SetCreationID = function(v15, v16) --[[ Line: 175 ]] --[[ Name: SetCreationID ]]
    v15.IDs[2] = v16;
end;
v0.GetCreationID = function(v17, _) --[[ Line: 180 ]] --[[ Name: GetCreationID ]]
    return v17.IDs[2];
end;
v0.SetRandomID = function(v19, v20) --[[ Line: 185 ]] --[[ Name: SetRandomID ]]
    v19.IDs[3] = v20;
end;
v0.GetRandomID = function(v21) --[[ Line: 190 ]] --[[ Name: GetRandomID ]]
    return v21.IDs[3];
end;
v0.SetSeed = function(v22, v23) --[[ Line: 195 ]] --[[ Name: SetSeed ]]
    v22.S = v23;
end;
v0.GetSeed = function(v24) --[[ Line: 200 ]] --[[ Name: GetSeed ]]
    if not v24.S then
        warn("beequip file did not have a seed,assigning random one");
        v24:GenerateSeed();
    end;
    return v24.S;
end;
v0.SetOriginalSeed = function(v25, v26) --[[ Line: 209 ]] --[[ Name: SetOriginalSeed ]]
    if v25.OS ~= nil then
        return;
    else
        v25.OS = v26;
        return;
    end;
end;
v0.GetOriginalSeed = function(v27) --[[ Line: 215 ]] --[[ Name: GetOriginalSeed ]]
    return v27.OS or v27.S;
end;
v0.GetWaxHistory = function(v28) --[[ Line: 220 ]] --[[ Name: GetWaxHistory ]]
    return v28.W;
end;
v0.SetWaxHistory = function(v29, v30) --[[ Line: 224 ]] --[[ Name: SetWaxHistory ]]
    v29.W = v30;
end;
v0.GetWaxUseCount = function(v31) --[[ Line: 228 ]] --[[ Name: GetWaxUseCount ]]
    local l_v31_WaxHistory_0 = v31:GetWaxHistory();
    if l_v31_WaxHistory_0 then
        return #l_v31_WaxHistory_0;
    else
        return 0;
    end;
end;
v0.SetCreationTime = function(v33, v34) --[[ Line: 236 ]] --[[ Name: SetCreationTime ]]
    v33.IDs[4] = v34;
end;
v0.GetCreationTime = function(v35) --[[ Line: 242 ]] --[[ Name: GetCreationTime ]]
    return v35.IDs[4];
end;
v0.GetInboxTime = function(v36) --[[ Line: 247 ]] --[[ Name: GetInboxTime ]]
    if v36.IT ~= nil then
        return v36.IT;
    else
        return v36:GetCreationTime();
    end;
end;
v0.SetInboxTime = function(v37, v38) --[[ Line: 254 ]] --[[ Name: SetInboxTime ]]
    v37.IT = v38;
end;
v0.GenerateRandomID = function(v39) --[[ Line: 258 ]] --[[ Name: GenerateRandomID ]]
    -- upvalues: v4 (copy)
    v39:SetRandomID(v4:NextInteger(1, 9.007199254740991E15));
end;
v0.GenerateSeed = function(v40) --[[ Line: 265 ]] --[[ Name: GenerateSeed ]]
    -- upvalues: v4 (copy)
    local v41 = v4:NextInteger(1, 2199023255551);
    v40:SetSeed(v41);
    return v41;
end;
v0.AssignCreator = function(v42, v43) --[[ Line: 272 ]] --[[ Name: AssignCreator ]]
    return require(game.ServerStorage.BeequipManager).AssignBeequipFileCreator(v42, v43);
end;
v0.GetQuality = function(v44) --[[ Line: 280 ]] --[[ Name: GetQuality ]]
    return v44.Q;
end;
v0.GetType = function(v45) --[[ Line: 285 ]] --[[ Name: GetType ]]
    return v45.T;
end;
v0.GetTypeDef = function(v46) --[[ Line: 289 ]] --[[ Name: GetTypeDef ]]
    -- upvalues: v2 (copy)
    return v2.Get(v46.T);
end;
v0.GetEligableBeeTypes = function(v47) --[[ Line: 294 ]] --[[ Name: GetEligableBeeTypes ]]
    return v47:GetTypeDef():GetEligableBeeTypes();
end;
v0.GetTotalUpgradeCount = function(v48) --[[ Line: 300 ]] --[[ Name: GetTotalUpgradeCount ]]
    return v48.UC or 0;
end;
v0.IncrementTotalUpgradeCount = function(v49) --[[ Line: 306 ]] --[[ Name: IncrementTotalUpgradeCount ]]
    v49.UC = v49:GetTotalUpgradeCount() + 1;
end;
v0.GetTurpentineUpgradeCount = function(v50) --[[ Line: 311 ]] --[[ Name: GetTurpentineUpgradeCount ]]
    return v50.RC or 0;
end;
v0.RegisterTurpentineUpgradeCount = function(v51) --[[ Line: 316 ]] --[[ Name: RegisterTurpentineUpgradeCount ]]
    v51.RC = v51:GetTotalUpgradeCount();
end;
v0.GetTradeCount = function(v52) --[[ Line: 320 ]] --[[ Name: GetTradeCount ]]
    return v52.TC or 0;
end;
v0.SetTradeCount = function(v53, v54) --[[ Line: 324 ]] --[[ Name: SetTradeCount ]]
    v53.TC = v54;
end;
local function _(v55, v56) --[[ Line: 330 ]] --[[ Name: _appendTagParams ]]
    v55 = v55 .. "|P:";
    for v57, v58 in pairs(v56) do
        v55 = v55 .. v57 .. ":" .. tostring(v58) .. "|";
    end;
    return v55;
end;
local function v69(v60) --[[ Line: 338 ]] --[[ Name: _ugDefToTag ]]
    local v61 = nil;
    if v60.BeeStat then
        v61 = "B:" .. v60.BeeStat;
    elseif v60.HiveBonusStat then
        v61 = ("H:" .. v60.HiveBonusStat) .. "|O:" .. (v60.Op or "Add");
    elseif v60.BeeAbility then
        v61 = "A:" .. v60.BeeAbility;
    elseif v60.BeeAbilityPool then
        local v62 = "";
        for _, v64 in ipairs(v60.BeeAbilityPool) do
            v62 = v62 .. v64[1] .. "/";
        end;
        v61 = "AP:" .. v62;
    end;
    if v60.Params then
        local l_v61_0 = v61;
        local l_Params_0 = v60.Params;
        l_v61_0 = l_v61_0 .. "|P:";
        for v67, v68 in pairs(l_Params_0) do
            l_v61_0 = l_v61_0 .. v67 .. ":" .. tostring(v68) .. "|";
        end;
        v61 = l_v61_0;
    end;
    return v61;
end;
local function _(v70) --[[ Line: 380 ]] --[[ Name: _beeStatModToTag ]]
    local v71 = nil;
    v71 = "B:" .. v70.Stat;
    if v70.Params then
        local l_v71_0 = v71;
        local l_Params_1 = v70.Params;
        l_v71_0 = l_v71_0 .. "|P:";
        for v74, v75 in pairs(l_Params_1) do
            l_v71_0 = l_v71_0 .. v74 .. ":" .. tostring(v75) .. "|";
        end;
        v71 = l_v71_0;
    end;
    return v71;
end;
local function _(v77) --[[ Line: 391 ]] --[[ Name: _hiveBonusModToTag ]]
    local v78 = nil;
    v78 = ("H:" .. v77.Type) .. "|O:" .. v77.Op;
    if v77.Params then
        local l_v78_0 = v78;
        local l_Params_2 = v77.Params;
        l_v78_0 = l_v78_0 .. "|P:";
        for v81, v82 in pairs(l_Params_2) do
            l_v78_0 = l_v78_0 .. v81 .. ":" .. tostring(v82) .. "|";
        end;
        v78 = l_v78_0;
    end;
    return v78;
end;
v0.GenerateModifiers = function(v84) --[[ Line: 403 ]] --[[ Name: GenerateModifiers ]]
    -- upvalues: v3 (copy), v69 (copy)
    local _ = function(_) --[[ Line: 409 ]] --[[ Name: debugPrint ]]

    end;
    local l_v84_Seed_0 = v84:GetSeed();
    local v88 = "SEED: " .. tostring(l_v84_Seed_0);
    v88 = Random.new(l_v84_Seed_0);
    local function v91() --[[ Line: 423 ]]
        -- upvalues: v88 (copy)
        local v89 = v88:NextNumber();
        local _ = " rng " .. 0 .. ": " .. tostring(v89);
        return v89;
    end;
    local l_v84_TypeDef_0 = v84:GetTypeDef();
    if not l_v84_TypeDef_0 then
        warn("invalid beequip", v84);
        return;
    else
        local l_Modifiers_0 = l_v84_TypeDef_0.Modifiers;
        local l_OldRNG_0 = l_v84_TypeDef_0.OldRNG;
        local v95 = v84:GetQuality() or 0;
        local v96 = {};
        for _, v98 in ipairs(l_Modifiers_0) do
            local v99 = v3.Resolve(v98, v95, v91, l_OldRNG_0);
            if v99 then
                table.insert(v96, {
                    Stat = v98.Stat, 
                    Value = v99
                });
            end;
        end;
        local v100 = nil;
        local l_HiveBonuses_0 = l_v84_TypeDef_0.HiveBonuses;
        if l_HiveBonuses_0 then
            for _, v103 in ipairs(l_HiveBonuses_0) do
                local v104 = v3.Resolve(v103, v95, v91, l_OldRNG_0);
                if v104 then
                    if not v100 then
                        v100 = {};
                    end;
                    table.insert(v100, {
                        Type = v103.Type, 
                        Op = v103.Op, 
                        Params = v103.Params, 
                        Value = v104
                    });
                end;
            end;
        end;
        local l_v84_TurpentineUpgradeCount_0 = v84:GetTurpentineUpgradeCount();
        while l_v84_TurpentineUpgradeCount_0 > 0 do
            local _ = " rng " .. 0 .. ": " .. tostring((v88:NextNumber()));
            l_v84_TurpentineUpgradeCount_0 = l_v84_TurpentineUpgradeCount_0 - 1;
        end;
        local v107 = require(game.ReplicatedStorage.RandomPools);
        local v108 = {};
        local v109 = {};
        local function _(v110, v111) --[[ Line: 504 ]] --[[ Name: addAbility ]]
            -- upvalues: v109 (copy), v108 (copy)
            if v109[v110] then
                return;
            else
                v109[v110] = true;
                table.insert(v108, {
                    v110, 
                    v111
                });
                return;
            end;
        end;
        if l_v84_TypeDef_0.Abilities then
            for _, v114 in ipairs(l_v84_TypeDef_0.Abilities) do
                local v115 = nil;
                v115 = if v114.NamePool then v107.SelectFromOrderedList(v114.NamePool, v91) else v114.Name;
                if v115 then
                    local l_v115_0 = v115;
                    if not v109[l_v115_0] then
                        v109[l_v115_0] = true;
                        table.insert(v108, {
                            l_v115_0, 
                            false
                        });
                    end;
                end;
            end;
        end;
        local l_Upgrades_0 = l_v84_TypeDef_0.Upgrades;
        if l_Upgrades_0 then
            local v118 = require(game.ReplicatedStorage.WaxTypes);
            local l_v84_WaxHistory_0 = v84:GetWaxHistory();
            if l_v84_WaxHistory_0 and #l_v84_WaxHistory_0 > 0 then
                local v120 = 0;
                for _, v122 in ipairs(l_v84_WaxHistory_0) do
                    local _ = v122[1];
                    if v122[2] then
                        v120 = v120 + (v118.TypeByID[v122[1]].Upgrades or 0);
                    end;
                end;
                if v120 > 0 then
                    local v124 = {};
                    local v125 = {};
                    local v126 = {};
                    local v127 = {};
                    local v128 = {};
                    local v129 = {};
                    local v130 = {};
                    for _, v132 in ipairs(l_Upgrades_0) do
                        local v133 = v69(v132);
                        if not v133 then
                            print("nil table index for " .. l_v84_TypeDef_0.Name);
                            print(v132);
                        end;
                        v124[v132] = v133;
                        v125[v133] = v132;
                        v126[v133] = 0;
                        v127[v133] = 0;
                        table.insert(v128, v133);
                        local v134 = v3.Resolve(v132.Chance, v95, v91, l_OldRNG_0) or 0;
                        if not v132.CausticOnly then
                            table.insert(v129, {
                                v133, 
                                v134
                            });
                        end;
                        table.insert(v130, {
                            v133, 
                            v134
                        });
                    end;
                    local function v147(v135) --[[ Line: 638 ]] --[[ Name: rollUpgrade ]]
                        -- upvalues: v130 (copy), v129 (copy), v107 (copy), v91 (copy), v125 (copy), v3 (ref), v95 (copy), l_OldRNG_0 (copy), v127 (copy), v126 (copy)
                        local v136 = nil;
                        v136 = if not (v135 ~= "Caustic") or v135 == "Debug" then v130 else v129;
                        local v137 = v107.SelectFromOrderedList(v136, v91);
                        if v137 then
                            local v138 = v125[v137];
                            local v139 = v3.Resolve(v138.Value, v95, v91, l_OldRNG_0);
                            local l_v127_0 = v127;
                            l_v127_0[v137] = l_v127_0[v137] + v139;
                            l_v127_0 = (v126[v137] or 0) + 1;
                            v126[v137] = l_v127_0;
                            if v138.Max <= l_v127_0 then
                                local v141 = nil;
                                for v142, v143 in ipairs(v129) do
                                    if v143[1] == v137 then
                                        v141 = v142;
                                        break;
                                    end;
                                end;
                                if v141 then
                                    table.remove(v129, v141);
                                end;
                                local v144 = nil;
                                for v145, v146 in ipairs(v130) do
                                    if v146[1] == v137 then
                                        v144 = v145;
                                        break;
                                    end;
                                end;
                                if v144 then
                                    table.remove(v130, v144);
                                end;
                            end;
                        end;
                    end;
                    for _, v149 in ipairs(l_v84_WaxHistory_0) do
                        local _ = v149[1];
                        if v149[2] then
                            local v151 = v149[3];
                            if v151 and v151 > 0 then
                                while v151 > 0 do
                                    local _ = " rng " .. 0 .. ": " .. tostring((v88:NextNumber()));
                                    v151 = v151 - 1;
                                end;
                            end;
                            local v153 = v118.TypeByID[v149[1]];
                            local v154 = v153.Upgrades or 0;
                            while v154 > 0 do
                                v147(v153.Name);
                                v154 = v154 - 1;
                            end;
                        end;
                    end;
                    local v155 = {};
                    for _, v157 in ipairs(v96) do
                        local v158 = nil;
                        v158 = "B:" .. v157.Stat;
                        if v157.Params then
                            local l_v158_0 = v158;
                            local l_Params_3 = v157.Params;
                            l_v158_0 = l_v158_0 .. "|P:";
                            for v161, v162 in pairs(l_Params_3) do
                                l_v158_0 = l_v158_0 .. v161 .. ":" .. tostring(v162) .. "|";
                            end;
                            v158 = l_v158_0;
                        end;
                        v155[v158] = v157;
                    end;
                    if v100 then
                        for _, v164 in ipairs(v100) do
                            local v165 = nil;
                            v165 = ("H:" .. v164.Type) .. "|O:" .. v164.Op;
                            if v164.Params then
                                local l_v165_0 = v165;
                                local l_Params_4 = v164.Params;
                                l_v165_0 = l_v165_0 .. "|P:";
                                for v168, v169 in pairs(l_Params_4) do
                                    l_v165_0 = l_v165_0 .. v168 .. ":" .. tostring(v169) .. "|";
                                end;
                                v165 = l_v165_0;
                            end;
                            v155[v165] = v164;
                        end;
                    end;
                    for _, v171 in ipairs(v128) do
                        local v172 = v127[v171] or 0;
                        if v172 > 0 then
                            local v173 = v155[v171];
                            if v173 then
                                v173.UpgradeValue = v172;
                                v173.Value = v173.Value + v172;
                                v173.FromUpgrade = v172;
                            else
                                local v174 = v125[v171];
                                if v174.BeeStat then
                                    local l_v172_0 = v172;
                                    if require(game.ReplicatedStorage.BeeStats.BeeStatMods).GetType(v174.BeeStat).Op == "Mul" then
                                        l_v172_0 = l_v172_0 + 1;
                                    end;
                                    table.insert(v96, {
                                        Stat = v174.BeeStat, 
                                        Value = l_v172_0, 
                                        FromUpgrade = v172
                                    });
                                elseif v174.HiveBonusStat then
                                    local v176 = {
                                        Type = v174.HiveBonusStat, 
                                        Op = v174.Op, 
                                        Params = v174.Params, 
                                        Value = v172, 
                                        FromUpgrade = v172
                                    };
                                    if v100 then
                                        table.insert(v100, v176);
                                    else
                                        v100 = {
                                            v176
                                        };
                                    end;
                                elseif v174.BeeAbility then
                                    local l_BeeAbility_0 = v174.BeeAbility;
                                    if not v109[l_BeeAbility_0] then
                                        v109[l_BeeAbility_0] = true;
                                        table.insert(v108, {
                                            l_BeeAbility_0, 
                                            true
                                        });
                                    end;
                                elseif v174.BeeAbilityPool then
                                    local v178 = v107.SelectFromOrderedList(v174.BeeAbilityPool, v91);
                                    if v178 and not v109[v178] then
                                        v109[v178] = true;
                                        table.insert(v108, {
                                            v178, 
                                            true
                                        });
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        return v96, v100, v108;
    end;
end;
v0.CloneIDs = function(v179) --[[ Line: 875 ]] --[[ Name: CloneIDs ]]
    local l_IDs_0 = v179.IDs;
    return {
        l_IDs_0[1], 
        l_IDs_0[2], 
        l_IDs_0[3], 
        l_IDs_0[4]
    };
end;
v0.Clone = function(v181) --[[ Line: 882 ]] --[[ Name: Clone ]]
    -- upvalues: v0 (copy)
    local v182 = require(game.ReplicatedStorage.DeepCopy)(v181);
    return v0.FromData(v182);
end;
v0.Equals = function(v183, v184) --[[ Line: 888 ]] --[[ Name: Equals ]]
    if not v184 then
        return false;
    elseif v183 == v184 then
        return true;
    else
        local l_IDs_1 = v184.IDs;
        if not l_IDs_1 then
            return false;
        else
            for v186, v187 in ipairs(v183.IDs) do
                if v187 ~= l_IDs_1[v186] then
                    return false;
                end;
            end;
            return true;
        end;
    end;
end;
v0.ToUniqueTag = function(v188) --[[ Line: 909 ]] --[[ Name: ToUniqueTag ]]
    local v189 = "";
    for _, v191 in ipairs(v188.IDs) do
        v189 = v189 .. "_" .. tostring(v191);
    end;
    return v189;
end;
v0.GetIDString = v0.ToUniqueTag;
v0.GetDisplayName = function(v192) --[[ Line: 920 ]] --[[ Name: GetDisplayName ]]
    local l_v192_TypeDef_0 = v192:GetTypeDef();
    if not l_v192_TypeDef_0 then
        print("no type def ??? type " .. tostring(v192.T));
    end;
    return l_v192_TypeDef_0.DisplayName;
end;
v0.GetDupeFlag = function(v194) --[[ Line: 929 ]] --[[ Name: GetDupeFlag ]]
    return v194.DF ~= nil;
end;
v0.SetDupeFlag = function(v195, v196) --[[ Line: 934 ]] --[[ Name: SetDupeFlag ]]
    if v196 then
        v195.DF = 1;
        return;
    else
        v195.DF = nil;
        return;
    end;
end;
v0.GetValidatedFlag = function(v197) --[[ Line: 942 ]] --[[ Name: GetValidatedFlag ]]
    return v197.VF ~= nil;
end;
v0.SetValidatedFlag = function(v198, v199) --[[ Line: 946 ]] --[[ Name: SetValidatedFlag ]]
    if v199 then
        v198.VF = 1;
        return;
    else
        v198.VF = nil;
        return;
    end;
end;
v0.BeeFileMeetsReqs = function(v200, v201) --[[ Line: 960 ]] --[[ Name: BeeFileMeetsReqs ]]
    local l_v200_TypeDef_0 = v200:GetTypeDef();
    if not l_v200_TypeDef_0 then
        return false;
    else
        local v203, v204 = l_v200_TypeDef_0:CheckReqs(v201);
        return v203, v204;
    end;
end;
v0.GetIndexInBeeFile = function(v205, v206) --[[ Line: 978 ]] --[[ Name: GetIndexInBeeFile ]]
    if not v206.Equips then
        return nil;
    else
        for v207, v208 in ipairs(v206.Equips) do
            if v205:Equals(v208) then
                return v207;
            end;
        end;
        return nil;
    end;
end;
v0.IsEquippedToBeeFile = function(v209, v210) --[[ Line: 998 ]] --[[ Name: IsEquippedToBeeFile ]]
    return v209:GetIndexInBeeFile(v210) ~= nil;
end;
local function v216(v211) --[[ Line: 1010 ]] --[[ Name: dynamicBeeResolve ]]
    if require(game.ReplicatedStorage.IsServer) then
        local v212 = require(game.ServerStorage.BeeManager);
        local v213 = v212:BeeByFile(v211);
        local v214 = nil;
        if v213 then
            v212:RefreshByFile(v211);
            v214 = v213.Owner;
        else
            local v215 = require(game.ServerStorage.BeeStatsManager);
            v215.UpdateBeeAppearance(v211);
            v214 = v215.FileToOwner(v211);
        end;
        if v214 then
            require(game.ServerStorage.BeequipManager.BeequipHiveBonuses).Update(v214);
            return;
        end;
    else
        require(game.ReplicatedStorage.Beequips.BeequipHiveView).Update(true, false);
        require(game.ReplicatedStorage.Gui.BeeInspector).UpdateStatBoxToActiveSlot();
    end;
end;
v0.Equip = function(v217, v218, v219, v220) --[[ Line: 1069 ]] --[[ Name: Equip ]]
    -- upvalues: v216 (copy)
    if not v220 and not v217:CanEquipToBee(v218) then
        return false;
    else
        if not v218.Equips then
            v218.Equips = {
                v217
            };
        else
            table.insert(v218.Equips, v217);
        end;
        if not v219 then
            require(script.Parent).ResolveBeeFileStatMods(v218);
            v216(v218);
        end;
        return true;
    end;
end;
v0.CanEquipToBee = function(v221, v222) --[[ Line: 1106 ]] --[[ Name: CanEquipToBee ]]
    if not v221:BeeFileMeetsReqs(v222) then
        return false, "The bee does not meet the equip requirements";
    elseif not v222.Equips then
        return true;
    elseif not require(script.Parent).BeeFileHasSpace(v222) then
        return false, "The bee already has a Beequip";
    elseif v221:GetIndexInBeeFile(v222) then
        return false, "This Beequip is already equipped";
    else
        return true;
    end;
end;
v0.GetAbilitiesForBee = function(v223, v224) --[[ Line: 1136 ]] --[[ Name: GetAbilitiesForBee ]]
    local l_v223_TypeDef_0 = v223:GetTypeDef();
    if not l_v223_TypeDef_0:CheckReqs(v224) then
        return nil;
    else
        local l_l_v223_TypeDef_0_AbilitiesForBee_0 = l_v223_TypeDef_0:GetAbilitiesForBee(v224);
        local _, _, v229 = v223:GenerateModifiers();
        if l_l_v223_TypeDef_0_AbilitiesForBee_0 then
            for _, v231 in ipairs(l_l_v223_TypeDef_0_AbilitiesForBee_0) do
                table.insert(v229, v231);
            end;
        end;
        if #v229 <= 0 then
            v229 = nil;
        end;
        return v229;
    end;
end;
v0.Unequip = function(v232, v233, v234, v235) --[[ Line: 1162 ]] --[[ Name: Unequip ]]
    -- upvalues: v216 (copy)
    if not v235 then
        v235 = v232:GetIndexInBeeFile(v233);
        if not v235 then
            return false;
        end;
    end;
    table.remove(v233.Equips, v235);
    if not v234 then
        require(script.Parent).ResolveBeeFileStatMods(v233);
        v216(v233);
    end;
    return true;
end;
v0.LocationInPlayerStats = function(v236, v237, v238) --[[ Line: 1201 ]] --[[ Name: LocationInPlayerStats ]]
    -- upvalues: v1 (copy)
    local l_Beequips_0 = v237.Beequips;
    local v240 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    for v241, v242 in ipairs(l_Beequips_0.Case) do
        if v240.FromData(v242):BeequipEquals(v236) then
            return true, "Case", v241;
        end;
    end;
    if v238 then
        return false;
    else
        for _, v244 in ipairs(v1.STORAGE_ARRAY_NAMES) do
            for v245, v246 in ipairs(l_Beequips_0[v244]) do
                if v236:Equals(v246) then
                    return true, v244, v245;
                end;
            end;
        end;
        return false;
    end;
end;
v0.ToCaseEntry = function(v247, v248) --[[ Line: 1232 ]] --[[ Name: ToCaseEntry ]]
    local v249, v250, v251 = v247:LocationInPlayerStats(v248, true);
    if not v249 or v250 ~= "Case" then
        return nil;
    else
        return v248.Beequips.Case[v251], v251;
    end;
end;
v0.GiveToPlayerStats = function(v252, v253) --[[ Line: 1244 ]] --[[ Name: GiveToPlayerStats ]]
    -- upvalues: v1 (copy)
    return v1.GiveBeequipToPlayerStats(v253, v252);
end;
local function _() --[[ Line: 1258 ]] --[[ Name: getClientStats ]]
    return require(game.ReplicatedStorage.ClientStatCache):Get();
end;
v0.ToClientCaseEntry = function(v255) --[[ Line: 1263 ]] --[[ Name: ToClientCaseEntry ]]
    local v256 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v256 then
        return nil;
    else
        return v255:ToCaseEntry(v256);
    end;
end;
v0.ClientIsEquipped = function(v257) --[[ Line: 1269 ]] --[[ Name: ClientIsEquipped ]]
    local v258 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v258 then
        return false;
    else
        local v259 = v257:ToCaseEntry(v258);
        if not v259 then
            return false;
        else
            return v259:IsEquipped();
        end;
    end;
end;
v0.MAX_WAXES = 5;
v0.CanApplyWaxes = function(v260, _) --[[ Line: 1317 ]] --[[ Name: CanApplyWaxes ]]
    -- upvalues: v0 (copy)
    local l_v260_WaxHistory_0 = v260:GetWaxHistory();
    if not l_v260_WaxHistory_0 then
        return true;
    elseif #l_v260_WaxHistory_0 >= v0.MAX_WAXES then
        return false, "This Beequip already has " .. v0.MAX_WAXES .. " Waxes", true, false;
    else
        return true;
    end;
end;
v0.AppendWaxHistory = function(v263, v264) --[[ Line: 1334 ]] --[[ Name: AppendWaxHistory ]]
    local l_v263_WaxHistory_0 = v263:GetWaxHistory();
    if not l_v263_WaxHistory_0 then
        l_v263_WaxHistory_0 = {};
        v263:SetWaxHistory(l_v263_WaxHistory_0);
    end;
    table.insert(l_v263_WaxHistory_0, v264);
end;
v0.ApplyUpgradeWax = function(v266, v267, _, v269, v270) --[[ Line: 1347 ]] --[[ Name: ApplyUpgradeWax ]]
    -- upvalues: v0 (copy)
    if v269 == nil then
        v269 = 1;
    end;
    local l_v266_TypeDef_0 = v266:GetTypeDef();
    if not l_v266_TypeDef_0 then
        return false, "Invalid Beequip type", false;
    elseif v269 < 1 and v270 and l_v266_TypeDef_0.Permanent then
        return false, "Cannot use this wax on a Permanent Beequip", true, false;
    else
        local l_v266_WaxHistory_0 = v266:GetWaxHistory();
        if not l_v266_WaxHistory_0 then
            l_v266_WaxHistory_0 = {};
            v266:SetWaxHistory(l_v266_WaxHistory_0);
        end;
        if #l_v266_WaxHistory_0 >= v0.MAX_WAXES then
            return false, "This Beequip already has " .. v0.MAX_WAXES .. " Waxes", true, false;
        else
            local v273 = {
                v267, 
                false
            };
            table.insert(l_v266_WaxHistory_0, v273);
            if v269 < 1 and v269 < math.random() then
                local _ = nil;
                return false, v270 and "The Wax destroyed the Beequip..." or "The Wax didn't seem to help...", false, v270;
            else
                v273[2] = true;
                v273[3] = math.random(16);
                return true, "The Wax improved the Beequip!", false, false;
            end;
        end;
    end;
end;
v0.RemoveWaxes = function(v275, _, _, _, _) --[[ Line: 1413 ]] --[[ Name: RemoveWaxes ]]
    v275:SetWaxHistory(nil);
    return true, nil, false, false;
end;
return v0;