local v0 = {};
local v1 = require(game.ReplicatedStorage.OsTime);
local _ = {};
local v3 = {};
for _, v5 in ipairs(script:GetChildren()) do
    v3[v5.Name] = require(v5);
end;
local function v14(v6, v7, v8) --[[ Line: 64 ]] --[[ Name: modsAreSame ]]
    if v6 == v7 then
        return true;
    else
        if v8 then
            local v9 = v6.Start - v7.Start;
            if v9 > 0.1 or v9 < -0.1 then
                return false;
            end;
        end;
        for v10, v11 in pairs(v6) do
            if v10 ~= "Start" and v7[v10] ~= v11 then
                return false;
            end;
        end;
        for v12, v13 in pairs(v7) do
            if v12 ~= "Start" and v6[v12] ~= v13 then
                return false;
            end;
        end;
        return true;
    end;
end;
local function _(v15) --[[ Line: 92 ]] --[[ Name: paramsTag ]]
    if v15 == nil then
        return "_";
    else
        local v16 = "";
        for v17, v18 in pairs(v15) do
            v16 = v16 .. v17 .. ":" .. v18 .. ",";
        end;
        return v16;
    end;
end;
local function v29(v20) --[[ Line: 106 ]] --[[ Name: tagToParams ]]
    if v20 == "_" then
        return nil;
    else
        local v21 = {};
        local v22 = string.split(v20 .. ",");
        for _, v24 in ipairs(v22) do
            local v25 = string.split(v24, ":");
            local v26 = v25[1];
            local v27 = v25[2];
            local v28 = tonumber(v27);
            if v28 then
                v27 = v28;
            end;
            v21[v26] = v27;
        end;
        return v21;
    end;
end;
local function v43(v30, v31, v32, v33, v34) --[[ Line: 136 ]] --[[ Name: forEachMod ]]
    local l_Modifiers_0 = v31.Modifiers;
    if not l_Modifiers_0 then
        return;
    else
        for v36, v37 in pairs(l_Modifiers_0) do
            for v38, v39 in pairs(v37) do
                local l_Mods_0 = v39.Mods;
                for _, v42 in ipairs(l_Mods_0) do
                    v30(v42, v31, v32, v33, v36, v38);
                    if v34 and v34.Break then
                        return;
                    end;
                end;
            end;
        end;
        return;
    end;
end;
v0.ForEachMod = function(v44, v45, _) --[[ Line: 153 ]] --[[ Name: ForEachMod ]]
    -- upvalues: v43 (copy)
    local v47, v48, v49 = v44();
    if not v47 then
        return;
    else
        v43(v45, v47, v48, v49);
        return;
    end;
end;
v0.CullTransientMods = function(v50) --[[ Line: 160 ]] --[[ Name: CullTransientMods ]]
    -- upvalues: v3 (copy)
    local v51, _, _ = v50();
    if not v51 then
        return;
    else
        local l_Modifiers_1 = v51.Modifiers;
        local v55 = {};
        for v56, v57 in pairs(l_Modifiers_1) do
            if v3[v56] ~= nil then
                local v58 = false;
                local v59 = {};
                for v60, v61 in pairs(v57) do
                    local l_Mods_1 = v61.Mods;
                    local v63 = {};
                    for _, v65 in ipairs(l_Mods_1) do
                        if not v65.Transient then
                            table.insert(v63, v65);
                        end;
                    end;
                    if #v63 > 0 then
                        v58 = true;
                        v61.Mods = v63;
                        v59[v60] = v61;
                    end;
                end;
                if v58 then
                    v55[v56] = v59;
                end;
            end;
        end;
        v51.Modifiers = v55;
        return;
    end;
end;
v0.CullOfflineLimitMods = function(v66) --[[ Line: 197 ]] --[[ Name: CullOfflineLimitMods ]]
    -- upvalues: v3 (copy)
    local v67 = v66.OfflineTime or 0;
    if v67 < 0 then
        v67 = 0;
    end;
    if not v66 then
        return;
    else
        local l_Modifiers_2 = v66.Modifiers;
        local v69 = {};
        for v70, v71 in pairs(l_Modifiers_2) do
            if v3[v70] ~= nil then
                local v72 = false;
                local v73 = {};
                for v74, v75 in pairs(v71) do
                    local l_Mods_2 = v75.Mods;
                    local v77 = {};
                    for _, v79 in ipairs(l_Mods_2) do
                        if not v79.OfflineLimit or v67 < v79.OfflineLimit then
                            table.insert(v77, v79);
                        end;
                    end;
                    if #v77 > 0 then
                        v72 = true;
                        v75.Mods = v77;
                        v73[v74] = v75;
                    end;
                end;
                if v72 then
                    v69[v70] = v73;
                end;
            end;
        end;
        v66.Modifiers = v69;
        return;
    end;
end;
v0.CullLostOnDeathMods = function(v80) --[[ Line: 256 ]] --[[ Name: CullLostOnDeathMods ]]
    -- upvalues: v3 (copy), v0 (copy)
    local v81, v82, v83, v84, v85 = v80();
    if not v81 then
        return;
    else
        local l_Modifiers_3 = v81.Modifiers;
        local v87 = {};
        local v88 = {
            Remove = {}, 
            Change = {}
        };
        for v89, v90 in pairs(l_Modifiers_3) do
            if v3[v89] ~= nil then
                local v91 = false;
                local v92 = {};
                for v93, v94 in pairs(v90) do
                    local l_Mods_3 = v94.Mods;
                    local v96 = {};
                    for _, v98 in ipairs(l_Mods_3) do
                        if not v98.LostOnDeath then
                            table.insert(v96, v98);
                        end;
                    end;
                    if #v96 > 0 then
                        v91 = true;
                        v94.Mods = v96;
                        v92[v93] = v94;
                        if #v96 ~= #l_Mods_3 then
                            table.insert(v88.Change, {
                                v89, 
                                v93, 
                                v94.Params
                            });
                        end;
                    else
                        table.insert(v88.Remove, {
                            v89, 
                            v93, 
                            v94.Params
                        });
                    end;
                end;
                if v91 then
                    v87[v89] = v92;
                end;
            end;
        end;
        v81.Modifiers = v87;
        if v82 == nil then
            return;
        else
            for v99, v100 in pairs(v88) do
                for _, v102 in ipairs(v100) do
                    local v103 = v0.Resolve(v81, v82, v102[1], v102[2], v84, v85);
                    local v104 = v3[v102[1]];
                    if v104.Effect ~= nil then
                        v104.Effect(v99, v102[3], v83, v81, v103);
                    end;
                end;
            end;
            return;
        end;
    end;
end;
local function v131(v105, v106, v107, v108, v109) --[[ Line: 323 ]] --[[ Name: removeExpiredMods ]]
    -- upvalues: v3 (copy), v1 (copy), v0 (copy)
    if v105 == nil then
        return;
    else
        if v106 and v105.ModifierCaches then
            v108 = v108 or v105.ModifierCaches.Base;
            v109 = v109 or v105.ModifierCaches.Multiplier;
        end;
        local l_Modifiers_4 = v105.Modifiers;
        local v111 = {};
        v105.Modifiers = v111;
        local v112 = {
            Remove = {}, 
            Change = {}
        };
        for v113, v114 in pairs(l_Modifiers_4) do
            if v3[v113] ~= nil then
                local v115 = false;
                local v116 = {};
                for v117, v118 in pairs(v114) do
                    local l_Mods_4 = v118.Mods;
                    local v120 = {};
                    local v121 = false;
                    for _, v123 in ipairs(l_Mods_4) do
                        local l_Dur_0 = v123.Dur;
                        if not v123.Removed then
                            if l_Dur_0 ~= nil then
                                if v1() - v123.Start < l_Dur_0 then
                                    v121 = v121 or v123.ScaleWithDur;
                                    table.insert(v120, v123);
                                end;
                            else
                                table.insert(v120, v123);
                            end;
                        end;
                    end;
                    if #v120 <= 0 then
                        table.insert(v112.Remove, {
                            v113, 
                            v117, 
                            v118.Params
                        });
                    else
                        v115 = true;
                        v118.Mods = v120;
                        v116[v117] = v118;
                        if v121 or #v120 ~= #l_Mods_4 then
                            table.insert(v112.Change, {
                                v113, 
                                v117, 
                                v118.Params
                            });
                        end;
                    end;
                end;
                if v115 then
                    v111[v113] = v116;
                end;
            end;
        end;
        v105.Modifiers = v111;
        if v106 == nil then
            return v112;
        else
            for v125, v126 in pairs(v112) do
                for _, v128 in ipairs(v126) do
                    local v129 = v0.Resolve(v105, v106, v128[1], v128[2], v108, v109);
                    local v130 = v3[v128[1]];
                    if v130.Effect ~= nil then
                        v130.Effect(v125, v128[3], v107, v105, v129);
                    end;
                end;
            end;
            return v112;
        end;
    end;
end;
v0.ParamsTag = function(v132) --[[ Line: 416 ]] --[[ Name: ParamsTag ]]
    if v132 == nil then
        return "_";
    else
        local v133 = "";
        for v134, v135 in pairs(v132) do
            v133 = v133 .. v134 .. ":" .. v135 .. ",";
        end;
        return v133;
    end;
end;
v0.Find = function(v136, v137, v138) --[[ Line: 421 ]] --[[ Name: Find ]]
    local l_Type_0 = v136.Type;
    local l_Params_0 = v136.Params;
    local v141;
    if l_Params_0 == nil then
        v141 = "_";
    else
        local v142 = "";
        for v143, v144 in pairs(l_Params_0) do
            v142 = v142 .. v143 .. ":" .. v144 .. ",";
        end;
        v141 = v142;
    end;
    l_Params_0 = v137.Modifiers[l_Type_0];
    if l_Params_0 == nil then
        return nil;
    else
        local v145 = l_Params_0[v141];
        if v145 == nil then
            return nil;
        else
            local l_Mods_5 = v145.Mods;
            if l_Mods_5 == nil or #l_Mods_5 == 0 then
                return nil;
            else
                if v136.Stack == nil then
                    local _ = "Parallel";
                end;
                local _ = v136.Op;
                local l_Src_0 = v136.Src;
                local l_BuffID_0 = v136.BuffID;
                local _ = v136.Value;
                for _, v153 in ipairs(l_Mods_5) do
                    if l_Src_0 == v153.Src and (v138 or l_BuffID_0 == v136.BuffID) then
                        return v153, v141;
                    end;
                end;
                return nil;
            end;
        end;
    end;
end;
v0.DeleteByType = function(v154, v155) --[[ Line: 473 ]] --[[ Name: DeleteByType ]]
    if v155.Modifiers[v154] == nil then
        return false;
    else
        v155.Modifiers[v154] = nil;
        return true;
    end;
end;
v0.DeleteByTypeAndParams = function(v156, v157) --[[ Line: 482 ]] --[[ Name: DeleteByTypeAndParams ]]
    local v158 = v157.Modifiers[v156.Type];
    if v158 == nil then
        return false;
    else
        local l_Params_1 = v156.Params;
        local v160;
        if l_Params_1 == nil then
            v160 = "_";
        else
            local v161 = "";
            for v162, v163 in pairs(l_Params_1) do
                v161 = v161 .. v162 .. ":" .. v163 .. ",";
            end;
            v160 = v161;
        end;
        l_Params_1 = v158[v160];
        if l_Params_1 == nil then
            return false;
        else
            l_Params_1[v160] = nil;
            return true;
        end;
    end;
end;
v0.DeleteBySource = function(v164, v165) --[[ Line: 503 ]] --[[ Name: DeleteBySource ]]
    local l_Type_1 = v164.Type;
    local l_Params_2 = v164.Params;
    local v168;
    if l_Params_2 == nil then
        v168 = "_";
    else
        local v169 = "";
        for v170, v171 in pairs(l_Params_2) do
            v169 = v169 .. v170 .. ":" .. v171 .. ",";
        end;
        v168 = v169;
    end;
    l_Params_2 = v165.Modifiers[l_Type_1];
    if l_Params_2 == nil then
        return false;
    else
        local v172 = l_Params_2[v168];
        if v172 == nil then
            return false;
        else
            local l_Mods_6 = v172.Mods;
            if l_Mods_6 == nil or #l_Mods_6 == 0 then
                return false;
            else
                if v164.Stack == nil then
                    local _ = "Parallel";
                end;
                local _ = v164.Op;
                local l_Src_1 = v164.Src;
                local _ = v164.BuffID;
                local _ = v164.Value;
                local v179 = {};
                local v180 = false;
                for _, v182 in ipairs(l_Mods_6) do
                    if l_Src_1 ~= v182.Src then
                        table.insert(v179, l_Src_1);
                        v180 = true;
                    end;
                end;
                if #v179 <= 0 then
                    v179 = nil;
                end;
                v172.Mods = v179;
                return v180;
            end;
        end;
    end;
end;
v0.AdjustCombo = function(v183, v184) --[[ Line: 555 ]] --[[ Name: AdjustCombo ]]
    local v185 = v183.Combo or 1;
    v183.Combo = v184;
    if v183.Constant then
        return;
    elseif v183.ValuePerStack then
        v183.Value = v183.MinValue + v183.ValuePerStack * (v184 - 1);
        return;
    else
        local _ = nil;
        if v183.Op == "Add" then
            v183.Value = v183.Value / v185 * v184;
            return;
        else
            if v183.Op == "Mul" then
                v183.Value = 1 + v184 * ((v183.Value - 1) / v185);
            end;
            return;
        end;
    end;
end;
v0.Apply = function(v187, v188, v189) --[[ Line: 584 ]] --[[ Name: Apply ]]
    -- upvalues: v3 (copy), v0 (copy), v1 (copy)
    if not v189 then
        v189 = 1;
    end;
    if v187.Removed == true then
        return;
    else
        local v190 = v3[v187.Type];
        if v190 == nil then
            return;
        else
            local v191, v192, v193, v194, v195 = v188();
            if v191 == nil then
                return;
            else
                local l_Stack_0 = v187.Stack;
                if l_Stack_0 == nil then
                    l_Stack_0 = "Parallel";
                end;
                if l_Stack_0 ~= "Parallel" then
                    local v197 = true;
                    if l_Stack_0 ~= "Refresh" then
                        v197 = true;
                        if l_Stack_0 ~= "Extend" then
                            v197 = l_Stack_0 == "Combo";
                        end;
                    end;
                    local v198, v199 = v0.Find(v187, v191, v197);
                    if v198 then
                        if (v198.Stack or "Parallel") ~= l_Stack_0 then
                            print("mismatch of modifier stack, mod src " .. tostring(v187.Src));
                        elseif v198.Op and v198.Op ~= v187.Op then
                            v198.Op = v187.Op;
                            v198.Value = v187.Value;
                            v198.MinValue = v187.MinValue;
                            v198.MaxValue = v187.MaxValue;
                            if v187.FillDur then
                                local v200 = (v198.MinDurInc or 0) + v198.DurInc * v189;
                                v198.Start = math.min(v1(), v198.Start + v200);
                            end;
                            local l_Type_2 = v187.Type;
                            local l_Params_3 = v187.Params;
                            local v203 = v0.Resolve(v191, v192, l_Type_2, v199, v194, v195);
                            if v190.Effect ~= nil then
                                v190.Effect("Apply", l_Params_3, v193, v191, v203);
                            end;
                        else
                            local v204 = false;
                            if l_Stack_0 == "Refresh" then
                                v198.Start = v1();
                                if v187.Op == "Set" then
                                    v204 = true;
                                end;
                            elseif l_Stack_0 == "Extend" then
                                if v187.FillDur then
                                    local v205 = (v198.MinDurInc or 0) + v198.DurInc * v189;
                                    v198.Start = math.min(v1(), v198.Start + v205);
                                else
                                    local v206 = v198.Dur + v187.Dur * v189;
                                    if v187.MaxDur and v187.MaxDur <= v206 then
                                        local v207 = v206 - v187.MaxDur;
                                        v198.Start = math.min(v1(), v198.Start + v207);
                                        v206 = v187.MaxDur;
                                    end;
                                    v198.Dur = v206;
                                end;
                            elseif l_Stack_0 == "Combo" then
                                if not v198.FixedDur and v198.Dur then
                                    v198.Start = v1();
                                end;
                                local l_Combo_0 = v198.Combo;
                                if l_Combo_0 == nil then
                                    l_Combo_0 = 1;
                                end;
                                l_Combo_0 = l_Combo_0 + v189;
                                if v198.MaxCombo and v198.MaxCombo < l_Combo_0 then
                                    l_Combo_0 = v198.MaxCombo;
                                end;
                                v198.Combo = l_Combo_0;
                                if not v198.Constant then
                                    if v187.ValuePerStack then
                                        v198.Value = v187.Value + v187.ValuePerStack * (l_Combo_0 - 1);
                                    elseif v198.Op == "Add" then
                                        v198.Value = l_Combo_0 * v187.Value;
                                    elseif v198.Op == "Mul" then
                                        v198.Value = 1 + l_Combo_0 * (v187.Value - 1);
                                    end;
                                end;
                                v204 = true;
                            end;
                            if v204 then
                                local l_Type_3 = v187.Type;
                                local l_Params_4 = v187.Params;
                                local v211 = v0.Resolve(v191, v192, l_Type_3, v199, v194, v195);
                                if v190.Effect ~= nil then
                                    v190.Effect("Apply", l_Params_4, v193, v191, v211);
                                end;
                            end;
                        end;
                        return v199, v198;
                    end;
                end;
                if v187.FillDur then
                    local v212 = v1() - v187.Dur;
                    local v213 = v187.DurInc * 1;
                    local v214 = nil;
                    v214 = v189 > 1 and 0 or v187.MinDurInc or 0;
                    v187.Start = v212 + v213 + v214;
                else
                    v187.Start = v1();
                end;
                local v215 = nil;
                if v189 and v189 > 1 then
                    v215 = {};
                    for v216, v217 in pairs(v187) do
                        v215[v216] = v217;
                    end;
                end;
                local l_Type_4 = v187.Type;
                local l_Params_5 = v187.Params;
                local v220;
                if l_Params_5 == nil then
                    v220 = "_";
                else
                    local v221 = "";
                    for v222, v223 in pairs(l_Params_5) do
                        v221 = v221 .. v222 .. ":" .. v223 .. ",";
                    end;
                    v220 = v221;
                end;
                v187.Type = nil;
                v187.Params = nil;
                local _ = v191.Modifiers;
                if v191.Modifiers[l_Type_4] == nil then
                    v191.Modifiers[l_Type_4] = {};
                end;
                if v191.Modifiers[l_Type_4][v220] == nil then
                    v191.Modifiers[l_Type_4][v220] = {
                        Params = l_Params_5, 
                        Mods = {}
                    };
                end;
                table.insert(v191.Modifiers[l_Type_4][v220].Mods, v187);
                local v225 = v0.Resolve(v191, v192, l_Type_4, v220, v194, v195);
                if v190.Effect ~= nil then
                    v190.Effect("Apply", l_Params_5, v193, v191, v225);
                end;
                v187.Removed = false;
                if v189 and v189 > 1 then
                    return v0.Apply(v215, v188, v189 - 1);
                else
                    return v220, v187;
                end;
            end;
        end;
    end;
end;
v0.Remove = function(v226, v227, v228, v229) --[[ Line: 875 ]] --[[ Name: Remove ]]
    -- upvalues: v3 (copy), v14 (copy), v0 (copy)
    if v228.Removed then
        return false;
    else
        local v230, v231, v232, v233, v234 = v229();
        if v230 == nil then
            return false;
        else
            local v235 = v3[v226];
            if v235 == nil then
                return false;
            elseif v230.Modifiers[v226] == nil then
                return false;
            else
                local v236 = v230.Modifiers[v226][v227];
                if v236 == nil then
                    return false;
                else
                    local l_Mods_7 = v236.Mods;
                    local l_Stack_1 = v228.Stack;
                    if l_Stack_1 == nil then
                        l_Stack_1 = "Parallel";
                    end;
                    local v239 = l_Stack_1 == "Parallel";
                    local v240 = {};
                    local v241 = false;
                    for _, v243 in ipairs(l_Mods_7) do
                        if not v14(v228, v243, v239) then
                            table.insert(v240, v243);
                        else
                            v241 = true;
                        end;
                    end;
                    if not v241 then
                        print("i could not find the mod...");
                        return false;
                    else
                        v228.Removed = true;
                        if #v240 > 0 then
                            v236.Mods = v240;
                        else
                            v230.Modifiers[v226][v227] = nil;
                        end;
                        local v244 = v0.Resolve(v230, v231, v226, v227, v233, v234);
                        if v235.Effect ~= nil then
                            v235.Effect("Remove", v236.Params, v232, v230, v244);
                        end;
                        return true;
                    end;
                end;
            end;
        end;
    end;
end;
v0.ResolveModDurPercentRemaining = function(v245) --[[ Line: 948 ]] --[[ Name: ResolveModDurPercentRemaining ]]
    -- upvalues: v1 (copy)
    local l_Dur_1 = v245.Dur;
    if not l_Dur_1 then
        return 1;
    else
        local l_Start_0 = v245.Start;
        if not l_Start_0 then
            return 1;
        else
            local _ = 0;
            return (math.clamp(1 - (v1() - l_Start_0) / l_Dur_1, 0, 1));
        end;
    end;
end;
v0.ResolveModMaxValue = function(v249) --[[ Line: 976 ]] --[[ Name: ResolveModMaxValue ]]
    return v249.MaxValue or v249.Value;
end;
v0.ResolveModValue = function(v250) --[[ Line: 982 ]] --[[ Name: ResolveModValue ]]
    -- upvalues: v0 (copy)
    if not v250.ScaleWithDur then
        return v250.Value;
    else
        local v251 = nil;
        v251 = v250.Constant and 1 or v0.ResolveModDurPercentRemaining(v250);
        if v250.ScalingPower then
            v251 = math.pow(v251, v250.ScalingPower);
        end;
        local v252 = v250.MinValue or 0;
        return v252 + ((v250.MaxValue or v250.Value) - v252) * v251;
    end;
end;
v0.ResolveFromCache = function(v253, v254, v255) --[[ Line: 1007 ]] --[[ Name: ResolveFromCache ]]
    -- upvalues: v0 (copy)
    if not v253 then
        return nil;
    else
        local l_ModifierCaches_0 = v253.ModifierCaches;
        if not l_ModifierCaches_0 then
            return v0.Resolve(v253, nil, v254, v255);
        else
            local v257 = l_ModifierCaches_0.Value[v254];
            if not v257 then
                return v0.Resolve(v253, nil, v254, v255);
            else
                v257 = v257[v255];
                if not v257 then
                    return v0.Resolve(v253, nil, v254, v255);
                else
                    return v257, l_ModifierCaches_0.Base[v254][v255], l_ModifierCaches_0.Multiplier[v254][v255];
                end;
            end;
        end;
    end;
end;
v0.Resolve = function(v258, v259, v260, v261, v262, v263) --[[ Line: 1035 ]] --[[ Name: Resolve ]]
    -- upvalues: v3 (copy), v0 (copy)
    if not v258 then
        return nil;
    else
        local v264 = v3[v260];
        local v265 = v264.Base(v258);
        local l_v265_0 = v265;
        local v267 = 1;
        local v268 = require(game.ReplicatedStorage.StatTools).CheckIfRoboBearChallengeRoundIsRunning(v258);
        local v269 = v258.Modifiers[v260];
        if v269 ~= nil then
            local v270 = v269[v261];
            if v270 ~= nil then
                local l_Mods_8 = v270.Mods;
                if l_Mods_8 ~= nil and #l_Mods_8 > 0 then
                    local v272 = nil;
                    for _, v274 in ipairs(l_Mods_8) do
                        if v274.Op == "Set" and (not v268 or not v274.RBCDisable) then
                            if v272 == nil then
                                v272 = v274;
                            elseif v274.Start > v272.Start then
                                v272 = v274;
                            end;
                        end;
                    end;
                    if v272 then
                        v265 = v272.Value;
                    end;
                    for _, v276 in ipairs(l_Mods_8) do
                        if v276.Op == "Add" and (not v268 or not v276.RBCDisable) then
                            v265 = v265 + v0.ResolveModValue(v276);
                        end;
                    end;
                    l_v265_0 = v265;
                    for _, v278 in ipairs(l_Mods_8) do
                        if v278.Op == "Mul" and (not v268 or not v278.RBCDisable) then
                            v267 = v267 * v0.ResolveModValue(v278);
                        end;
                    end;
                    if v267 ~= 1 then
                        v265 = v265 * v267;
                    end;
                end;
            end;
        end;
        if v264.Max and v264.Max < v265 then
            v265 = v264.Max;
        elseif v264.Min and v265 < v264.Min then
            v265 = v264.Min;
        end;
        if v259 and v258.ModifierCaches then
            v262 = v262 or v258.ModifierCaches.Base;
            v263 = v263 or v258.ModifierCaches.Multiplier;
        end;
        if v259 ~= nil then
            if v259[v260] == nil then
                v259[v260] = {};
            end;
            v259[v260][v261] = v265;
        end;
        if v262 ~= nil then
            if v262[v260] == nil then
                v262[v260] = {};
            end;
            v262[v260][v261] = l_v265_0;
        end;
        if v263 ~= nil then
            if v263[v260] == nil then
                v263[v260] = {};
            end;
            v263[v260][v261] = v267;
        end;
        return v265, l_v265_0, v267;
    end;
end;
v0.ReapplyEffects = function(v279) --[[ Line: 1161 ]] --[[ Name: ReapplyEffects ]]
    -- upvalues: v3 (copy), v0 (copy)
    local v280, v281, v282, v283, v284 = v279();
    if v280 == nil then
        return nil;
    else
        for v285, v286 in pairs(v280.Modifiers) do
            local v287 = v3[v285];
            for v288, v289 in pairs(v286) do
                local v290 = v0.Resolve(v280, v281, v285, v288, v283, v284);
                if v287.Effect ~= nil then
                    v287.Effect("Continue", v289.Params, v282, v280, v290);
                end;
            end;
        end;
        for v291, v292 in pairs(v3) do
            if v292.ForceEffect and not v280.Modifiers[v291] then
                v292.Effect("Continue", {}, v282, v280, v292.Base(v280));
            end;
        end;
        return;
    end;
end;
v0.Initiate = function(v293) --[[ Line: 1198 ]] --[[ Name: Initiate ]]
    -- upvalues: v131 (copy), v0 (copy)
    local v294, _, _, _, _ = v293();
    if v294 == nil then
        return;
    else
        v131(v294);
        v0.CullTransientMods(v293);
        v0.ReapplyEffects(v293);
        return;
    end;
end;
v0.Description = function(v299, v300, v301) --[[ Line: 1218 ]] --[[ Name: Description ]]
    -- upvalues: v3 (copy), v0 (copy)
    local v302 = v3[v299.Type];
    if v302 == nil then
        return "nil";
    else
        local v303 = v0.ResolveModValue(v299, true);
        local v304 = {};
        for v305, v306 in pairs(v299) do
            v304[v305] = v306;
        end;
        if v300 and not v299.Constant then
            if v299.ValuePerStack then
                v303 = v303 + v299.ValuePerStack * (v300 - 1);
            else
                local l_v303_0 = v303;
                if v299.Op == "Mul" then
                    l_v303_0 = l_v303_0 - 1;
                end;
                v303 = v303 + l_v303_0 * (v300 - 1);
            end;
        end;
        if not v301 then
            v301 = 1000;
        end;
        local v308 = nil;
        if type(v303) == "number" then
            v304.Value = math.floor(v303 * v301 + 0.5) / v301;
            v308 = if v299.Op == "Add" then v303 < 0 else v303 < 1;
        end;
        if v302.NegativeIsGood then
            v308 = not v308;
        end;
        return v302.Description(v304, v304.Params), v308;
    end;
end;
v0.FlagForRemovalBySource = function(v309, v310, v311) --[[ Line: 1327 ]] --[[ Name: FlagForRemovalBySource ]]
    -- upvalues: v0 (copy)
    local v312 = false;
    local v313 = false;
    local v314 = nil;
    local v315 = 0;
    v0.ForEachMod(v309, function(v316, _, _, _, _, _) --[[ Line: 1338 ]]
        -- upvalues: v310 (copy), v312 (ref), v315 (ref), v311 (copy), v314 (ref), v313 (ref), v0 (ref)
        if v316.Src == v310 and not v316.Removed then
            v312 = true;
            v315 = v315 + 1;
            if v311 then
                v314 = v316.Combo;
                if not v314 then
                    v314 = 1;
                end;
                v314 = v314 - v311;
                if v314 <= 0 then
                    v316.Removed = true;
                    v313 = true;
                    return;
                else
                    v0.AdjustCombo(v316, v314);
                    return;
                end;
            else
                v316.Removed = true;
                v313 = true;
            end;
        end;
    end);
    return v312, v313, v314;
end;
v0.RemoveFromStatsBySource = function(v322, v323) --[[ Line: 1373 ]] --[[ Name: RemoveFromStatsBySource ]]
    -- upvalues: v43 (copy)
    v43(function(v324, _) --[[ Line: 1379 ]] --[[ Name: remove ]]
        -- upvalues: v323 (copy)
        if v324.Src == v323 and not v324.Removed then
            v324.Removed = true;
        end;
    end, v322);
end;
v0.FlagForRemovalBySources = function(v326, v327) --[[ Line: 1406 ]] --[[ Name: FlagForRemovalBySources ]]
    -- upvalues: v0 (copy)
    local v328 = false;
    local v329 = {};
    local v330 = 0;
    v0.ForEachMod(v326, function(v331, _, _, _, _, _) --[[ Line: 1419 ]]
        -- upvalues: v327 (copy), v328 (ref), v330 (ref), v329 (copy)
        if v327[v331.Src] and not v331.Removed then
            v328 = true;
            v330 = v330 + 1;
            v331.Removed = true;
            v329[v331.Src] = v331.Combo or 1;
        end;
    end);
    return v328, v329;
end;
v0.GetStacksBySource = function(v337, v338) --[[ Line: 1436 ]] --[[ Name: GetStacksBySource ]]
    -- upvalues: v0 (copy)
    local v339 = 0;
    local v340 = {
        Break = false
    };
    v0.ForEachMod(v337, function(v341, _) --[[ Line: 1448 ]]
        -- upvalues: v338 (copy), v339 (ref), v340 (copy)
        if v341.Src == v338 and not v341.Removed then
            v339 = v341.Combo;
            if not v341.Combo then
                v339 = 1;
            end;
            v340.Break = true;
        end;
    end, v340);
    return v339;
end;
v0.GetModsBySource = function(v343, v344) --[[ Line: 1473 ]] --[[ Name: GetModsBySource ]]
    -- upvalues: v43 (copy), v0 (copy)
    local v345 = {};
    local function v348(v346, _) --[[ Line: 1480 ]] --[[ Name: fetchMods ]]
        -- upvalues: v344 (copy), v345 (copy)
        if v346.Src == v344 and not v346.Removed then
            table.insert(v345, v346);
        end;
    end;
    if type(v343) == "table" then
        v43(v348, v343);
        return v345;
    else
        v0.ForEachMod(v343, function(v349, _) --[[ Line: 1491 ]]
            -- upvalues: v344 (copy), v345 (copy)
            if v349.Src == v344 and not v349.Removed then
                table.insert(v345, v349);
            end;
        end);
        return v345;
    end;
end;
v0.FlagForRemovalByBuffID = function(v351, v352) --[[ Line: 1504 ]] --[[ Name: FlagForRemovalByBuffID ]]
    -- upvalues: v0 (copy)
    local v353 = false;
    v0.ForEachMod(v351, function(v354, _) --[[ Line: 1507 ]]
        -- upvalues: v352 (copy), v353 (ref)
        if v354.BuffID == v352 and not v354.Removed then
            v354.Removed = true;
            v353 = true;
        end;
    end);
    return v353;
end;
v0.Update = function(v356) --[[ Line: 1517 ]] --[[ Name: Update ]]
    -- upvalues: v131 (copy)
    local v357, v358, v359, v360, v361 = v356();
    if v357 == nil then
        return;
    else
        local _ = v131(v357, v358, v359, v360, v361);
        return;
    end;
end;
v0.GetBuffs = function(v363, v364) --[[ Line: 1529 ]] --[[ Name: GetBuffs ]]
    -- upvalues: v29 (copy), v3 (copy), v1 (copy)
    if not v364 then
        v364 = v363();
    end;
    local v365 = {};
    local v366 = 0;
    if not v364 then
        return v365, v366;
    else
        local v367 = require(game.ReplicatedStorage.Buffs);
        local v368 = {};
        local function _(v369) --[[ Line: 1551 ]] --[[ Name: cachedPtagToParams ]]
            -- upvalues: v368 (copy), v29 (ref)
            local v370 = v368[v369];
            if v370 then
                return v370;
            else
                v370 = v29(v369);
                v368[v369] = v370;
                return v370;
            end;
        end;
        for v372, v373 in pairs(v364.Modifiers) do
            if v3[v372] then
                for v374, v375 in pairs(v373) do
                    local l_Mods_9 = v375.Mods;
                    for _, v378 in ipairs(l_Mods_9) do
                        local l_BuffID_2 = v378.BuffID;
                        if l_BuffID_2 then
                            if not v367.Get(v378.Src) then
                                print("buff " .. tostring(v378.Src) .. " was removed from game");
                                v378.Removed = true;
                            else
                                v367.AssertModToBuffType(v378, v378.Src);
                                local v380 = v365[l_BuffID_2];
                                if not v380 then
                                    local l_Dur_2 = v378.Dur;
                                    local v382 = 0;
                                    if l_Dur_2 then
                                        local l_Start_1 = v378.Start;
                                        v382 = (v1() - l_Start_1) / l_Dur_2;
                                    end;
                                    v380 = {
                                        Type = v378.Src, 
                                        Start = v378.Start, 
                                        Progress = v382, 
                                        Dur = l_Dur_2, 
                                        Combo = v378.Combo, 
                                        Mods = {}
                                    };
                                    v365[l_BuffID_2] = v380;
                                    v366 = v366 + 1;
                                end;
                                if v380 then
                                    local v384 = {};
                                    for v385, v386 in pairs(v378) do
                                        v384[v385] = v386;
                                    end;
                                    v384.Type = v372;
                                    local v387 = v368[v374];
                                    local v388;
                                    if v387 then
                                        v388 = v387;
                                    else
                                        v387 = v29(v374);
                                        v368[v374] = v387;
                                        v388 = v387;
                                    end;
                                    v384.Params = v388;
                                    table.insert(v380.Mods, v384);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        return v365, v366;
    end;
end;
v0.FixPermStacks = function(v389, _) --[[ Line: 1701 ]] --[[ Name: FixPermStacks ]]
    -- upvalues: v0 (copy)
    local v391 = {
        ["Tabby Love"] = true, 
        ["Polar Power"] = true
    };
    local v392 = {};
    v0.ForEachMod(v389, function(v393, _) --[[ Line: 1713 ]]
        -- upvalues: v391 (copy), v392 (copy)
        if not v393.Src or not v391[v393.Src] or not v393.BuffID then
            return;
        else
            local v395 = v392[v393.Src];
            if not v395 then
                v395 = {};
                v392[v393.Src] = v395;
            end;
            if v395["" .. v393.BuffID] then
                return;
            else
                local v396 = v393.Combo or 1;
                v395["" .. v393.BuffID] = v396;
                return;
            end;
        end;
    end);
    for v397, _ in pairs(v391) do
        v0.FlagForRemovalBySource(v389, v397);
    end;
    v0.Update(v389);
    local v399 = require(game.ReplicatedStorage.Buffs);
    local v400, _, _ = v389();
    for v403, v404 in pairs(v392) do
        local v405 = 0;
        for _, v407 in pairs(v404) do
            v405 = v405 + v407;
        end;
        local v408 = v399.Clone(v403);
        local v409 = v400.Totals.BuffCount or 0;
        v400.Totals.BuffCount = v409 + 1;
        for _, v411 in ipairs(v408.Mods) do
            v411.BuffID = v409;
            local _, _ = v0.Apply(v411, v389, v405);
        end;
    end;
    local v414 = nil;
    v0.ForEachMod(v389, function(v415, _) --[[ Line: 1774 ]]
        -- upvalues: v414 (ref)
        if v414 or v415.Src ~= "Science Enhancement" then
            return;
        else
            v414 = v415.Combo;
            return;
        end;
    end);
    if not v414 then
        v414 = 0;
    end;
    local v417 = v400.Quests.Completed or {};
    local v418 = 0;
    local l_AllQuests_0 = require(game.ReplicatedStorage.Quests):GetAllQuests();
    for _, v421 in ipairs(l_AllQuests_0) do
        if v421.NPC == "Science Bear" and v421.Rewards then
            for _, v423 in ipairs(v421.Rewards) do
                if v423.Category == "Buff" and v423.Type == "Science Enhancement" then
                    for _, v425 in ipairs(v417) do
                        if v425 == v421.Name then
                            v418 = v418 + 1;
                        end;
                    end;
                end;
            end;
        end;
    end;
    if v414 < v418 then
        local v426 = v418 - v414;
        if not v400.Flags then
            v400.Flags = {};
        end;
        v400.Flags.FixedScienceStacks = true;
        local v427 = v399.Clone("Science Enhancement");
        local v428 = v400.Totals.BuffCount or 0;
        v400.Totals.BuffCount = v428 + 1;
        for _, v430 in ipairs(v427.Mods) do
            v430.BuffID = v428;
            local _, _ = v0.Apply(v430, v389, v426);
        end;
    end;
end;
v0.GetBase = function(v433) --[[ Line: 1835 ]] --[[ Name: GetBase ]]
    -- upvalues: v3 (copy)
    local v434 = v3[v433];
    if not v434 then
        error("no stat named " .. v433);
        return nil;
    else
        return v434.Base();
    end;
end;
v0.GetStatOld = function(_, v436, v437, v438) --[[ Line: 1849 ]] --[[ Name: GetStatOld ]]
    -- upvalues: v0 (copy)
    if v437 == nil then
        return v436;
    elseif v436 == nil then
        return nil;
    elseif v436[v437] == nil then
        return v0.GetBase(v437);
    else
        local v439 = v0.ParamsTag(v438);
        local _ = v436[v437][v439];
        return v436[v437][v439];
    end;
end;
v0.GetSummary = function(_) --[[ Line: 1870 ]] --[[ Name: GetSummary ]]

end;
v0.RemoveUnsourcedMods = function(v442) --[[ Line: 1882 ]] --[[ Name: RemoveUnsourcedMods ]]
    local l_Modifiers_6 = v442.Modifiers;
    if not l_Modifiers_6 then
        return;
    else
        local v444 = {};
        local v445 = 0;
        local v446 = 0;
        for v447, v448 in pairs(l_Modifiers_6) do
            if v448 then
                local v449 = {};
                local v450 = 0;
                for v451, v452 in pairs(v448) do
                    if v452 and v452.Mods then
                        local v453 = {};
                        for _, v455 in ipairs(v452.Mods) do
                            if v455.Src then
                                v445 = v445 + 1;
                                table.insert(v453, v455);
                            else
                                v446 = v446 + 1;
                            end;
                        end;
                        if #v453 > 0 then
                            v452.Mods = v453;
                            v450 = v450 + 1;
                            v449[v451] = v452;
                        end;
                    end;
                end;
                if v450 > 0 then
                    v444[v447] = v449;
                end;
            end;
        end;
        v442.Modifiers = v444;
        return;
    end;
end;
v0.Clone = function(v456) --[[ Line: 1936 ]] --[[ Name: Clone ]]
    local v457 = {};
    for v458, v459 in pairs(v456) do
        v457[v458] = v459;
    end;
    return v457;
end;
v0.CloneArray = function(v460) --[[ Line: 1944 ]] --[[ Name: CloneArray ]]
    -- upvalues: v0 (copy)
    local v461 = {};
    for _, v463 in ipairs(v460) do
        table.insert(v461, v0.Clone(v463));
    end;
    return v461;
end;
return v0;