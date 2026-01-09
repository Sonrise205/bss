local v36 = {
    Get = function(v0, v1) --[[ Line: 6 ]] --[[ Name: Get ]]
        if v0 == nil then
            return nil;
        elseif type(v1) == "string" then
            return v0[v1];
        else
            local l_v0_0 = v0;
            local v3 = 1;
            local v4 = #v1;
            while true do
                if v3 <= v4 then
                    l_v0_0 = l_v0_0[v1[v3]];
                    if l_v0_0 == nil then
                        return nil;
                    else
                        v3 = v3 + 1;
                    end;
                else
                    return l_v0_0;
                end;
            end;
        end;
    end, 
    Set = function(v5, v6, v7) --[[ Line: 31 ]] --[[ Name: Set ]]
        if v5 == nil then
            return;
        elseif type(v6) == "string" then
            v5[v6] = v7;
            return;
        else
            local l_v5_0 = v5;
            local v9 = 1;
            local v10 = #v6;
            while v9 < v10 do
                local v11 = l_v5_0[v6[v9]];
                if v11 == nil then
                    v11 = {};
                    l_v5_0[v6[v9]] = v11;
                end;
                l_v5_0 = v11;
                v9 = v9 + 1;
            end;
            l_v5_0[v6[#v6]] = v7;
            return;
        end;
    end, 
    DiscoveredBeeCount = function(v12, v13, v14, v15) --[[ Line: 62 ]] --[[ Name: DiscoveredBeeCount ]]
        if not v12 then
            return 0;
        else
            local l_DiscoveredBees_0 = v12.DiscoveredBees;
            if not l_DiscoveredBees_0 then
                return 0;
            elseif v13 == nil and v14 == nil and v15 == nil then
                return #l_DiscoveredBees_0;
            else
                local v17 = require(game.ReplicatedStorage.BeeTypes);
                local v18 = 0;
                for _, v20 in ipairs(l_DiscoveredBees_0) do
                    local _ = v17:GetStat(v20, "ColorType");
                    local v22 = true;
                    if v13 and v17:GetStat(v20, "ColorType") ~= v13 then
                        v22 = false;
                    end;
                    if v22 and v14 and v17:GetStat(v20, "Rarity") ~= v14 then
                        v22 = false;
                    end;
                    if v22 and v15 and v20 ~= v15 then
                        v22 = false;
                    end;
                    if v22 then
                        v18 = v18 + 1;
                    end;
                end;
                return v18;
            end;
        end;
    end, 
    HasEventBee = function(v23, v24) --[[ Line: 94 ]] --[[ Name: HasEventBee ]]
        local v25 = require(game.ReplicatedStorage.BeeTypes):Get(v24);
        if not v25 then
            return false;
        elseif v25.Rarity ~= "Event" then
            return false;
        else
            local v26 = v24 .. "Bee";
            local v27 = v26 .. "Jelly";
            local v28 = v23.Eggs[v27];
            if v28 ~= nil and v28 > 0 then
                return true;
            else
                local v29 = v23.Eggs[v26];
                if v29 ~= nil and v29 > 0 then
                    return true;
                else
                    local v30 = require(game.ReplicatedStorage.StatTools).DiscoveredBeeCount(v23, nil, nil, v24);
                    if v30 ~= nil and v30 > 0 then
                        return true;
                    else
                        return false;
                    end;
                end;
            end;
        end;
    end, 
    GetSystemTimes = function(v31, v32, v33) --[[ Line: 133 ]] --[[ Name: GetSystemTimes ]]
        local v34 = nil;
        if v32 then
            v34 = v31.ServerSide.SystemTimes;
            if not v34 then
                v34 = {};
                v31.ServerSide.SystemTimes = v34;
            end;
        else
            v34 = v31.SystemTimes;
            if not v34 then
                v34 = {};
                v31.SystemTimes = v34;
            end;
        end;
        if v33 then
            local v35 = v34[v33];
            if not v35 then
                v35 = {};
                v34[v33] = v35;
            end;
            v34 = v35;
        end;
        return v34;
    end
};
v36.SetCooldown = function(v37, v38, v39, v40) --[[ Line: 167 ]] --[[ Name: SetCooldown ]]
    -- upvalues: v36 (copy)
    v36.GetSystemTimes(v37, v39, v40)[v38] = require(game.ReplicatedStorage.OsTime)();
end;
v36.CheckCooldown = function(v41, v42, v43, v44, v45) --[[ Line: 182 ]] --[[ Name: CheckCooldown ]]
    -- upvalues: v36 (copy)
    local v46 = v36.GetSystemTimes(v41, v44, v45);
    local v47 = v46[v42];
    if not v47 then
        return true;
    else
        local v48 = v43 <= require(game.ReplicatedStorage.OsTime)() - v47;
        if v48 then
            v46[v42] = nil;
        end;
        return v48, v47;
    end;
end;
v36.GetLastCooldownTime = function(v49, v50, v51, v52) --[[ Line: 206 ]] --[[ Name: GetLastCooldownTime ]]
    -- upvalues: v36 (copy)
    local v53 = v36.GetSystemTimes(v49, v51, v52)[v50];
    if not v53 then
        return 0;
    else
        return v53;
    end;
end;
v36.PrintCooldownTagsSubArray = function(v54, v55, v56) --[[ Line: 221 ]] --[[ Name: PrintCooldownTagsSubArray ]]
    -- upvalues: v36 (copy)
    local v57 = v36.GetSystemTimes(v54, v55, v56);
    local v58 = game:GetService("HttpService"):JSONEncode(v57);
    print("Str len " .. string.len(v58));
    print(v58);
end;
v36.GetFlags = function(v59, v60) --[[ Line: 234 ]] --[[ Name: GetFlags ]]
    local v61 = nil;
    if v60 then
        v61 = v59.ServerSide.Flags;
        if not v61 then
            v61 = {};
            v59.ServerSide.Flags = v61;
            return v61;
        end;
    else
        v61 = v59.Flags;
        if not v61 then
            v61 = {};
            v59.Flags = v61;
        end;
    end;
    return v61;
end;
v36.HasFlag = function(v62, v63, v64) --[[ Line: 254 ]] --[[ Name: HasFlag ]]
    -- upvalues: v36 (copy)
    local v65 = v36.GetFlags(v62, v64);
    for v66, v67 in ipairs(v65) do
        if v67 == v63 then
            return true, v66;
        end;
    end;
    return false;
end;
v36.HasFlags = function(v68, v69, v70) --[[ Line: 267 ]] --[[ Name: HasFlags ]]
    -- upvalues: v36 (copy)
    local v71 = v36.GetFlags(v68, v70);
    for _, v73 in ipairs(v69) do
        local v74 = false;
        for _, v76 in ipairs(v71) do
            if v73 == v76 then
                v74 = true;
                break;
            end;
        end;
        if not v74 then
            return false;
        end;
    end;
    return true;
end;
v36.SetFlag = function(v77, v78, v79) --[[ Line: 294 ]] --[[ Name: SetFlag ]]
    -- upvalues: v36 (copy)
    if v36.HasFlag(v77, v78, v79) then
        return;
    else
        table.insert(v36.GetFlags(v77, v79), v78);
        return;
    end;
end;
v36.RemoveFlag = function(v80, v81, v82) --[[ Line: 305 ]] --[[ Name: RemoveFlag ]]
    -- upvalues: v36 (copy)
    local v83, v84 = v36.HasFlag(v80, v81, v82);
    if not v83 then
        return false;
    else
        local v85 = v36.GetFlags(v80, v82);
        table.remove(v85, v84);
        return true, v84;
    end;
end;
v36.CheckReqs = function(v86, v87, v88) --[[ Line: 326 ]] --[[ Name: CheckReqs ]]
    return require(game.ReplicatedStorage.StatReqs).Check(v86, v87, v88);
end;
v36.HasReqs = v36.CheckReqs;
v36.GetSetting = function(v89, v90) --[[ Line: 334 ]] --[[ Name: GetSetting ]]
    if not v89.Settings then
        v89.Settings = {};
    end;
    return v89.Settings[v90];
end;
v36.GetBadgeTier = function(v91, v92) --[[ Line: 344 ]] --[[ Name: GetBadgeTier ]]
    local _ = require(game.ReplicatedStorage.Badges);
    if not v91.Badges then
        return 0;
    else
        return v91.Badges[v92] or 0;
    end;
end;
v36.HasBadge = function(v94, v95, v96) --[[ Line: 358 ]] --[[ Name: HasBadge ]]
    return require(game.ReplicatedStorage.Badges).StatsHas(v94, v95, v96);
end;
v36.GetCubInfo = function(v97) --[[ Line: 372 ]] --[[ Name: GetCubInfo ]]
    local l_Cubs_0 = v97.Cubs;
    if not l_Cubs_0 then
        l_Cubs_0 = {
            TotalGiven = 0, 
            Active = true, 
            EquippedID = nil, 
            Skins = {}, 
            Files = {}
        };
        v97.Cubs = l_Cubs_0;
    end;
    return l_Cubs_0;
end;
v36.GetEquippedCubFile = function(v99) --[[ Line: 395 ]] --[[ Name: GetEquippedCubFile ]]
    -- upvalues: v36 (copy)
    local v100 = v36.GetCubInfo(v99);
    if not v100 then
        return nil;
    elseif not v100.EquippedID then
        return nil;
    else
        return v100.Files[tostring(v100.EquippedID)];
    end;
end;
v36.HasCubBuddy = function(v101) --[[ Line: 420 ]] --[[ Name: HasCubBuddy ]]
    -- upvalues: v36 (copy)
    return v36.GetEquippedCubFile(v101) ~= nil;
end;
v36.CubIsActive = function(v102) --[[ Line: 427 ]] --[[ Name: CubIsActive ]]
    -- upvalues: v36 (copy)
    local v103 = v36.GetCubInfo(v102);
    if not v103 then
        return false;
    else
        return v103.Active;
    end;
end;
v36.HasCubSkin = function(v104, v105) --[[ Line: 440 ]] --[[ Name: HasCubSkin ]]
    -- upvalues: v36 (copy)
    if v105 == "Black" then
        return v36.HasCubBuddy(v104);
    else
        local v106 = v36.GetCubInfo(v104);
        if not v106 then
            return false;
        else
            local v107 = v106.Skins or {};
            for _, v109 in ipairs(v107) do
                if v109 == v105 then
                    return true;
                end;
            end;
            return false;
        end;
    end;
end;
v36.GiveCubSkin = function(v110, v111) --[[ Line: 474 ]] --[[ Name: GiveCubSkin ]]
    -- upvalues: v36 (copy)
    if v36.HasCubSkin(v110, v111) then
        return;
    elseif v111 == "Black" then
        warn("trying to give cub skin: Black Cub");
        return;
    else
        local v112 = v36.GetCubInfo(v110);
        if not v112.Skins then
            v112.Skins = {};
        end;
        table.insert(v112.Skins, v111);
        return;
    end;
end;
v36.RemoveCubSkin = function(v113, v114) --[[ Line: 496 ]] --[[ Name: RemoveCubSkin ]]
    -- upvalues: v36 (copy)
    local v115 = v36.GetCubInfo(v113);
    if not v115 then
        return;
    elseif v114 == "Black" then
        warn("trying to remove Black Cub Skin from inventory");
        return;
    else
        local v116 = {};
        for _, v118 in ipairs(v115.Skins) do
            if v118 ~= v114 then
                table.insert(v116, v118);
            end;
        end;
        v115.Skins = v116;
        return;
    end;
end;
v36.GetTotal = function(v119, v120) --[[ Line: 520 ]] --[[ Name: GetTotal ]]
    local l_Totals_0 = v119.Totals;
    if type(v120) ~= "string" then
        local v122 = #v120;
        for v123 = 1, v122 - 1 do
            l_Totals_0 = l_Totals_0[v120[v123]];
            if l_Totals_0 == nil then
                return 0;
            end;
        end;
        v120 = v120[v122];
    end;
    return l_Totals_0[v120] or 0;
end;
v36.IncrementTotalOld = function(v124, v125, v126) --[[ Line: 543 ]] --[[ Name: IncrementTotalOld ]]
    if not v126 then
        v126 = 1;
    end;
    local v127 = (v124.Totals[v125] or 0) + v126;
    v124.Totals[v125] = v127;
    return v127;
end;
v36.IncrementTotal = function(v128, v129, v130) --[[ Line: 557 ]] --[[ Name: IncrementTotal ]]
    if not v130 then
        v130 = 1;
    end;
    local l_Totals_1 = v128.Totals;
    if type(v129) ~= "string" then
        local v132 = #v129;
        for v133 = 1, v132 - 1 do
            local v134 = v129[v133];
            local l_l_Totals_1_0 = l_Totals_1;
            l_Totals_1 = l_l_Totals_1_0[v134];
            if not l_Totals_1 then
                l_Totals_1 = {};
                l_l_Totals_1_0[v134] = l_Totals_1;
            end;
        end;
        v129 = v129[v132];
    end;
    local v136 = (l_Totals_1[v129] or 0) + v130;
    l_Totals_1[v129] = v136;
    return v136;
end;
v36.CountBees = function(v137, v138) --[[ Line: 595 ]] --[[ Name: CountBees ]]
    if not v137 or not v137.Honeycomb then
        return 0;
    else
        return require(game.ReplicatedStorage.HoneycombFileTools).Count(v137.Honeycomb, v138);
    end;
end;
v36.GetDiscoveredGiftedTypesCount = function(v139) --[[ Line: 603 ]] --[[ Name: GetDiscoveredGiftedTypesCount ]]
    -- upvalues: v36 (copy)
    return v36.ResolveDiscoveredGiftedTypesCount(v139);
end;
v36.GetBeeFile = function(v140, v141, v142) --[[ Line: 622 ]] --[[ Name: GetBeeFile ]]
    local v143 = require(game.ReplicatedStorage.HoneycombFileTools);
    if type(v141) == "string" then
        v141 = tonumber((string.sub(v141, 2)));
    end;
    if type(v142) == "string" then
        v142 = tonumber((string.sub(v142, 2)));
    end;
    return v143.GetBeeFile(v140.Honeycomb, v141, v142);
end;
v36.ResolveDiscoveredGiftedTypesCount = function(v144) --[[ Line: 640 ]] --[[ Name: ResolveDiscoveredGiftedTypesCount ]]
    if not v144.DiscGiftTypes then
        v144.DiscGiftTypes = {};
    end;
    local v145 = require(game.ReplicatedStorage.HoneycombFileTools).GetGiftedMap(v144.Honeycomb);
    local v146 = require(game.ReplicatedStorage.BeeTypes);
    local v147 = false;
    for _, v149 in ipairs(v144.DiscGiftTypes) do
        local l_v146_ByID_0 = v146:GetByID(v149);
        if not v145[l_v146_ByID_0.Name] then
            v145[l_v146_ByID_0.Name] = true;
            v147 = true;
        end;
    end;
    local v151 = {};
    for v152, _ in pairs(v145) do
        table.insert(v151, v146:Get(v152).ID);
    end;
    v144.DiscGiftTypes = v151;
    return #v144.DiscGiftTypes, v147;
end;
v36.AddDiscoveredGiftedType = function(v154, v155) --[[ Line: 683 ]] --[[ Name: AddDiscoveredGiftedType ]]
    -- upvalues: v36 (copy)
    if not v154.DiscGiftTypes then
        v36.ResolveDiscoveredGiftedTypesCount(v154);
    end;
    local v156 = false;
    local l_ID_0 = require(game.ReplicatedStorage.BeeTypes):Get(v155).ID;
    for _, v159 in ipairs(v154.DiscGiftTypes) do
        if v159 == l_ID_0 then
            v156 = true;
            break;
        end;
    end;
    if not v156 then
        table.insert(v154.DiscGiftTypes, l_ID_0);
        return true;
    else
        return false;
    end;
end;
v36.GetDiscoveredGiftedTypesMap = function(v160) --[[ Line: 723 ]] --[[ Name: GetDiscoveredGiftedTypesMap ]]
    if not v160.DiscGiftTypes then
        v160.DiscGiftTypes = {};
    end;
    local v161 = require(game.ReplicatedStorage.HoneycombFileTools).GetGiftedMap(v160.Honeycomb);
    local v162 = require(game.ReplicatedStorage.BeeTypes);
    local v163 = false;
    for _, v165 in ipairs(v160.DiscGiftTypes) do
        local l_v162_ByID_0 = v162:GetByID(v165);
        if not v161[l_v162_ByID_0.Name] then
            v161[l_v162_ByID_0.Name] = true;
            v163 = true;
        end;
    end;
    return v161;
end;
v36.GetSessionTime = function(v167) --[[ Line: 753 ]] --[[ Name: GetSessionTime ]]
    return require(game.ReplicatedStorage.OsTime)() - (v167.LoadTime or 0);
end;
v36.GetTotalPlaytime = function(v168, v169) --[[ Line: 763 ]] --[[ Name: GetTotalPlaytime ]]
    -- upvalues: v36 (copy)
    local v170 = v168.PlaytimeAtLoad + v36.GetSessionTime(v168);
    if v169 then
        v170 = v170 + (v168.OfflineProgressTime or 0);
    end;
    return v170;
end;
local v171 = {
    Common = 1, 
    Rare = 2, 
    Epic = 3, 
    Legendary = 4, 
    Mythic = 5
};
local v172 = {};
for v173, v174 in pairs(v171) do
    v172[v174] = v173;
end;
v36.GetShroomTotals = function(v175) --[[ Line: 797 ]] --[[ Name: GetShroomTotals ]]
    local l_Puffshrooms_0 = v175.Totals.Puffshrooms;
    if not l_Puffshrooms_0 then
        l_Puffshrooms_0 = {
            Total = 0, 
            ByLvl = {}, 
            ByZone = {}, 
            ByRarity = {}
        };
        v175.Totals.Puffshrooms = l_Puffshrooms_0;
    end;
    return l_Puffshrooms_0;
end;
v36.GetShroomZoneRarityTotal = function(v177, v178, v179, v180) --[[ Line: 814 ]] --[[ Name: GetShroomZoneRarityTotal ]]
    -- upvalues: v36 (copy), v171 (copy)
    local l_ByZone_0 = v36.GetShroomTotals(v177).ByZone;
    local v182 = l_ByZone_0[v179];
    if not v182 then
        v182 = {};
        l_ByZone_0[v179] = v182;
    end;
    if not v178 then
        v178 = "Common";
    end;
    local v183 = "r" .. (v171[v178] or 1);
    local v184 = v182[v183] or 0;
    if v180 ~= nil then
        v182[v183] = v184 + v180;
    end;
    return v184;
end;
v36.ResetShroomTotals = function(v185) --[[ Line: 842 ]] --[[ Name: ResetShroomTotals ]]
    v185.Totals.Puffshrooms = {
        Total = 0, 
        ByLvl = {}, 
        ByZone = {}, 
        ByRarity = {}
    };
end;
v36.IncrementShroomTotal = function(v186, v187, v188, v189, v190) --[[ Line: 853 ]] --[[ Name: IncrementShroomTotal ]]
    -- upvalues: v36 (copy)
    if not v190 then
        v190 = 1;
    end;
    local v191 = v36.GetShroomTotals(v186);
    if v189 then
        v36.GetShroomZoneRarityTotal(v186, v188, v189, v190);
    end;
    v191.Total = v191.Total + v190;
    if v187 ~= nil then
        local v192 = "_" .. math.clamp(v187, 1, 30);
        local l_ByLvl_0 = v191.ByLvl;
        l_ByLvl_0[v192] = (l_ByLvl_0[v192] or 0) + v190;
    end;
    if v188 then
        local l_ByRarity_0 = v186.Totals.Puffshrooms.ByRarity;
        l_ByRarity_0[v188] = (l_ByRarity_0[v188] or 0) + v190;
    end;
end;
v36.GetShroomLevelCount = function(v195, v196) --[[ Line: 889 ]] --[[ Name: GetShroomLevelCount ]]
    -- upvalues: v36 (copy)
    local v197 = 0;
    local l_ByLvl_1 = v36.GetShroomTotals(v195).ByLvl;
    if v196 > 30 then
        v196 = 30;
    end;
    for v199 = v196, 30 do
        local v200 = l_ByLvl_1["_" .. v199];
        if v200 ~= nil then
            v197 = v197 + v200;
        end;
    end;
    return v197;
end;
v36.GetShroomRarityCount = function(v201, v202) --[[ Line: 920 ]] --[[ Name: GetShroomRarityCount ]]
    -- upvalues: v36 (copy), v171 (copy)
    local l_ByRarity_1 = v36.GetShroomTotals(v201).ByRarity;
    local v204 = v171[v202] or 1;
    local v205 = 0;
    for v206, v207 in pairs(v171) do
        if v204 <= v207 then
            v205 = v205 + (l_ByRarity_1[v206] or 0);
        end;
    end;
    return v205;
end;
v36.GetShroomZoneCount = function(v208, v209, v210) --[[ Line: 953 ]] --[[ Name: GetShroomZoneCount ]]
    -- upvalues: v36 (copy), v171 (copy)
    local l_ByZone_1 = v36.GetShroomTotals(v208).ByZone;
    local v212 = l_ByZone_1[v209];
    if not v212 then
        v212 = {};
        l_ByZone_1[v209] = v212;
    end;
    local v213 = 1;
    if v210 ~= nil then
        v213 = v171[v210] or 1;
    end;
    local v214 = 0;
    for v215 = v213, 5 do
        local v216 = v212["r" .. v215];
        if v216 ~= nil then
            v214 = v214 + v216;
        end;
    end;
    return v214;
end;
v36.GetTotalShroomCount = function(v217) --[[ Line: 1008 ]] --[[ Name: GetTotalShroomCount ]]
    -- upvalues: v36 (copy)
    return v36.GetShroomTotals(v217).Total;
end;
v36.GetRoboChallengeLog = function(v218) --[[ Line: 1020 ]] --[[ Name: GetRoboChallengeLog ]]
    return v218.RoboChallenges;
end;
v36.GetActiveRoboBearChallenge = function(v219) --[[ Line: 1024 ]] --[[ Name: GetActiveRoboBearChallenge ]]
    local l_RoboChallenges_0 = v219.RoboChallenges;
    if not l_RoboChallenges_0 then
        return nil;
    else
        return l_RoboChallenges_0.ActiveChallenge;
    end;
end;
v36.CheckIfRoboBearChallengeIsActive = function(v221) --[[ Line: 1031 ]] --[[ Name: CheckIfRoboBearChallengeIsActive ]]
    local l_RoboChallenges_1 = v221.RoboChallenges;
    if not l_RoboChallenges_1 then
        return false;
    else
        return l_RoboChallenges_1.ActiveChallenge ~= nil;
    end;
end;
v36.CheckIfRoboBearChallengeRoundIsRunning = function(v223) --[[ Line: 1038 ]] --[[ Name: CheckIfRoboBearChallengeRoundIsRunning ]]
    local l_RoboChallenges_2 = v223.RoboChallenges;
    if not l_RoboChallenges_2 then
        return false;
    else
        local l_ActiveChallenge_0 = l_RoboChallenges_2.ActiveChallenge;
        if not l_ActiveChallenge_0 then
            return false;
        else
            return l_ActiveChallenge_0.RoundState and l_ActiveChallenge_0.RoundState ~= "Complete" and l_ActiveChallenge_0.RoundState ~= "Lost";
        end;
    end;
end;
v36.GetRoboBearChallengeRound = function(v226) --[[ Line: 1049 ]] --[[ Name: GetRoboBearChallengeRound ]]
    local l_RoboChallenges_3 = v226.RoboChallenges;
    if not l_RoboChallenges_3 then
        return nil;
    else
        local l_ActiveChallenge_1 = l_RoboChallenges_3.ActiveChallenge;
        if not l_ActiveChallenge_1 then
            return nil;
        else
            return l_ActiveChallenge_1.Round;
        end;
    end;
end;
v36.IsInBoostingChallenge = function(v229) --[[ Line: 1058 ]] --[[ Name: IsInBoostingChallenge ]]
    -- upvalues: v36 (copy)
    if require(game.ReplicatedFirst.PlaceInfo).PlaceType == "Classic Minigame" then
        return true, true;
    else
        return v36.CheckIfRoboBearChallengeRoundIsRunning(v229), false;
    end;
end;
local function v236(v230, v231) --[[ Line: 1079 ]] --[[ Name: _getPollenTotal ]]
    if v231.Zone ~= nil then
        if v231.Color ~= nil then
            local v232 = v230.ZoneColors[v231.Zone];
            if not v232 then
                return 0;
            else
                return v232[v231.Color] or 0;
            end;
        else
            return v230.Zones[v231.Zone] or 0;
        end;
    elseif v231.Color ~= nil then
        return v230.Colors[v231.Color];
    elseif v231.Tag then
        return v230.ByTag[v231.Tag] or 0;
    elseif v231.Tags then
        local v233 = 0;
        for _, _ in ipairs(v231.Tags) do
            v233 = v233 + (v230.ByTag[v231.Tag] or 0);
        end;
        return v233;
    else
        return v230.All;
    end;
end;
v36.GetRawPollenTotal = function(v237, v238, _) --[[ Line: 1109 ]] --[[ Name: GetRawPollenTotal ]]
    -- upvalues: v236 (copy)
    local l_Pollen_0 = v237.Totals.Pollen;
    return (v236(l_Pollen_0, v238));
end;
v36.GetPollenTotal = function(v241, v242, v243) --[[ Line: 1127 ]] --[[ Name: GetPollenTotal ]]
    -- upvalues: v236 (copy)
    local v244 = nil;
    if v243 or v242.Challenge then
        v244 = v241.Totals.ChallengePollen;
        if not v244 then
            return 0;
        end;
    else
        v244 = v241.Totals.Pollen;
    end;
    return (v236(v244, v242));
end;
v36.HasItem = function(v245, v246) --[[ Line: 1152 ]] --[[ Name: HasItem ]]
    return require(game.ReplicatedStorage.ItemPackages).PlayerHas(v246, v245);
end;
v36.HasItems = function(v247, v248) --[[ Line: 1158 ]] --[[ Name: HasItems ]]
    local v249 = require(game.ReplicatedStorage.ItemPackages);
    for _, v251 in ipairs(v248) do
        if not v249.PlayerHas(v251, v247) then
            return false;
        end;
    end;
    return true;
end;
v36.ValidateIndexFormat = function(v252) --[[ Line: 1168 ]] --[[ Name: ValidateIndexFormat ]]
    local v253 = type(v252);
    if v253 == "string" then
        return true;
    elseif v253 ~= "table" then
        return false;
    else
        local v254 = #v252;
        if v254 > 20 then
            return false;
        else
            for v255 = 1, v254 do
                if type(v252[v255]) ~= "string" then
                    return false;
                end;
            end;
            return true;
        end;
    end;
end;
v36.GetIntervalBackup = function(v256, v257) --[[ Line: 1198 ]] --[[ Name: GetIntervalBackup ]]
    if not v256 then
        return nil;
    elseif not v256.ServerSide then
        return nil;
    elseif v257 == "All-Time" then
        return v256;
    else
        local l_IntervalBackups_0 = v256.ServerSide.IntervalBackups;
        if not l_IntervalBackups_0 then
            warn("nil interval backups", debug.traceback());
            return nil;
        else
            local v259 = l_IntervalBackups_0[v257];
            if not v259 then
                warn("no interval backup for interval name " .. tostring(v257), debug.traceback());
                return nil;
            else
                return v259.Stats, v259.ID;
            end;
        end;
    end;
end;
return v36;