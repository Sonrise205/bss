return {
    Name = "Beekeeper's Medal", 
    Description = "No rookie honeymaker, you.", 
    Rarity = "Mythic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 20, 
        Gifted = true, 
        Rarities = {
            "Common", 
            "Rare", 
            "Epic"
        }
    }, 
    Modifiers = {
        {
            Stat = "AttackMul", 
            Value = {
                1.5, 
                2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "ConvertMul", 
            Value = {
                1.5, 
                2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherMul", 
            Value = {
                1.5, 
                2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.1, 
                1.2
            }, 
            Bias = {
                2, 
                1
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
                Tag = "Gifted Bee"
            }, 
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
            Chance = 1
        }, 
        {
            Type = "BaseProductionRate", 
            Op = "Add", 
            Params = {
                Color = "Red"
            }, 
            Value = {
                Value = {
                    0.05, 
                    0.08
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
            Type = "BaseProductionRate", 
            Op = "Add", 
            Params = {
                Color = "White"
            }, 
            Value = {
                Value = {
                    0.05, 
                    0.08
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
            Type = "BaseProductionRate", 
            Op = "Add", 
            Params = {
                Color = "Blue"
            }, 
            Value = {
                Value = {
                    0.05, 
                    0.08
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
            Type = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Params = {
                Color = "Red"
            }, 
            Value = {
                Value = {
                    0.05, 
                    0.08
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
            Type = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Params = {
                Color = "White"
            }, 
            Value = {
                Value = {
                    0.05, 
                    0.08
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
            Type = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Params = {
                Color = "Blue"
            }, 
            Value = {
                Value = {
                    0.05, 
                    0.08
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = 1
        }
    }, 
    Upgrades = {
        {
            BeeStat = "AttackMul", 
            Value = {
                Value = {
                    0.05, 
                    0.1
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 10, 
            Chance = 0.33333
        }, 
        {
            BeeStat = "ConvertMul", 
            Value = {
                Value = {
                    0.05, 
                    0.1
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 10, 
            Chance = 0.3333
        }, 
        {
            BeeStat = "GatherMul", 
            Value = {
                Value = {
                    0.05, 
                    0.1
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 10, 
            Chance = 0.3333
        }, 
        {
            BeeStat = "AbilityRate", 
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
            Max = 4, 
            Chance = 0.1
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Gifted Bee"
            }, 
            Op = "Add", 
            CausticOnly = true, 
            Max = 5, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            HiveBonusStat = "BaseProductionRate", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.5
                }
            }
        }, 
        {
            HiveBonusStat = "BaseProductionRate", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.5
                }
            }
        }, 
        {
            HiveBonusStat = "BaseProductionRate", 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.5
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.5
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.5
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.5
                }
            }
        }
    }
};