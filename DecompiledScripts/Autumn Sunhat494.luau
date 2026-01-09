return {
    Name = "Autumn Sunhat", 
    Description = "A lovely straw hat made from 100% fall-sourced materials.", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 16, 
        Types = {
            "Hasty", 
            "Bumble", 
            "Looker", 
            "Exhausted", 
            "Diamond", 
            "Puppy"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertAdd", 
            Value = {
                60, 
                80
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "ConvertMul", 
            Value = {
                1.15, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherWhiteMul", 
            Value = {
                1.4, 
                1.6
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.08, 
                1.15
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    1
                }
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpace", 
            Op = "Add", 
            Value = {
                40000, 
                60000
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
                Zone = "Sunflower Field"
            }, 
            Op = "Add", 
            Value = {
                0.18, 
                0.24
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Pumpkin Patch"
            }, 
            Op = "Add", 
            Value = {
                0.18, 
                0.24
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Value = {
                0.06, 
                0.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAdd", 
            Max = 20, 
            Value = {
                Value = {
                    4, 
                    6
                }, 
                Resolution = 1, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "ConvertMul", 
            Max = 10, 
            Value = {
                Value = {
                    0.02, 
                    0.04
                }, 
                Resolution = 1, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "GatherWhiteMul", 
            Max = 10, 
            Value = {
                Value = {
                    0.03, 
                    0.05
                }, 
                Resolution = 1, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "AbilityRate", 
            Max = 10, 
            Value = 0.01, 
            Chance = 0.1
        }, 
        {
            HiveBonusStat = "ContainerSpace", 
            Op = "Add", 
            Value = {
                Value = {
                    4000, 
                    8000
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
                    0.2, 
                    0.333
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Pumpkin Patch"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.333
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Sunflower Field"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.333
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 12, 
            Chance = {
                Linear = true, 
                Value = {
                    0.15, 
                    0.25
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Color = "White"
            }, 
            CausticOnly = true, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.03
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }
    }
};