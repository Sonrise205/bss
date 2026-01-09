return {
    Name = "Monster Finger Puppet", 
    Unready = true, 
    Description = "", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 12, 
        Mutation = true, 
        Types = {
            "Rascal", 
            "Fire", 
            "Shocked", 
            "Gummy", 
            "Vicious"
        }
    }, 
    Modifiers = {
        {
            Stat = "AttackMul", 
            Value = {
                1.1, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "FlameChance", 
            Value = {
                0.11, 
                0.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "InstantConversion", 
            Value = {
                0.1, 
                0.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "BondFromBattle", 
            Op = "Add", 
            Value = {
                0.3, 
                0.4
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Op = "Add", 
            Params = {
                Tag = "Flame"
            }, 
            Value = {
                Value = {
                    0.04, 
                    0.06
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Op = "Add", 
            Params = {
                Zone = "Mushroom Field"
            }, 
            Value = {
                Value = {
                    0.04, 
                    0.06
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.05, 
                    0.25
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Op = "Add", 
            Params = {
                Zone = "Blue Flower Field"
            }, 
            Value = {
                Value = {
                    0.04, 
                    0.06
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.05, 
                    0.25
                }
            }
        }
    }, 
    Upgrades = {
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Mythic Bee"
            }, 
            Op = "Add", 
            Max = 1, 
            Value = 0.01, 
            CausticOnly = true, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.005, 
                    0.05
                }
            }
        }
    }
};