return {
    Name = "Heroic Helm", 
    Description = "", 
    Rarity = "Mythic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 15, 
        Gifted = true, 
        Mutation = true, 
        Types = {
            "Brave"
        }
    }, 
    Modifiers = {
        {
            Stat = "AttackAdd", 
            Value = {
                40, 
                50
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "ConvertMul", 
            Value = {
                2.6, 
                3.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.6, 
                0.75
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "MovespeedMul", 
            Value = {
                0.6, 
                0.75
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpace", 
            Op = "Add", 
            Value = {
                40000, 
                50000
            }, 
            Resolution = 500
        }, 
        {
            Type = "PlayerHP", 
            Op = "Add", 
            Value = {
                5, 
                7
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Rare Bee"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.1, 
                    0.15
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
            Params = {
                Tag = "Rare Bee"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.08, 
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
            Type = "BeeAttackMultiplier", 
            Params = {
                Tag = "Rare Bee"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.2, 
                    0.3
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
            Type = "PollenBonus", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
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
            Chance = {
                0.1, 
                0.5
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "AttackAdd", 
            Max = 15, 
            Value = {
                Value = {
                    1, 
                    2
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.5
        }, 
        {
            BeeStat = "ConvertMul", 
            Max = 15, 
            Value = {
                Value = {
                    0.05, 
                    0.1
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.5
        }, 
        {
            BeeStat = "MovespeedMul", 
            Max = 5, 
            Value = {
                Value = {
                    0.03, 
                    0.05
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.5
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Rare Bee"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.1, 
                    0.3333
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Params = {
                Tag = "Rare Bee"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.1, 
                    0.3333
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "BeeAttack", 
            Params = {
                Rarity = "Rare"
            }, 
            Op = "Add", 
            Max = 3, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Gifted Bee"
            }, 
            Op = "Add", 
            CausticOnly = true, 
            Max = 3, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.001, 
                    0.05
                }
            }
        }, 
        {
            HiveBonusStat = "BeeAttack", 
            Params = {
                Color = "Colorless"
            }, 
            Op = "Add", 
            CausticOnly = true, 
            Max = 3, 
            Value = 0.5, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.01, 
                    0.05
                }
            }
        }
    }
};