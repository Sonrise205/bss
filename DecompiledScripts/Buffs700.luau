local v0 = {};
local v1 = {};
local v2 = require(game.ReplicatedStorage.StatModifiers);
local v3 = require(game.ReplicatedStorage.OsTime);
local l_Children_0 = script.Init:GetChildren();
for _, v6 in ipairs(l_Children_0) do
    local v7 = require(v6);
    for v8, v9 in pairs(v7) do
        v1[v8] = v9;
    end;
end;
local v10 = {};
local v11 = {};
local v12 = false;
v0.ServerInit = function() --[[ Line: 61 ]] --[[ Name: ServerInit ]]
    -- upvalues: v12 (ref), v10 (copy), v11 (copy)
    if v12 then
        return;
    else
        v12 = true;
        local v13 = require(game.ReplicatedStorage.Events);
        v13.ServerListen("ClientBuffsInit", 1, function(v14) --[[ Line: 75 ]]
            -- upvalues: v10 (ref), v11 (ref), v13 (copy)
            v10[v14] = true;
            local v15 = v11[v14];
            if not v15 then
                return;
            else
                for _, v17 in ipairs(v15) do
                    v13.ServerCall("ServerBuffEvent", v14, v17[1], v17[2], v17[3], v17[4], v17[5], v17[6]);
                end;
                v11[v14] = nil;
                return;
            end;
        end);
        return;
    end;
end;
v0.ServerInitPlayerBuffer = function(v18) --[[ Line: 103 ]] --[[ Name: ServerInitPlayerBuffer ]]
    -- upvalues: v12 (ref), v0 (copy), v11 (copy)
    if not v12 then
        v0.ServerInit();
    end;
    if not v11[v18] then
        v11[v18] = {};
    end;
end;
v0.ServerRemovePlayerBuffer = function(v19) --[[ Line: 117 ]] --[[ Name: ServerRemovePlayerBuffer ]]
    -- upvalues: v10 (copy), v11 (copy)
    v10[v19] = nil;
    v11[v19] = nil;
end;
v0.ServerSendBuffsApply = function(v20, v21) --[[ Line: 125 ]] --[[ Name: ServerSendBuffsApply ]]
    -- upvalues: v10 (copy), v0 (copy), v11 (copy)
    if v10[v20] then
        local v22 = require(game.ReplicatedStorage.Events);
        for _, v24 in pairs(v21) do
            v22.ServerCall("ServerBuffEvent", v20, "Apply", v24.Type, v24.Start, v24.Dur, v24.Combo, v24.Mods);
        end;
        return;
    else
        v0.ServerInitPlayerBuffer(v20);
        local v25 = v11[v20];
        for _, v27 in pairs(v21) do
            if v0.Get(v27.Type) then
                table.insert(v25, {
                    "Apply", 
                    v27.Type, 
                    v27.Start, 
                    v27.Dur, 
                    v27.Combo, 
                    v27.Mods
                });
            end;
        end;
        return;
    end;
end;
local function v42(v28, v29, v30, v31, v32) --[[ Line: 187 ]] --[[ Name: makeDesc ]]
    -- upvalues: v1 (copy), v2 (copy)
    local v33 = v1[v28];
    local v34 = nil;
    if not v31 then
        v31 = v33.Mods;
    end;
    if v32 then
        v34 = table.create(#v31);
        for _, v36 in ipairs(v31) do
            local v37, v38 = v2.Description(v36, v29, v33.ModifierDescriptionResolution);
            table.insert(v34, {
                v37, 
                v38
            });
        end;
        return v34;
    else
        v34 = v30 and "" or v28;
        if v29 then
            v34 = v34 .. " (x" .. v29 .. ")";
        end;
        for _, v40 in ipairs(v31) do
            local v41 = v2.Description(v40, v29, v33.ModifierDescriptionResolution);
            if v41 then
                v34 = v34 .. "\n" .. v41;
            end;
        end;
        return v34;
    end;
end;
local function v46(v43, v44) --[[ Line: 240 ]] --[[ Name: _initModToBuff ]]
    v43.Src = v44.Name;
    if not v44.VariableDur then
        v43.Dur = v44.Dur;
    end;
    v43.Stack = v44.Stack;
    if v44.MaxDur then
        v43.MaxDur = v44.MaxDur;
    end;
    if v44.FillDur then
        v44.InvDurInc = 1 / v44.Dur;
        v43.MinDurInc = v44.MinDurInc;
        v43.DurInc = v44.Dur;
        v43.InvDurInc = 1 / v44.Dur;
        v43.Dur = v44.MaxDur;
        v43.FillDur = v44.FillDur;
    end;
    if v44.ScaleModsWithDur then
        v43.ScaleWithDur = true;
    end;
    v43.Transient = v44.Transient;
    v43.FixedDur = v44.FixedDur;
    if v43.ValuePerStack and not v43.MinValue then
        v43.MinValue = v43.Value;
    end;
    if v43.MinValue then
        v43.Value = v43.MinValue;
    end;
    if v43.MaxValue and v44.MaxCombo and v44.Stack == "Combo" then
        local v45 = v43.MinValue or v43.Value;
        v43.ValuePerStack = (v43.MaxValue - v45) / (v44.MaxCombo - 1);
    end;
    if v44.OfflineLimit then
        v43.OfflineLimit = v44.OfflineLimit;
    end;
    v43.LostOnDeath = v44.LostOnDeath;
    v43.RBCDisable = v44.RBCDisable;
    if v44.Op then
        v43.Op = v44.Op;
    end;
    if v44.MaxCombo then
        v43.MaxCombo = v44.MaxCombo;
    end;
end;
v0.AssertModToBuffType = function(v47, v48) --[[ Line: 300 ]] --[[ Name: AssertModToBuffType ]]
    -- upvalues: v0 (copy), v46 (copy)
    local v49 = v0.Get(v48);
    if not v49 then
        return;
    else
        v46(v47, v49);
        return;
    end;
end;
local function v57(v50, v51) --[[ Line: 310 ]] --[[ Name: initType ]]
    -- upvalues: v46 (copy), v2 (copy)
    if not v51 then
        v51 = v50.Name;
    end;
    if not v51 then
        error("buff type declaration without a name");
    end;
    v50.Name = v51;
    local l_v51_0 = v51;
    if v50.Description ~= nil then
        l_v51_0 = l_v51_0 .. "\n" .. v50.Description;
    end;
    for _, v54 in ipairs(v50.Mods) do
        v46(v54, v50);
        local v55 = v2.Description(v54, nil, v50.ModifierDescriptionResolution);
        if v55 then
            l_v51_0 = l_v51_0 .. "\n" .. v55;
        end;
    end;
    v50.Desc = l_v51_0;
    if not v50.Icon then
        local l_script_FirstChild_0 = script:FindFirstChild(v51 .. " Icon");
        if l_script_FirstChild_0 then
            v50.Icon = l_script_FirstChild_0.Texture;
            v50.Color = l_script_FirstChild_0.Color3;
            return;
        else
            v50.Icon = "http://www.roblox.com/asset/?id=65867881";
        end;
    end;
end;
local function _() --[[ Line: 366 ]] --[[ Name: initTypes ]]
    -- upvalues: v1 (copy), v57 (copy)
    for v58, v59 in pairs(v1) do
        v57(v59, v58);
    end;
end;
for v61, v62 in pairs(v1) do
    v57(v62, v61);
end;
v0.AddType = function(v63) --[[ Line: 381 ]] --[[ Name: AddType ]]
    -- upvalues: v1 (copy), v57 (copy)
    local l_Name_0 = v63.Name;
    if not l_Name_0 then
        error("cannot add buff type without name");
    end;
    if v1[l_Name_0] then
        error("a buff type named " .. l_Name_0 .. " already exists");
    end;
    v1[l_Name_0] = v63;
    v57(v63, l_Name_0);
end;
v0.Exists = function(v65) --[[ Line: 392 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    return v1[v65] ~= nil;
end;
v0.Get = function(v66) --[[ Line: 393 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v66];
end;
v0.GetType = function(v67) --[[ Line: 394 ]] --[[ Name: GetType ]]
    -- upvalues: v1 (copy)
    return v1[v67];
end;
v0.GetStat = function(v68, v69) --[[ Line: 396 ]] --[[ Name: GetStat ]]
    -- upvalues: v0 (copy)
    local v70 = v0.Get(v68);
    if v70 == nil then
        return nil;
    else
        return v70[v69];
    end;
end;
v0.GetMods = function(v71) --[[ Line: 402 ]] --[[ Name: GetMods ]]
    -- upvalues: v0 (copy)
    local v72 = v0.Get(v71);
    if v72 == nil then
        return nil;
    else
        local v73 = {};
        for _, v75 in ipairs(v72.Mods) do
            local v76 = {};
            for v77, v78 in pairs(v75) do
                v76[v77] = v78;
            end;
            v76.Src = v71;
            table.insert(v73, v76);
        end;
        return v73;
    end;
end;
v0.GetDesc = function(v79, v80, v81, v82, v83) --[[ Line: 419 ]] --[[ Name: GetDesc ]]
    -- upvalues: v0 (copy), v42 (copy)
    local v84 = v0.Get(v79);
    if not v84 then
        return nil;
    elseif v84.ForcedDesc then
        if v83 then
            return {
                {
                    v84.ForcedDesc, 
                    false
                }
            };
        else
            return v84.ForcedDesc;
        end;
    elseif not v83 and (v80 == nil or v80 == 1) and not v81 and not v82 then
        return v84.Desc;
    else
        if v80 and v84.Stack ~= "Combo" then
            v80 = nil;
        end;
        return (v42(v79, v80, v81, v82, v83));
    end;
end;
v0.GetModDescArray = function(v85, v86, v87) --[[ Line: 445 ]] --[[ Name: GetModDescArray ]]
    -- upvalues: v0 (copy)
    return v0.GetDesc(v85, v86, nil, v87, true);
end;
v0.Clone = function(v88) --[[ Line: 449 ]] --[[ Name: Clone ]]
    -- upvalues: v0 (copy)
    local v89 = v0.Get(v88);
    if v89 == nil then
        return nil;
    else
        local v90 = {};
        for v91, v92 in pairs(v89) do
            v90[v91] = v92;
        end;
        v90.Mods = v0.GetMods(v88);
        return v90;
    end;
end;
v0.Description = function(v93) --[[ Line: 468 ]] --[[ Name: Description ]]
    -- upvalues: v0 (copy)
    local v94 = v0.Get(v93);
    if v94 == nil then
        return "nil";
    else
        return v94.Description;
    end;
end;
v0.ApplyVisuals = function(v95, v96) --[[ Line: 479 ]] --[[ Name: ApplyVisuals ]]
    -- upvalues: v0 (copy)
    local v97 = v0.Get(v95);
    if not v97 then
        return;
    elseif v97.NoSparkles then
        return;
    else
        local l_Character_0 = v96.Character;
        if not l_Character_0 then
            return;
        else
            local v99 = l_Character_0:FindFirstChild("UpperTorso") or l_Character_0:FindFirstChild("Torso") or l_Character_0:FindFirstChild("HumanoidRootPart");
            if not v99 then
                return;
            else
                local v100 = v97.SparkleColor or Color3.new(1, 1, 1);
                local l_BeeSparkles_0 = v97.BeeSparkles;
                local v102 = require(game.ReplicatedStorage.ParticleManager);
                v102.CreateSparkles(v99, nil, 0.75);
                v102.CreateSparkles(v99, v100, 0.75);
                if l_BeeSparkles_0 then
                    require(game.ReplicatedStorage.Events).ServerCallToAll("BeeBuffSparkles", v96.UserId, v100, 0.75);
                end;
                return;
            end;
        end;
    end;
end;
v0.PlayerCanApply = function(v103, v104) --[[ Line: 527 ]] --[[ Name: PlayerCanApply ]]
    -- upvalues: v0 (copy)
    local v105 = v0.Get(v104);
    if not v105 then
        return false, "Buff does not exist";
    else
        if v105.OverriddenBy then
            local v106 = require(game.ServerStorage.StatModManager);
            for _, v108 in ipairs(v105.OverriddenBy) do
                if #v106.GetModsBySource(v103, v108) > 0 then
                    return false, "Cannot use " .. v104 .. " while " .. v108 .. " is active";
                end;
            end;
        end;
        if v105.RBCOnly and not require(game.ServerStorage.PlayerTools).CheckIfRoboBearChallengeRoundIsRunning(v103) then
            return false, "Can only be used during Robo Bear Challenge";
        else
            return true;
        end;
    end;
end;
v0.Apply = function(v109, v110, v111, v112) --[[ Line: 556 ]] --[[ Name: Apply ]]
    -- upvalues: v0 (copy), v2 (copy), v3 (copy), v10 (copy), v11 (copy)
    if not v112 then
        v112 = 1;
    end;
    local v113 = v0.Clone(v109);
    if not v113 then
        return nil;
    elseif v110 == nil then
        return nil;
    else
        local v114 = require(game.ServerStorage.PlayerStatManager).GetStats(v110);
        if v114 == nil then
            return nil;
        elseif not v0.PlayerCanApply(v110, v109) then
            return nil;
        else
            local v115 = v114.Totals.BuffCount or 0;
            local l_v115_0 = v115;
            v114.Totals.BuffCount = v115 + v112;
            if v113.StacksTracked then
                require(game.ServerStorage.PlayerTools).IncrementTotal(v110, v109 .. " BuffStacks", v112, true);
            end;
            if v113.FieldBoost then
                require(game.ServerStorage.PlayerTools).IncrementTotal(v110, "FieldBoostStacks", v112, true);
            end;
            local v117 = require(game.ServerStorage.StatModManager);
            local v118 = nil;
            local v119 = nil;
            local v120 = nil;
            local v121 = nil;
            local _ = v111;
            if not v111 then
                v111 = v113.Mods;
            end;
            local v123 = {};
            for _, v125 in ipairs(v111) do
                table.insert(v123, (v2.Clone(v125)));
            end;
            for _, v127 in ipairs(v111) do
                v127.BuffID = l_v115_0;
                local _, v129 = v117.Apply(v110, v127, v112);
                if not v129 then
                    print("m is nil in buff " .. v109);
                    print("m is nil for mod " .. v127.Type);
                else
                    if v129.Combo then
                        v121 = v129.Combo;
                    end;
                    if v118 == nil then
                        v118 = v129.Start;
                        v119 = v129.Dur;
                        if v119 ~= nil then
                            v120 = (v3() - v118) / v119;
                        end;
                    end;
                end;
            end;
            v0.ApplyVisuals(v109, v110);
            if v113.Overrides then
                for _, v131 in ipairs(v113.Overrides) do
                    v0.RemoveByName(v131, v110);
                end;
            end;
            if v10[v110] then
                require(game.ReplicatedStorage.Events).ServerCall("ServerBuffEvent", v110, "Apply", v109, v118, v119, v121, v123);
                return l_v115_0;
            else
                local v132 = v11[v110];
                if not v132 then
                    v132 = {};
                    v11[v110] = v132;
                end;
                table.insert(v132, {
                    "Apply", 
                    v109, 
                    v118, 
                    v119, 
                    v121, 
                    v123
                });
                return l_v115_0;
            end;
        end;
    end;
end;
v0.RemoveByName = function(v133, v134, v135, v136) --[[ Line: 739 ]] --[[ Name: RemoveByName ]]
    -- upvalues: v0 (copy), v2 (copy)
    if not v0.Get(v133) then
        return false;
    elseif v134 == nil then
        return nil;
    else
        local v137 = require(game.ServerStorage.StatModManager);
        local v138 = v137.PlayerFetcher(v134);
        if not v138 then
            return false;
        else
            local _, v140, v141 = v2.FlagForRemovalBySource(v138, v133, v135);
            local v142 = require(game.ReplicatedStorage.Events);
            if v140 then
                v142.ServerCall("ServerBuffEvent", v134, "Remove", v133);
            else
                v142.ServerCall("ServerBuffEvent", v134, "ChangeCombo", v133, nil, nil, v141);
            end;
            if v136 then
                v137.UpdatePlayer(v134);
            end;
            return v140;
        end;
    end;
end;
v0.RemoveByNameMap = function(v143, v144, v145) --[[ Line: 781 ]] --[[ Name: RemoveByNameMap ]]
    -- upvalues: v2 (copy)
    if v143 == nil then
        return nil;
    else
        local v146 = require(game.ServerStorage.StatModManager);
        local v147 = v146.PlayerFetcher(v143);
        if not v147 then
            return false;
        else
            local _, v149 = v2.FlagForRemovalBySources(v147, v144);
            local v150 = require(game.ReplicatedStorage.Events);
            for v151, _ in pairs(v149) do
                v150.ServerCall("ServerBuffEvent", v143, "Remove", v151);
            end;
            if v145 then
                v146.UpdatePlayer(v143);
            end;
            return v149;
        end;
    end;
end;
v0.PlayerHas = function(v153, v154) --[[ Line: 816 ]] --[[ Name: PlayerHas ]]
    -- upvalues: v2 (copy)
    if v153 == nil then
        return nil;
    else
        local v155 = require(game.ServerStorage.StatModManager).PlayerFetcher(v153);
        if not v155 then
            return false;
        else
            local v156 = v2.GetStacksBySource(v155, v154);
            if v156 and v156 > 0 then
                return true, v156;
            else
                return false;
            end;
        end;
    end;
end;
v0.SyncStats = function(v157) --[[ Line: 833 ]] --[[ Name: SyncStats ]]
    local l_Modifiers_0 = v157.Modifiers;
    if l_Modifiers_0 then
        local l_TabbyPower_0 = l_Modifiers_0.TabbyPower;
        if l_TabbyPower_0 then
            local l___0 = l_TabbyPower_0._;
            if l___0 then
                local v161 = l___0.Mods[1];
                if v161 and v161.MaxCombo ~= 1000 then
                    v161.MaxCombo = 1000;
                end;
            end;
        end;
    end;
end;
v0.PrintFromStats = function(v162) --[[ Line: 864 ]] --[[ Name: PrintFromStats ]]
    -- upvalues: v2 (copy)
    local v163 = v2.GetBuffs(nil, v162);
    local v164 = game:GetService("HttpService"):JSONEncode(v162.Modifiers);
    print("json mods: " .. v164);
    local v165 = {
        "Type", 
        "Progress", 
        "Dur", 
        "Combo"
    };
    local v166 = 0;
    for _, v168 in pairs(v163) do
        local v169 = "";
        for _, v171 in ipairs(v165) do
            local v172 = v168[v171];
            if v172 == nil then
                v172 = "nil";
            end;
            v169 = v169 .. " " .. v171 .. ": " .. v172;
        end;
        v166 = v166 + 1;
        print(v169);
    end;
    print("buffs: count: " .. v166);
end;
v0.CountStacks = function(v173, v174) --[[ Line: 892 ]] --[[ Name: CountStacks ]]
    -- upvalues: v2 (copy)
    local function v175() --[[ Line: 894 ]]
        -- upvalues: v173 (copy)
        return v173, nil, nil;
    end;
    local v176 = {
        Break = false
    };
    local v177 = 0;
    local function v180(v178, _) --[[ Line: 905 ]]
        -- upvalues: v174 (copy), v177 (ref), v176 (copy)
        if v178.Src == v174 then
            if v178.Combo == nil or v178.Combo == 0 then
                v177 = 1;
            else
                v177 = v178.Combo;
            end;
            v176.Break = true;
        end;
    end;
    v2.ForEachMod(v175, v180, v176);
    return v177;
end;
v0.GetStartTime = function(v181, v182) --[[ Line: 927 ]] --[[ Name: GetStartTime ]]
    -- upvalues: v2 (copy)
    local function v183() --[[ Line: 929 ]]
        -- upvalues: v181 (copy)
        return v181, nil, nil;
    end;
    local v184 = {
        Break = false
    };
    local v185 = 0;
    local v186 = nil;
    local function v189(v187, _) --[[ Line: 941 ]]
        -- upvalues: v182 (copy), v186 (ref), v185 (ref), v184 (copy)
        if v187.Src == v182 then
            v186 = v187.Start;
            if v187.Combo == nil or v187.Combo == 0 then
                v185 = 1;
            else
                v185 = v187.Combo;
            end;
            v184.Break = true;
        end;
    end;
    v2.ForEachMod(v183, v189, v184);
    return v186, v185;
end;
v0.SetBuffStartTime = function(v190, v191, v192, v193) --[[ Line: 961 ]] --[[ Name: SetBuffStartTime ]]
    -- upvalues: v2 (copy)
    local function v194() --[[ Line: 964 ]]
        -- upvalues: v191 (copy)
        return v191, nil, nil;
    end;
    local v195 = {
        Break = false
    };
    local v196 = false;
    local function v199(v197, _) --[[ Line: 973 ]]
        -- upvalues: v192 (copy), v196 (ref), v193 (copy)
        if v197.Src == v192 then
            v196 = true;
            v197.Start = v193;
        end;
    end;
    v2.ForEachMod(v194, v199, v195);
    if v196 then
        require(game.ReplicatedStorage.Events).ServerCall("ServerBuffEvent", v190, "ChangeStartTime", v192, v193);
    end;
end;
v0.GetActiveDuration = function(_, v201, v202) --[[ Line: 992 ]] --[[ Name: GetActiveDuration ]]
    -- upvalues: v0 (copy), v2 (copy)
    local function v203() --[[ Line: 996 ]]
        -- upvalues: v201 (copy)
        return v201, nil, nil;
    end;
    local v204 = {
        Break = false
    };
    if not v0.Get(v202).FillDur then
        print("trying to get ActiveDuration of now FillDur buff");
        return 0;
    else
        local v205 = false;
        local v206 = 0;
        local function v210(v207, _) --[[ Line: 1014 ]]
            -- upvalues: v202 (copy), v206 (ref), v205 (ref), v204 (copy)
            if v207.Src == v202 then
                local v209 = os.time() - v207.Start;
                v206 = v207.Dur - v209;
                v205 = true;
                v204.Break = true;
            end;
        end;
        v2.ForEachMod(v203, v210, v204);
        return v206, v205;
    end;
end;
return v0;