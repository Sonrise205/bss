local v0 = {};
local v1 = {};
local v2 = {};
local function v4(v3) --[[ Line: 10 ]] --[[ Name: pushType ]]
    -- upvalues: v1 (copy), v2 (copy)
    v1[v3.Name] = v3;
    v3.Order = #v2 + 1;
    v3.Model = script:FindFirstChild(v3.Name) or script:FindFirstChild("Black");
    v3.StickerType = v3.Name .. " Cub Skin";
    v3.Thumbnail = script.Thumbnails:FindFirstChild(v3.Name).Texture;
    table.insert(v2, v3);
end;
v4({
    Name = "Black", 
    ID = 1, 
    StickerDesc = "A precious baby Black Bear!", 
    Description = "A precious baby Black Bear!\n\nThis is the default skin given to all Cub Buddy owners.", 
    DescSources = {
        "This is the default skin given to all Cub Buddy owners"
    }, 
    DescTextScaled = false, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Brown", 
    ID = 2, 
    StickerDesc = "A slightly chubby cub that got into the Royal Jelly.", 
    DescSources = {
        "Rewarded after completing 300 Brown Bear Quests"
    }, 
    Description = "A slightly chubby cub that got into the Royal Jelly.\n\nRewarded after completing 300 Brown Bear Quests!", 
    DescTextScaled = false, 
    StackBuffDesc = "+1% Pollen", 
    StackBuffs = {
        {
            Type = "PollenBonus", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Robo", 
    ID = 3, 
    StickerDesc = "They forgot a few drives when constructing this Robo Bear.", 
    DescSources = {
        "Reward for finishing in the top 5 of the Daily Robo Bear Challenge Leaderboard", 
        "Reward for winning round 25 of Robo Bear's Challenge for the first time...", 
        "Or: Rewarded after collecting 250,000 Cogs"
    }, 
    Description = function() --[[ Line: 105 ]] --[[ Name: Description ]]
        local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v5 then
            return "error";
        else
            local v6 = v5.Totals.EggsReceived.Cog or 0;
            local v7 = "They forgot a few drives when constructing this Robo Bear.\n\nRewarded after beating round 25 of Robo Bear's Challenge or collecting 250,000 Cogs.";
            if v6 < 250000 then
                v7 = v7 .. "\n(" .. require(game.ReplicatedStorage.NumberCommas)(v6) .. " / 250,000)";
            end;
            return v7;
        end;
    end, 
    DescTextScaled = true, 
    StackBuffDesc = "+1% Duped Ability Pollen", 
    StackBuffs = {
        {
            Type = "PollenBonus", 
            Value = 0.01, 
            Op = "Add", 
            Params = {
                Tag = "Duped Ability"
            }
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Stick", 
    ID = 9, 
    StickerDesc = "This stick nymph evolved to camouflage itself as a bear.", 
    DescSources = {
        "Reward for finishing in the top 5 of the Daily Stick Bug Challenge Leaderboard", 
        "Dropped by Stick Bug (Unbelievably Rare)", 
        "Stick Bug Challenge Reward (Unbelievably Rare)"
    }, 
    Description = "This stick nymph evolved to camouflage itself as a bear.\n\nAwarded to the top 50 Daily Top Stick Bug scores. Dropped by Stick Bug (Unbelievably Rare).", 
    DescTextScaled = true, 
    StackBuffDesc = "+1% Bee Attack", 
    StackBuffs = {
        {
            Type = "BeeAttackMultiplier", 
            Value = 0.01, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Star", 
    ID = 10, 
    StickerDesc = "A cosmic cub visiting from another galaxy.", 
    DescSources = {
        "Awarded after sticking all 12 Star Signs to the Sticker Stack", 
        "Using the Diamond Star Amulet Generator (1 in a million chance)", 
        "Sticker Printer (Star Egg, All Gifted Eggs)"
    }, 
    Description = "A cosmic cub visiting from another galaxy.\n\nAwarded after sticking all 12 Star Signs to the Sticker Stack or obtained from the Sticker Printer.", 
    DescTextScaled = true, 
    StackBuffDesc = "+1% Gifted Bee Pollen", 
    StackBuffs = {
        {
            Type = "PollenBonus", 
            Value = 0.01, 
            Op = "Add", 
            Params = {
                Tag = "Gifted Bee"
            }
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Noob", 
    ID = 4, 
    DisplayTag = "Limited Edition", 
    StickerDesc = "This little noob doesn't know the first thing about running a shop.", 
    DescSources = {
        "This was included in the Cub Buddy Launch Pack"
    }, 
    Description = "This little noob doesn't know the first thing about running a shop.\n\nThis was included in the Cub Buddy Launch Pack.", 
    DescTextScaled = true, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Bee", 
    ID = 5, 
    DisplayTag = "Limited Edition", 
    StickerDesc = "A young polar bear going through an identity crisis.", 
    DescSources = {
        "This was the final reward of Bee Bear's 2019 quests"
    }, 
    Description = "A young polar bear going through an identity crisis.\n\n This was the final reward of Bee Bear's 2019 quests.", 
    DescTextScaled = false, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Gingerbread", 
    ID = 6, 
    DisplayTag = "Limited Edition", 
    StickerDesc = "A cub made of cookies, brought to life by Honeyday Magic!", 
    DescSources = {
        "Purchased in Bee Bear's 2020 Catalog for 250 Gingerbread Bears"
    }, 
    Description = "A cub made of cookies, brought to life by Honeyday Magic!\n\n Purchased in Bee Bear's 2020 Catalog.", 
    DescTextScaled = false, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Snow", 
    ID = 7, 
    DisplayTag = "Limited Edition", 
    StickerDesc = "This cruel cub was carved from a Lvl 20 Snowbear's snowball.", 
    DescSources = {
        "This was the final reward of Bee Bear's March 2022 quests"
    }, 
    Description = "This cruel cub was carved from a Lvl 20 Snowbear's snowball.\n\nThis was the final reward of Bee Bear's March 2022 quests.", 
    DescTextScaled = false, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Peppermint Robo", 
    ID = 8, 
    DisplayTag = "Limited Edition", 
    StickerDesc = "A clockwork cub composed of cogs and candycanes.", 
    DescSources = {
        "This was the final reward of Bee Bear's April 2023 quests"
    }, 
    Description = "A clockwork cub composed of cogs and candycanes.\n\nThis was the final reward of Bee Bear's April 2023 quests.", 
    DescTextScaled = false, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Doodle", 
    ID = 11, 
    DisplayTag = "Limited Edition", 
    StickerDesc = "Cut from cardboard and scribbled up with magic crayons.", 
    DescSources = {
        "This was the final reward of Bee Bear's Summer 2024 quests"
    }, 
    Description = "Cut from cardboard and scribbled up with magic crayons.\n\nThis was the final reward of Bee Bear's Summer 2024 quests.", 
    DescTextScaled = false, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v4({
    Name = "Gloomy", 
    ID = 12, 
    DisplayTag = "Limited Edition", 
    StickerDesc = "This crybaby's pessimism is reified as a permanent cloud.", 
    DescSources = {
        "This was the final reward of Bee Bear's March 2025 quests"
    }, 
    Description = "This crybaby's pessimism is reified as a permanent cloud.\n\nThis is the final reward of Bee Bear's March 2025 quests.", 
    DescTextScaled = false, 
    StackBuffDesc = "+10,000 Capacity", 
    StackBuffs = {
        {
            Type = "ContainerSpace", 
            Value = 10000, 
            Op = "Add"
        }
    }, 
    StackReward = {
        Category = "Eggs", 
        Type = "Ticket", 
        Amount = 10
    }
});
v0.GetOrderedTypes = function() --[[ Line: 386 ]] --[[ Name: GetOrderedTypes ]]
    -- upvalues: v2 (copy)
    return v2;
end;
v0.GetTypes = function() --[[ Line: 392 ]] --[[ Name: GetTypes ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.GetType = function(v8) --[[ Line: 396 ]] --[[ Name: GetType ]]
    -- upvalues: v1 (copy)
    return v1[v8];
end;
v0.MakeModel = function(v9) --[[ Line: 401 ]] --[[ Name: MakeModel ]]
    -- upvalues: v1 (copy)
    local v10 = v1[v9];
    if not v10 then
        return nil;
    else
        return v10.Model:Clone();
    end;
end;
v0.StickerToTypeName = function(v11) --[[ Line: 409 ]] --[[ Name: StickerToTypeName ]]
    local v12 = string.find(v11, " Cub Skin");
    if not v12 then
        return nil;
    else
        local v13 = string.sub(v11, 1, v12 - 1);
        print("stickerType ", v11, " is for cub type ", v13);
        return v13;
    end;
end;
v0.PushStickers = function(v14, v15) --[[ Line: 418 ]] --[[ Name: PushStickers ]]
    -- upvalues: v1 (copy)
    for v16, v17 in pairs(v1) do
        local v18 = {
            Name = v16 .. " Cub Skin", 
            ID = v15 + v17.ID, 
            Image = v17.Thumbnail, 
            Limited = v17.DisplayTag == "Limited Edition", 
            Description = v17.StickerDesc, 
            DescSources = v17.DescSources, 
            CosmeticType = "Cub Skin", 
            CubSkinType = v16, 
            StackBuffDesc = v17.StackBuffDesc, 
            StackBuffs = v17.StackBuffs, 
            StackReward = {
                Category = "Eggs", 
                Type = "Ticket", 
                Amount = 10
            }, 
            System = v16 == "Black"
        };
        v17.StickerID = v18.ID;
        v14[v18.Name] = v18;
    end;
end;
return v0;