local v0 = {};
local v1 = {};
local function _(v2) --[[ Line: 10 ]] --[[ Name: getNumCompletions ]]
    local l_QuestPoolCounts_0 = v2.Totals.QuestPoolCounts;
    if not l_QuestPoolCounts_0 then
        return 0;
    else
        local v4 = l_QuestPoolCounts_0["Brown Bear 2"];
        if not v4 then
            return 0;
        else
            return v4;
        end;
    end;
end;
local function v15(v6, v7) --[[ Line: 27 ]] --[[ Name: resolveAmountFromNumCompleted ]]
    local l_Inc_0 = v6.Inc;
    local l_Base_0 = v6.Base;
    local l_Max_0 = v6.Max;
    local v11 = v6.MaxAt or 1000;
    local v12 = l_Base_0 + v7 * l_Inc_0;
    local v13 = v7 / v11;
    v13 = if v13 < 1 then math.pow(v13, 4) else math.pow(v13, 2);
    v12 = v12 + (l_Max_0 - v12) * v13;
    local v14 = math.pow(10, (math.max(1, math.floor((math.log10(v12))) - 1)));
    return math.floor(v12 / v14 + 0.5) * v14;
end;
local v16 = {};
local function v21(v17, v18) --[[ Line: 63 ]] --[[ Name: resolveAmount ]]
    -- upvalues: v16 (copy), v15 (copy)
    local l_QuestPoolCounts_1 = v18.Totals.QuestPoolCounts;
    local v20 = not l_QuestPoolCounts_1 and 0 or l_QuestPoolCounts_1["Brown Bear 2"] or 0;
    if v16[v17] and v16[v17].NumCompleted == v20 then
        return v16[v17].Amount;
    else
        l_QuestPoolCounts_1 = {
            NumCompleted = v20, 
            Amount = v15(v17, v20)
        };
        v16[v17] = l_QuestPoolCounts_1;
        return l_QuestPoolCounts_1.Amount;
    end;
end;
local v22 = {
    Base = 2500, 
    Inc = 5000, 
    Max = 10000000000000, 
    MaxAt = 1000
};
local function v27(v23) --[[ Line: 96 ]] --[[ Name: pollenAmount ]]
    -- upvalues: v22 (copy)
    local v24 = math.floor(math.floor(v22.Base * v23 + 0.5) / 100) * 100;
    local v25 = math.floor(math.floor(v22.Inc * v23 + 0.5) / 100) * 100;
    local v26 = math.floor(math.floor(v22.Max * v23 + 0.5) / 100) * 100;
    return {
        Base = v24, 
        Inc = v25, 
        Max = v26, 
        MaxAt = v22.MaxAt
    };
end;
local function v31(v28) --[[ Line: 118 ]] --[[ Name: resolveHoney ]]
    -- upvalues: v15 (copy), v22 (copy)
    local v29 = 1000 + 1000 * v28 + 0.15 * v15(v22, v28);
    local v30 = nil;
    v30 = v29 < 5000 and 2500 or v29 < 10000 and 5000 or v29 < 50000 and 10000 or v29 < 100000 and 25000 or v29 < 500000 and 50000 or v29 < 1000000 and 100000 or v29 < 10000000 and 1000000 or 5000000;
    return math.floor(v29 / v30 + 0.5) * v30;
end;
local v32 = {
    [5] = 1, 
    [15] = 2, 
    [25] = 3, 
    [30] = 5, 
    [40] = 10, 
    [50] = 20, 
    [60] = 30, 
    [75] = 50, 
    [100] = 100, 
    [110] = 125, 
    [120] = 150, 
    [125] = 250, 
    [150] = 500, 
    [200] = 750, 
    [225] = 1000, 
    [250] = 1500, 
    [300] = 2000, 
    [350] = 3000, 
    [400] = 5000, 
    [450] = 7500, 
    [500] = 10000, 
    [525] = 12500, 
    [550] = 15000, 
    [575] = 25000, 
    [600] = 50000, 
    [700] = 100000, 
    [800] = 250000, 
    [900] = 500000, 
    [1000] = 1000000, 
    [1250] = 1250000, 
    [1500] = 1500000, 
    [2000] = 2000000, 
    [2250] = 2250000, 
    [2500] = 2500000
};
local v33 = require(game.ReplicatedStorage.Utils.BrownBearPrizes);
for _, v35 in pairs(v33) do
    v35.IgnoreCap = true;
end;
local function v45(v36) --[[ Line: 222 ]] --[[ Name: resolveReward ]]
    -- upvalues: v31 (copy), v32 (copy), v33 (copy)
    local l_QuestPoolCounts_2 = v36.Totals.QuestPoolCounts;
    local v38 = not l_QuestPoolCounts_2 and 0 or l_QuestPoolCounts_2["Brown Bear 2"] or 0;
    l_QuestPoolCounts_2 = {};
    local v39 = v31(v38);
    table.insert(l_QuestPoolCounts_2, {
        Category = "Honey", 
        Amount = v39
    });
    local v40 = 0;
    local v41 = 1;
    for v42, v43 in pairs(v32) do
        if v40 < v42 and v42 <= v38 then
            v40 = v42;
            v41 = v43;
        end;
    end;
    table.insert(l_QuestPoolCounts_2, {
        Category = "Eggs", 
        Type = "RoyalJelly", 
        Amount = v41
    });
    table.insert(l_QuestPoolCounts_2, {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 1
    });
    if v38 % 3 == 0 then
        table.insert(l_QuestPoolCounts_2, {
            Category = "Eggs", 
            Type = "JellyBeans", 
            Amount = 1
        });
    end;
    local v44 = v33[v38];
    if v44 then
        table.insert(l_QuestPoolCounts_2, v44);
    end;
    return l_QuestPoolCounts_2;
end;
local function v51(v46) --[[ Line: 289 ]] --[[ Name: addQuest ]]
    -- upvalues: v45 (copy), v21 (copy), v0 (copy), v1 (copy)
    v46.Name = "Brown Bear: " .. v46.Name;
    if v46.ReqBees > 0 then
        v46.Requirements = {
            {
                Type = "Have Bees", 
                Amount = v46.ReqBees
            }
        };
    end;
    v46.Pool = "Brown Bear 2";
    v46.NPC = "Brown Bear";
    v46.Repeatable = true;
    v46.Rewards = v45;
    for _, v48 in ipairs(v46.Tasks) do
        local l_Amount_0 = v48.Amount;
        if type(l_Amount_0) ~= "number" then
            v48.Amount = function(v50) --[[ Line: 311 ]]
                -- upvalues: v21 (ref), l_Amount_0 (copy)
                return (v21(l_Amount_0, v50));
            end;
        end;
    end;
    table.insert(v0, v46);
    table.insert(v1, v46.Name);
end;
v51({
    Name = "Sun-Dand", 
    ReqBees = 0, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Sunflower Field", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Dandelion Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Mush-Clove", 
    ReqBees = 0, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Clover Field", 
            Amount = v27(0.5)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mushroom Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Bluf-Clove", 
    ReqBees = 0, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Clover Field", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "White-Mush", 
    ReqBees = 0, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "White", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mushroom Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "White-Bluf", 
    ReqBees = 0, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "White", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Solo-Clove", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Clover Field", 
            Amount = v27(1)
        }
    }
});
v51({
    Name = "Straw-Spide", 
    ReqBees = 5, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Strawberry Field", 
            Amount = v27(0.5)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Spider Field", 
            Amount = v27(0.5)
        }
    }
});
v51({
    Name = "Bamb-Spide", 
    ReqBees = 5, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = v27(0.5)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Spider Field", 
            Amount = v27(0.5)
        }
    }
});
v51({
    Name = "White-Bamb-Mush", 
    ReqBees = 5, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "White", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = v27(0.4)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mushroom Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Red-Straw-Sun", 
    ReqBees = 5, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Red", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Strawberry Field", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Sunflower Field", 
            Amount = v27(0.2)
        }
    }
});
v51({
    Name = "Blue-Clov-Spide", 
    ReqBees = 5, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Clover Field", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Spider Field", 
            Amount = v27(0.2)
        }
    }
});
v51({
    Name = "Solo-Spide", 
    ReqBees = 5, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Spider Field", 
            Amount = v27(1.1)
        }
    }
});
v51({
    Name = "Solo-Straw", 
    ReqBees = 5, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Strawberry Field", 
            Amount = v27(1.1)
        }
    }
});
v51({
    Name = "Solo-Bamb", 
    ReqBees = 5, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = v27(1.1)
        }
    }
});
v51({
    Name = "Blue-Pinap-Clov", 
    ReqBees = 10, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pineapple Patch", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Clover Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Red-Pinap-Dand", 
    ReqBees = 10, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Red", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pineapple Patch", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Dandelion Field", 
            Amount = v27(0.2)
        }
    }
});
v51({
    Name = "Pinap-Bamb", 
    ReqBees = 10, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Pineapple Patch", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = v27(0.5)
        }
    }
});
v51({
    Name = "Pinap-Straw", 
    ReqBees = 10, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Pineapple Patch", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Strawberry Field", 
            Amount = v27(0.5)
        }
    }
});
v51({
    Name = "Solo-Cact", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Cactus Field", 
            Amount = v27(1.1)
        }
    }
});
v51({
    Name = "White-Cact-Sun", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "White", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Cactus Field", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Sunflower Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Blue-Pump-Bluf", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pumpkin Patch", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Red-Cact-Rose", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Red", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Cactus Field", 
            Amount = v27(0.5)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Rose Field", 
            Amount = v27(0.5)
        }
    }
});
v51({
    Name = "Blue-Pine-Mush", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pine Tree Forest", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mushroom Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "White-Pine-Straw", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "White", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pine Tree Forest", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Strawberry Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "White-Rose-Bamb", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "White", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Rose Field", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "Red-Pump-Dand", 
    ReqBees = 15, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Red", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pumpkin Patch", 
            Amount = v27(0.6)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Dandelion Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "Red-Mount-Mush", 
    ReqBees = 25, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Red", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mountain Top Field", 
            Amount = v27(0.7)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mushroom Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "Blue-Mount-Bluf", 
    ReqBees = 25, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mountain Top Field", 
            Amount = v27(0.7)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "Solo-Mount", 
    ReqBees = 25, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Mountain Top Field", 
            Amount = v27(1.2)
        }
    }
});
v51({
    Name = "Mount-Spide-Rose-Pinap", 
    ReqBees = 25, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Mountain Top Field", 
            Amount = v27(0.4)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Spider Field", 
            Amount = v27(0.2)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Rose Field", 
            Amount = v27(0.2)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pineapple Patch", 
            Amount = v27(0.2)
        }
    }
});
v51({
    Name = "Mount-Bamb-Pump-Sun", 
    ReqBees = 25, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Mountain Top Field", 
            Amount = v27(0.4)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = v27(0.2)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pumpkin Patch", 
            Amount = v27(0.2)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Sunflower Field", 
            Amount = v27(0.2)
        }
    }
});
v51({
    Name = "Blue-Coco-Bluf", 
    ReqBees = 35, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Coconut Field", 
            Amount = v27(0.7)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "Red-Coco-Mush", 
    ReqBees = 35, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Red", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Coconut Field", 
            Amount = v27(0.7)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mushroom Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "White-Pepp-Pinap", 
    ReqBees = 35, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "White", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pepper Patch", 
            Amount = v27(0.7)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pineapple Patch", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "White-Pepp-Bamb", 
    ReqBees = 35, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "White", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pepper Patch", 
            Amount = v27(0.7)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = v27(0.4)
        }
    }
});
v51({
    Name = "Coco-Pepp-Clove-Pine", 
    ReqBees = 35, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Coconut Field", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pepper Patch", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Clover Field", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pine Tree Forest", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Coco-Mount-Cact-Rose", 
    ReqBees = 35, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Coconut Field", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mountain Top Field", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Cactus Field", 
            Amount = v27(0.3)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Rose Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Solo-Coco", 
    ReqBees = 35, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Coconut Field", 
            Amount = v27(1.2)
        }
    }
});
v51({
    Name = "Solo-Stump", 
    ReqBees = 40, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Stump Field", 
            Amount = v27(1.2)
        }
    }
});
v51({
    Name = "Red-Stump-Mush", 
    ReqBees = 40, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Red", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Stump Field", 
            Amount = v27(0.7)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Mushroom Field", 
            Amount = v27(0.3)
        }
    }
});
v51({
    Name = "Blue-Stump-Rose", 
    ReqBees = 40, 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = v27(0.8)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Stump Field", 
            Amount = v27(0.7)
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Rose Field", 
            Amount = v27(0.3)
        }
    }
});
return {
    Quests = v0, 
    QuestNames = v1, 
    Cooldown = 3600
};