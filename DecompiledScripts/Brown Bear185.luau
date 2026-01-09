local v0 = {
    {
        "Sunflower Field", 
        "Dandelion Field", 
        "Clover Field", 
        "Mushroom Field", 
        "Blue Flower Field"
    }, 
    {
        "Strawberry Field", 
        "Bamboo Field", 
        "Spider Field", 
        "Pineapple Patch"
    }, 
    {
        "Pumpkin Patch", 
        "Cactus Field", 
        "Pine Tree Forest", 
        "Rose Field"
    }, 
    {}, 
    {}
};
local v1 = {};
for v2 = 1, #v0 do
    local v3 = v0[v2];
    for _, v5 in ipairs(v3) do
        v1[v5] = v2;
    end;
end;
local v6 = {
    5000, 
    8500, 
    15000, 
    100000, 
    250000
};
local v7 = {
    {
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 1
        }
    }, 
    {
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 1
        }, 
        {
            Category = "Honey", 
            Amount = 10000
        }, 
        {
            Category = "Eggs", 
            Type = "Treat", 
            Amount = 10, 
            Chance = 0.2
        }
    }, 
    {
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 1
        }, 
        {
            Category = "Honey", 
            Amount = 20000
        }, 
        {
            Category = "Eggs", 
            Type = "Treat", 
            Amount = 25, 
            Chance = 0.2
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 1, 
            Chance = 0.1
        }
    }, 
    {
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 2
        }, 
        {
            Category = "Honey", 
            Amount = 50000
        }, 
        {
            Category = "Eggs", 
            Type = "Treat", 
            Amount = 50, 
            Chance = 0.2
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 1, 
            Chance = 0.2
        }
    }, 
    {
        {
            Category = "Eggs", 
            Type = "StarJelly", 
            Amount = 1, 
            Chance = 0.02
        }, 
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = 2
        }, 
        {
            Category = "Eggs", 
            Type = "Treat", 
            Amount = 100, 
            Chance = 0.2
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 1, 
            Chance = 0.2
        }, 
        {
            Category = "Honey", 
            Amount = 200000
        }
    }
};
local v8 = {
    0, 
    5, 
    15, 
    25, 
    30
};
local v9 = {};
local v10 = {};
for v11 = 1, 5 do
    local v12 = {};
    for v13 = 1, v11 do
        local v14 = v0[v13];
        for _, v16 in ipairs(v14) do
            table.insert(v12, v16);
        end;
    end;
    local v17 = {};
    if v8[v11] > 0 then
        table.insert(v17, {
            Type = "Have Bees", 
            Amount = v8[v11]
        });
    end;
    if v11 < 5 then
        table.insert(v17, {
            Type = "Have Fewer Bees", 
            Amount = v8[v11 + 1]
        });
    end;
    local _ = {};
    for _, v20 in ipairs(v12) do
        local v21 = "Brown Bear: " .. v20;
        if v11 > 1 then
            v21 = v21 .. " " .. v11;
        end;
        local v22 = {};
        for v23, v24 in pairs(v7[v11]) do
            v22[v23] = v24;
        end;
        local v25 = {
            Name = v21, 
            Hidden = true, 
            Repeatable = true, 
            NPC = "Brown Bear", 
            Pool = "Brown Bear", 
            Requirements = v17, 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = v20, 
                    Amount = v6[v11] * v1[v20]
                }
            }, 
            Rewards = v22
        };
        table.insert(v9, v25);
        table.insert(v10, v25.Name);
    end;
end;
return {
    Quests = v9, 
    QuestNames = v10, 
    Cooldown = 14400
};