local v0 = {};
local v1 = {
    StickBug = "StickBug2", 
    CoconutCrab = "CCrab4", 
    AntHill2 = "Ant2"
};
local v2 = {
    Ant2 = "Ant", 
    Ant3 = "Ant", 
    StickBug = "Stick Bug", 
    StickBug2 = "Stick Bug", 
    CoconutCrab = "Coconut Crab"
};
local v3 = {
    Ant2 = {
        "Ant"
    }, 
    Ant3 = {
        "Ant", 
        "Ant2"
    }, 
    StickBug2 = {
        "StickBug"
    }
};
v0.BoardNameToChallengeTag = function(v4) --[[ Line: 26 ]] --[[ Name: BoardNameToChallengeTag ]]
    -- upvalues: v1 (copy)
    return v1[v4];
end;
v0.ChallengeTagToDisplayName = function(v5) --[[ Line: 32 ]] --[[ Name: ChallengeTagToDisplayName ]]
    -- upvalues: v2 (copy)
    return v2[v5] or v5;
end;
v0.ChallengeTagToAliases = function(v6) --[[ Line: 39 ]] --[[ Name: ChallengeTagToAliases ]]
    -- upvalues: v3 (copy)
    return v3[v6] or {};
end;
local v7 = {
    "Hour", 
    "Day", 
    "Week", 
    "Month"
};
local v8 = require(game.ReplicatedStorage.CentralTime);
local v9 = {
    Hour = "H", 
    Day = "D", 
    Week = "W", 
    Month = "M"
};
local function _(v10, v11) --[[ Line: 66 ]] --[[ Name: challengeIntervalTag ]]
    -- upvalues: v8 (copy), v9 (copy)
    local v12 = v8.GetEpochID(v11);
    return v10 .. ":" .. v9[v11] .. tostring(v12);
end;
v0.RegisterScore = function(v14, v15, v16, v17, v18) --[[ Line: 73 ]] --[[ Name: RegisterScore ]]
    -- upvalues: v7 (copy), v8 (copy), v9 (copy)
    if not v14.Challenges then
        v14.Challenges = {};
    end;
    local v19 = v18 and 1e999 or 0;
    local v20 = false;
    local v21 = v14.Challenges[v15] or v19;
    if v21 < v16 or v18 and v16 < v21 then
        v14.Challenges[v15] = v16;
        v20 = true;
    end;
    for _, v23 in ipairs(v7) do
        local v24 = v8.GetEpochID(v23);
        local v25 = v15 .. ":" .. v9[v23] .. tostring(v24);
        v24 = v14.Challenges[v25] or v19;
        if v24 < v16 or v18 and v16 < v24 then
            v14.Challenges[v25] = v16;
            v20 = true;
        end;
    end;
    if v20 and v17 then
        require(game.ServerStorage.LeaderboardManager).SavePlayerToBoards(v17);
        require(game.ServerStorage.PlayerTools).CacheResetStat(v14, "Challenges", {
            UpdateQuestMenu = true
        });
    end;
end;
v0.GetScore = function(v26, v27, v28, v29, v30) --[[ Line: 129 ]] --[[ Name: GetScore ]]
    -- upvalues: v9 (copy), v8 (copy)
    local v31 = 0;
    if v30 then
        v31 = 1e999;
    end;
    if not v26 then
        return v31;
    else
        local l_Challenges_0 = v26.Challenges;
        if not l_Challenges_0 then
            return v31;
        elseif not v28 then
            return l_Challenges_0[v27] or v31;
        else
            return l_Challenges_0[v27 .. ":" .. v9[v28] .. tostring(v29 or v8.GetEpochID(v28))] or v31;
        end;
    end;
end;
v0.ResetScore = function(v33, v34, v35) --[[ Line: 159 ]] --[[ Name: ResetScore ]]
    local l_Challenges_1 = v33.Challenges;
    if not l_Challenges_1 then
        return;
    else
        l_Challenges_1[v34] = nil;
        if v35 then
            return;
        else
            for v37, _ in pairs(l_Challenges_1) do
                if string.find(v37, v34) then
                    l_Challenges_1[v37] = nil;
                end;
            end;
            return;
        end;
    end;
end;
return v0;