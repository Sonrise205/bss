local v0 = {};
local v1 = {};
local function _(v2) --[[ Line: 10 ]] --[[ Name: getNumCompletions ]]
    local l_QuestPoolCounts_0 = v2.Totals.QuestPoolCounts;
    if not l_QuestPoolCounts_0 then
        return 0;
    else
        local v4 = l_QuestPoolCounts_0["Bucko Bee"];
        if not v4 then
            return 0;
        else
            return v4;
        end;
    end;
end;
local function _(v6, v7) --[[ Line: 25 ]] --[[ Name: resolveAmount ]]
    local l_QuestPoolCounts_1 = v7.Totals.QuestPoolCounts;
    local v9 = not l_QuestPoolCounts_1 and 0 or l_QuestPoolCounts_1["Bucko Bee"] or 0;
    l_QuestPoolCounts_1 = v6.Base + v6.Inc * v9;
    if v6.Resolution then
        l_QuestPoolCounts_1 = math.floor(l_QuestPoolCounts_1 / v6.Resolution) * v6.Resolution;
    end;
    return (math.floor(l_QuestPoolCounts_1 + 0.5));
end;
local v11 = {
    [3] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "MoonCharm", 
        Amount = 5
    }, 
    [9] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "MoonCharm", 
        Amount = 50
    }, 
    [25] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "StarJelly", 
        Amount = 1
    }, 
    [50] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "GiftedGold", 
        Amount = 1
    }, 
    [64] = {
        Chance = 1, 
        Category = "Sticker", 
        Type = "Basic Blue Hive Skin", 
        Amount = 1
    }, 
    [75] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "MoonCharm", 
        Amount = 50
    }, 
    [100] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "GiftedDiamond", 
        Amount = 1
    }, 
    [111] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "Blueberry", 
        Amount = 500
    }, 
    [125] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "MoonCharm", 
        Amount = 50
    }, 
    [150] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "Glitter", 
        Amount = 10
    }, 
    [175] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "MoonCharm", 
        Amount = 50
    }, 
    [200] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "MoonCharm", 
        Amount = 100
    }, 
    [222] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "MagicBean", 
        Amount = 25
    }, 
    [250] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "GiftedDiamond", 
        Amount = 1
    }, 
    [500] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "GiftedDiamond", 
        Amount = 1
    }, 
    [750] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "GiftedDiamond", 
        Amount = 1
    }, 
    [1000] = {
        Chance = 1, 
        Category = "Eggs", 
        Type = "GiftedDiamond", 
        Amount = 1
    }
};
local function v25(v12) --[[ Line: 63 ]] --[[ Name: resolveReward ]]
    -- upvalues: v11 (copy)
    local l_QuestPoolCounts_2 = v12.Totals.QuestPoolCounts;
    local v14 = not l_QuestPoolCounts_2 and 0 or l_QuestPoolCounts_2["Bucko Bee"] or 0;
    l_QuestPoolCounts_2 = {
        {
            Category = "Eggs", 
            Type = "BlueExtract", 
            Amount = 1
        }
    };
    local v15 = nil;
    local v16 = v11[v14];
    if v16 then
        table.insert(l_QuestPoolCounts_2, v16);
    elseif v14 % 25 == 0 then
        table.insert(l_QuestPoolCounts_2, {
            Chance = 1, 
            Category = "Eggs", 
            Type = "StarJelly", 
            Amount = 1
        });
    elseif v14 % 5 == 0 or math.random() < 0.05 then
        local v17 = {
            {
                Chance = 200, 
                Category = "Eggs", 
                Type = "Treat", 
                Amount = (math.floor((math.pow(v14, 0.5))) + 1) * 25
            }, 
            {
                Chance = 150, 
                Category = "Eggs", 
                Type = "RoyalJelly", 
                Amount = (math.floor((math.pow(v14, 0.5))) + 1) * 5
            }, 
            {
                Chance = 100, 
                Category = "Eggs", 
                Type = "Gumdrops", 
                Amount = 25
            }, 
            {
                Chance = 100, 
                Category = "Eggs", 
                Type = "Blueberry", 
                Amount = (math.floor((math.pow(v14, 0.25))) + 1) * 10
            }, 
            {
                Chance = 100, 
                Category = "Eggs", 
                Type = "Ticket", 
                Amount = 5
            }, 
            {
                Chance = 100, 
                Category = "Eggs", 
                Type = "MoonCharm", 
                Amount = 20
            }, 
            {
                Chance = 100, 
                Category = "Eggs", 
                Type = "MagicBean", 
                Amount = 3
            }, 
            {
                Chance = 10, 
                Category = "Eggs", 
                Type = "MoonCharm", 
                Amount = 50
            }, 
            {
                Chance = 1, 
                Category = "Eggs", 
                Type = "BlueExtract", 
                Amount = 10
            }, 
            {
                Chance = 1, 
                Category = "Eggs", 
                Type = "Oil", 
                Amount = 10
            }, 
            {
                Chance = 1, 
                Category = "Eggs", 
                Type = "MoonCharm", 
                Amount = 100
            }
        };
        local v18 = 0;
        for _, v20 in ipairs(v17) do
            v18 = v18 + v20.Chance;
        end;
        local v21 = math.random(v18);
        local v22 = nil;
        for _, v24 in ipairs(v17) do
            v21 = v21 - v24.Chance;
            if v21 <= 0 then
                v22 = v24;
                break;
            end;
        end;
        table.insert(l_QuestPoolCounts_2, v22);
    end;
    v15 = if v14 % 5 == 0 then if v14 % 100 == 0 then 25000000 * v14 else math.floor((math.pow(v14, 0.95))) * 2500000 else math.floor((math.pow(v14, 0.9))) * 1000000;
    table.insert(l_QuestPoolCounts_2, {
        Category = "Honey", 
        Amount = v15
    });
    return l_QuestPoolCounts_2;
end;
local function v34(v26) --[[ Line: 147 ]] --[[ Name: addQuest ]]
    -- upvalues: v25 (copy), v0 (copy), v1 (copy)
    v26.Name = "Bucko Bee" .. ": " .. v26.Name;
    v26.Requirements = {
        {
            Type = "Have Flags", 
            Flags = {
                "BuckoBeeTranslated"
            }
        }
    };
    v26.Pool = "Bucko Bee";
    v26.NPC = "Bucko Bee";
    v26.Repeatable = true;
    v26.Rewards = v25;
    for _, v28 in ipairs(v26.Tasks) do
        local l_Amount_0 = v28.Amount;
        if type(l_Amount_0) ~= "number" then
            v28.Amount = function(v30) --[[ Line: 166 ]]
                -- upvalues: l_Amount_0 (copy)
                local l_l_Amount_0_0 = l_Amount_0;
                local l_QuestPoolCounts_3 = v30.Totals.QuestPoolCounts;
                local v33 = not l_QuestPoolCounts_3 and 0 or l_QuestPoolCounts_3["Bucko Bee"] or 0;
                l_QuestPoolCounts_3 = l_l_Amount_0_0.Base + l_l_Amount_0_0.Inc * v33;
                if l_l_Amount_0_0.Resolution then
                    l_QuestPoolCounts_3 = math.floor(l_QuestPoolCounts_3 / l_l_Amount_0_0.Resolution) * l_l_Amount_0_0.Resolution;
                end;
                return (math.floor(l_QuestPoolCounts_3 + 0.5));
            end;
        end;
    end;
    table.insert(v0, v26);
    table.insert(v1, v26.Name);
end;
v34({
    Name = "Flowers", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = {
                Base = 3000000, 
                Inc = 3000000
            }
        }
    }
});
v34({
    Name = "Bamboo", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = {
                Base = 5000000, 
                Inc = 5000000
            }
        }
    }
});
v34({
    Name = "Pine Trees", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Pine Tree Forest", 
            Amount = {
                Base = 7500000, 
                Inc = 7500000
            }
        }
    }
});
v34({
    Name = "Pollen", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = {
                Base = 10000000, 
                Inc = 10000000
            }
        }
    }
});
v34({
    Name = "Skirmish", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = {
                Base = 1250000, 
                Inc = 1250000
            }
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Rhino Beetle", 
            Amount = 10
        }
    }
});
v34({
    Name = "Tango", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = {
                Base = 2500000, 
                Inc = 2500000
            }
        }, 
        {
            Type = "Collect Tokens", 
            Tag = "Blue Ability", 
            Amount = {
                Base = 500, 
                Inc = 5
            }
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Mantis", 
            Amount = 5
        }
    }
});
v34({
    Name = "Scavenge", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Color = "Blue", 
            Amount = {
                Base = 2500000, 
                Inc = 2500000
            }
        }, 
        {
            Type = "Collect Tokens", 
            Tag = "Blue Ability", 
            Amount = {
                Base = 500, 
                Inc = 5
            }
        }, 
        {
            Type = "Collect Tokens", 
            Tag = "Blueberry", 
            Amount = {
                Base = 25, 
                Inc = 1, 
                Resolution = 5
            }
        }
    }
});
v34({
    Name = "Tour", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = {
                Base = 1000000, 
                Inc = 1000000
            }
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Bamboo Field", 
            Amount = {
                Base = 1000000, 
                Inc = 1000000
            }
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pine Tree Forest", 
            Amount = {
                Base = 1000000, 
                Inc = 1000000
            }
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Rhino Beetle", 
            Amount = 5
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Mantis", 
            Amount = 3
        }
    }
});
v34({
    Name = "Picnic", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Blue Flower Field", 
            Amount = {
                Base = 1000000, 
                Inc = 1000000
            }
        }, 
        {
            Type = "Collect Tokens", 
            Tag = "Blueberry", 
            Amount = {
                Base = 25, 
                Inc = 0.5, 
                Resolution = 5
            }
        }, 
        {
            Type = "Use Items", 
            Item = "Blueberry", 
            Amount = {
                Base = 25, 
                Inc = 0.1, 
                Resolution = 5
            }
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Ant", 
            Amount = {
                Base = 10, 
                Inc = 0.5, 
                Resolution = 5
            }
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Army Ant", 
            Amount = {
                Base = 5, 
                Inc = 0.5, 
                Resolution = 5
            }
        }
    }
});
v34({
    Name = "Bombard", 
    Tasks = {
        {
            Type = "Collect Tokens", 
            Tag = "Bomb", 
            Amount = {
                Base = 400, 
                Inc = 5, 
                Resolution = 10
            }
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Rhino Beetle", 
            Amount = 10
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Ant", 
            Amount = {
                Base = 20, 
                Inc = 0.2, 
                Resolution = 5
            }
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Army Ant", 
            Amount = {
                Base = 10, 
                Inc = 0.2, 
                Resolution = 5
            }
        }
    }
});
v34({
    Name = "Abilities", 
    Tasks = {
        {
            Type = "Collect Tokens", 
            Tag = "Blue Ability", 
            Amount = {
                Base = 1000, 
                Inc = 15
            }
        }
    }
});
v34({
    Name = "Booster", 
    Tasks = {
        {
            Type = "Collect Tokens", 
            Tag = "Blue Boost", 
            Amount = {
                Base = 500, 
                Inc = 5, 
                Resolution = 10
            }
        }, 
        {
            Type = "Use Toy", 
            Toy = "Blue Field Booster", 
            Amount = 1
        }
    }
});
v34({
    Name = "Clean-up", 
    Tasks = {
        {
            Type = "Collect Goo", 
            Zone = "Blue Flower Field", 
            Amount = {
                Base = 250000, 
                Inc = 250000
            }
        }, 
        {
            Type = "Collect Goo", 
            Zone = "Bamboo Field", 
            Amount = {
                Base = 250000, 
                Inc = 250000
            }
        }, 
        {
            Type = "Collect Goo", 
            Zone = "Pine Tree Forest", 
            Amount = {
                Base = 250000, 
                Inc = 250000
            }
        }
    }
});
v34({
    Name = "Goo", 
    Tasks = {
        {
            Type = "Collect Goo", 
            Color = "Blue", 
            Amount = {
                Base = 2500000, 
                Inc = 2500000
            }
        }
    }
});
v34({
    Name = "Medley", 
    Tasks = {
        {
            Type = "Collect Tokens", 
            Tag = "Blue Ability", 
            Amount = {
                Base = 250, 
                Inc = 5, 
                Resolution = 5
            }
        }, 
        {
            Type = "Collect Goo", 
            Zone = "Bamboo Field", 
            Amount = {
                Base = 500000, 
                Inc = 500000
            }
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pine Tree Forest", 
            Amount = {
                Base = 3000000, 
                Inc = 3000000
            }
        }
    }
});
v34({
    Name = "Extraction", 
    Tasks = {
        {
            Type = "Collect Pollen", 
            Zone = "Clover Field", 
            Color = "Blue", 
            Amount = {
                Base = 1000000, 
                Inc = 1000000
            }
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Cactus Field", 
            Color = "Blue", 
            Amount = {
                Base = 1000000, 
                Inc = 1000000
            }
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pumpkin Patch", 
            Color = "Blue", 
            Amount = {
                Base = 1000000, 
                Inc = 1000000
            }
        }
    }
});
return {
    Quests = v0, 
    QuestNames = v1, 
    Cooldown = 0
};