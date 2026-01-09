return {
    Name = "Rose Headband", 
    Description = "Compliments a bee's rosy complexion and flower-esque fleeting youth.", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 13, 
        Types = {
            "Basic", 
            "Rascal", 
            "Riley", 
            "Diamond", 
            "Windy", 
            "Vicious"
        }
    }, 
    Modifiers = {
        {
            Stat = "AttackAdd", 
            Value = {
                2, 
                4
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "ConvertMul", 
            Value = {
                1.4, 
                1.6
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherPollinationChance", 
            Value = {
                0.1, 
                0.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.01, 
                1.02
            }, 
            Bias = {
                2, 
                1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalChance", 
            Value = {
                0.05, 
                0.1
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpace", 
            Op = "Add", 
            Value = {
                20000, 
                30000
            }, 
            Bias = {
                2, 
                1
            }, 
            Resolution = 1000, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Rose Field"
            }, 
            Op = "Add", 
            Value = {
                0.14, 
                0.2
            }, 
            Resolution = 0.01
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = {
                0.06, 
                0.1
            }, 
            Resolution = 0.01
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertMul", 
            Value = {
                Value = {
                    0.02, 
                    0.04
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 0.5
        }, 
        {
            BeeStat = "GatherPollinationChance", 
            Value = 0.01, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.15, 
                    0.25
                }
            }
        }, 
        {
            BeeStat = "CriticalChance", 
            Value = 0.02, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.15, 
                    0.25
                }
            }
        }, 
        {
            BeeStat = "AttackAdd", 
            Value = 1, 
            Max = 3, 
            Chance = {
                Linear = true, 
                Value = {
                    0.15, 
                    0.25
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpace", 
            Op = "Add", 
            Value = {
                Value = {
                    2500, 
                    5000
                }, 
                Resolution = 500, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.3
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Rose Field"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    10, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.3
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.06, 
                    0.3
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Params = {
                Zone = "Rose Field"
            }, 
            Op = "Add", 
            CausticOnly = true, 
            Value = 0.02, 
            Max = 3, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.08
                }
            }
        }, 
        {
            HiveBonusStat = "BeeAttackMultiplier", 
            Op = "Add", 
            CausticOnly = true, 
            Value = {
                Value = {
                    0.02, 
                    0.03
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 3, 
            Chance = {
                Linear = true, 
                Value = {
                    0.001, 
                    0.01
                }
            }
        }
    }
};