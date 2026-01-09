local v0 = {};
local v1 = require(game.ReplicatedStorage.RepeatQuests);
local _ = require(game.ReplicatedStorage.StatReqs);
local function _(v3) --[[ Line: 42 ]] --[[ Name: loadExt ]]
    local v4 = script:WaitForChild(v3);
    if v4 == nil then
        error("No quest extention named " .. v3);
    end;
    return require(v4);
end;
local v6 = {};
local l_TaskTypes_0 = script:WaitForChild("TaskTypes");
local v8 = {
    "Description", 
    "GetStat"
};
for _, v10 in ipairs(l_TaskTypes_0:GetChildren()) do
    local v11 = require(v10);
    v11.Name = v10.Name;
    for _, v13 in pairs(v8) do
        if not v11[v13] then
            error("Task definition \"" .. v10.Name .. " does not have " .. v13);
        end;
    end;
    v6[v10.Name] = v11;
end;
v0.GetTaskTypes = function(_) --[[ Line: 76 ]] --[[ Name: GetTaskTypes ]]
    -- upvalues: v6 (copy)
    return v6;
end;
local v15 = require(game.ReplicatedStorage.StatReqs);
local _ = v15.GetTypes();
local v17 = {};
local v18 = {};
local v19 = {
    Requirements = {}, 
    Description = "", 
    Repeatable = false, 
    Tasks = {}, 
    Rewards = {}
};
local function v33(v20) --[[ Line: 137 ]] --[[ Name: pushQuest ]]
    -- upvalues: v17 (copy), v19 (copy), v18 (copy), v6 (copy)
    if not v20.Name or not v20.Rewards or not v20.Tasks then
        error("invalid quest");
    end;
    if v17[v20.Name] then
        error("there is already a quest named " .. v20.Name);
        return;
    else
        for v21, v22 in pairs(v19) do
            if not v20[v21] then
                v20[v21] = v22;
            end;
        end;
        v20.ID = #v18 + 1;
        table.insert(v18, v20);
        v17[v20.Name] = v20;
        if type(v20.Tasks) ~= "function" then
            for _, v24 in ipairs(v20.Tasks) do
                local v25 = v6[v24.Type];
                if v25 == nil then
                    error("No task definition with name " .. v24.Type);
                end;
                local v26, v27 = v25.Validate(v24);
                if not v26 then
                    error(v27);
                end;
                local v28 = v24.Amount and type(v24.Amount) ~= "number" or v24.Pack and v24.Pack.Type and type(v24.Pack.Type) ~= "string";
                local v29 = nil;
                if not v28 then
                    v29 = v25.Description(v24);
                    if type(v29) == "function" then
                        v28 = true;
                    end;
                end;
                if v28 then
                    v24.Description = function(v30) --[[ Line: 205 ]]
                        -- upvalues: v25 (copy), v24 (copy)
                        return v25.Description(v24, v30);
                    end;
                else
                    if v29 == "function" then
                        warn("error task", v24);
                        error("the prefetched desc is a function");
                    end;
                    v24.Description = v29;
                end;
                if v25.ProgressDescription then
                    v24.ProgressDescription = v25.ProgressDescription;
                end;
            end;
        end;
        if type(v20.Rewards) == "table" then
            for _, v32 in ipairs(v20.Rewards) do
                if v32.Category == "Honey" then
                    v32.Alert = true;
                    v32.Logged = true;
                end;
            end;
        end;
        return;
    end;
end;
local l_Quests_0 = script:WaitForChild("Quests");
for _, v36 in ipairs(l_Quests_0:GetChildren()) do
    local v37 = require(v36);
    v37.Name = v36.Name;
    v33(v37);
end;
local v38 = v1.GetQuests();
for _, v40 in ipairs(v38) do
    v33(v40);
end;
v0.Create = function(_, v42) --[[ Line: 293 ]] --[[ Name: Create ]]
    -- upvalues: v33 (copy)
    v33(v42);
end;
v0.GetAllQuests = function(_) --[[ Line: 303 ]] --[[ Name: GetAllQuests ]]
    -- upvalues: v18 (copy)
    return v18;
end;
v0.Get = function(_, v45) --[[ Line: 305 ]] --[[ Name: Get ]]
    -- upvalues: v17 (copy)
    return v17[v45];
end;
v0.GetByID = function(_, v47) --[[ Line: 307 ]] --[[ Name: GetByID ]]
    -- upvalues: v18 (copy)
    return v18[v47];
end;
v0.NameToID = function(_, v49) --[[ Line: 309 ]] --[[ Name: NameToID ]]
    -- upvalues: v17 (copy)
    local v50 = v17[v49];
    if v50 == nil then
        return nil;
    else
        return v50.ID;
    end;
end;
v0.IDToName = function(_, v52) --[[ Line: 316 ]] --[[ Name: IDToName ]]
    -- upvalues: v18 (copy)
    local v53 = v18[v52];
    if v53 == nil then
        return nil;
    else
        return v53.Name;
    end;
end;
v0.ResolveTasks = function(v54, v55) --[[ Line: 324 ]] --[[ Name: ResolveTasks ]]
    local l_Tasks_0 = v54.Tasks;
    if type(l_Tasks_0) == "function" then
        l_Tasks_0 = l_Tasks_0(v55);
    end;
    return l_Tasks_0;
end;
v0.FlaggedComplete = function(_, v58, v59) --[[ Line: 342 ]] --[[ Name: FlaggedComplete ]]
    -- upvalues: v0 (copy)
    if not v59 then
        return false;
    elseif v0:Get(v58) == nil then
        return false;
    else
        for _, v61 in ipairs(v59.Quests.Completed) do
            if v61 == v58 then
                return true;
            end;
        end;
        return false;
    end;
end;
v0.GetActiveData = function(_, v63, v64) --[[ Line: 358 ]] --[[ Name: GetActiveData ]]
    -- upvalues: v0 (copy)
    if not v64 then
        return nil;
    elseif v0:Get(v63) == nil then
        return nil;
    else
        local v65 = nil;
        for _, v67 in ipairs(v64.Quests.Active) do
            if v67.Name == v63 then
                return v67;
            end;
        end;
        return v65;
    end;
end;
v0.ActivatedQuests = function(_, v69, v70) --[[ Line: 380 ]] --[[ Name: ActivatedQuests ]]
    -- upvalues: v0 (copy)
    return v0:FlaggedComplete(v69, v70) or v0:GetActiveData(v69, v70) ~= nil;
end;
v0.GetActiveRepeatable = function(_, v72, v73) --[[ Line: 386 ]] --[[ Name: GetActiveRepeatable ]]
    -- upvalues: v0 (copy)
    for _, v75 in ipairs(v73.Quests.Active) do
        local v76 = v0:Get(v75.Name);
        if v76 and v76.Pool == v72 then
            return v75;
        end;
    end;
    return nil;
end;
v0.GetProgression = function(_, v78, v79, v80, v81) --[[ Line: 402 ]] --[[ Name: GetProgression ]]
    -- upvalues: v6 (copy)
    local v82 = {};
    if type(v78) == "function" then
        v78 = v78(v79);
    end;
    for v83, v84 in ipairs(v78) do
        local v85 = nil;
        v85 = if v80 then v80[v83] else v84.StartValue;
        if not v85 then
            if v84.Type == "Catch Falling Beesmas Lights" then
                v85 = 0;
                v80[v83] = 0;
            else
                v85 = v6[v84.Type].GetStat(v84, v79, true);
            end;
        end;
        if v84.Type == "Get Score" then
            if v80 then
                v80[v83] = 0;
            end;
            v85 = 0;
        end;
        local v86 = v6[v84.Type];
        if not v86 then
            warn("No quest task type of name " .. tostring(v84.Type));
        end;
        local v87 = v86.GetStat(v84, v79) or 0;
        local v88 = v87 - v85;
        if v88 < 0 then
            if v80 then
                v80[v83] = v87;
            end;
            v88 = 0;
            if game:GetService("RunService"):IsClient() and v81 then
                require(game.ReplicatedStorage.Events).ClientCall("CompleteQuest", v81);
            end;
        end;
        local l_Amount_0 = v84.Amount;
        if not l_Amount_0 then
            local v90 = v6[v84.Type];
            l_Amount_0 = if v90.GetGoal then v90.GetGoal(v84, v79) else 1;
        elseif type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v79);
        end;
        local v91 = v88 / l_Amount_0;
        if v91 > 1 then
            v91 = 1;
        end;
        v82[v83] = {
            v91, 
            v88, 
            l_Amount_0
        };
    end;
    return v82;
end;
v0.Progress = function(_, v93, v94) --[[ Line: 514 ]] --[[ Name: Progress ]]
    -- upvalues: v0 (copy)
    local l_v0_ActiveData_0 = v0:GetActiveData(v93, v94);
    if l_v0_ActiveData_0 == nil then
        return nil;
    else
        local v96 = v0:Get(v93);
        if not v96 then
            return nil;
        else
            local l_Tasks_1 = v96.Tasks;
            return v0:GetProgression(l_Tasks_1, v94, l_v0_ActiveData_0.StartValues, v93);
        end;
    end;
end;
v0.CanComplete = function(_, v99, v100) --[[ Line: 533 ]] --[[ Name: CanComplete ]]
    -- upvalues: v0 (copy)
    local v101 = v0:Get(v99);
    if not v101 then
        return false;
    elseif v101.Hidden then
        return false;
    elseif not v101.Repeatable and v0:FlaggedComplete(v101.Name, v100) then
        return false;
    else
        local v102 = v0:Progress(v101.Name, v100);
        if v102 == nil then
            return false;
        else
            for _, v104 in ipairs(v102) do
                if v104[1] < 1 then
                    return false;
                end;
            end;
            return true;
        end;
    end;
end;
v0.CheckRequirements = function(_, v106, v107) --[[ Line: 591 ]] --[[ Name: CheckRequirements ]]
    -- upvalues: v0 (copy), v15 (copy)
    local v108 = v0:Get(v106);
    if v108 == nil then
        warn("there is no quest ", v106, debug.traceback());
        return false;
    else
        return v15.Check(v107, v108.Requirements);
    end;
end;
v0.Activate = function(_, v110, v111, v112) --[[ Line: 605 ]] --[[ Name: Activate ]]
    -- upvalues: v0 (copy), v6 (copy)
    local v113 = v0:Get(v110);
    if not v113 then
        return false;
    elseif not v113.Repeatable and v0:FlaggedComplete(v110, v111) then
        return false;
    elseif v0:GetActiveData(v110, v111) then
        return false;
    elseif not v112 and not v0:CheckRequirements(v110, v111) then
        return false;
    else
        local v114 = {
            Name = v110, 
            StartValues = {}
        };
        local v115 = v0.ResolveTasks(v113, v111);
        for v116, v117 in ipairs(v115) do
            v114.StartValues[v116] = v6[v117.Type].GetStat(v117, v111, true);
        end;
        table.insert(v111.Quests.Active, v114);
        if v113.Pool then
            if not v111.Quests.PoolTimers then
                v111.Quests.PoolTimers = {};
            end;
            v111.Quests.PoolTimers[v113.Pool] = require(game.ReplicatedStorage.OsTime)();
        end;
        return true;
    end;
end;
v0.GetStartStatForTask = function(v118, v119) --[[ Line: 671 ]] --[[ Name: GetStartStatForTask ]]
    -- upvalues: v6 (copy)
    return v6[v119.Type].GetStat(v119, v118, true);
end;
v0.GetTaskDescription = function(v120, v121) --[[ Line: 678 ]] --[[ Name: GetTaskDescription ]]
    -- upvalues: v6 (copy)
    return v6[v121.Type].Description(v121, v120);
end;
v0.GetPoolTimer = function(_, v123, v124) --[[ Line: 685 ]] --[[ Name: GetPoolTimer ]]
    if not v124.Quests.PoolTimers then
        v124.Quests.PoolTimers = {};
    end;
    return v124.Quests.PoolTimers[v123] or 0;
end;
v0.GetPoolState = function(_, v126, v127) --[[ Line: 702 ]] --[[ Name: GetPoolState ]]
    -- upvalues: v1 (copy), v0 (copy)
    if not v1.GetPool(v126) then
        print("no such pool: ", v126);
        return nil, "Unqualified";
    else
        local l_v0_ActiveRepeatable_0 = v0:GetActiveRepeatable(v126, v127);
        if l_v0_ActiveRepeatable_0 then
            return l_v0_ActiveRepeatable_0.Name, "Ongoing";
        else
            local v129 = v1.GetPoolCooldown(v126);
            if v129 > 0.01 then
                local l_v0_PoolTimer_0 = v0:GetPoolTimer(v126, v127);
                local v131 = require(game.ReplicatedStorage.OsTime)() - l_v0_PoolTimer_0;
                if v131 < v129 then
                    return nil, "Cooldown", v129 - v131;
                end;
            end;
            local v132 = v1.GetPool(v126);
            if v126 == "Sticker-Seeker" then
                print("poolQuests", v132);
            end;
            for _, v134 in ipairs(v132) do
                if v0:CheckRequirements(v134, v127) then
                    if v126 == "Sticker-Seeker" then
                        print("i qualify for quest ", v134);
                    end;
                    return nil, "New";
                end;
            end;
            return nil, "Unqualified";
        end;
    end;
end;
v0.GiveQuestFromPool = function(_, v136, v137) --[[ Line: 773 ]] --[[ Name: GiveQuestFromPool ]]
    -- upvalues: v0 (copy), v1 (copy)
    local l_v0_PoolState_0, v139, v140 = v0:GetPoolState(v136, v137);
    print("trying to give quest from pool ", v136);
    print("questName", l_v0_PoolState_0, "msg", v139, "info", v140);
    if v139 ~= "New" then
        return false;
    else
        local v141 = {};
        local v142 = v1.GetPool(v136);
        for _, v144 in ipairs(v142) do
            if v0:CheckRequirements(v144, v137) then
                table.insert(v141, v144);
            end;
        end;
        print("valid quests", v141);
        local v145 = #v141;
        local v146 = nil;
        if v145 == 1 then
            v146 = v141[1];
        else
            if not v137.Quests.PoolLastQuests then
                v137.Quests.PoolLastQuests = {};
            end;
            local v147 = v137.Quests.PoolLastQuests[v136] or "none";
            repeat
                v146 = v141[math.random(v145)];
            until v146 ~= v147;
        end;
        return v0:Activate(v146, v137, true), v0:NameToID(v146), v146;
    end;
end;
v0.FulfillTasks = function(_, v149, v150) --[[ Line: 829 ]] --[[ Name: FulfillTasks ]]
    -- upvalues: v0 (copy), v6 (copy)
    local v151 = nil;
    if type(v149) == "string" then
        v151 = v0:Get(v149);
    elseif type(v149) == "number" then
        v151 = v0:GetByID(v149);
    end;
    if not v151 then
        return;
    else
        local v152 = require(game.ServerStorage.PlayerTools).GetStats(v150);
        if not v152 then
            return;
        else
            local v153 = v0.ResolveTasks(v151, v152);
            for _, v155 in ipairs(v153) do
                local v156 = v6[v155.Type];
                if v156.Fulfill then
                    v156.Fulfill(v155, v150);
                end;
            end;
            return;
        end;
    end;
end;
v0.FulfillQuests = function(_, v158) --[[ Line: 857 ]] --[[ Name: FulfillQuests ]]
    -- upvalues: v0 (copy)
    print("fulfill quests for player " .. v158.Name);
    local v159 = require(game.ServerStorage.PlayerStatManager).GetStats(v158);
    local l_Active_0 = v159.Quests.Active;
    for _, v162 in ipairs(l_Active_0) do
        v0:FulfillTasks(v162.Name, v158);
    end;
    require(game.ServerStorage.PlayerTools).CacheReset(v158, v159);
end;
v0.ConvertFileIDsToNames = function(_, v164) --[[ Line: 880 ]] --[[ Name: ConvertFileIDsToNames ]]
    -- upvalues: v0 (copy)
    local l_Quests_1 = v164.Quests;
    for _, v167 in ipairs(l_Quests_1.Active) do
        local l_ID_0 = v167.ID;
        v167.Name = v0:IDToName(l_ID_0);
        v167.ID = nil;
    end;
    local v169 = {};
    for _, v171 in ipairs(l_Quests_1.Completed) do
        table.insert(v169, v0:IDToName(v171));
    end;
    l_Quests_1.Completed = v169;
end;
v0.CleanStats = function(_, _) --[[ Line: 903 ]] --[[ Name: CleanStats ]]
    -- upvalues: v0 (copy)
end;
return v0;