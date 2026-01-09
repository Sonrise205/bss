return {
    Name = "Demon Talisman", 
    Description = "An ornament trying hard to look conventionally evil.", 
    Rarity = "Mythic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 13, 
        Color = "Red", 
        Mutation = true, 
        Types = {
            "Demon"
        }
    }, 
    Modifiers = {
        {
            Stat = "AttackMul", 
            Value = {
                1.5, 
                1.7
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherMul", 
            Value = {
                1.5, 
                1.7
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityPollen", 
            Value = {
                1.5, 
                1.7
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "FlameChance", 
            Value = {
                0.1, 
                0.15
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.5
                }
            }
        }, 
        {
            Stat = "SuperCritChance", 
            Value = {
                0.05, 
                0.1
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.5
                }
            }
        }, 
        {
            Stat = "MovespeedMul", 
            Value = {
                0.6, 
                0.7
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.2, 
                0.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Op = "Add", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Value = {
                Value = {
                    0.07, 
                    0.13
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }
        }, 
        {
            Type = "PollenBonus", 
            Op = "Add", 
            Params = {
                Tag = "Flame"
            }, 
            Value = {
                Value = {
                    0.07, 
                    0.13
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }
        }, 
        {
            Type = "PollenConversion", 
            Op = "Add", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Value = {
                Value = {
                    0.06, 
                    0.09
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
                Tag = "Flame"
            }, 
            Value = {
                Value = {
                    0.06, 
                    0.09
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
                Tag = "Demon Bee"
            }, 
            Value = 0.1, 
            Chance = 1
        }, 
        {
            Type = "MaxBeeEnergy", 
            Op = "Add", 
            Value = {
                Value = {
                    -0.25, 
                    -0.2
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }
        }, 
        {
            Type = "PlayerMovespeed", 
            Op = "Add", 
            Value = -5
        }, 
        {
            Type = "PollenBonus", 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }, 
            Value = 0.5
        }
    }, 
    Upgrades = {
        {
            BeeStat = "AttackMul", 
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
            Max = 5, 
            Chance = 0.33
        }, 
        {
            BeeStat = "GatherMul", 
            Value = {
                Value = {
                    0.04, 
                    0.06
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 15, 
            Chance = 0.166
        }, 
        {
            BeeStat = "AbilityPollen", 
            Value = {
                Value = {
                    0.04, 
                    0.06
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 15, 
            Chance = 0.166
        }, 
        {
            BeeStat = "FlameChance", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 3, 
            Chance = 0.23
        }, 
        {
            BeeStat = "SuperCritChance", 
            Value = 0.02, 
            Max = 10, 
            Chance = 0.1
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Op = "Add", 
            Max = 11, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.4, 
                    0.6
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Flame"
            }, 
            Op = "Add", 
            Max = 11, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.4, 
                    0.6
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Op = "Add", 
            Max = 5, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Params = {
                Tag = "Flame"
            }, 
            Op = "Add", 
            Max = 5, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            HiveBonusStat = "SuperCritPower", 
            Op = "Add", 
            Max = 5, 
            CausticOnly = true, 
            Value = 0.02, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            BeeAbility = "Inferno", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 0.5, 
                Value = {
                    1.25E-4, 
                    0.001
                }
            }
        }
    }
};