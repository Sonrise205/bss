local v0 = {};
local v1 = {};
local _ = Enum.Font.Arimo;
v0.Types = v1;
v0.TypesByID = {};
v1.Basic = {
    ID = 1, 
    Image = "rbxassetid://15451172765", 
    System = true, 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }
};
v1["Basic Red"] = {
    ID = 2, 
    Image = "rbxassetid://15451172073", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A recolored version of your everyday hive.", 
    DescSources = {
        "Completing 64 Riley Bee Quests", 
        "Dropped by King Beetle (Unbelievably Rare)", 
        "Sticker-Seeker Quest Reward (Very Rare)", 
        "Sticker Planter in the Rose Field or Pepper Patch (Extremely Rare)", 
        "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)"
    }
};
v1["Basic Blue"] = {
    ID = 3, 
    Image = "rbxassetid://15451172479", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A recolored version of your everyday hive.", 
    DescSources = {
        "Completing 64 Bucko Bee Quests", 
        "Dropped by King Beetle (Unbelievably Rare)", 
        "Sticker-Seeker Quest Reward (Very Rare)", 
        "Sticker Planter in the Blue Flower Field or Bamboo Field (Extremely Rare)", 
        "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)"
    }
};
v1["Basic Pink"] = {
    ID = 4, 
    Image = "rbxassetid://15451172191", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A recolored version of your everyday hive.", 
    DescSources = {
        "Reward for finishing in the top 25 of the Daily Haste Tokens Leaderboard", 
        "Dropped by Mondo Chick (Extremely Rare)", 
        "Sticker-Seeker Quest Reward (Extremely Rare)", 
        "Sticker Planter in the Strawberry Field or Pineapple Patch (Extremely Rare)", 
        "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)"
    }
};
v1["Basic Green"] = {
    ID = 5, 
    Image = "rbxassetid://15451172333", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A recolored version of your everyday hive.", 
    DescSources = {
        "Reward for finishing in the top 25 of the Daily Sprout Tokens Leaderboard", 
        "Dropped by Stump Snail (Extremely Rare)", 
        "Sticker-Seeker Quest Reward (Extremely Rare)", 
        "Sticker Planter in the Clover Field or Cactus Field (Extremely Rare)", 
        "Sticker Printer (Basic, Silver, Gold, and Diamond Egg)"
    }
};
v1["Basic White"] = {
    ID = 6, 
    Image = "rbxassetid://15451171951", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A recolored version of your everyday hive.", 
    DescSources = {
        "Reward for finishing in the top 10 of the Daily White Pollen Leaderboard", 
        "Dropped by Coconut Crab (Extremely Rare)", 
        "Sticker-Seeker Quest Reward (Extremely Rare)", 
        "Sticker Planter in the Dandelion Field or Coconut Field (Unbelievably Rare)", 
        "Sticker Printer (Basic, Gold, Diamond, Star, Gifted Silver, and Gifted Diamond Eggs)"
    }
};
v1["Basic Black"] = {
    ID = 7, 
    Image = "rbxassetid://15451172610", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A recolored version of your everyday hive.", 
    DescSources = {
        "Reward for finishing in the top 10 of the Daily Buzz Bomb Pollen Leaderboard", 
        "Dropped by Tunnel Bear (Extremely Rare)", 
        "Sticker-Seeker Quest Reward (Extremely Rare)", 
        "Sticker Planter in the Sunflower Field or Stump Field (Unbelievably Rare)", 
        "Sticker Printer (Basic, Gold, Diamond, Mythic, Gifted Gold, and Gifted Mythic Eggs)"
    }
};
v1["Wavy Yellow"] = {
    ID = 8, 
    Image = "rbxassetid://17047452307", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A hive with curvy, undulating edges.", 
    {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }, 
    DescSources = {
        "Dropped by Golden Cogmower (Unbelievably Rare)", 
        "Epic Puffshrooms+ in the Sunflower Field or Pineapple Patch (Unfathomably Rare)", 
        "Sticker Printer (Gold Egg, Gifted Gold Egg)"
    }
};
v1["Wavy Cyan"] = {
    ID = 9, 
    Image = "rbxassetid://17047452700", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A hive with curvy, undulating edges.", 
    {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }, 
    DescSources = {
        "Dropped by Diamond Aphid (Unbelievably Rare)", 
        "Reward for finishing in the top 5 of the Daily Aphid Exterminators Leaderboard", 
        "Legendary+ Puffshrooms in Blue fields (Unfathomably Rare)", 
        "Sticker Printer (Diamond Egg, Gifted Diamond Egg)"
    }
};
v1["Wavy Purple"] = {
    ID = 10, 
    Image = "rbxassetid://17047452423", 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A hive with curvy, undulating edges.", 
    {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }, 
    DescSources = {
        "Mythic Puffshrooms (Unfathomably Rare)", 
        "Sticker Printer (Mythic Egg, Gifted Mythic Egg)"
    }
};
v1["Wavy Festive"] = {
    ID = 11, 
    Image = "rbxassetid://17047452521", 
    Font = Enum.Font.Fondamento, 
    StackBuffDesc = "+1% Honey At Hive", 
    StackBuffs = {
        {
            Type = "HoneyAtHive", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    Description = "A hive with undulating edges in the color scheme of Festive Bee.", 
    Beesmas = true, 
    {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }, 
    DescSources = {
        "Purchased in Bee Bear's Catalog", 
        "Was a reward for completing Bee Bear's 10th quest of Summer 2024"
    }
};
v1["Wavy Doodle"] = {
    ID = 12, 
    Image = "rbxassetid://17047452612", 
    Font = Enum.Font.PermanentMarker, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    Description = "A hive with undulating edges that's been drawn on in crayon.", 
    Limited = true, 
    {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }, 
    DescSources = {
        "Exclusive to the Wavy Doodle Hive Bundle of Summer 2024"
    }
};
v1["Icy Crowned"] = {
    ID = 13, 
    Image = "rbxassetid://93142744406707", 
    Font = Enum.Font.Merriweather, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    Description = "A hive adorned with curved ascending peaks carved from ice.", 
    Limited = true, 
    {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }, 
    DescSources = {
        "Exclusive to the Royal Winter Wonder Haul of Winter 2024/25"
    }
};
for v3, v4 in pairs(v1) do
    v4.Name = v3;
    v4.Model = script.HiveModels:FindFirstChild("HiveModel" .. v3);
    v4.Model.OriginPart.PlatformOffset.Value = script.PlatformOffset.Value;
    v0.TypesByID[v4.ID] = v4;
end;
v0.Get = function(v5) --[[ Line: 397 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v5];
end;
v0.PushStickers = function(v6, v7) --[[ Line: 401 ]] --[[ Name: PushStickers ]]
    -- upvalues: v1 (copy)
    for v8, v9 in pairs(v1) do
        local v10 = {
            Name = v8 .. " Hive Skin", 
            ID = v7 + v9.ID, 
            Image = v9.Image, 
            Description = v9.Description, 
            DescSources = v9.DescSources, 
            CosmeticType = "Hive Skin", 
            HiveSkinType = v8, 
            StackBuffDesc = v9.StackBuffDesc, 
            Beesmas = v9.Beesmas, 
            Limited = v9.Limited, 
            StackBuffs = v9.StackBuffs, 
            StackReward = v9.StackReward or {
                Category = "Eggs", 
                Type = "Ticket", 
                Amount = 5
            }, 
            System = v9.System
        };
        v9.StickerID = v10.ID;
        v6[v10.Name] = v10;
    end;
end;
return v0;