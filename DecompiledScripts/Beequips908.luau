local v0 = {
    MAX_PER_BEE = 1, 
    STORAGE_ARRAY_NAMES = {
        "Storage", 
        "Inbox", 
        "Permanents"
    }, 
    INBOX_MAX_DUR = 172800, 
    INBOX_CAPACITY = 25, 
    PERMANENT_CAPACITY = 1000, 
    CASE_SIZE_START = 0, 
    CASE_SIZE_MAX = 25, 
    STORAGE_SIZE_START = 10, 
    STORAGE_SIZE_MAX = 100
};
v0.BeeFileHasSpace = function(v1) --[[ Line: 28 ]] --[[ Name: BeeFileHasSpace ]]
    -- upvalues: v0 (copy)
    local v2 = true;
    if v1.Equips ~= nil then
        v2 = #v1.Equips < v0.MAX_PER_BEE;
    end;
    return v2;
end;
v0.BeeFileCanEquip = function(v3, v4) --[[ Line: 32 ]] --[[ Name: BeeFileCanEquip ]]
    -- upvalues: v0 (copy)
    return v0.BeeFileHasSpace(v3) and v4:BeeFileMeetsReqs(v3);
end;
v0.ResolveBeeFileStatMods = function(v5) --[[ Line: 43 ]] --[[ Name: ResolveBeeFileStatMods ]]
    local v6 = {};
    local l_Equips_0 = v5.Equips;
    if not l_Equips_0 then
        v5.BeequipMods = v6;
        return v6;
    else
        local v8 = require(game.ReplicatedStorage.BeeStats.BeeStatMods);
        local _ = v8.GetTypes();
        for _, v11 in ipairs(l_Equips_0) do
            local v12 = v11:GenerateModifiers();
            if v12 then
                for _, v14 in ipairs(v12) do
                    local l_Stat_0 = v14.Stat;
                    local v16 = v8.GetTags(l_Stat_0, v14.Params);
                    if v16 then
                        for _, v18 in ipairs(v16) do
                            local v19 = v8.TagToStatMod(v18);
                            if v19 then
                                local v20 = v6[v18] or v19.Base;
                                local l_Op_0 = v19.Op;
                                if l_Op_0 == "Add" then
                                    v20 = v20 + v14.Value;
                                elseif l_Op_0 == "Mul" then
                                    v20 = v20 + (v14.Value - 1);
                                elseif l_Op_0 == "Set" then
                                    v20 = v14.Value;
                                end;
                                v6[v18] = v20;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        v5.BeequipMods = v6;
        return v6;
    end;
end;
v0.CreatePlayerBeequipsFile = function() --[[ Line: 129 ]] --[[ Name: CreatePlayerBeequipsFile ]]
    -- upvalues: v0 (copy)
    return {
        CaseType = "Basic", 
        Case = {}, 
        CaseSize = v0.CASE_SIZE_START, 
        Storage = {}, 
        StorageSize = v0.STORAGE_SIZE_START, 
        Inbox = {}, 
        Permanents = {}
    };
end;
v0.PlayerStatsToMaxCaseSize = function(v22) --[[ Line: 172 ]] --[[ Name: PlayerStatsToMaxCaseSize ]]
    -- upvalues: v0 (copy)
    local _ = v22.Beequips;
    return (math.min(v22.Beequips.CaseSize or 0, v0.CASE_SIZE_MAX));
end;
v0.PlayerStatsCullEmptyCaseEntries = function(v24) --[[ Line: 196 ]] --[[ Name: PlayerStatsCullEmptyCaseEntries ]]
    -- upvalues: v0 (copy)
    local l_Case_0 = v24.Beequips.Case;
    if #l_Case_0 <= 0 then
        return;
    else
        local v26 = {};
        local v27 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
        local v28 = v0.PlayerStatsToMaxCaseSize(v24);
        for v29, v30 in ipairs(l_Case_0) do
            if v28 >= v29 then
                if v30 ~= nil then
                    local v31 = v27.FromData(v30);
                    if v31:FetchBeequip(v24) then
                        table.insert(v26, v31);
                    end;
                end;
            else
                break;
            end;
        end;
        v24.Beequips.Case = v26;
        return;
    end;
end;
v0.PlayerStatsToEmptyCaseEntry = function(v32) --[[ Line: 226 ]] --[[ Name: PlayerStatsToEmptyCaseEntry ]]
    -- upvalues: v0 (copy)
    v0.PlayerStatsCullEmptyCaseEntries(v32);
    local l_Case_1 = v32.Beequips.Case;
    local v34 = #l_Case_1;
    if v0.PlayerStatsToMaxCaseSize(v32) <= v34 then
        return nil, nil;
    else
        local v35 = require(script.BeequipCaseEntry).new();
        table.insert(l_Case_1, v35);
        return v35, v34 + 1;
    end;
end;
v0.GiveBeequipToPlayerStats = function(v36, v37) --[[ Line: 268 ]] --[[ Name: GiveBeequipToPlayerStats ]]
    -- upvalues: v0 (copy)
    local v38, _, _ = v37:LocationInPlayerStats(v36);
    if v38 then
        return false, "You already have this Beequip";
    else
        local l_v37_TypeDef_0 = v37:GetTypeDef();
        if l_v37_TypeDef_0.Unique and v0.PlayerHasBeequipOfType(v36, l_v37_TypeDef_0.Name) then
            return false, "You may only have 1 Beequip of this type at a time";
        elseif v0.AddBeequipToPlayerCase(v36, v37) then
            return true, "Case";
        else
            local v42, v43 = v0.AddBeequipToPlayerStorage(v36, v37);
            return v42, v43;
        end;
    end;
end;
v0.AddBeequipToPlayerCase = function(v44, v45) --[[ Line: 304 ]] --[[ Name: AddBeequipToPlayerCase ]]
    -- upvalues: v0 (copy)
    local v46 = v0.PlayerStatsToEmptyCaseEntry(v44);
    if v46 then
        v46:SetBeequip(v45);
        return true;
    else
        return false;
    end;
end;
v0.AddBeequipToPlayerStorage = function(v47, v48) --[[ Line: 315 ]] --[[ Name: AddBeequipToPlayerStorage ]]
    -- upvalues: v0 (copy)
    local l_v48_TypeDef_0 = v48:GetTypeDef();
    if not l_v48_TypeDef_0 then
        return false;
    else
        local v50 = nil;
        local v51 = nil;
        if l_v48_TypeDef_0.Permanent then
            v50 = "Permanents";
            v51 = 1000000;
        else
            local l_Beequips_1 = v47.Beequips;
            if #l_Beequips_1.Storage >= l_Beequips_1.StorageSize then
                v50 = "Inbox";
                v51 = v0.INBOX_CAPACITY;
                v48:SetInboxTime(require(game.ReplicatedStorage.OsTime)());
            else
                v50 = "Storage";
                v51 = math.min(l_Beequips_1.StorageSize, v0.STORAGE_SIZE_MAX);
            end;
        end;
        local v53 = v47.Beequips[v50];
        table.insert(v53, 1, v48);
        while v51 < #v53 do
            table.remove(v53, #v53);
        end;
        return true, v50;
    end;
end;
v0.CullStorageArray = function(v54, v55) --[[ Line: 359 ]] --[[ Name: CullStorageArray ]]
    -- upvalues: v0 (copy)
    if not v54.Beequips then
        return false;
    else
        local v56 = nil;
        v56 = v55 == "Permanent" and 1000000 or if v55 == "Inbox" then v0.INBOX_CAPACITY else math.min(v54.Beequips.StorageSize, v0.STORAGE_SIZE_MAX);
        local v57 = v54.Beequips[v55];
        if not v57 then
            return false;
        else
            while v56 < #v57 do
                table.remove(v57, #v57);
            end;
            return true;
        end;
    end;
end;
v0.MoveBeequipFromStorageToCase = function() --[[ Line: 394 ]] --[[ Name: MoveBeequipFromStorageToCase ]]

end;
local function v62(v58) --[[ Line: 401 ]] --[[ Name: _initBeeEquips ]]
    if not v58.Equips then
        return;
    else
        local v59 = require(script.BeequipFile);
        for _, v61 in ipairs(v58.Equips) do
            v59.FromData(v61);
        end;
        return;
    end;
end;
v0.InitializePlayerStatClasses = function(v63) --[[ Line: 412 ]] --[[ Name: InitializePlayerStatClasses ]]
    -- upvalues: v0 (copy), v62 (copy)
    if not v63 then
        warn("trying to initialize nil player stats", debug.traceback());
        return;
    else
        local l_Beequips_2 = v63.Beequips;
        if not v63.Beequips then
            l_Beequips_2 = v0.CreatePlayerBeequipsFile();
            v63.Beequips = l_Beequips_2;
        end;
        local v65 = require(game.ReplicatedStorage.HoneycombFileTools);
        local v66 = require(script.BeequipFile);
        v65.ForEachBee(v63.Honeycomb, v62);
        local v67 = require(script.BeequipCaseEntry);
        for _, v69 in ipairs(l_Beequips_2.Case) do
            v67.FromData(v69);
        end;
        for _, v71 in ipairs(v0.STORAGE_ARRAY_NAMES) do
            for _, v73 in ipairs(l_Beequips_2[v71]) do
                v66.FromData(v73);
            end;
        end;
        return;
    end;
end;
v0.EquipToPlayerStatsBeeAt = function(_, _, _, _) --[[ Line: 454 ]] --[[ Name: EquipToPlayerStatsBeeAt ]]

end;
v0.GetFilesForPlayerStats = function(v78, v79) --[[ Line: 461 ]] --[[ Name: GetFilesForPlayerStats ]]
    -- upvalues: v0 (copy)
    local v80 = {};
    local v81 = nil;
    local v82 = nil;
    if v79 then
        v81 = {};
        v82 = function(v83, v84, v85) --[[ Line: 474 ]]
            -- upvalues: v80 (copy), v81 (ref)
            table.insert(v80, v83);
            v81[v83] = {
                Space = v84, 
                Index = v85
            };
        end;
    else
        v81 = nil;
        v82 = function(v86, _, _) --[[ Line: 480 ]]
            -- upvalues: v80 (copy)
            table.insert(v80, v86);
        end;
    end;
    local v89 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local l_Beequips_3 = v78.Beequips;
    for v91, v92 in ipairs(l_Beequips_3.Case) do
        local v93 = v89.FromData(v92):FetchBeequip(v78);
        if v93 then
            v82(v93, "Case", v91);
        end;
    end;
    for _, v95 in ipairs(v0.STORAGE_ARRAY_NAMES) do
        for v96, v97 in ipairs(l_Beequips_3[v95]) do
            v82(v97, v95, v96);
        end;
    end;
    return v80, v81;
end;
v0.SearchPlayerStatsForFile = function(v98, v99, v100) --[[ Line: 508 ]] --[[ Name: SearchPlayerStatsForFile ]]
    -- upvalues: v0 (copy)
    local l_Beequips_4 = v98.Beequips;
    if not v100 then
        for _, v103 in ipairs(v0.STORAGE_ARRAY_NAMES) do
            for v104, v105 in ipairs(l_Beequips_4[v103]) do
                if v99:Equals(v105) then
                    return true, v103, v104, v105;
                end;
            end;
        end;
    end;
    local l_Beequips_5 = v98.Beequips;
    for v107, v108 in ipairs(l_Beequips_5.Case) do
        local v109 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry).FromData(v108);
        if v109:BeequipEquals(v99) then
            return true, "Case", v107, v109:FetchBeequip(v98);
        end;
    end;
    return false;
end;
v0.SearchForCaseEntry = function(v110, v111) --[[ Line: 544 ]] --[[ Name: SearchForCaseEntry ]]
    local l_Beequips_6 = v110.Beequips;
    for _, v114 in ipairs(l_Beequips_6.Case) do
        local v115 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry).FromData(v114);
        if v115:BeequipEquals(v111) then
            return v115;
        end;
    end;
    return nil;
end;
v0.ForEachBeequipFile = function(v116, v117, v118, v119) --[[ Line: 561 ]] --[[ Name: ForEachBeequipFile ]]
    -- upvalues: v0 (copy)
    local l_Beequips_7 = v116.Beequips;
    if not l_Beequips_7 then
        return;
    else
        local v121 = require(game.ReplicatedStorage.Beequips.BeequipFile);
        if not v119 then
            for _, v123 in ipairs(v0.STORAGE_ARRAY_NAMES) do
                for _, v125 in ipairs(l_Beequips_7[v123]) do
                    v117((v121.FromData(v125)));
                    if v118 and v118.Break then
                        return;
                    end;
                end;
            end;
        end;
        local l_Beequips_8 = v116.Beequips;
        local v127 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
        for _, v129 in ipairs(l_Beequips_8.Case) do
            local v130 = v127.FromData(v129):FetchBeequip(v116);
            if v130 then
                local _ = v121.FromData(v130);
                v117(v130);
                if v118 and v118.Break then
                    return;
                end;
            end;
        end;
        return;
    end;
end;
v0.PlayerHasBeequipOfType = function(v132, v133, v134) --[[ Line: 602 ]] --[[ Name: PlayerHasBeequipOfType ]]
    -- upvalues: v0 (copy)
    if typeof(v133) ~= "string" then
        v133 = v133.Name;
    end;
    local v135 = false;
    local v136 = {
        Break = false
    };
    local v137 = require(game.ReplicatedStorage.Beequips.BeequipFile);
    local function v139(v138) --[[ Line: 614 ]]
        -- upvalues: v137 (copy), v133 (ref), v136 (copy), v135 (ref)
        if v137.FromData(v138):GetType() == v133 then
            v136.Break = true;
            v135 = true;
        end;
    end;
    v0.ForEachBeequipFile(v132, v139, v136, v134);
    return v135;
end;
v0.PlayerUnequipAll = function(v140) --[[ Line: 632 ]] --[[ Name: PlayerUnequipAll ]]
    local l_Beequips_9 = v140.Beequips;
    for _, v143 in ipairs(l_Beequips_9.Case) do
        v143:Unequip(v140);
    end;
end;
v0.UnequipBee = function(v144, v145) --[[ Line: 642 ]] --[[ Name: UnequipBee ]]
    local v146 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    local v147 = nil;
    for _, v149 in ipairs(v144.Beequips.Case) do
        local v150 = v146.FromData(v149);
        if v150:FetchBeeFile(v144) == v145 then
            v147 = v150;
            break;
        end;
    end;
    if not v147 then
        return false;
    else
        local v151, _ = v147:Unequip(v144);
        return v151;
    end;
end;
v0.CountEquipped = function(v153) --[[ Line: 677 ]] --[[ Name: CountEquipped ]]
    local v154 = 0;
    local v155 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    for _, v157 in ipairs(v153.Beequips.Case) do
        if v155.FromData(v157):IsEquipped() then
            v154 = v154 + 1;
        end;
    end;
    return v154;
end;
v0.CountEquippedByType = function(v158, v159) --[[ Line: 696 ]] --[[ Name: CountEquippedByType ]]
    local v160 = 0;
    local v161 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    for _, v163 in ipairs(v158.Beequips.Case) do
        local v164 = v161.FromData(v163);
        if v164:IsEquipped() then
            local v165 = v164:FetchBeequip(v158);
            if v165 and v165:GetType() == v159 then
                v160 = v160 + 1;
            end;
        end;
    end;
    return v160;
end;
v0.BeequipFileToBee = function(v166, v167) --[[ Line: 722 ]] --[[ Name: BeequipFileToBee ]]
    local v168 = require(game.ReplicatedStorage.Beequips.BeequipFile).FromData(v167);
    local v169 = require(game.ReplicatedStorage.Beequips.BeequipCaseEntry);
    for _, v171 in ipairs(v166.Beequips.Case) do
        local v172, v173 = v169.FromData(v171):FetchBeequip(v166);
        if v172:Equals(v168) then
            return v173;
        end;
    end;
    return nil;
end;
return v0;