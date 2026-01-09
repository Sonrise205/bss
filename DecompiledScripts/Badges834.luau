local v0 = require(game.ReplicatedStorage.Quests);
local _ = require(game.ReplicatedStorage.StatModifiers);
local l_v0_TaskTypes_0 = v0:GetTaskTypes();
local v3 = require(game.ReplicatedStorage.NumberCommas);
local v4 = {
    NumTiers = 4, 
    MaxNumTiers = 5
};
local v5 = {
    "Junior", 
    "Cadet", 
    "Hotshot", 
    "Ace", 
    "Master", 
    "Grandmaster"
};
v4.TierTickets = {
    5, 
    10, 
    15, 
    25, 
    40
};
local v6 = {
    1, 
    10, 
    100, 
    1000, 
    20000
};
local v7 = {};
local v8 = {};
local function _(v9, v10) --[[ Line: 47 ]] --[[ Name: pushSet ]]
    -- upvalues: v7 (copy), v8 (copy)
    v10.Name = v9;
    v7[v9] = v10;
    if not v10.Count then
        v10.Count = 4;
    end;
    table.insert(v8, v10);
end;
local v12 = {
    Count = 5, 
    Task = {
        Type = "Make Honey", 
        Amount = 1000000
    }, 
    Bonus = {
        Type = "BaseProductionRate", 
        Value = {
            1.3, 
            1.6, 
            1.9, 
            2.2, 
            2.5
        }, 
        Op = "Mul"
    }, 
    BonusName = "Convert Rate", 
    BonusLabels = {
        "x1.3", 
        "x1.6", 
        "x1.9", 
        "x2.2", 
        "x2.5"
    }, 
    BadgeIDs = {
        1749468648, 
        1749519033, 
        1749523673, 
        1749534539, 
        2124426329
    }, 
    Name = "Honey"
};
v7.Honey = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Complete Quests", 
        Amounts = {
            10, 
            50, 
            250, 
            1000, 
            5000
        }
    }, 
    Bonus = {
        Type = "ContainerSpaceMultiplier", 
        Value = {
            1.25, 
            1.5, 
            1.75, 
            2, 
            2.25
        }, 
        Op = "Mul"
    }, 
    BonusName = "Capacity", 
    BonusLabels = {
        "x1.25", 
        "x1.5", 
        "x1.75", 
        "x2.0", 
        "x2.25"
    }, 
    BadgeIDs = {
        1873772794, 
        1873774367, 
        1873775257, 
        1873779975, 
        2124464509
    }, 
    Name = "Quest"
};
v7.Quest = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Earn Battle Points", 
        Amount = 100, 
        Amounts = {
            100, 
            1000, 
            10000, 
            50000, 
            500000
        }
    }, 
    Bonus = {
        Type = "CriticalPower", 
        Value = {
            0.1, 
            0.2, 
            0.4, 
            0.7, 
            1
        }, 
        Op = "Add"
    }, 
    BonusName = "Critical Power", 
    BonusLabels = {
        "+10%", 
        "+20%", 
        "+40%", 
        "+70%", 
        "+100%"
    }, 
    BadgeIDs = {
        1749564142, 
        1749566481, 
        1749568562, 
        1749570424, 
        2124426330
    }, 
    Name = "Battle"
};
v7.Battle = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Tokens", 
        Tag = "Ability", 
        Amounts = {
            2500, 
            25000, 
            100000, 
            1000000, 
            5000000
        }
    }, 
    Bonus = {
        Type = "ContainerSpace", 
        Value = {
            25000, 
            50000, 
            100000, 
            150000, 
            250000
        }, 
        Op = "Add"
    }, 
    BonusName = "Capacity", 
    BonusLabels = {
        "+25k", 
        "+50k", 
        "+100k", 
        "+150k", 
        "+250k"
    }, 
    BadgeIDs = {
        1874442964, 
        1874445609, 
        1874446720, 
        1874447816, 
        2124426331
    }, 
    Name = "Ability"
};
v7.Ability = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Goo", 
        Tag = "Ability", 
        Amount = 500000
    }, 
    Bonus = {
        Type = "PollenValue", 
        Value = {
            0.02, 
            0.04, 
            0.06, 
            0.08, 
            0.1
        }, 
        Op = "Add"
    }, 
    BonusName = "Honey Per Pollen", 
    BonusLabels = {
        "+2%", 
        "+4%", 
        "+6%", 
        "+8%", 
        "+10%"
    }, 
    BadgeIDs = {
        1874484250, 
        1874485358, 
        1874486035, 
        1874487127, 
        2124426332
    }, 
    Name = "Goo"
};
v7.Goo = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Playtime", 
        Amounts = {
            28800, 
            86400, 
            604800, 
            2592000, 
            8640000
        }
    }, 
    Bonus = {
        Type = "BeeMovespeedMultiplier", 
        Value = {
            0.01, 
            0.02, 
            0.03, 
            0.04, 
            0.05
        }, 
        Op = "Add"
    }, 
    ValueString = require(game.ReplicatedStorage.MinuteString), 
    BonusName = "Bee Movespeed", 
    BonusLabels = {
        "+1%", 
        "+2%", 
        "+3%", 
        "+4%", 
        "+5%"
    }, 
    BadgeIDs = {
        2124443228, 
        2124443229, 
        2124443230, 
        2124443231, 
        2124443232
    }, 
    Name = "Playtime"
};
v7.Playtime = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Sticker Stack Height", 
        Amounts = {
            25, 
            50, 
            100, 
            250, 
            500
        }
    }, 
    Bonus = {
        Type = "PollenBonus", 
        Value = {
            0.05, 
            0.1, 
            0.15, 
            0.2, 
            0.25
        }, 
        Op = "Add", 
        Params = {
            Tag = "Bee Gather"
        }
    }, 
    BonusName = "Pollen from Bee Gathering", 
    BonusLabels = {
        "+5%", 
        "+10%", 
        "+15%", 
        "+20%", 
        "+25%"
    }, 
    BadgeIDs = {
        1.816438215050824E15, 
        3.832080365950522E15, 
        1043631905764417, 
        2.330873832463422E15, 
        4.168771208353755E15
    }, 
    Name = "Sticker Stack"
};
v7["Sticker Stack"] = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Sunflower Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "ContainerSpaceMultiplier", 
        Value = {
            0.1, 
            0.2, 
            0.3, 
            0.4, 
            0.5
        }, 
        Op = "Add"
    }, 
    BonusName = "Capacity", 
    BonusLabels = {
        "+10%", 
        "+20%", 
        "+30%", 
        "+40%", 
        "+50%"
    }, 
    BadgeIDs = {
        1749604083, 
        1749606287, 
        1749608577, 
        1749610498, 
        2124426333
    }, 
    Name = "Sunflower"
};
v7.Sunflower = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Dandelion Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "HoneyAtHive", 
        Value = {
            0.03, 
            0.06, 
            0.09, 
            0.12, 
            0.15
        }, 
        Op = "Add"
    }, 
    BonusName = "Honey At Hive", 
    BonusLabels = {
        "+3%", 
        "+6%", 
        "+9%", 
        "+12%", 
        "+15%"
    }, 
    BadgeIDs = {
        1749628495, 
        1749630489, 
        1749631489, 
        1749632737, 
        2124426334
    }, 
    Name = "Dandelion"
};
v7.Dandelion = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Mushroom Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "PollenConversion", 
        Value = {
            0.03, 
            0.06, 
            0.09, 
            0.12, 
            0.15
        }, 
        Op = "Add", 
        Params = {
            Color = "Red"
        }
    }, 
    BonusName = "Instant Red Conversion", 
    BonusLabels = {
        "+3%", 
        "+6%", 
        "+9%", 
        "+12%", 
        "+15%"
    }, 
    BadgeIDs = {
        1749673718, 
        1749675237, 
        1749676247, 
        1749677419, 
        2124426335
    }, 
    Name = "Mushroom"
};
v7.Mushroom = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Blue Flower Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "PollenConversion", 
        Value = {
            0.03, 
            0.06, 
            0.09, 
            0.12, 
            0.15
        }, 
        Op = "Add", 
        Params = {
            Color = "Blue"
        }
    }, 
    BonusName = "Instant Blue Conversion", 
    BonusLabels = {
        "+3%", 
        "+6%", 
        "+9%", 
        "+12%", 
        "+15%"
    }, 
    BadgeIDs = {
        1749679114, 
        1749680097, 
        1749680902, 
        1749681692, 
        2124426336
    }, 
    Name = "Blue Flower"
};
v7["Blue Flower"] = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Clover Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "Luck", 
        Value = {
            0.1, 
            0.2, 
            0.3, 
            0.4, 
            0.5
        }, 
        Op = "Add"
    }, 
    BonusName = "Loot Luck", 
    BonusLabels = {
        "+10%", 
        "+20%", 
        "+30%", 
        "+40%", 
        "+50%"
    }, 
    BadgeIDs = {
        1749684261, 
        1749685928, 
        1749686750, 
        1749688211, 
        2124426337
    }, 
    Name = "Clover"
};
v7.Clover = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Spider Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "PollenBonus", 
        Value = {
            0.1, 
            0.15, 
            0.2, 
            0.25, 
            0.3
        }, 
        Op = "Add", 
        Params = {
            Color = "White"
        }
    }, 
    BonusName = "White Pollen", 
    BonusLabels = {
        "+10%", 
        "+15%", 
        "+20%", 
        "+25%", 
        "+30%"
    }, 
    BadgeIDs = {
        1749770193, 
        1749771674, 
        1749772538, 
        1749773617, 
        2124426338
    }, 
    Name = "Spider"
};
v7.Spider = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Strawberry Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "PollenBonus", 
        Value = {
            0.05, 
            0.1, 
            0.15, 
            0.2, 
            0.25
        }, 
        Op = "Add", 
        Params = {
            Color = "Red"
        }
    }, 
    BonusName = "Red Pollen", 
    BonusLabels = {
        "+5%", 
        "+10%", 
        "+15%", 
        "+20%", 
        "+25%"
    }, 
    BadgeIDs = {
        1749775523, 
        1749776451, 
        1749777194, 
        1749779193, 
        2124426339
    }, 
    Name = "Strawberry"
};
v7.Strawberry = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Bamboo Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "PollenBonus", 
        Value = {
            0.05, 
            0.1, 
            0.15, 
            0.2, 
            0.25
        }, 
        Op = "Add", 
        Params = {
            Color = "Blue"
        }
    }, 
    BonusName = "Blue Pollen", 
    BonusLabels = {
        "+5%", 
        "+10%", 
        "+15%", 
        "+20%", 
        "+25%"
    }, 
    BadgeIDs = {
        1749780645, 
        1749781861, 
        1749782542, 
        1749783500, 
        2124426340
    }, 
    Name = "Bamboo"
};
v7.Bamboo = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Pineapple Patch", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "PollenConversion", 
        Value = {
            0.03, 
            0.06, 
            0.09, 
            0.12, 
            0.15
        }, 
        Op = "Add", 
        Params = {
            Color = "White"
        }
    }, 
    BonusName = "Instant White Conversion", 
    BonusLabels = {
        "+3%", 
        "+6%", 
        "+9%", 
        "+12%", 
        "+15%"
    }, 
    BadgeIDs = {
        1749784769, 
        1749786138, 
        1749787209, 
        1749788323, 
        2124426341
    }, 
    Name = "Pineapple"
};
v7.Pineapple = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Pumpkin Patch", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "ConversionAtHive", 
        Value = {
            1.2, 
            1.4, 
            1.6, 
            1.8, 
            2
        }, 
        Op = "Mul"
    }, 
    BonusName = "Convert Rate at Hive", 
    BonusLabels = {
        "x1.2", 
        "x1.4", 
        "x1.6", 
        "x1.8", 
        "x2.0"
    }, 
    BadgeIDs = {
        1749833884, 
        1749835166, 
        1749835972, 
        1749836699, 
        2124426342
    }, 
    Name = "Pumpkin"
};
v7.Pumpkin = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Cactus Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "PollenConversion", 
        Value = {
            0.01, 
            0.02, 
            0.03, 
            0.04, 
            0.05
        }, 
        Op = "Add"
    }, 
    BonusName = "Instant Conversion", 
    BonusLabels = {
        "+1%", 
        "+2%", 
        "+3%", 
        "+4%", 
        "+5%"
    }, 
    BadgeIDs = {
        1749838495, 
        1749839078, 
        1749840246, 
        1749841052, 
        2124426343
    }, 
    Name = "Cactus"
};
v7.Cactus = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Rose Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "ContainerSpaceMultiplier", 
        Value = {
            0.05, 
            0.1, 
            0.15, 
            0.2, 
            0.25
        }, 
        Params = {
            Color = "Red"
        }, 
        Op = "Add"
    }, 
    BonusName = "Red Field Capacity", 
    BonusLabels = {
        "+5%", 
        "+10%", 
        "+15%", 
        "+20%", 
        "+25%"
    }, 
    BadgeIDs = {
        1749842402, 
        1749843985, 
        1749844635, 
        1749845555, 
        2124426344
    }, 
    Name = "Rose"
};
v7.Rose = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Pine Tree Forest", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "ContainerSpaceMultiplier", 
        Value = {
            0.05, 
            0.1, 
            0.15, 
            0.2, 
            0.25
        }, 
        Params = {
            Color = "Blue"
        }, 
        Op = "Add"
    }, 
    BonusName = "Blue Field Capacity", 
    BonusLabels = {
        "+5%", 
        "+10%", 
        "+15%", 
        "+20%", 
        "+25%"
    }, 
    BadgeIDs = {
        1749846876, 
        1749847825, 
        1749848603, 
        1749849756, 
        2124426345
    }, 
    Name = "Pine Tree"
};
v7["Pine Tree"] = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Stump Field", 
        Amount = 250000
    }, 
    Bonus = {
        Type = "PollenBonus", 
        Value = {
            0.05, 
            0.1, 
            0.15, 
            0.2, 
            0.25
        }, 
        Params = {
            Tag = "Tool"
        }, 
        Op = "Add"
    }, 
    BonusName = "Tool Pollen", 
    BonusLabels = {
        "+5%", 
        "+10%", 
        "+15%", 
        "+20%", 
        "+25%"
    }, 
    BadgeIDs = {
        2124442929, 
        2124442930, 
        2124442931, 
        2124442932, 
        2124442933
    }, 
    Name = "Stump"
};
v7.Stump = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Coconut Field", 
        Amounts = {
            50000000, 
            500000000, 
            5000000000, 
            50000000000, 
            1000000000000
        }
    }, 
    Bonus = {
        Type = "PollenBonus", 
        Value = {
            1.04, 
            1.08, 
            1.12, 
            1.16, 
            1.2
        }, 
        Op = "Mul", 
        Params = {
            Color = "White"
        }
    }, 
    BonusName = "White Pollen", 
    BonusLabels = {
        "x1.04", 
        "x1.08", 
        "x1.12", 
        "x1.16", 
        "x1.20"
    }, 
    BadgeIDs = {
        2124483313, 
        2124483314, 
        2124483315, 
        2124483316, 
        2124483317
    }, 
    Name = "Coconut"
};
v7.Coconut = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Pepper Patch", 
        Amounts = {
            50000000, 
            500000000, 
            5000000000, 
            50000000000, 
            1000000000000
        }
    }, 
    Bonus = {
        Type = "PollenBonus", 
        Value = {
            0.05, 
            0.1, 
            0.15, 
            0.2, 
            0.25
        }, 
        Params = {
            Tag = "Flame"
        }, 
        Op = "Add"
    }, 
    BonusName = "Flame Pollen", 
    BonusLabels = {
        "+5%", 
        "+10%", 
        "+15%", 
        "+20%", 
        "+25%"
    }, 
    BadgeIDs = {
        2124483366, 
        2124483367, 
        2124483368, 
        2124483369, 
        2124483370
    }, 
    Name = "Pepper"
};
v7.Pepper = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Hub Field", 
        Amounts = {
            10000000, 
            100000000, 
            1000000000, 
            10000000000, 
            100000000000
        }
    }, 
    Bonus = {
        Type = "PollenConversion", 
        Value = {
            0.02, 
            0.04, 
            0.06, 
            0.08, 
            0.1
        }, 
        Params = {
            Tag = "Gifted Bee"
        }, 
        Op = "Add"
    }, 
    BonusName = "Instant Gifted Bee Conversion", 
    BonusLabels = {
        "+2%", 
        "+4%", 
        "+6%", 
        "+8%", 
        "+10%"
    }, 
    BadgeIDs = {
        2.277766631578968E15, 
        1004859870887507, 
        1.798036582894903E15, 
        4.306688279772165E15, 
        272412157510801
    }, 
    Name = "Hive Hub"
};
v7["Hive Hub"] = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = {
    Count = 5, 
    Task = {
        Type = "Collect Pollen", 
        Zone = "Mountain Top Field", 
        Amounts = {
            100000000, 
            10000000000, 
            1000000000000, 
            100000000000000, 
            1000000000000000
        }
    }, 
    Bonus = {
        Type = "PollenBonus", 
        Value = {
            0.01, 
            0.02, 
            0.03, 
            0.04, 
            0.05
        }, 
        Params = {
            Tag = "Gifted Bee"
        }, 
        Op = "Add"
    }, 
    BonusName = "Gifted Bee Pollen", 
    BonusLabels = {
        "+1%", 
        "+2%", 
        "+3%", 
        "+4%", 
        "+5%"
    }, 
    BadgeIDs = {
        3.881408927508189E15, 
        2.34450426975107E15, 
        4.337039513419056E15, 
        740312413856621, 
        2.455366474634025E15
    }, 
    Name = "Mountain Top"
};
v7["Mountain Top"] = v12;
if not v12.Count then
    v12.Count = 4;
end;
table.insert(v8, v12);
v12 = function(v13, v14) --[[ Line: 1041 ]] --[[ Name: setTaskAmount ]]
    -- upvalues: v7 (copy), v6 (copy)
    local v15 = v7[v13];
    if not v15 then
        return nil;
    elseif v15.Task.Amounts then
        return v15.Task.Amounts[v14];
    else
        return v15.Task.Amount * v6[v14];
    end;
end;
local function v24(v16, v17) --[[ Line: 1048 ]] --[[ Name: getTask ]]
    -- upvalues: v7 (copy), v6 (copy)
    local v18 = v7[v16];
    if not v18 then
        return nil;
    elseif v18.Count < v17 then
        return nil;
    else
        local l_Task_0 = v18.Task;
        local v20 = {};
        for v21, v22 in pairs(l_Task_0) do
            v20[v21] = v22;
        end;
        local v23 = v7[v16];
        v20.Amount = if not v23 then nil else if v23.Task.Amounts then v23.Task.Amounts[v17] else v23.Task.Amount * v6[v17];
        return v20;
    end;
end;
v4.GetTask = function(v25, v26) --[[ Line: 1070 ]] --[[ Name: GetTask ]]
    -- upvalues: v24 (copy)
    return (v24(v25, v26));
end;
local function _(v27, v28) --[[ Line: 1076 ]] --[[ Name: getStat ]]
    -- upvalues: v7 (copy), l_v0_TaskTypes_0 (copy)
    local v29 = v7[v27];
    if not v29 then
        return nil;
    else
        local v30 = l_v0_TaskTypes_0[v29.Task.Type];
        if not v30 then
            error("no task named " .. v29.Task.Type);
        end;
        return v30.GetStat(v29.Task, v28);
    end;
end;
local function _(v32, v33, v34) --[[ Line: 1089 ]] --[[ Name: getProgress ]]
    -- upvalues: v24 (copy), v7 (copy), l_v0_TaskTypes_0 (copy)
    local v35 = v24(v32, v33);
    local l_Amount_0 = v35.Amount;
    local v37 = v7[v32];
    local v38;
    if not v37 then
        v38 = nil;
    else
        local v39 = l_v0_TaskTypes_0[v37.Task.Type];
        if not v39 then
            error("no task named " .. v37.Task.Type);
        end;
        v38 = v39.GetStat(v37.Task, v34);
    end;
    return v38, l_Amount_0, v35;
end;
local function v48(v41, v42) --[[ Line: 1099 ]] --[[ Name: getBonus ]]
    -- upvalues: v7 (copy)
    local v43 = v7[v41];
    if not v43 then
        return nil;
    else
        local l_Bonus_0 = v43.Bonus;
        local v45 = {};
        for v46, v47 in pairs(l_Bonus_0) do
            v45[v46] = v47;
        end;
        v45.Value = v45.Value[v42];
        return v45;
    end;
end;
local function _(v49, v50, v51) --[[ Line: 1121 ]] --[[ Name: setTierName ]]
    -- upvalues: v5 (copy)
    local v52 = v49 .. " Badge - " .. v5[v50];
    if v51 then
        return v52;
    else
        return v52;
    end;
end;
v4.GetTierNames = function() --[[ Line: 1127 ]] --[[ Name: GetTierNames ]]
    -- upvalues: v5 (copy)
    return v5;
end;
v4.GetName = function(v54, v55, v56) --[[ Line: 1131 ]] --[[ Name: GetName ]]
    -- upvalues: v5 (copy)
    local v57 = v54 .. " Badge - " .. v5[v55];
    if v56 then
        return v57;
    else
        return v57;
    end;
end;
v4.CheckIfSetIsReadyToCollect = function(v58, v59) --[[ Line: 1137 ]] --[[ Name: CheckIfSetIsReadyToCollect ]]
    -- upvalues: v7 (copy), v24 (copy), l_v0_TaskTypes_0 (copy)
    local v60 = v7[v58];
    local l_Badges_0 = v59.Badges;
    if not l_Badges_0 then
        return false;
    else
        local v62 = (l_Badges_0[v58] or 0) + 1;
        if v60.Count < v62 then
            return false;
        else
            local v63 = v24(v58, v62);
            local l_Amount_1 = v63.Amount;
            local v65 = v7[v58];
            local v66;
            if not v65 then
                v66 = nil;
            else
                local v67 = l_v0_TaskTypes_0[v65.Task.Type];
                if not v67 then
                    error("no task named " .. v65.Task.Type);
                end;
                v66 = v67.GetStat(v65.Task, v59);
            end;
            local l_v66_0 = v66;
            local l_l_Amount_1_0 = l_Amount_1;
            local _ = v63;
            return l_l_Amount_1_0 <= l_v66_0;
        end;
    end;
end;
local function v90(v71, v72) --[[ Line: 1163 ]] --[[ Name: setData ]]
    -- upvalues: v7 (copy), v48 (copy), l_v0_TaskTypes_0 (copy), v5 (copy), v3 (copy), v24 (copy)
    if not v72 then
        return nil;
    else
        local v73 = v7[v71];
        local v74 = {
            Set = v73, 
            PercentProgress = 0
        };
        local l_Badges_1 = v72.Badges;
        if not l_Badges_1 then
            l_Badges_1 = {};
            v72.Badges = l_Badges_1;
        end;
        local v76 = l_Badges_1[v71] or 0;
        local v77 = nil;
        if v76 > 0 then
            v74.LastTier = v76;
            v77 = v48(v71, v76);
        end;
        v74.BonusLast = v77;
        local v78 = v76 + 1;
        if v73.Count < v78 then
            local v79 = v7[v71];
            local v80;
            if not v79 then
                v80 = nil;
            else
                local v81 = l_v0_TaskTypes_0[v79.Task.Type];
                if not v81 then
                    error("no task named " .. v79.Task.Type);
                end;
                v80 = v81.GetStat(v79.Task, v72);
            end;
            v74.CurrentAmount = v80;
            v74.TierName = v71 .. " Badge - " .. v5[v78];
            v79 = nil;
            v74.TierDesc = "Complete! (Total: " .. (if v73.ValueString then v73.ValueString(v80) else v3(v80)) .. ")";
            v74.PercentProgress = 1;
            return v74;
        else
            v74.NextTier = v78;
            v74.BonusNext = v48(v71, v78);
            v74.TierName = v71 .. " Badge - " .. v5[v78];
            local v82 = v24(v71, v78);
            local l_Amount_2 = v82.Amount;
            local v84 = v7[v71];
            local v85;
            if not v84 then
                v85 = nil;
            else
                local v86 = l_v0_TaskTypes_0[v84.Task.Type];
                if not v86 then
                    error("no task named " .. v84.Task.Type);
                end;
                v85 = v86.GetStat(v84.Task, v72);
            end;
            local l_v85_0 = v85;
            local l_l_Amount_2_0 = l_Amount_2;
            local l_v82_0 = v82;
            v74.Task = l_v82_0;
            if l_l_Amount_2_0 < l_v85_0 then
                l_v85_0 = l_l_Amount_2_0;
            end;
            v74.PercentProgress = l_v85_0 / l_l_Amount_2_0;
            v74.CurrentAmount = l_v85_0;
            v74.GoalAmount = l_l_Amount_2_0;
            v74.Collectible = l_v85_0 == l_l_Amount_2_0;
            v82 = l_v0_TaskTypes_0[l_v82_0.Type];
            l_Amount_2 = nil;
            l_Amount_2 = if v73.ValueString then v73.ValueString(l_v85_0) .. " / " .. v73.ValueString(l_l_Amount_2_0) else v3(l_v85_0) .. " / " .. v3(l_l_Amount_2_0);
            v74.TierDesc = if l_l_Amount_2_0 <= l_v85_0 then l_Amount_2 .. "\nComplete! Press To Collect." else l_Amount_2 .. " " .. v82.UnitName(l_v82_0);
            return v74;
        end;
    end;
end;
v4.GetSets = function() --[[ Line: 1300 ]] --[[ Name: GetSets ]]
    -- upvalues: v7 (copy)
    return v7;
end;
v4.GetOrderedSets = function() --[[ Line: 1304 ]] --[[ Name: GetOrderedSets ]]
    -- upvalues: v8 (copy)
    return v8;
end;
v4.GetSet = function(v91) --[[ Line: 1308 ]] --[[ Name: GetSet ]]
    -- upvalues: v7 (copy)
    return v7[v91];
end;
v4.GetSetData = function(v92, v93) --[[ Line: 1312 ]] --[[ Name: GetSetData ]]
    -- upvalues: v90 (copy)
    return (v90(v92, v93));
end;
v4.Test = function(v94) --[[ Line: 1318 ]] --[[ Name: Test ]]
    -- upvalues: v7 (copy), v90 (copy)
    for v95, _ in pairs(v7) do
        local v97 = v90(v95, v94);
        local v98 = v95 .. ": ";
        if v97.LastTier then
            v98 = v98 .. " Last Tier: " .. v97.TierName;
        end;
        if v97.NextTier then
            v98 = v98 .. " Progress: " .. v97.TierDesc;
        end;
        print(v98);
    end;
end;
v4.GetModifiers = function(v99, v100) --[[ Line: 1339 ]] --[[ Name: GetModifiers ]]
    -- upvalues: v7 (copy)
    if not v99 then
        return;
    else
        local l_Badges_2 = v99.Badges;
        if not l_Badges_2 then
            return {};
        else
            local v102 = {};
            for v103, v104 in pairs(l_Badges_2) do
                if (not v100 or v103 == v100) and v104 > 0 then
                    local v105 = v7[v103];
                    if v105 then
                        local v106 = {};
                        for v107, v108 in pairs(v105.Bonus) do
                            v106[v107] = v108;
                        end;
                        v106.Value = v106.Value[v104];
                        v106.Transient = true;
                        v106.Src = "Badge:" .. v103;
                        table.insert(v102, v106);
                    end;
                end;
            end;
            return v102;
        end;
    end;
end;
v4.ApplyModifiers = function() --[[ Line: 1378 ]] --[[ Name: ApplyModifiers ]]

end;
v4.GetID = function(v109, v110) --[[ Line: 1385 ]] --[[ Name: GetID ]]
    -- upvalues: v7 (copy)
    local v111 = v7[v109];
    if not v111 then
        return nil;
    elseif not v111.BadgeIDs then
        return nil;
    else
        return v111.BadgeIDs[v110];
    end;
end;
v4.SyncStats = function(_, _) --[[ Line: 1398 ]] --[[ Name: SyncStats ]]

end;
v4.Count = function(v114, v115, v116) --[[ Line: 1404 ]] --[[ Name: Count ]]
    if not v114.Badges then
        return 0;
    else
        local v117 = 0;
        if not v116 then
            if not v115 then
                for _, v119 in pairs(v114.Badges) do
                    v117 = v117 + v119;
                end;
                return v117;
            else
                for _, v121 in pairs(v114.Badges) do
                    if v115 <= v121 then
                        v117 = v117 + 1;
                    end;
                end;
                return v117;
            end;
        else
            if v114.Badges[v116] then
                v117 = v114.Badges[v116];
                if v115 then
                    if v115 <= v117 then
                        return 1;
                    else
                        v117 = 0;
                    end;
                end;
            end;
            return v117;
        end;
    end;
end;
v4.GetBadgeInfo = function(v122, v123) --[[ Line: 1450 ]] --[[ Name: GetBadgeInfo ]]
    -- upvalues: v7 (copy)
    local v124 = v7[v122];
    if not v124 then
        return nil;
    else
        local v125 = v124.BadgeIDs[v123];
        if not v125 then
            return nil;
        else
            return (game:GetService("BadgeService"):GetBadgeInfoAsync(v125));
        end;
    end;
end;
v4.GetImages = function(v126, v127) --[[ Line: 1468 ]] --[[ Name: GetImages ]]
    local v128 = nil;
    local l_FirstChild_0 = script.RimDecals:FindFirstChild("Decal" .. v127);
    if l_FirstChild_0 then
        v128 = l_FirstChild_0.Texture;
    end;
    local _ = nil;
    l_FirstChild_0 = script.SubjectDecals:FindFirstChild(v126);
    return v128, if l_FirstChild_0 then l_FirstChild_0.Texture else nil;
end;
v4.ClientCollect = function(v131) --[[ Line: 1497 ]] --[[ Name: ClientCollect ]]
    require(game.ReplicatedStorage.Events).ClientCall("BadgeEvent", "Collect", v131);
end;
v4.StatsHas = function(v132, v133, v134) --[[ Line: 1506 ]] --[[ Name: StatsHas ]]
    if not v132.Badges then
        return false;
    else
        return v134 <= (v132.Badges[v133] or 0);
    end;
end;
v4.ServerGive = function(v135, v136) --[[ Line: 1517 ]] --[[ Name: ServerGive ]]
    -- upvalues: v4 (copy)
    local v137 = require(game.ServerStorage.PlayerTools).GetStats(v135);
    local v138 = v4.GetSetData(v136, v137);
    if not v138 then
        return;
    elseif not v138.Collectible then
        return;
    else
        if not v137.Badges then
            v137.Badges = {};
        end;
        local l_NextTier_0 = v138.NextTier;
        v137.Badges[v136] = l_NextTier_0;
        local v140 = v4.GetID(v136, l_NextTier_0);
        if v140 then
            game:GetService("BadgeService"):AwardBadge(v135.userId, v140);
        end;
        local v141 = require(game.ServerStorage.StatModManager);
        v141.FlagForRemovalBySource(v135, "Badge:" .. v136);
        local v142 = v4.GetModifiers(v137, v136);
        for _, v144 in ipairs(v142) do
            v141.Apply(v135, v144);
        end;
        local v145 = require(game.ServerStorage.PlayerTools);
        v145.CacheReset(v135);
        local v146 = v4.GetName(v136, l_NextTier_0 + 1, true);
        v145.AlertAll("\240\159\143\133 " .. v135.Name .. " earned the " .. v146 .. " \240\159\143\133", "Badge");
        require(game.ReplicatedStorage.Events).ServerCall("BadgeEvent", v135, v136, l_NextTier_0);
        v145.UpdateTradeConfig(v135);
        local v147 = {
            Category = "Eggs", 
            Type = "Ticket", 
            Amount = v4.TierTickets[l_NextTier_0], 
            Alert = true
        };
        require(game.ReplicatedStorage.ItemPackages).Give(v147, v137, v135);
        return;
    end;
end;
return v4;