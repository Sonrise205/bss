return {
    Name = "Pink Eraser", 
    Description = "Unmarks your marks.", 
    Rarity = "Rare", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 12, 
        MutationGroup = "Convert Rate"
    }, 
    Modifiers = {
        {
            Stat = "ConvertAdd", 
            Value = {
                20, 
                40
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "InstantConversion", 
            Value = {
                0.15, 
                0.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "MarkDur", 
            Value = 0.1, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenConversion", 
            Op = "Add", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Value = {
                Value = {
                    0.07, 
                    0.1
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = 1
        }, 
        {
            Type = "PollenConversion", 
            Op = "Add", 
            Params = {
                Tag = "Bee Gather"
            }, 
            Value = {
                Value = {
                    0.03, 
                    0.05
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = 1
        }, 
        {
            Type = "HoneyFromInstantConversion", 
            Op = "Add", 
            Value = {
                Value = {
                    0.005, 
                    0.01
                }, 
                Resolution = 0.001, 
                Bias = {
                    5, 
                    1
                }
            }, 
            Chance = {
                0.1, 
                0.5
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAdd", 
            Value = {
                Value = {
                    2, 
                    3
                }, 
                ScalingPower = 2
            }, 
            Max = 20, 
            Chance = 0.5
        }, 
        {
            BeeStat = "InstantConversion", 
            Value = 0.01, 
            Max = 10, 
            Chance = 0.5
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Op = "Add", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Max = 5, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Op = "Add", 
            Params = {
                Tag = "Bee Gather"
            }, 
            Max = 3, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "HoneyFromInstantConversion", 
            Op = "Add", 
            CausticOnly = true, 
            Max = 6, 
            Value = 0.005, 
            Chance = {
                Linear = true, 
                Value = {
                    2.0E-4, 
                    0.002
                }
            }
        }, 
        {
            HiveBonusStat = "PollenPreserved", 
            Op = "Mul", 
            CausticOnly = true, 
            Max = 1, 
            Value = {
                Value = {
                    0.99, 
                    0.95
                }, 
                Resolution = 0.01, 
                ScalingPower = 2
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    2.0E-4, 
                    0.001
                }
            }
        }
    }
};