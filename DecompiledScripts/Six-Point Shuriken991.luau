return {
    Name = "Six-Point Shuriken", 
    Description = "", 
    Rarity = "Mythic", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 16, 
        Color = "Blue", 
        Gifted = true, 
        Mutation = true, 
        Types = {
            "Ninja"
        }
    }, 
    Modifiers = {
        {
            Stat = "AttackAdd", 
            Value = {
                8, 
                12
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "MovespeedMul", 
            Value = {
                1.15, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "SuperCritChance", 
            Value = {
                0.15, 
                0.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "SuperCritPower", 
            Value = {
                0.75, 
                1.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.5, 
                0.6
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "BeeAttackMultiplier", 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add", 
            Value = {
                0.06, 
                0.08
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Bamboo Field"
            }, 
            Op = "Add", 
            Value = {
                0.1, 
                0.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Type = "CriticalPower", 
            Op = "Add", 
            Value = {
                0.08, 
                0.12
            }, 
            Resolution = 0.01, 
            Chance = {
                0.1, 
                0.3
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "AttackAdd", 
            Value = 1, 
            Max = 5, 
            Chance = 0.25
        }, 
        {
            BeeStat = "MovespeedMul", 
            Value = {
                Value = {
                    0.02, 
                    0.03
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 12, 
            Chance = 0.333
        }, 
        {
            BeeStat = "SuperCritChance", 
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
            Max = 12, 
            Chance = 0.333
        }, 
        {
            BeeStat = "SuperCritPower", 
            Value = {
                Value = {
                    0.07, 
                    0.1
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 12, 
            Chance = 0.333
        }, 
        {
            HiveBonusStat = "BeeAttackMultiplier", 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.15
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Bamboo Field"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            HiveBonusStat = "CriticalPower", 
            Op = "Add", 
            Value = 0.01, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "BeeAttack", 
            Params = {
                Color = "Blue"
            }, 
            CausticOnly = true, 
            Op = "Mul", 
            Value = 0.5, 
            Max = 1, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.01, 
                    0.05
                }
            }
        }, 
        {
            HiveBonusStat = "BeeMovespeedMultiplier", 
            CausticOnly = true, 
            Op = "Add", 
            Value = 0.01, 
            Max = 1, 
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