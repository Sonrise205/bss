local v0 = {};
local v1 = {};
local function v14(v2) --[[ Line: 7 ]] --[[ Name: questOnComplete ]]
    task.spawn(function() --[[ Line: 8 ]]
        -- upvalues: v2 (copy)
        wait(1);
        local v3 = require(game.ServerStorage.PlayerTools).GetStats(v2);
        if not v3 then
            return;
        else
            local _ = v3.Totals.QuestPoolCounts["Polar Bear"] or 1;
            local v5 = {
                {
                    Sticker = "Fork And Knife", 
                    Chance = 0.002
                }, 
                {
                    Sticker = "Chef Hat Polar Bear", 
                    Chance = 0.01
                }
            };
            for _, v7 in ipairs(v5) do
                local l_Chance_0 = v7.Chance;
                local l_Value_0 = game.ReplicatedStorage.StickerChanceMultiplier.Value;
                if l_Value_0 ~= 1 then
                    l_Chance_0 = 1 - math.pow(1 - l_Chance_0, l_Value_0);
                end;
                if math.random() < l_Chance_0 then
                    local l_Position_0 = workspace.NPCs["Polar Bear"]["Polar Bear"].Head.Position;
                    local v11 = require(game.ServerStorage.FlowerTools);
                    local v12 = {
                        "Pumpkin Patch", 
                        "Cactus Field"
                    };
                    local l_v11_Zone_0 = v11:GetZone(v12[math.random(#v12)]);
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "StickerTokenEvent", 
                        Sticker = v7.Sticker, 
                        Target = v2, 
                        Pos = l_Position_0, 
                        Zone = l_v11_Zone_0, 
                        Dur = 120, 
                        Source = "Polar Bear", 
                        Msg = "Oh! Polar Bear spawned something in the " .. l_v11_Zone_0.Name .. "."
                    });
                end;
            end;
            return;
        end;
    end);
end;
local function v26(v15, v16, v17, v18, v19) --[[ Line: 58 ]] --[[ Name: addQuest ]]
    -- upvalues: v14 (copy), v0 (copy), v1 (copy)
    local v20 = {};
    for _, v22 in pairs(v16) do
        table.insert(v20, {
            Type = "Collect Pollen", 
            Zone = v22[1], 
            Amount = v22[2]
        });
    end;
    for _, v24 in pairs(v17) do
        table.insert(v20, {
            Type = "Defeat Monsters", 
            MonsterType = v24[1], 
            Amount = v24[2]
        });
    end;
    local v25 = {
        Name = "Polar Bear: " .. v15, 
        Tasks = v20, 
        Repeatable = true, 
        Pool = "Polar Bear", 
        NPC = "Polar Bear", 
        Rewards = {
            {
                Category = "Honey", 
                Amount = v18
            }, 
            {
                Category = "Buff", 
                Type = "Polar Power"
            }, 
            {
                Category = "Eggs", 
                Type = "Treat", 
                Amount = 10
            }, 
            {
                Category = "Eggs", 
                Type = "Enzymes", 
                Amount = 1, 
                Chance = 0.06666666666666667
            }, 
            {
                Category = "Eggs", 
                Type = "Oil", 
                Amount = 1, 
                Chance = 0.06666666666666667
            }, 
            {
                Category = "Eggs", 
                Type = "MagicBean", 
                Amount = 1, 
                Chance = 0.04
            }, 
            {
                Category = "Eggs", 
                Type = "Glitter", 
                Amount = 1, 
                Chance = 0.02
            }
        }, 
        OnComplete = v14
    };
    if v19 then
        table.insert(v25.Rewards, {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = v19
        });
    end;
    table.insert(v0, v25);
    table.insert(v1, v25.Name);
end;
v26("Pumpkin Pie", {
    {
        "Pumpkin Patch", 
        150000
    }, 
    {
        "Sunflower Field", 
        60000
    }
}, {
    {
        "Mantis", 
        8
    }
}, 132000);
v26("Strawberry Skewers", {
    {
        "Strawberry Field", 
        120000
    }, 
    {
        "Bamboo Field", 
        90000
    }
}, {
    {
        "Scorpion", 
        8
    }
}, 132000);
v26("Spooky Stew", {
    {
        "Spider Field", 
        90000
    }, 
    {
        "Mushroom Field", 
        65000
    }
}, {
    {
        "Spider", 
        2
    }, 
    {
        "Werewolf", 
        1
    }
}, 125000, 1);
v26("Exotic Salad", {
    {
        "Cactus Field", 
        80000
    }, 
    {
        "Rose Field", 
        60000
    }, 
    {
        "Blue Flower Field", 
        40000
    }, 
    {
        "Clover Field", 
        40000
    }
}, {}, 135000);
v26("Beetle Brew", {
    {
        "Pineapple Patch", 
        140000
    }, 
    {
        "Dandelion Field", 
        40000
    }
}, {
    {
        "Ladybug", 
        8
    }, 
    {
        "Rhino Beetle", 
        8
    }
}, 155000);
v26("Aromatic Pie", {
    {
        "Rose Field", 
        120000
    }, 
    {
        "Pine Tree Forest", 
        120000
    }
}, {
    {
        "Mantis", 
        6
    }, 
    {
        "Ladybug", 
        6
    }
}, 163000);
v26("Trail Mix", {
    {
        "Sunflower Field", 
        50000
    }, 
    {
        "Pineapple Patch", 
        160000
    }
}, {}, 120000);
v26("Spiced Kebab", {
    {
        "Clover Field", 
        50000
    }, 
    {
        "Bamboo Field", 
        120000
    }
}, {
    {
        "Werewolf", 
        2
    }
}, 150000, 1);
v26("Scorpion Salad", {
    {
        "Rose Field", 
        300000
    }
}, {
    {
        "Scorpion", 
        12
    }
}, 160000);
v26("Candied Beetles", {
    {
        "Strawberry Field", 
        150000
    }, 
    {
        "Blue Flower Field", 
        25000
    }
}, {
    {
        "Rhino Beetle", 
        16
    }
}, 150000);
v26("Spider Pot-Pie", {
    {
        "Mushroom Field", 
        160000
    }
}, {
    {
        "Spider", 
        3
    }
}, 100000, 1);
v26("Mantis Meatballs", {
    {
        "Pine Tree Forest", 
        300000
    }
}, {
    {
        "Mantis", 
        12
    }
}, 160000);
v26("Extreme Stir-Fry", {
    {
        "Cactus Field", 
        220000
    }, 
    {
        "Bamboo Field", 
        160000
    }, 
    {
        "Dandelion Field", 
        80000
    }
}, {
    {
        "Spider", 
        2
    }, 
    {
        "Scorpion", 
        6
    }, 
    {
        "Werewolf", 
        2
    }
}, 260000, 2);
v26("Teriyaki Jerky", {
    {
        "Pineapple Patch", 
        110000
    }, 
    {
        "Spider Field", 
        80000
    }
}, {
    {
        "Werewolf", 
        1
    }
}, 190000);
v26("Thick Smoothie", {
    {
        "Strawberry Field", 
        85000
    }, 
    {
        "Pumpkin Patch", 
        85000
    }
}, {}, 85000);
v26("Ladybug Poppers", {
    {
        "Blue Flower Field", 
        220000
    }
}, {
    {
        "Ladybug", 
        30
    }
}, 182000, 1);
v26("High Protein Bug Bar", {
    {
        "Sunflower Field", 
        180000
    }
}, {
    {
        "Mantis", 
        4
    }, 
    {
        "Scorpion", 
        4
    }, 
    {
        "Spider", 
        1
    }
}, 230000);
v26("Prickly Pears", {
    {
        "Cactus Field", 
        430000
    }
}, {}, 155000);
return {
    Quests = v0, 
    QuestNames = v1, 
    Cooldown = 0
};