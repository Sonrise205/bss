local v0 = {};
local v1 = {};
local _ = {};
local v3 = {};
local v4 = {};
for _, v6 in ipairs(script:GetChildren()) do
    local v7 = require(v6);
    v1[v6.Name] = v7;
    for _, v9 in ipairs(v7.Quests) do
        table.insert(v3, v9);
        table.insert(v4, v9.Name);
    end;
end;
v0.GetQuests = function() --[[ Line: 29 ]] --[[ Name: GetQuests ]]
    -- upvalues: v3 (copy)
    return v3;
end;
v0.GetQuestNames = function() --[[ Line: 33 ]] --[[ Name: GetQuestNames ]]
    -- upvalues: v4 (copy)
    return v4;
end;
v0.GetPool = function(v10) --[[ Line: 37 ]] --[[ Name: GetPool ]]
    -- upvalues: v1 (copy)
    if not v1[v10] then
        return nil;
    else
        return v1[v10].QuestNames;
    end;
end;
v0.GetPoolCooldown = function(v11) --[[ Line: 48 ]] --[[ Name: GetPoolCooldown ]]
    -- upvalues: v1 (copy)
    local v12 = v1[v11];
    if not v12 then
        return nil;
    else
        return v12.Cooldown or 0;
    end;
end;
return v0;