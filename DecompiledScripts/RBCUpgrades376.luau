local v0 = {};
local v1 = {
    "Common", 
    "Rare", 
    "Epic", 
    "Legendary"
};
local v2 = #v1;
v0.RARITIES = v1;
v0.NUM_RARITIES = v2;
local v3 = {
    Common = 80, 
    Rare = 30, 
    Epic = 10, 
    Legendary = 1
};
local v4 = {
    Common = 60, 
    Rare = 50, 
    Epic = 25, 
    Legendary = 10
};
Color3.fromRGB(255, 96, 64);
v0.RARITY_CHANCES_MIN = v3;
v0.RARITY_CHANCES_MAX = v4;
v0.RARITY_TO_COST = {
    Common = {
        6, 
        8
    }, 
    Rare = {
        9, 
        11
    }, 
    Epic = {
        12, 
        14
    }, 
    Legendary = {
        15, 
        18
    }
};
v0.MAX_INFLATION = 0.25;
local v5 = {};
local v6 = {};
v0.RARITY_NAME_TO_INDEX = v6;
local v7 = {};
v5.Iterate = {
    Rarity = "Common", 
    PoolOdds = 1, 
    Description = "Boosts Pollen by a small amount.", 
    Icon = nil, 
    MaxStacks = 100, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.05, 
            MaxValue = 6, 
            Op = "Mul"
        }
    }
};
v5.Botnet = {
    Rarity = "Common", 
    PoolOdds = 1, 
    Description = "Boosts Pollen from Bee Gathering.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bee Gather"
            }, 
            Value = 0.25, 
            Op = "Add"
        }, 
        {
            Type = "CogsPerRound", 
            Value = 1, 
            Op = "Add"
        }
    }
};
v5["Overfit: White"] = {
    Rarity = "Common", 
    PoolOdds = 1, 
    Description = "Boosts White pollen by reducing Convert Rate.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "BaseProductionRate", 
            MinValue = 0.9, 
            MaxValue = 0.5, 
            Op = "Mul"
        }
    }
};
v5["Overfit: Red"] = {
    Rarity = "Common", 
    PoolOdds = 1, 
    CogCost = 5, 
    Description = "Boosts Red pollen by reducing Capacity.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 0.9, 
            MaxValue = 0.5, 
            Op = "Mul"
        }
    }
};
v5["Overfit: Blue"] = {
    Rarity = "Common", 
    PoolOdds = 1, 
    CogCost = 5, 
    Description = "Boosts Blue pollen by reducing Player and Bee movespeed.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "PlayerMovespeed", 
            MinValue = 0.95, 
            MaxValue = 0.75, 
            Op = "Mul"
        }, 
        {
            Type = "BeeMovespeedMultiplier", 
            MinValue = -0.05, 
            MaxValue = -0.15, 
            Op = "Add"
        }
    }
};
v5.Sharpen = {
    Rarity = "Common", 
    PoolOdds = 1, 
    CogCost = 5, 
    Description = "Boosts Bee Attack by lowering Capacity.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "BeeAttackMultiplier", 
            MinValue = 1.2, 
            MaxValue = 3, 
            Op = "Mul"
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 0.9, 
            MaxValue = 0.5, 
            Op = "Mul"
        }
    }
};
v5.Defragment = {
    Rarity = "Common", 
    PoolOdds = 1, 
    CogCost = 5, 
    Description = "Boosts Capacity by lowering Critical Power.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 1.5, 
            MaxValue = 6, 
            Op = "Mul"
        }, 
        {
            Type = "CriticalPower", 
            MinValue = 0.9, 
            MaxValue = 0.5, 
            Op = "Mul"
        }
    }
};
v5.Homepage = {
    Rarity = "Common", 
    PoolOdds = 1, 
    CogCost = 3, 
    Description = "Boosts Pollen in the starting zone fields.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Zone = "Sunflower Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Zone = "Dandelion Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Zone = "Mushroom Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Zone = "Blue Flower Field"
            }
        }
    }
};
v5.Credit = {
    Rarity = "Common", 
    PoolOdds = 1, 
    Description = "Grants additional Cogs at the end of each round.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "CogsPerRound", 
            MinValue = 2, 
            MaxValue = 6, 
            Op = "Add"
        }
    }
};
v5.Expansion = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boost Capacity.", 
    Icon = nil, 
    MaxStacks = 100, 
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 1.25, 
            MaxValue = 26, 
            Op = "Mul"
        }
    }
};
v5.RAM = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boost Capacity and Cogs Per Round.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "ContainerSpace", 
            MinValue = 75000, 
            MaxValue = 750000, 
            Op = "Add"
        }, 
        {
            Type = "CogsPerRound", 
            MinValue = 1, 
            MaxValue = 10, 
            Op = "Add"
        }
    }
};
v5.GPU = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boosts Pollen by reducing Cogs Per Round.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 1.75, 
            Op = "Mul"
        }, 
        {
            Type = "CogsPerRound", 
            MinValue = -4, 
            MaxValue = -12, 
            Op = "Add"
        }
    }
};
v5.Router = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boosts Pollen in the 10-Bee Zone fields.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.3, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Zone = "Strawberry Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.3, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Zone = "Spider Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.3, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Zone = "Bamboo Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.3, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Zone = "Pineapple Patch"
            }
        }
    }
};
v5.Dynamo = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boosts Pollen from Bombs by lowering Pollen from Bees.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Tag = "Bomb"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.9, 
            MaxValue = 0.4, 
            Op = "Mul", 
            Params = {
                Tag = "Bee Gather"
            }
        }
    }
};
v5.Virus = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boosts Bee Attack and Critical Chance by lowering Pollen.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "BeeAttack", 
            MinValue = 1, 
            MaxValue = 3, 
            Op = "Add"
        }, 
        {
            Type = "CriticalChance", 
            MinValue = 0.01, 
            MaxValue = 0.03, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.9, 
            MaxValue = 0.7, 
            Op = "Mul"
        }
    }
};
v5["Blue Screen"] = {
    Rarity = "Rare", 
    Description = "Blue Boost tokens grant x1.05 Attack. Stacks up to 10 times.", 
    Icon = nil, 
    ForcedDesc = "Blue Boost tokens grant x1.03 Attack and x1.03 Blue Bee Attack for 15s. Stacks up to 10 times.", 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PlayerAbility", 
            Value = 1, 
            Op = "Add", 
            Params = {
                Ability = "Blue Screen"
            }
        }
    }
};
v5.APM = {
    Rarity = "Rare", 
    Description = "Focus tokens grant x1.03 Tool Pollen and Collector Tool Speed for 20s. Stacks up to 10 times.", 
    Icon = nil, 
    ForcedDesc = "Focus tokens grant x1.03 Tool Pollen and Collector Tool Speed for 20s. Stacks up to 10 times.", 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PlayerAbility", 
            Value = 1, 
            Op = "Add", 
            Params = {
                Ability = "APM"
            }
        }
    }
};
v5.Outsource = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boosts Pollen from Bees by reducing Tool Pollen.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bee Gather"
            }, 
            MinValue = 1.5, 
            MaxValue = 2.5, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Tool"
            }, 
            MinValue = 0.85, 
            MaxValue = 0.55, 
            Op = "Mul"
        }
    }
};
v5.Commit = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Grants Critical Chance by lowering Instant Conversion.", 
    Icon = nil, 
    MaxStacks = 2, 
    BuffMods = {
        {
            Type = "CriticalChance", 
            MinValue = 0.05, 
            MaxValue = 0.1, 
            Op = "Add"
        }, 
        {
            Type = "PollenConversion", 
            MinValue = -0.1, 
            MaxValue = -0.2, 
            Op = "Add"
        }, 
        {
            Type = "PollenConversion", 
            MinValue = -0.1, 
            MaxValue = -0.2, 
            Op = "Add", 
            Params = {
                Color = "Red"
            }
        }, 
        {
            Type = "PollenConversion", 
            MinValue = -0.1, 
            MaxValue = -0.2, 
            Op = "Add", 
            Params = {
                Color = "White"
            }
        }
    }
};
v5["SSD: Red"] = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boosts Red Field Capacity and Red Bee Convert Rate by lowering Pollen from Bombs.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 2, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }, 
        {
            Type = "BaseProductionRate", 
            MinValue = 1.5, 
            MaxValue = 2.5, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.75, 
            MaxValue = 0.5, 
            Op = "Mul", 
            Params = {
                Tag = "Bomb"
            }
        }
    }
};
v5["SSD: Blue"] = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    CogCost = 3, 
    Description = "Boosts Blue Field Capacity and Blue Bee Convert Rate by lowering Critical Chance.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 2, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "BaseProductionRate", 
            MinValue = 1.5, 
            MaxValue = 2.5, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "CriticalChance", 
            MinValue = -0.03, 
            MaxValue = -0.06, 
            Op = "Add"
        }
    }
};
v5["SSD: White"] = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boosts White Field Capacity and Colorless Bee Convert Rate by lowering Bee Attack.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 2, 
            MaxValue = 4, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "BaseProductionRate", 
            MinValue = 1.5, 
            MaxValue = 2.5, 
            Op = "Mul", 
            Params = {
                Color = "Colorless"
            }
        }, 
        {
            Type = "BeeAttackMultiplier", 
            MinValue = 0.8, 
            MaxValue = 0.6, 
            Op = "Mul"
        }
    }
};
v5.Nullify = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Increases Critical Power by lowering Pollen.", 
    Icon = nil, 
    MaxStacks = 2, 
    BuffMods = {
        {
            Type = "CriticalPower", 
            MinValue = 1.5, 
            MaxValue = 2, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.8, 
            MaxValue = 0.6, 
            Op = "Mul"
        }
    }
};
v5.VPN = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Increases player dodge chance.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "DodgeChance", 
            Value = 0.1, 
            Op = "Add"
        }
    }
};
v5.Crypto = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Grants additional Cogs at the end of each round by reducing Pollen and Capacity.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "CogsPerRound", 
            MinValue = 3, 
            MaxValue = 9, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.8, 
            MaxValue = 0.5, 
            Op = "Mul"
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 0.8, 
            MaxValue = 0.5, 
            Op = "Mul"
        }
    }
};
v5.Subscribe = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Increases Cogs per Round and Event Bee Ability pollen.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "CogsPerRound", 
            Value = 1, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.1, 
            Op = "Mul", 
            Params = {
                Tag = "Event Bee"
            }
        }
    }
};
v5.Saturate = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Enhances Blue and Colorless Bee Attack by reducing Red Bee Attack.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "BeeAttackMultiplier", 
            MinValue = 1.25, 
            MaxValue = 1.75, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "BeeAttackMultiplier", 
            MinValue = 1.25, 
            MaxValue = 1.75, 
            Op = "Mul", 
            Params = {
                Color = "Colorless"
            }
        }, 
        {
            Type = "BeeAttackMultiplier", 
            MinValue = 0.8, 
            MaxValue = 0.4, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }
    }
};
v5.Equalize = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Boosts Bee Attack and Ungifted Bee Attack and Cogs Per Round.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "BeeAttack", 
            Value = 1, 
            Op = "Add"
        }, 
        {
            Type = "BeeAttackMultiplier", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "Ungifted"
            }
        }
    }
};
v5.Multithread = {
    Rarity = "Rare", 
    PoolOdds = 1, 
    Description = "Allows all Bee Ability Tokens to be created during Battle by reducing Cogs Per Round.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "AbilitiesDuringBattle", 
            Value = 1, 
            Op = "Set"
        }, 
        {
            Type = "CogsPerRound", 
            Value = -1, 
            Op = "Add"
        }
    }
};
v5.Inject = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Improves Blue Bee Attack and Colorless Bee Attack and damage from Impale.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "BeeAttack", 
            Value = 2, 
            Op = "Add", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "BeeAttack", 
            Value = 1, 
            Op = "Add", 
            Params = {
                Color = "Colorless"
            }
        }, 
        {
            Type = "ImpaleDamageMultiplier", 
            Value = 1.25, 
            Op = "Mul"
        }
    }
};
v5.beeBay = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Increases the number of Bee options offered per round.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "RBCBeeOptions", 
            Value = 1, 
            Op = "Add"
        }, 
        {
            Type = "CogsPerRound", 
            Value = 1, 
            Op = "Add"
        }
    }
};
v5.Synchronize = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Increase Bomb power and grants permanent Bomb Sync if Crimson and Cobalt bee are active.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "BombPower", 
            Value = 1.2, 
            Op = "Mul"
        }, 
        {
            Type = "RBCSyncronize", 
            Value = 1, 
            Op = "Add"
        }
    }
};
v5.FOV = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Increases the number of Upgrade options offered per round by lowering Critical Chance.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "RBCUpgradeOptions", 
            Value = 1, 
            Op = "Add"
        }, 
        {
            Type = "CriticalChance", 
            Value = -0.02, 
            Op = "Add"
        }
    }
};
v5.Trojan = {
    Rarity = "Epic", 
    Description = "Boosts Bee Attack by lowering Bee Movespeed.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "BeeAttackMultiplier", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul"
        }, 
        {
            Type = "BeeMovespeedMultiplier", 
            MinValue = -0.1, 
            MaxValue = -0.5, 
            Op = "Add"
        }
    }
};
v5.Malware = {
    Rarity = "Epic", 
    Description = "Boosts Bee Attack by lowering Capacity and Convert Rate at Hive.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "BeeAttack", 
            MinValue = 3, 
            MaxValue = 9, 
            Op = "Add"
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 0.75, 
            MaxValue = 0.25, 
            Op = "Mul"
        }, 
        {
            Type = "BaseProductionRate", 
            MinValue = 0.75, 
            MaxValue = 0.25, 
            Op = "Mul"
        }
    }
};
v5.Proxy = {
    Rarity = "Epic", 
    Description = "Haste tokens grant +2% Dodge Chance for 20s. Stacks up to 10 times.", 
    Icon = nil, 
    ForcedDesc = "Haste tokens grant +2% Dodge Chance for 20s. Stacks up to 10 times.", 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PlayerAbility", 
            Value = 1, 
            Op = "Add", 
            Params = {
                Ability = "Proxy"
            }
        }
    }
};
v5.Demarcate = {
    Rarity = "Epic", 
    Description = "Mark tokens grant x1.03 Critical Power for 15s. Stacks up to 10 times.", 
    Icon = nil, 
    ForcedDesc = "Mark tokens grant x1.03 Critical Power for 15s. Stacks up to 10 times.", 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PlayerAbility", 
            Value = 1, 
            Op = "Add", 
            Params = {
                Ability = "Demarcate"
            }
        }
    }
};
v5.Invert = {
    Rarity = "Epic", 
    Description = "Bubbles collect x4 from Red Flowers. Flames collect x4 from Blue Flowers.", 
    Icon = nil, 
    ForcedDesc = "Bubbles collect x4 from Red Flowers.\nFlames collect x4 from Blue Flowers.", 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "RBCInvert", 
            Value = 3, 
            Op = "Add"
        }
    }
};
v5["Base-15"] = {
    Rarity = "Epic", 
    Description = "Boosts Pollen in the 15 Bee Zone.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Zone = "Cactus Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Zone = "Pumpkin Patch"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Zone = "Pine Tree Forest"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            MaxValue = 3.5, 
            Op = "Mul", 
            Params = {
                Zone = "Rose Field"
            }
        }
    }
};
v5["Respec: White"] = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Sharply lowers White pollen to boost the other colors.", 
    Icon = nil, 
    MaxStacks = 2, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 0.6, 
            MaxValue = 0.4, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }
    }
};
v5["Respec: Red"] = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Sharply lowers Red pollen to boost the other colors.", 
    Icon = nil, 
    MaxStacks = 2, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 0.6, 
            MaxValue = 0.4, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }
    }
};
v5["Respec: Blue"] = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Sharply lowers Blue pollen to boost the other colors.", 
    Icon = nil, 
    MaxStacks = 2, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 0.6, 
            MaxValue = 0.4, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.25, 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }
    }
};
v5.Refactor = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts Pollen from Bee Abilities by lowering Convert Rate.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.1, 
            MaxValue = 2, 
            Op = "Mul", 
            Params = {
                Tag = "Bee Ability"
            }
        }, 
        {
            Type = "BaseProductionRate", 
            MinValue = 0.9, 
            MaxValue = 0.2, 
            Op = "Mul"
        }
    }
};
v5.HDD = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Reduces Instant Conversion to greatly increase Capacity and Convert Rate at Hive.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 3, 
            Op = "Mul"
        }, 
        {
            Type = "ConversionAtHive", 
            Value = 4, 
            Op = "Mul"
        }, 
        {
            Type = "BaseProductionRate", 
            Value = 0.5, 
            Op = "Mul"
        }, 
        {
            Type = "PollenConversion", 
            Value = 0, 
            Op = "Mul"
        }, 
        {
            Type = "GooConversion", 
            Value = 0, 
            Op = "Mul"
        }
    }
};
v5["Client-Side"] = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts Player Movespeed and Tool Pollen by lowering Convert Rate.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PlayerMovespeed", 
            Value = 1.25, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Tool"
            }, 
            Value = 1.25, 
            Op = "Mul"
        }, 
        {
            Type = "BaseProductionRate", 
            Value = 0.75, 
            Op = "Mul"
        }
    }
};
v5.Network = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts Mark Duration and Convert Rate by lowering Bee Attack.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "MarkDurationMultiplier", 
            Value = 1.25, 
            Op = "Mul"
        }, 
        {
            Type = "BaseProductionRate", 
            Value = 1.5, 
            Op = "Mul"
        }, 
        {
            Type = "BeeAttackMultiplier", 
            Value = 0.75, 
            Op = "Mul"
        }
    }
};
v5.RGB = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts Critical Chance and Pollen from Flames and Bubbles by lowering Pollen from Bees.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "CriticalChance", 
            Value = 0.01, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "Flame"
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "Bubble"
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bee Gather"
            }, 
            Value = 0.8, 
            Op = "Mul"
        }
    }
};
v5["Virtual Pet"] = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts Bee Movespeed and Pollen from Tabby's Scratch and Puppy's Ball.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "BeeMovespeedMultiplier", 
            Value = 0.1, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Tag = "Scratch"
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = 3, 
            Op = "Mul", 
            Params = {
                Tag = "Fetch"
            }
        }
    }
};
v5.Torrent = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts Instant Conversion and Pollen from Tornados and Beamstorm.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PollenConversion", 
            Value = 0.1, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Tag = "Tornado"
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Tag = "Beamstorm"
            }
        }
    }
};
v5.Bandwidth = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts Conversion At Hive and pollen from Mark and Pulse abilities.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "ConversionAtHive", 
            Value = 1.25, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.1, 
            Op = "Mul", 
            Params = {
                Tag = "Mark Ability"
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = 3, 
            Op = "Mul", 
            Params = {
                Tag = "Crimson and Cobalt Ability"
            }
        }
    }
};
v5.NFT = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Grants additional Cogs at the end of each round by reducing Attack.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "CogsPerRound", 
            Value = 4, 
            Op = "Add"
        }, 
        {
            Type = "BeeAttack", 
            Value = -3, 
            Op = "Add"
        }
    }
};
v5.Normalize = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Increases Pollen and Bee Attack by negating Critical Chance.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            Value = 2, 
            Op = "Mul"
        }, 
        {
            Type = "BeeAttackMultiplier", 
            Value = 2, 
            Op = "Mul"
        }, 
        {
            Type = "CriticalChance", 
            Value = 0, 
            Op = "Mul"
        }
    }
};
v5.Fission = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts Pollen from Bombs, Cogs per Round, and Bee Attack by reducing Pollen.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            Value = 4, 
            Op = "Mul", 
            Params = {
                Tag = "Bomb"
            }
        }, 
        {
            Type = "CogsPerRound", 
            Value = 1, 
            Op = "Add"
        }, 
        {
            Type = "BeeAttack", 
            Value = 1, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Value = 0.75, 
            Op = "Mul"
        }
    }
};
v5["White Noise"] = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Boosts White pollen and Buzz Bomb pollen by reducing Cogs per round", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Tag = "Buzz Bomb"
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.1, 
            Op = "Mul", 
            Params = {
                Tag = "White"
            }
        }, 
        {
            Type = "CogsPerRound", 
            Value = -1, 
            Op = "Add"
        }
    }
};
v5.Furnace = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Enhances Flames by reducing Cogs per Round.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Tag = "Flame"
            }
        }, 
        {
            Type = "FlameDurationMultiplier", 
            Value = 1.5, 
            Op = "Mul"
        }, 
        {
            Type = "FlameDamageMultiplier", 
            Value = 1.5, 
            Op = "Mul"
        }, 
        {
            Type = "CogsPerRound", 
            Value = -4, 
            Op = "Add"
        }
    }
};
v5["Pop-Up"] = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Enhances Bubbles and Blue Bee Attack by reducing Cogs per Round.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            Value = 2, 
            Op = "Mul", 
            Params = {
                Tag = "Bubble"
            }
        }, 
        {
            Type = "BubbleDurationMultiplier", 
            Value = 1.5, 
            Op = "Mul"
        }, 
        {
            Type = "BeeAttack", 
            Value = 3, 
            Op = "Add", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "CogsPerRound", 
            Value = -4, 
            Op = "Add"
        }
    }
};
v5.F5 = {
    Rarity = "Epic", 
    PoolOdds = 1, 
    Description = "Grants 1 additional quest reroll this challenge by lowering Cogs per Round.", 
    Icon = nil, 
    KeepBetweenRounds = true, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "RBCQuestRerolls", 
            Value = 1, 
            Op = "Add"
        }, 
        {
            Type = "CogsPerRound", 
            Value = -3, 
            Op = "Add"
        }
    }
};
v5.Optimize = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Boosts Pollen, Capacity, and Convert Rate.", 
    Icon = nil, 
    MaxStacks = 25, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.1, 
            MaxValue = 3.5, 
            Op = "Mul"
        }, 
        {
            Type = "BaseProductionRate", 
            Value = 1.1, 
            MaxValue = 3.5, 
            Op = "Mul"
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.1, 
            MaxValue = 3.5, 
            Op = "Mul"
        }
    }
};
v5.Wifi = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Boosts Pollen in the late-game fields.", 
    Icon = nil, 
    MaxStacks = 10, 
    BuffMods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.5, 
            MaxValue = 6, 
            Op = "Mul", 
            Params = {
                Zone = "Stump Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.5, 
            MaxValue = 6, 
            Op = "Mul", 
            Params = {
                Zone = "Mountain Top Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.5, 
            MaxValue = 6, 
            Op = "Mul", 
            Params = {
                Zone = "Coconut Field"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.5, 
            MaxValue = 6, 
            Op = "Mul", 
            Params = {
                Zone = "Pepper Patch"
            }
        }
    }
};
v5.Overclock = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Boost Bee Movespeed and Ability Rate by lowering Capacity.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "BeeMovespeedMultiplier", 
            Value = 0.1, 
            Op = "Add"
        }, 
        {
            Type = "BeeAbilityRate", 
            Value = 0.1, 
            Op = "Add"
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 0.75, 
            Op = "Mul"
        }
    }
};
v5["The Cloud"] = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Greatly boosts Capacity.", 
    Icon = nil, 
    MaxStacks = 3, 
    BuffMods = {
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 2.5, 
            MaxValue = 5.5, 
            Op = "Mul"
        }
    }
};
v5.Corrupt = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Increases Ability Duplication chance and boosts Duped Ability Pollen.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "AbilityDupeChance", 
            Value = 0.01, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Value = 2, 
            Op = "Mul", 
            Params = {
                Tag = "Duped Ability"
            }
        }
    }
};
v5.Codec = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Boosts Instant Conversion by lowering Bee Attack.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "PollenConversion", 
            Value = 0.2, 
            Op = "Add"
        }, 
        {
            Type = "BeeAttackMultiplier", 
            Value = 0.8, 
            Op = "Mul"
        }
    }
};
v5.Bluetooth = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    CogCost = 3, 
    Description = "Boosts Blue Bee Attack and Blue Pollen.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "BeeAttackMultiplier", 
            Value = 2, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "Blue"
            }
        }
    }
};
v5["Fluid Simulation"] = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Boosts Goo and White Pollen.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "GooAmount", 
            Value = 1.25, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "White"
            }
        }
    }
};
v5.Bruteforce = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Boosts Super-Crit Chance and Red Pollen.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "SuperCritChance", 
            Value = 0.06, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "Red"
            }
        }
    }
};
v5["Pseudo-RNG"] = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Grants an additional Upgrade each roll. Boosts Crit Chance and Clover Field pollen.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "CriticalChance", 
            Value = 0.03, 
            Op = "Add"
        }, 
        {
            Type = "SuperCritPower", 
            Value = 1.25, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Value = 2, 
            Op = "Mul", 
            Params = {
                Zone = "Clover Field"
            }
        }
    }
};
v5["Stack Overflow"] = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Grants bonus Cogs per Round.", 
    Icon = nil, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "CogsPerRound", 
            Value = 10, 
            Op = "Add"
        }, 
        {
            Type = "PlayerMovespeed", 
            Value = 0.75, 
            Op = "Mul"
        }, 
        {
            Type = "BeeMovespeedMultiplier", 
            Value = -0.25, 
            Op = "Add"
        }
    }
};
v5.Reboot = {
    Rarity = "Legendary", 
    PoolOdds = 1, 
    Description = "Grants 1 additional quest reroll this challenge.", 
    Icon = nil, 
    KeepBetweenRounds = true, 
    MaxStacks = 1, 
    BuffMods = {
        {
            Type = "RBCQuestRerolls", 
            Value = 1, 
            Op = "Add"
        }
    }
};
local v8 = nil;
local _ = {};
v0.Init = function() --[[ Line: 1347 ]] --[[ Name: Init ]]
    -- upvalues: v8 (ref), v7 (ref), v1 (copy), v6 (copy), v5 (copy)
    if v8 then
        return;
    else
        v7 = {};
        for v10, v11 in ipairs(v1) do
            v6[v11] = v10;
            v7[v10] = {};
        end;
        v8 = {};
        for v12, v13 in pairs(v5) do
            v13.Name = v12;
            table.insert(v7[v6[v13.Rarity]], v13);
            if v13.BuffMods then
                v8[v12] = {
                    Stack = "Combo", 
                    Color = Color3.fromRGB(116, 211, 82), 
                    Transient = true, 
                    NoSparkles = true, 
                    Hidden = true, 
                    MaxCombo = v13.MaxStacks, 
                    Mods = v13.BuffMods, 
                    ForcedDesc = v13.ForcedDesc
                };
            end;
        end;
        v8["Robo Bear Challenge"] = {
            Stack = "Combo", 
            Color = Color3.fromRGB(116, 211, 82), 
            Transient = true, 
            NoSparkles = true, 
            MaxCombo = 25, 
            Icon = game.ReplicatedStorage.EggTypes.RoboPassIcon.Texture, 
            BackgroundTransparency = 1, 
            Mods = {
                {
                    Type = "ContainerSpaceMultiplier", 
                    MinValue = 0.1, 
                    MaxValue = 0.5, 
                    Op = "Mul"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Tool"
                    }, 
                    MinValue = 0.1, 
                    MaxValue = 0.5, 
                    Op = "Mul"
                }, 
                {
                    Type = "PollenBonus", 
                    MinValue = 0.1, 
                    MaxValue = 0.5, 
                    Op = "Mul", 
                    Params = {
                        Tag = "Movement Collection"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    MinValue = 0.2, 
                    MaxValue = 1, 
                    Op = "Mul", 
                    Params = {
                        Tag = "Falling Coconut"
                    }
                }
            }
        };
        v8["Syncronize: Crimson"] = {
            Stack = "Combo", 
            Transient = true, 
            NoSparkles = true, 
            MaxCombo = 25, 
            Color = Color3.fromRGB(98, 98, 98), 
            Icon = game.ReplicatedStorage.BeeAbilityDefs.RedBombSyncDecal.Texture, 
            IconColor = Color3.fromRGB(255, 255, 255), 
            Mods = {
                {
                    Type = "BombColorSync", 
                    Params = {
                        Color = "Red"
                    }, 
                    Value = 1, 
                    Op = "Add"
                }
            }
        };
        v8["Syncronize: Cobalt"] = {
            Stack = "Combo", 
            Transient = true, 
            NoSparkles = true, 
            MaxCombo = 25, 
            Color = Color3.fromRGB(98, 98, 98), 
            Icon = game.ReplicatedStorage.BeeAbilityDefs.BlueBombSyncDecal.Texture, 
            IconColor = Color3.fromRGB(255, 255, 255), 
            Mods = {
                {
                    Type = "BombColorSync", 
                    Params = {
                        Color = "Blue"
                    }, 
                    Value = 1, 
                    Op = "Add"
                }
            }
        };
        v8["Robo Bear Challenge Loading"] = {
            Stack = "Refresh", 
            Color = Color3.fromRGB(116, 211, 82), 
            Transient = true, 
            NoSparkles = true, 
            Hidden = true, 
            Icon = game.ReplicatedStorage.EggTypes.RoboPassIcon.Texture, 
            BackgroundTransparency = 1, 
            Mods = {
                {
                    Type = "PollenBonus", 
                    Value = 0, 
                    Op = "Mul"
                }, 
                {
                    Type = "PlayerMovespeed", 
                    Value = 1.0E-5, 
                    Op = "Mul"
                }, 
                {
                    Type = "JumpPower", 
                    Value = 1.0E-5, 
                    Op = "Mul"
                }, 
                {
                    Type = "BeeMovespeedMultiplier", 
                    Value = 1.0E-4, 
                    Op = "Mul"
                }
            }
        };
        v8["Mechsquito Toxin"] = {
            Stack = "Combo", 
            Color = Color3.fromRGB(211, 31, 31), 
            Transient = true, 
            NoSparkles = true, 
            MaxCombo = 10, 
            StacksTracked = true, 
            Dur = 5, 
            Mods = {
                {
                    Type = "PollenBonus", 
                    MinValue = 0.9, 
                    MaxValue = 0.2, 
                    Op = "Mul"
                }, 
                {
                    Type = "PlayerMovespeed", 
                    MinValue = 0.9, 
                    MaxValue = 0.75, 
                    Op = "Mul"
                }
            }
        };
        v8["Red Drive"] = {
            Stack = "Refresh", 
            Dur = 300, 
            LostOnDeath = true, 
            SoundPlaybackSpeed = 1, 
            BackgroundTransparency = 1, 
            Transient = true, 
            Mods = {
                {
                    Type = "PollenBonus", 
                    Value = 1.25, 
                    Op = "Mul", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "ContainerSpaceMultiplier", 
                    Value = 1.25, 
                    Params = {
                        Color = "Red"
                    }, 
                    Op = "Mul"
                }, 
                {
                    Type = "BeeAttack", 
                    Value = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }
            }
        };
        v8["White Drive"] = {
            Stack = "Refresh", 
            Dur = 300, 
            LostOnDeath = true, 
            SoundPlaybackSpeed = 1, 
            BackgroundTransparency = 1, 
            Transient = true, 
            Mods = {
                {
                    Type = "PollenBonus", 
                    Value = 1.25, 
                    Op = "Mul", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "ContainerSpaceMultiplier", 
                    Value = 1.25, 
                    Params = {
                        Color = "White"
                    }, 
                    Op = "Mul"
                }, 
                {
                    Type = "BeeAttack", 
                    Value = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Colorless"
                    }
                }
            }
        };
        v8["Blue Drive"] = {
            Stack = "Refresh", 
            Dur = 300, 
            LostOnDeath = true, 
            SoundPlaybackSpeed = 1, 
            BackgroundTransparency = 1, 
            Transient = true, 
            Mods = {
                {
                    Type = "PollenBonus", 
                    Value = 1.25, 
                    Op = "Mul", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "ContainerSpaceMultiplier", 
                    Value = 1.25, 
                    Params = {
                        Color = "Blue"
                    }, 
                    Op = "Mul"
                }, 
                {
                    Type = "BeeAttack", 
                    Value = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        };
        v8["Glitched Drive"] = {
            Stack = "Refresh", 
            Dur = 300, 
            LostOnDeath = true, 
            SoundPlaybackSpeed = 1, 
            BackgroundTransparency = 1, 
            Transient = true, 
            Mods = {
                {
                    Type = "PollenBonus", 
                    Value = 1.25, 
                    Op = "Mul"
                }, 
                {
                    Type = "ContainerSpaceMultiplier", 
                    Value = 1.25, 
                    Op = "Mul"
                }, 
                {
                    Type = "BeeAttack", 
                    Value = 1, 
                    Op = "Add"
                }
            }
        };
        for _, v15 in pairs(v8) do
            v15.RBCOnly = true;
        end;
        return;
    end;
end;
v0.GetBuffDefs = function() --[[ Line: 1552 ]] --[[ Name: GetBuffDefs ]]
    -- upvalues: v0 (copy), v8 (ref)
    v0.Init();
    return v8;
end;
v0.GetAbilityDefs = function() --[[ Line: 1557 ]] --[[ Name: GetAbilityDefs ]]
    -- upvalues: v0 (copy)
    v0.Init();
    return nil;
end;
v0.SelectBuffs = function() --[[ Line: 1563 ]] --[[ Name: SelectBuffs ]]

end;
v0.GetUpgrades = function() --[[ Line: 1567 ]] --[[ Name: GetUpgrades ]]
    -- upvalues: v5 (copy), v7 (ref)
    return v5, v7;
end;
return v0;