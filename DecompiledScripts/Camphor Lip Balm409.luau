return {
    Name = "Camphor Lip Balm", 
    Description = "Soothes chapped lips with a slight cooling sensation.", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 12, 
        Types = {
            "Cool", 
            "Stubborn", 
            "Commander", 
            "Bubble", 
            "Crimson"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherAdd", 
            Value = {
                20, 
                30
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "CriticalPower", 
            Value = {
                0.5, 
                0.7
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Pepper Patch"
            }, 
            Op = "Mul", 
            Value = {
                1.03, 
                1.05
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bubble"
            }, 
            Op = "Add", 
            Value = {
                0.1, 
                0.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherAdd", 
            Value = {
                Value = {
                    2, 
                    3
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 1
            }, 
            Max = 15, 
            Chance = 0.5
        }, 
        {
            BeeStat = "CriticalPower", 
            Value = {
                Value = {
                    0.03, 
                    0.05
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 15, 
            Chance = 0.5
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Pepper Patch"
            }, 
            Op = "Mul", 
            Value = 0.01, 
            Max = 3, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.02, 
                    0.08
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Bubble"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 10, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Gold Bubble"
            }, 
            CausticOnly = true, 
            Op = "Add", 
            Value = {
                Value = {
                    0.02, 
                    0.03
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 4, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "HoneyFromInstantConversion", 
            Op = "Add", 
            CausticOnly = true, 
            Max = 1, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.001, 
                    0.01
                }
            }
        }
    }
};