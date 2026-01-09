local v0 = {
    ROUND_DURATION = 300, 
    MAX_ROUND = 25, 
    NUM_QUEST_OPTIONS = 2, 
    MAX_QUEST_TASKS = 3, 
    ROUND_REWARD_MIN = 10, 
    ROUND_REWARD_MAX = 20, 
    MAX_UPGRADE_OPTIONS = 4, 
    STARTING_COGS = 10
};
v0.RoundPercent = function(v1) --[[ Line: 18 ]] --[[ Name: RoundPercent ]]
    -- upvalues: v0 (copy)
    return (v1 - 1) / (v0.MAX_ROUND - 1);
end;
v0.GetBeeRerollCost = function(v2, v3) --[[ Line: 22 ]] --[[ Name: GetBeeRerollCost ]]
    -- upvalues: v0 (copy)
    local v4 = 4 + 8 * v0.RoundPercent(v3);
    return (math.floor(v4 + v4 * 0.5 * v2 + 0.5));
end;
v0.GetUpgradeRerollCost = function(v5, v6) --[[ Line: 36 ]] --[[ Name: GetUpgradeRerollCost ]]
    -- upvalues: v0 (copy)
    local v7 = 4 + 8 * v0.RoundPercent(v6);
    return (math.floor(v7 + v7 * 0.5 * v5 + 0.5));
end;
return v0;