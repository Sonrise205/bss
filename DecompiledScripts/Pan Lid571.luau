return {
    Name = "Pan Lid", 
    Description = "", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 9, 
        Types = {
            "Brave", 
            "Fire", 
            "Bubble", 
            "Music", 
            "Lion", 
            "Cobalt"
        }
    }, 
    Modifiers = {
        {
            Stat = "AttackAdd", 
            Value = {
                4, 
                6
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "AttackMul", 
            Value = {
                1.15, 
                1.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "ConvertAdd", 
            Value = {
                80, 
                100
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.7, 
                0.8
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "PlayerHP", 
            Op = "Add", 
            Value = {
                8, 
                12
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Type = "DamageReduction", 
            Op = "Add", 
            Value = {
                0.01, 
                0.02
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "BaseProductionRate", 
            Op = "Add", 
            Value = {
                0.4, 
                0.6
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "BattleBondMultiplier", 
            Op = "Add", 
            Value = {
                0.1, 
                0.25
            }, 
            Resolution = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "AttackMul", 
            Value = 0.01, 
            Max = 10, 
            Chance = 0.5
        }, 
        {
            BeeStat = "ConvertAdd", 
            Value = {
                Value = {
                    6, 
                    10
                }, 
                Resolution = 1, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Max = 15, 
            Chance = 0.5
        }, 
        {
            BeeStat = "AttackAdd", 
            Value = 1, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.2, 
                    0.3
                }
            }
        }, 
        {
            HiveBonusStat = "PlayerHP", 
            Op = "Add", 
            Max = 5, 
            Value = 1, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.25, 
                    0.5
                }
            }
        }, 
        {
            HiveBonusStat = "BaseProductionRate", 
            Op = "Add", 
            Max = 8, 
            Value = {
                Value = {
                    0.03, 
                    0.05
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.25, 
                    0.5
                }
            }
        }, 
        {
            HiveBonusStat = "BattleBondMultiplier", 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.05, 
                    0.1
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.1
        }, 
        {
            HiveBonusStat = "DamageReduction", 
            Op = "Add", 
            Max = 1, 
            CausticOnly = true, 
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
            HiveBonusStat = "DodgeChance", 
            Op = "Add", 
            Max = 1, 
            Value = 0.01, 
            CausticOnly = true, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }
    }
};