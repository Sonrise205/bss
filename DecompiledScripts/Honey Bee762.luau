local v0 = {};
local v1 = {};
local function _(v2) --[[ Line: 10 ]] --[[ Name: getNumCompletions ]]
    local l_QuestPoolCounts_0 = v2.Totals.QuestPoolCounts;
    if not l_QuestPoolCounts_0 then
        return 0;
    else
        local v4 = l_QuestPoolCounts_0["Honey Bee"];
        if not v4 then
            return 0;
        else
            return v4;
        end;
    end;
end;
local function _(v6, v7) --[[ Line: 25 ]] --[[ Name: resolveAmount ]]
    local l_QuestPoolCounts_1 = v7.Totals.QuestPoolCounts;
    local v9 = not l_QuestPoolCounts_1 and 0 or l_QuestPoolCounts_1["Honey Bee"] or 0;
    l_QuestPoolCounts_1 = v6.Base + v6.Inc * v9;
    if v6.Resolution then
        l_QuestPoolCounts_1 = math.floor(l_QuestPoolCounts_1 / v6.Resolution) * v6.Resolution;
    end;
    return (math.floor(l_QuestPoolCounts_1 + 0.5));
end;
local v11 = {
    [10] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [20] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [30] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [40] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [50] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [60] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [70] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [80] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [90] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [100] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }
};
local function v26(v12) --[[ Line: 55 ]] --[[ Name: resolveReward ]]
    -- upvalues: v11 (copy)
    local l_QuestPoolCounts_2 = v12.Totals.QuestPoolCounts;
    local v14 = not l_QuestPoolCounts_2 and 0 or l_QuestPoolCounts_2["Honey Bee"] or 0;
    l_QuestPoolCounts_2 = {
        {
            Category = "Buff", 
            Type = "Conversion Boost", 
            Amount = 2
        }
    };
    local v15 = nil;
    local v16 = v11[v14];
    if v16 then
        table.insert(l_QuestPoolCounts_2, v16);
    else
        local _ = math.floor((math.pow(v14, 0.5)));
        local v18 = {
            {
                Chance = 1, 
                Category = "Eggs", 
                Type = "MagicBean", 
                Amount = 1
            }, 
            {
                Chance = 10, 
                Category = "Eggs", 
                Type = "Ticket", 
                Amount = 1
            }, 
            {
                Chance = 10, 
                Category = "Eggs", 
                Type = "Treat", 
                Amount = 10
            }, 
            {
                Chance = 10, 
                Category = "Eggs", 
                Type = "RoyalJelly", 
                Amount = 1
            }, 
            {
                Chance = 10, 
                Category = "Eggs", 
                Type = "SunflowerSeed", 
                Amount = 5
            }
        };
        local v19 = 0;
        for _, v21 in ipairs(v18) do
            v19 = v19 + v21.Chance;
        end;
        local v22 = math.random(v19);
        local v23 = nil;
        for _, v25 in ipairs(v18) do
            v22 = v22 - v25.Chance;
            if v22 <= 0 then
                v23 = v25;
                break;
            end;
        end;
        table.insert(l_QuestPoolCounts_2, v23);
    end;
    v15 = math.floor((math.pow(v14, 2))) * 1000 + 10000;
    table.insert(l_QuestPoolCounts_2, {
        Category = "Honey", 
        Amount = v15
    });
    return l_QuestPoolCounts_2;
end;
(function(v27) --[[ Line: 119 ]] --[[ Name: addQuest ]]
    -- upvalues: v26 (copy), v0 (copy), v1 (copy)
    v27.Name = v27.Name;
    v27.Pool = "Honey Bee";
    v27.NPC = "Honey Bee";
    v27.Repeatable = true;
    v27.Rewards = v26;
    for _, v29 in ipairs(v27.Tasks) do
        local l_Amount_0 = v29.Amount;
        if type(l_Amount_0) ~= "number" then
            v29.Amount = function(v31) --[[ Line: 134 ]]
                -- upvalues: l_Amount_0 (copy)
                local l_l_Amount_0_0 = l_Amount_0;
                local l_QuestPoolCounts_3 = v31.Totals.QuestPoolCounts;
                local v34 = not l_QuestPoolCounts_3 and 0 or l_QuestPoolCounts_3["Honey Bee"] or 0;
                l_QuestPoolCounts_3 = l_l_Amount_0_0.Base + l_l_Amount_0_0.Inc * v34;
                if l_l_Amount_0_0.Resolution then
                    l_QuestPoolCounts_3 = math.floor(l_QuestPoolCounts_3 / l_l_Amount_0_0.Resolution) * l_l_Amount_0_0.Resolution;
                end;
                return (math.floor(l_QuestPoolCounts_3 + 0.5));
            end;
        end;
    end;
    table.insert(v0, v27);
    table.insert(v1, v27.Name);
end)({
    Name = "Honey Bee's Honey Hunt", 
    Tasks = {
        {
            Type = "Collect Tokens", 
            Tag = "Honey", 
            Amount = {
                Base = 500, 
                Inc = 500
            }
        }
    }
});
return {
    Quests = v0, 
    QuestNames = v1, 
    Cooldown = 0
};