local v0 = {};
local v1 = {};
local v2 = {};
v0.INVENTORY_ORDER = {
    "Paper", 
    "Ticket", 
    "Sticker", 
    "Festive", 
    "Plastic", 
    "Candy", 
    "Red Clay", 
    "Blue Clay", 
    "Tacky", 
    "Pesticide", 
    "Heat-Treated", 
    "Hydroponic", 
    "Petal", 
    "Plenty"
};
v1.Plastic = {
    ID = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 750000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 3
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 1
        }
    }, 
    Description = "Grows in about 2 hours. Harvest to collect pollen, items, and Nectar boosts!", 
    PromoDescription = "A reusable planter that grows in about 2 hours. Stores around 250k Pollen. Harvest to collect random items and Nectar boosts!", 
    PurchaseLimit = 1, 
    PollenCapacity = 250000, 
    MaxGrowth = 7200, 
    BulbSizeFactor = 1, 
    RewardCapacity = 12, 
    PuffshroomChance = 0.14285714285714285, 
    PuffshroomLevels = {
        3, 
        4
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1, 
        Rare = 0.25
    }, 
    GrowthMultipliers = {
        Colors = {
            Red = 1, 
            White = 1, 
            Blue = 1
        }, 
        Zones = {}
    }, 
    BeeColorVisitChances = {
        None = 1, 
        Red = 1, 
        Blue = 1
    }, 
    PollenMultipliers = {
        Colors = {
            Red = 1, 
            White = 1, 
            Blue = 1
        }, 
        Zones = {}
    }, 
    SipEnergyCost = 1, 
    SipConvertMultiplier = 1, 
    NectarMultipliers = {
        Refreshing = 1, 
        Motivating = 1, 
        Invigorating = 1, 
        Satisfying = 1, 
        Comforting = 1
    }, 
    Reusable = true, 
    WeevilChanceMultipliers = {
        Weevil = 1
    }, 
    WeevilMaxHealthMultipliers = {
        Weevil = 1
    }, 
    SpecialRewards = {}
};
v1.Debug = {
    ID = 3, 
    Description = "Test planter.", 
    Cost = {
        {
            Category = "Honey", 
            Amount = 750000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 5
        }
    }, 
    MaxGrowth = 28800, 
    BulbSizeFactor = 2, 
    PurchaseLimit = 0, 
    GrowthMultipliers = {
        Colors = {
            Red = 1, 
            White = 1, 
            Blue = 1
        }, 
        Zones = {}
    }, 
    BeeColorVisitChances = {
        None = 1, 
        Red = 1, 
        Blue = 1
    }, 
    PollenCapacity = 100000000000, 
    PollenMultipliers = {
        Colors = {
            Red = 1, 
            White = 1, 
            Blue = 1
        }, 
        Zones = {}
    }, 
    SipConvertMultiplier = 1, 
    SipEnergyCostMultiplier = 1, 
    NectarMultipliers = {
        Refreshing = 3, 
        Motivating = 3, 
        Invigorating = 3, 
        Satisfying = 3, 
        Comforting = 3
    }, 
    RewardCapacity = 50, 
    Reusable = false, 
    WeevilChanceMultipliers = {
        Weevil = 1
    }, 
    WeevilMaxHealthMultipliers = {
        Weevil = 1
    }, 
    SpecialRewards = {}
};
v1.Test = {
    ID = 2, 
    Description = "Test planter.", 
    PurchaseLimit = 0, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 750000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 5
        }
    }, 
    MaxGrowth = 3600, 
    BulbSizeFactor = 0.75, 
    GrowthMultipliers = {
        Colors = {
            Red = 1, 
            White = 1, 
            Blue = 1
        }, 
        Zones = {}
    }, 
    BeeColorVisitChances = {
        None = 1, 
        Red = 1, 
        Blue = 1
    }, 
    PollenCapacity = 1000000, 
    PollenMultipliers = {
        Colors = {
            Red = 1, 
            White = 1, 
            Blue = 1
        }, 
        Zones = {}
    }, 
    SipConvertMultiplier = 1, 
    SipEnergyCostMultiplier = 1, 
    NectarMultipliers = {}, 
    RewardCapacity = 10, 
    Reusable = false, 
    WeevilChanceMultipliers = {
        Weevil = 1
    }, 
    WeevilMaxHealthMultipliers = {
        Weevil = 1
    }, 
    SpecialRewards = {}
};
v1.Paper = {
    Description = "A biodegradable pot that grows in about 1hr. Harvest to collect pollen, items, and Nectar boosts!", 
    PromoDescription = "When placed in a flower field, this grows in about 1 hour of playtime. Harvest it to gain around 50,000 Pollen, random items, and Nectar boosts!\n\n\226\128\162 Rewards are based on the field you place it on.\n\n\226\128\162 Only grows while in game, but remains on the field and will still be there if you leave the game and come back.", 
    ID = 5, 
    Reusable = false, 
    BulbSizeFactor = 1, 
    MaxGrowth = 3600, 
    PollenCapacity = 50000, 
    InventoryCapacity = 100, 
    RewardCapacity = 10, 
    PuffshroomChance = 0.1, 
    PuffshroomLevels = {
        1, 
        1
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1
    }, 
    PotColor = Color3.fromRGB(173, 139, 106), 
    PurchaseLimit = 999999999, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 25000
        }, 
        {
            Category = "Eggs", 
            Type = "SunflowerSeed", 
            Amount = 1
        }
    }, 
    NectarMultipliers = {
        Motivating = 0.75, 
        Satisfying = 0.75, 
        Comforting = 0.75, 
        Invigorating = 0.75, 
        Refreshing = 0.75
    }
};
v1.Candy = {
    ID = 8, 
    Description = "Grows in about 4hrs. Grants bonus Gumdrops, Jellybeans, and x1.2 Motivating Nectar.", 
    PromoDescription = "Reusable with a base growth time of 4 hours. Stores around 1 million Pollen. Grants bonus Gumdrops and Jellybeans.\n\226\128\162 Grows 25% faster in the Strawberry Field, Pineapple Patch, and Coconut Field.\n\226\128\162 Gives 10% bonus White pollen from harvests.\n\226\128\162 Grants +20% Motivating Nectar", 
    Reusable = true, 
    BulbSizeFactor = 1.2, 
    MaxGrowth = 14400, 
    PollenCapacity = 1000000, 
    RewardCapacity = 14, 
    SipEnergyCost = 3, 
    PuffshroomChance = 0.14285714285714285, 
    PuffshroomLevels = {
        4, 
        5
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1, 
        Rare = 0.2, 
        Epic = 0.05
    }, 
    PotColor = Color3.fromRGB(255, 167, 232), 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 5000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "Gumdrops", 
            Amount = 30
        }, 
        {
            Category = "Eggs", 
            Type = "JellyBeans", 
            Amount = 3
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 5
        }
    }, 
    EnsureGiveOnFull = {
        Gumdrops = 5, 
        JellyBeans = 1, 
        Ticket = 1
    }, 
    GrowthMultipliers = {
        Zones = {
            ["Strawberry Field"] = 1.25, 
            ["Pineapple Patch"] = 1.25, 
            ["Coconut Field"] = 1.25
        }
    }, 
    PollenMultipliers = {
        Zones = {
            White = 1.1
        }
    }, 
    NectarMultipliers = {
        Motivating = 1.2
    }, 
    WeevilChanceMultipliers = {
        Weevil = 1
    }
};
v1["Red Clay"] = {
    ID = 6, 
    Description = "Grows in about 6hrs, but faster near Red flowers. Grants bonus Red Extract, Waxes, and x1.2 Invigorating and Satisfying Nectar.", 
    PromoDescription = "Reusable with a base growth time of 6 hours. Stores around 3 million Pollen. Grants bonus Red Extracts and Waxes.\n\n\226\128\162 Grows up to 25% faster in fields with Red flowers.\n\226\128\162 Gives 50% bonus Red pollen from harvests.\n\226\128\162 Red Bees are 25% more likely to sip Nectar from this, but Blue Bees avoid it.\n\226\128\162 Grants +20% Invigorating and Satisfying Nectar", 
    Reusable = true, 
    BulbSizeFactor = 1.2, 
    MaxGrowth = 21600, 
    PollenCapacity = 3000000, 
    RewardCapacity = 16, 
    SipEnergyCostMultiplier = 2, 
    PuffshroomChance = 0.16666666666666666, 
    PuffshroomLevels = {
        4, 
        5
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1, 
        Rare = 0.25, 
        Epic = 0.06, 
        Legendary = 0.001
    }, 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 10000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "RedExtract", 
            Amount = 15
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 20
        }
    }, 
    EnsureGiveOnFull = {
        RedExtract = 1, 
        SoftWax = 2, 
        Ticket = 1
    }, 
    GrowthMultipliers = {
        Colors = {
            Red = 1.25
        }
    }, 
    PollenMultipliers = {
        Colors = {
            Red = 1.5, 
            Blue = 0.5
        }
    }, 
    BeeColorVisitChances = {
        Red = 1.25, 
        Blue = 0
    }, 
    NectarMultipliers = {
        Invigorating = 1.2, 
        Satisfying = 1.2
    }
};
v1["Blue Clay"] = {
    ID = 7, 
    Description = "Grows in about 6hrs, but faster near Blue flowers. Grants bonus Blue Extract, Micro-Converters, and x1.2 Refreshing and Comforting Nectar.", 
    PromoDescription = "Reusable with a base growth time of 6 hours. Stores around 3 million Pollen. Grants bonus Blue Extracts, Micro-Converters, and Honeysuckles.\n\n\226\128\162 Grows up to 25% faster in fields with Blue flowers.\n\226\128\162 Gives 50% bonus Blue pollen from harvests.\n\226\128\162 Blue Bees are 25% more likely to sip Nectar from this, but Red Bees avoid it.\n\226\128\162 Grants +20% Refreshing and Comforting Nectar", 
    Reusable = true, 
    BulbSizeFactor = 1.2, 
    MaxGrowth = 21600, 
    PollenCapacity = 3000000, 
    RewardCapacity = 16, 
    SipEnergyCostMultiplier = 2, 
    PuffshroomChance = 0.16666666666666666, 
    PuffshroomLevels = {
        4, 
        5
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1, 
        Rare = 0.25, 
        Epic = 0.06, 
        Legendary = 0.001
    }, 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 10000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "BlueExtract", 
            Amount = 15
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 20
        }
    }, 
    EnsureGiveOnFull = {
        BlueExtract = 1, 
        ["Micro-Converter"] = 1, 
        Honeysuckle = 3, 
        Ticket = 1
    }, 
    GrowthMultipliers = {
        Colors = {
            Blue = 1.25
        }
    }, 
    PollenMultipliers = {
        Colors = {
            Blue = 1.25, 
            Red = 0.75
        }
    }, 
    BeeColorVisitChances = {
        Red = 0, 
        Blue = 1.25
    }, 
    NectarMultipliers = {
        Refreshing = 1.2, 
        Comforting = 1.2
    }
};
v1.Tacky = {
    ID = 8, 
    Description = "Grows in about 8hrs, but faster near the hives. Grants bonus Field Dice, Sunflower Seeds, and x1.25 Satisfying and Comforting Nectar.", 
    PromoDescription = "Alone, grows in about 8 hours. Stores around 15 million Pollen. Grants bonus Field Dice and Sunflower Seeds.\n\226\128\162 Grows 25% faster and grants +100% pollen on harvest in the starting zone.\n\226\128\162 Grants +25% Satisfying and Comforting Nectar", 
    Reusable = true, 
    BulbSizeFactor = 1.2, 
    MaxGrowth = 28800, 
    PollenCapacity = 15000000, 
    RewardCapacity = 22, 
    SipEnergyCostMultiplier = 3, 
    PuffshroomChance = 0.2, 
    PuffshroomLevels = {
        5, 
        5
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1, 
        Rare = 0.3, 
        Epic = 0.065, 
        Legendary = 0.002
    }, 
    PotColor = Color3.fromRGB(255, 190, 99), 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 50000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 10
        }, 
        {
            Category = "Eggs", 
            Type = "PurplePotion", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "HardWax", 
            Amount = 5
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 20
        }
    }, 
    GrowthMultipliers = {
        Zones = {
            ["Sunflower Field"] = 1.25, 
            ["Dandelion Field"] = 1.25, 
            ["Mushroom Field"] = 1.25, 
            ["Blue Flower Field"] = 1.25, 
            ["Clover Field"] = 1.25
        }
    }, 
    PollenMultipliers = {
        Zones = {
            ["Sunflower Field"] = 2, 
            ["Dandelion Field"] = 2, 
            ["Mushroom Field"] = 2, 
            ["Blue Flower Field"] = 2, 
            ["Clover Field"] = 2
        }
    }, 
    EnsureGiveOnFull = {
        FieldDice = 1, 
        Ticket = 1
    }, 
    NectarMultipliers = {
        Comforting = 1.25, 
        Satisfying = 1.25
    }, 
    WeevilChanceMultipliers = {
        Weevil = 1.25
    }
};
v1.Pesticide = {
    ID = 9, 
    Description = "Grows in about 10hrs, but faster in the 5 Bee Zone. Grants bonus Bitterberries, Neonberries, and x1.25 Motivating and Satisfying Nectar.", 
    PromoDescription = "Reusable with a base growth time of 10 hours. Stores around 200m Pollen. Grants bonus Bitterberries and Neonberries.\n\226\128\162 Grows 30% faster and grants +50% pollen on harvest in the 5 Bee Zone.\n\226\128\162 Bees with Mutations are 25% more likely to sip Nectar from this.\n\226\128\162 Grants +30% Satisfying and Motivating Nectar", 
    Reusable = true, 
    BulbSizeFactor = 1.4, 
    MaxGrowth = 36000, 
    PollenCapacity = 200000000, 
    RewardCapacity = 28, 
    SipEnergyCost = 15, 
    PuffshroomChance = 0.2, 
    PuffshroomLevels = {
        5, 
        6
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1, 
        Rare = 0.3, 
        Epic = 0.075, 
        Legendary = 0.0025, 
        Mythic = 1.0E-4
    }, 
    PotColor = Color3.fromRGB(142, 235, 80), 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 750000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Neonberry", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Glue", 
            Amount = 15
        }, 
        {
            Category = "Eggs", 
            Type = "CausticWax", 
            Amount = 3
        }, 
        {
            Category = "Eggs", 
            Type = "HardWax", 
            Amount = 10
        }
    }, 
    EnsureGiveOnFull = {
        Neonberry = 1, 
        Ticket = 2
    }, 
    GrowthMultipliers = {
        Zones = {
            ["Strawberry Field"] = 1.3, 
            ["Spider Field"] = 1.3, 
            ["Bamboo Field"] = 1.3
        }
    }, 
    PollenMultipliers = {
        Zones = {
            ["Strawberry Field"] = 1.5, 
            ["Spider Field"] = 1.5, 
            ["Bamboo Field"] = 1.5
        }
    }, 
    BeeVisitChances = {
        Mutated = 1.25
    }, 
    NectarMultipliers = {
        Motivating = 1.3, 
        Satisfying = 1.3
    }, 
    WeevilMaxHealthMultipliers = {
        Weevil = 0.66666667
    }
};
v1.Hydroponic = {
    ID = 10, 
    Description = "Grows in about 12hrs, but faster near Blue flowers. Grants bonus Blue Extracts, Oils, x1.4 Refreshing and Comforting Nectar.", 
    PromoDescription = "Reusable with a base growth time of 12 hours. Stores around 10 billion Pollen. Grants bonus Blue Extracts and Oils.\n\226\128\162 Grows up to 50% faster in fields with Blue flowers.\n\226\128\162 Blue bees are 50% more likely to sip Nectar from this, but Red Bees are 50% less likely.\n\226\128\162Grants 50% bonus Blue pollen on harvest.\n\226\128\162 Grants +40% Refreshing and Comforting Nectar", 
    Reusable = true, 
    BulbSizeFactor = 1.5, 
    MaxGrowth = 43200, 
    PollenCapacity = 25000000000, 
    RewardCapacity = 35, 
    SipEnergyCost = 25, 
    PuffshroomChance = 0.2222222222222222, 
    PuffshroomLevels = {
        6, 
        7
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1, 
        Rare = 0.3, 
        Epic = 0.075, 
        Legendary = 0.0025, 
        Mythic = 1.0E-4
    }, 
    PurchaseRequirements = {
        {
            Type = "Completed Quests", 
            Pool = "Bucko Bee", 
            Amount = 150
        }
    }, 
    PotColor = Color3.fromRGB(137, 209, 235), 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 750000000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 75
        }, 
        {
            Category = "Eggs", 
            Type = "BlueExtract", 
            Amount = 750
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 500
        }, 
        {
            Category = "Eggs", 
            Type = "CausticWax", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Turpentine", 
            Amount = 1
        }
    }, 
    EnsureGiveOnFull = {
        BlueExtract = 1, 
        Oil = 1, 
        Ticket = 3
    }, 
    GrowthMultipliers = {
        Colors = {
            Blue = 1.5
        }
    }, 
    PollenMultipliers = {
        Colors = {
            Blue = 1.5, 
            Red = 0.5
        }
    }, 
    BeeColorVisitChances = {
        Red = 0.5, 
        Blue = 1.333
    }, 
    NectarMultipliers = {
        Refreshing = 1.4, 
        Comforting = 1.4
    }
};
v1["Heat-Treated"] = {
    ID = 11, 
    Description = "Grows in about 12hrs, but faster near Red flowers. Grants bonus Red Extracts, Enzymes, x1.4 Invigorating and Motivating Nectar.", 
    PromoDescription = "Reusable with a base growth time of 12 hours. Stores around 10 billion Pollen. Grants Red Extracts and Enzymes.\n\226\128\162 Grows up to 50% faster in fields with Red flowers.\n\226\128\162 Red bees are 50% more likely to sip Nectar from this, but Blue Bees are 50% less likely.\n\226\128\162Grants 50% bonus Red pollen on harvest.\n\226\128\162 Grants +40% Invigorating and Motivating Nectar", 
    Reusable = true, 
    BulbSizeFactor = 1.5, 
    MaxGrowth = 43200, 
    PollenCapacity = 25000000000, 
    PurchaseRequirements = {
        {
            Type = "Completed Quests", 
            Pool = "Riley Bee", 
            Amount = 150
        }
    }, 
    RewardCapacity = 35, 
    SipEnergyCost = 25, 
    PuffshroomChance = 0.2222222222222222, 
    PuffshroomLevels = {
        6, 
        7
    }, 
    FirstPuffshroomRarityOdds = {
        Common = 1, 
        Rare = 0.3, 
        Epic = 0.075, 
        Legendary = 0.0025, 
        Mythic = 1.0E-4
    }, 
    PotColor = Color3.fromRGB(162, 61, 62), 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 750000000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 75
        }, 
        {
            Category = "Eggs", 
            Type = "RedExtract", 
            Amount = 750
        }, 
        {
            Category = "Eggs", 
            Type = "HardWax", 
            Amount = 150
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 25
        }, 
        {
            Category = "Eggs", 
            Type = "Turpentine", 
            Amount = 1
        }
    }, 
    EnsureGiveOnFull = {
        RedExtract = 1, 
        Enzymes = 1, 
        Ticket = 3
    }, 
    GrowthMultipliers = {
        Colors = {
            Red = 1.5
        }
    }, 
    PollenMultipliers = {
        Colors = {
            Red = 1.5, 
            Blue = 0.5
        }
    }, 
    BeeColorVisitChances = {
        Red = 1.333, 
        Blue = 0.5
    }, 
    NectarMultipliers = {
        Invigorating = 1.4, 
        Motivating = 1.4
    }
};
v1.Petal = {
    ID = 12, 
    Description = "Grows in about 14 hours, but faster near White flowers. Grants bonus Jelly Beans, Dice, Glitter, and x1.5 Satisfying and Comforting Nectar.", 
    PromoDescription = "Reusable with a base growth time of 14 hours. Stores around 100b Pollen. Grants bonus Jelly Beans, Field Dice, and Glitter.\n\226\128\162 Grows up to 50% faster in fields with White flowers.\n\226\128\162 Colorless bees are 50% more likely to sip Nectar from this.\n\226\128\162Grants 33% bonus White pollen on harvest.\n\226\128\162 Grants +50% Comforting and Satisfying Nectar", 
    Reusable = true, 
    BulbSizeFactor = 1.6, 
    MaxGrowth = 50400, 
    PollenCapacity = 100000000000, 
    RewardCapacity = 45, 
    SipEnergyCost = 25, 
    PuffshroomChance = 0.25, 
    PuffshroomLevels = {
        7, 
        8
    }, 
    FirstPuffshroomRarityOdds = {
        Rare = 1, 
        Epic = 0.1, 
        Legendary = 0.02, 
        Mythic = 1.0E-4
    }, 
    PotColor = Color3.fromRGB(235, 235, 235), 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 5000000000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "Glitter", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "SoftWax", 
            Amount = 250
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 50
        }, 
        {
            Category = "Eggs", 
            Type = "SuperSmoothie", 
            Amount = 25
        }
    }, 
    EnsureGiveOnFull = {
        Glitter = 1, 
        Ticket = 5
    }, 
    GrowthMultipliers = {
        Colors = {
            White = 1.5
        }
    }, 
    PollenMultipliers = {
        Colors = {
            White = 1.5
        }
    }, 
    BeeColorVisitChances = {
        None = 1.333
    }, 
    NectarMultipliers = {
        Comforting = 1.5, 
        Satisfying = 1.5
    }, 
    WeevilChanceMultipliers = {
        Weevil = 1.5
    }
};
v1.Plenty = {
    ID = 13, 
    Description = "Grows in about 16 hours, but faster in late-game fields. Grants many bonus items and x1.5 of all Nectar.", 
    PromoDescription = "Reusable with a base growth time of 16 hours. Stores around 1 trillion Pollen. Grants many bonus items, including Neonberries, Waxes, and Turpentine.\n\226\128\162 Grows 50% faster and grants 50% more pollen on harvest in the Pepper Patch and the Stump, Coconut, and Mountain Top Fields.\n\226\128\162 Gifted bees are 50% more likely to sip Nectar from this.\n\226\128\162 Grants +50% of all Nectar types.", 
    DisplayName = "The Planter Of Plenty", 
    Reusable = true, 
    BulbSizeFactor = 2, 
    MaxGrowth = 57600, 
    PollenCapacity = 1000000000000, 
    RewardCapacity = 60, 
    SipEnergyCost = 50, 
    PuffshroomChance = 0.3333333333333333, 
    PuffshroomLevels = {
        9, 
        10
    }, 
    FirstPuffshroomRarityOdds = {
        Rare = 1, 
        Epic = 0.33, 
        Legendary = 0.04, 
        Mythic = 0.001
    }, 
    PotColor = Color3.fromRGB(37, 37, 43), 
    PurchaseLimit = 1, 
    Cost = {
        {
            Category = "Honey", 
            Amount = 100000000000000
        }, 
        {
            Category = "Eggs", 
            Type = "MagicBean", 
            Amount = 500
        }, 
        {
            Category = "Eggs", 
            Type = "SuperSmoothie", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "SwirledWax", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "CausticWax", 
            Amount = 100
        }, 
        {
            Category = "Eggs", 
            Type = "Turpentine", 
            Amount = 25
        }
    }, 
    GrowthMultipliers = {
        Zones = {
            ["Stump Field"] = 1.5, 
            ["Pepper Patch"] = 1.5, 
            ["Coconut Field"] = 1.5, 
            ["Mountain Top Field"] = 1.5
        }
    }, 
    PollenMultipliers = {
        Color = {
            ["Mountain Top Field"] = 1.333
        }
    }, 
    BeeVisitChances = {
        Gifted = 1.5
    }, 
    EnsureGiveOnFull = {
        Neonberry = 5, 
        Ticket = 10
    }, 
    NectarMultipliers = {
        Motivating = 1.5, 
        Satisfying = 1.5, 
        Comforting = 1.5, 
        Invigorating = 1.5, 
        Refreshing = 1.5
    }, 
    WeevilChanceMultipliers = {
        Weevil = 2
    }
};
v1.Festive = {
    ID = 13, 
    Description = "Grows in about 4 hours of playtime. Grants many rewards and x3 Nectar!", 
    Reusable = false, 
    BulbSizeFactor = 1.6, 
    MaxGrowth = 14400, 
    PollenCapacity = 250000, 
    InventoryCapacity = 100, 
    SipEnergyCost = 1, 
    RewardCapacity = 80, 
    PuffshroomChance = 0.1, 
    PuffshroomLevels = {
        1, 
        2
    }, 
    PotColor = Color3.fromRGB(235, 235, 235), 
    PurchaseLimit = 0, 
    Cost = {}, 
    GrowthMultipliers = {
        Color = {}
    }, 
    PollenMultipliers = {
        Color = {}
    }, 
    EnsureGiveOnFull = {
        Ticket = 15
    }, 
    NectarMultipliers = {
        Motivating = 3, 
        Satisfying = 3, 
        Comforting = 3, 
        Invigorating = 3, 
        Refreshing = 3
    }
};
v1.Ticket = {
    ID = 13, 
    Description = "Grows in about 2 hours of playtime. Grants Tickets and spawns a Puffshroom!", 
    Reusable = false, 
    BulbSizeFactor = 1.1, 
    MaxGrowth = 7200, 
    PollenCapacity = 50000, 
    InventoryCapacity = 100, 
    SipEnergyCost = 1, 
    RewardCapacity = 25, 
    PuffshroomChance = 1, 
    PuffshroomLevels = {
        1, 
        2
    }, 
    PotColor = Color3.fromRGB(235, 206, 99), 
    PurchaseLimit = 0, 
    Cost = {}, 
    GrowthMultipliers = {
        Color = {}
    }, 
    PollenMultipliers = {
        Color = {}
    }, 
    EnsureGiveOnFull = {
        Ticket = 10
    }, 
    NectarMultipliers = {
        Motivating = 2, 
        Satisfying = 2, 
        Comforting = 2, 
        Invigorating = 2, 
        Refreshing = 2
    }
};
v1.Sticker = {
    ID = 14, 
    Description = "Grows in about 3 hours of playtime. Always grants some Stickers and spawns a Puffshroom (Rare+)!", 
    Reusable = false, 
    BulbSizeFactor = 1.4, 
    MaxGrowth = 10800, 
    PollenCapacity = 200000, 
    InventoryCapacity = 25, 
    SipEnergyCost = 1, 
    RewardCapacity = 50, 
    PuffshroomChance = 1, 
    PuffshroomLevels = {
        5, 
        7
    }, 
    PotColor = Color3.fromRGB(235, 206, 99), 
    PurchaseLimit = 0, 
    Cost = {}, 
    NectarMultipliers = {
        Motivating = 2, 
        Satisfying = 2, 
        Comforting = 2, 
        Invigorating = 2, 
        Refreshing = 2
    }, 
    FirstPuffshroomRarityOdds = {
        Rare = 1, 
        Epic = 0.2, 
        Legendary = 0.01, 
        Mythic = 1.0E-4
    }, 
    FieldRewardCategoryChanceMultipliers = {
        Sticker = 1.25
    }, 
    GrowthMultipliers = {
        Color = {}
    }, 
    PollenMultipliers = {
        Color = {}
    }, 
    EnsureGiveOnFull = {
        Ticket = 3, 
        SmoothDice = 1, 
        Neonberry = 1, 
        SoftWax = 1, 
        Whirligig = 1
    }, 
    EnsureGiveStickers = {
        {
            Amount = 3, 
            Types = {
                ["Simple Sun"] = 1, 
                ["Colorful Buttons"] = 1, 
                ["Rubber Duck"] = 2, 
                ["Yellow Coffee Mug"] = 2, 
                ["Green Plus Sign"] = 2, 
                ["Green Check Mark"] = 2, 
                Window = 0.5, 
                Giraffe = 0.5, 
                ["Simple Skyscraper"] = 0.5, 
                ["Launching Rocket"] = 0.5, 
                ["Red X"] = 0.5, 
                ["Yellow Hi"] = 0.5, 
                ["Happy Fish"] = 0.5, 
                ["Green SELL"] = 0.5, 
                ["Coiled Snake"] = 0.5, 
                ["Alert Icon"] = 0.5
            }
        }, 
        {
            Amount = 2, 
            Types = {
                Window = 1, 
                Giraffe = 1, 
                ["Simple Skyscraper"] = 1, 
                ["Launching Rocket"] = 1, 
                ["Red X"] = 1, 
                ["Yellow Hi"] = 1, 
                ["Colorful Buttons"] = 1, 
                ["Happy Fish"] = 1, 
                ["Green SELL"] = 1, 
                ["Coiled Snake"] = 1, 
                ["Simple Sun"] = 1, 
                ["Alert Icon"] = 1, 
                ["White Flag"] = 0.33, 
                ["Shining Halo"] = 0.33, 
                ["Pink Chair"] = 0.33, 
                ["Blue And Green Marble"] = 0.2, 
                ["Yellow Swirled Marble"] = 0.2, 
                ["Orange Swirled Marble"] = 0.2, 
                ["Blob Bumble Bee"] = 0.05, 
                ["Round Rascal Bee"] = 0.05, 
                ["Purple Fleuron"] = 0.02, 
                Auryn = 0.01, 
                ["Offline Voucher"] = 0.005
            }
        }
    }
};
if game:GetService("RunService"):IsServer() then
    local v3 = require(game.ServerStorage.Planters.PlanterTypeRewards);
    for v4, v5 in pairs(v1) do
        v5.SpecialRewards = v3[v4];
    end;
end;
local l_Size_0 = game.ReplicatedStorage.LocalPlanters.PlanterBulbStart.Size;
local l_Size_1 = game.ReplicatedStorage.LocalPlanters.PlanterBulb.Size;
for v8, v9 in pairs(v1) do
    v9.Name = v8;
    v2[v9.ID] = v9;
    if not v9.RewardCapacity then
        v9.RewardCapacity = v9.MaxGrowth * 6.944444444444445E-4;
    end;
    if not v9.DisplayName then
        v9.DisplayName = v8 .. " Planter";
    end;
    v9.InvMaxGrowth = 1 / v9.MaxGrowth;
    if not v9.PollenMultipliers then
        v9.PollenMultipliers = {
            Colors = {}, 
            Zones = {}
        };
    end;
    if not v9.PollenMultipliers.Colors then
        v9.PollenMultipliers.Colors = {};
    end;
    if not v9.PollenMultipliers.Zones then
        v9.PollenMultipliers.Zones = {};
    end;
    if not v9.GrowthMultipliers then
        v9.GrowthMultipliers = {
            Colors = {}, 
            Zones = {}
        };
    end;
    if not v9.GrowthMultipliers.Colors then
        v9.GrowthMultipliers.Colors = {};
    end;
    if not v9.GrowthMultipliers.Zones then
        v9.GrowthMultipliers.Zones = {};
    end;
    if not v9.BulbSizeFactor then
        v9.BulbSizeFactor = 1;
    end;
    local v10 = game.ReplicatedStorage.LocalPlanters["Planter Pots"]:FindFirstChild(v9.DisplayName) or game.ReplicatedStorage.LocalPlanters["Planter Pots"]:FindFirstChild("Plastic Planter"):Clone();
    local l_Position_0 = v10.Soil.BulbAttach.Position;
    local _ = v10:Clone();
    local _ = l_Size_0:Lerp(l_Size_1 * (v9.BulbSizeFactor or 1), 1);
    local _, v15 = v10:GetBoundingBox();
    v9.PotHeight = v15.Y + l_Position_0.Y + 1;
    v9.MaxBulbHeight = game.ReplicatedStorage.LocalPlanters.PlanterBulb.Size.Y * v9.BulbSizeFactor;
    v9.PotModel = v10;
    local l_Y_0 = game.ReplicatedStorage.LocalPlanters.PlanterBulbStart.Size.Y;
    v9.MinVisitHeight = v9.PotHeight + l_Y_0;
    v9.MaxVisitHeightAdd = v9.MaxBulbHeight - l_Y_0;
end;
v0.GetTypes = function() --[[ Line: 1658 ]] --[[ Name: GetTypes ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.Get = function(v17) --[[ Line: 1663 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v17];
end;
v0.GetByID = function(v18) --[[ Line: 1667 ]] --[[ Name: GetByID ]]
    -- upvalues: v2 (copy)
    return v2[v18];
end;
v0.NameToID = function(v19) --[[ Line: 1671 ]] --[[ Name: NameToID ]]
    -- upvalues: v1 (copy)
    return v1[v19].ID;
end;
v0.IDToName = function(v20) --[[ Line: 1676 ]] --[[ Name: IDToName ]]
    -- upvalues: v2 (copy)
    return v2[v20].Name;
end;
return v0;