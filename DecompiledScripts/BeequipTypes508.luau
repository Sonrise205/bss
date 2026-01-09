local v0 = {};
v0.__index = v0;
v0.REQ_INVALID_COLOR = 1;
v0.REQ_INVALID_LVL = 2;
v0.REQ_INVALID_BEE_TYPE = 3;
v0.REQ_INVALID_BEE_ABILITIES = 4;
v0.REQ_NOT_GIFTED = 5;
v0.REQ_INVALID_MUTATIONS = 6;
v0.REQ_INVALID_RARITY = 7;
local v1 = {};
v0.Types = v1;
v1.Thimble = {
    Description = "A tiny cup that usually protects our fingers. Bees can wear it as a hat.", 
    Rarity = "Common", 
    EquipLimit = 3, 
    Requirements = {
        Lvl = 3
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
            Stat = "ConvertMul", 
            Value = {
                1.01, 
                1.05
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "BaseProductionRate", 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.1, 
                    1
                }
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAdd", 
            Max = 20, 
            Value = {
                Value = {
                    1, 
                    2
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 1
            }, 
            Chance = 0.75
        }, 
        {
            BeeStat = "ConvertMul", 
            Max = 5, 
            Value = 0.01, 
            Chance = 0.5
        }, 
        {
            HiveBonusStat = "BaseProductionRate", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 9, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            HiveBonusStat = "BaseProductionRate", 
            Op = "Mul", 
            CausticOnly = true, 
            Value = 1.01, 
            Max = 1, 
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
v1.Bandage = {
    Description = "Heals cuts in no time and make a bee look tough.", 
    Rarity = "Common", 
    EquipLimit = 3, 
    Requirements = {
        Lvl = 3
    }, 
    Modifiers = {
        {
            Stat = "GatherAdd", 
            Value = {
                3, 
                6
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                1.05, 
                1.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AttackMul", 
            Value = {
                1.01, 
                1.03
            }, 
            Bias = {
                3, 
                1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {}, 
    Upgrades = {
        {
            BeeStat = "GatherAdd", 
            Max = 10, 
            Value = 1, 
            Chance = 0.5
        }, 
        {
            BeeStat = "EnergyMul", 
            Max = 10, 
            Value = 0.01, 
            Chance = 0.5
        }, 
        {
            HiveBonusStat = "BeeAttackMultiplier", 
            Op = "Mul", 
            CausticOnly = true, 
            Value = 1.01, 
            Max = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    0.001, 
                    0.01
                }
            }
        }, 
        {
            BeeStat = "AttackAdd", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1.Thumbtack = {
    Description = "A small pin used to fasten stuff down or as a makeshift stinger.", 
    Rarity = "Common", 
    EquipLimit = 2, 
    Requirements = {
        Lvl = 6, 
        Color = "Red"
    }, 
    Modifiers = {
        {
            Stat = "GatherAdd", 
            Value = {
                1, 
                3
            }, 
            Bias = {
                3, 
                1
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "CriticalPower", 
            Value = {
                0.05, 
                0.1
            }, 
            Bias = {
                3, 
                1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AttackMul", 
            Value = {
                1.02, 
                1.05
            }, 
            Bias = {
                3, 
                1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AttackAdd", 
            Value = 1, 
            Chance = {
                ScalingPower = 3, 
                Value = {
                    0.002, 
                    0.1
                }
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "BeeAttackMultiplier", 
            Params = {
                Color = "Red"
            }, 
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
            BeeStat = "GatherAdd", 
            Max = 15, 
            Value = {
                Value = {
                    1, 
                    2
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 1
            }, 
            Chance = 0.2
        }, 
        {
            BeeStat = "CriticalPower", 
            Max = 15, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    5, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.4
        }, 
        {
            BeeStat = "AttackMul", 
            Max = 15, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    5, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.4
        }, 
        {
            BeeStat = "AttackAdd", 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.001, 
                    0.01
                }
            }
        }, 
        {
            HiveBonusStat = "BeeAttackMultiplier", 
            Params = {
                Color = "Red"
            }, 
            Max = 3, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    4.0E-4, 
                    0.01
                }
            }
        }, 
        {
            HiveBonusStat = "BeeAttackMultiplier", 
            CausticOnly = true, 
            Max = 3, 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    4.0E-4, 
                    0.01
                }
            }
        }
    }
};
v1["Bottle Cap"] = {
    Description = "The discarded top from a bottle of pop.", 
    Rarity = "Common", 
    EquipLimit = 3, 
    Requirements = {
        Lvl = 4, 
        Rarities = {
            "Common", 
            "Rare"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertAdd", 
            Value = {
                10, 
                20
            }, 
            Bias = {
                3, 
                1
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "CriticalChance", 
            Value = {
                0.01, 
                0.02
            }, 
            Bias = {
                5, 
                1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalPower", 
            Value = {
                0.05, 
                0.1
            }, 
            Bias = {
                2, 
                1
            }, 
            Resolution = 0.01, 
            Chance = 0.01
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAdd", 
            Max = 15, 
            Value = {
                Value = {
                    3, 
                    5
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 1
            }, 
            Chance = 0.5
        }, 
        {
            BeeStat = "CriticalPower", 
            Max = 10, 
            Value = {
                Value = {
                    0.02, 
                    0.05
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.3
        }, 
        {
            BeeStat = "CriticalChance", 
            Max = 5, 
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
            Chance = {
                ScalingPower = 1, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "CriticalPower", 
            Op = "Add", 
            Max = 5, 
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
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.001, 
                    0.01
                }
            }
        }, 
        {
            BeeAbility = "Buzz Bomb", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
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
v1.Paperclip = {
    Description = "A helpful trinket that keeps stacks of paper together without staples, tape, or glue.", 
    Rarity = "Common", 
    EquipLimit = 2, 
    Requirements = {
        Lvl = 7, 
        Rarities = {
            "Rare", 
            "Epic"
        }
    }, 
    Modifiers = {
        {
            Stat = "AbilityRate", 
            Value = {
                1.01, 
                1.03
            }, 
            Bias = {
                4, 
                1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityPollen", 
            Value = {
                1.05, 
                1.15
            }, 
            Bias = {
                4, 
                1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "AbilityTokenLifespan", 
            Op = "Add", 
            Value = {
                0.01, 
                0.03
            }, 
            Bias = {
                5, 
                1
            }, 
            Chance = 1, 
            Resolution = 0.01
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAtHiveMul", 
            Max = 20, 
            Value = {
                0.02, 
                0.03
            }, 
            Chance = 1
        }, 
        {
            BeeStat = "AbilityPollen", 
            Max = 20, 
            Value = {
                0.01, 
                0.02
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.25
                }
            }
        }, 
        {
            BeeStat = "AbilityRate", 
            Max = 3, 
            Value = {
                Value = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Bee Ability"
            }, 
            Op = "Add", 
            Max = 3, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.004, 
                    0.02
                }
            }
        }, 
        {
            HiveBonusStat = "AbilityTokenLifespan", 
            Op = "Add", 
            Max = 3, 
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
                ScalingPower = 1.5, 
                Value = {
                    0.002, 
                    0.01
                }
            }
        }, 
        {
            BeeAbility = "Token Link", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    6.666666666666666E-4, 
                    0.006666666666666667
                }
            }
        }
    }
};
v1.Whistle = {
    Description = "Bees can blow into this to startle everyone around them.", 
    Rarity = "Common", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 8, 
        Types = {
            "Brave", 
            "Commander", 
            "Rascal", 
            "Demo", 
            "Cool", 
            "Rage"
        }
    }, 
    Modifiers = {
        {
            Stat = "MovespeedMul", 
            Value = {
                1.05, 
                1.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalPower", 
            Value = {
                0.15, 
                0.25
            }, 
            Resolution = 0.01, 
            Bias = {
                2, 
                1
            }, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.45, 
                0.55
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    Abilities = {
        {
            Name = "Haste"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "MovespeedMul", 
            Max = 15, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "CriticalPower", 
            Max = 20, 
            Value = {
                Value = {
                    0.02, 
                    0.03
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.66
        }, 
        {
            HiveBonusStat = "PlayerMovespeed", 
            Op = "Mul", 
            Max = 1, 
            Value = 1.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.001, 
                    0.004
                }
            }
        }, 
        {
            HiveBonusStat = "BeeMovespeedMultiplier", 
            Op = "Add", 
            CausticOnly = true, 
            Max = 1, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.002, 
                    0.01
                }
            }
        }, 
        {
            HiveBonusStat = "SuperCritPower", 
            Op = "Add", 
            CausticOnly = true, 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            BeeAbility = "Melody", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    1.0E-4, 
                    0.001
                }
            }
        }
    }
};
v1.Sweatband = {
    Description = "This absorbant strap keeps sweat out of your eyes while looking vaguely patriotic.", 
    Rarity = "Common", 
    EquipLimit = 3, 
    Requirements = {
        Lvl = 5
    }, 
    Modifiers = {
        {
            Stat = "EnergyMul", 
            Value = {
                1.15, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherRedMul", 
            Value = {
                1.15, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.4, 
                    0.6
                }
            }
        }, 
        {
            Stat = "GatherWhiteMul", 
            Value = {
                1.15, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.4, 
                    0.6
                }
            }
        }, 
        {
            Stat = "GatherBlueMul", 
            Value = {
                1.15, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.4, 
                    0.6
                }
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.25
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.25
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.25
                }
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "EnergyMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.03
                }
            }, 
            Chance = 0.5
        }, 
        {
            BeeStat = "GatherRedMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }
            }, 
            Chance = 0.15
        }, 
        {
            BeeStat = "GatherWhiteMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }
            }, 
            Chance = 0.15
        }, 
        {
            BeeStat = "GatherBlueMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }
            }, 
            Chance = 0.15
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    2.0E-4, 
                    0.01
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    1.0E-4, 
                    0.01
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    1.0E-4, 
                    0.01
                }
            }
        }, 
        {
            HiveBonusStat = "MaxBeeEnergy", 
            Op = "Add", 
            Max = 5, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    1.0E-4, 
                    0.02
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            CausticOnly = true, 
            Op = "Add", 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    1.0E-4, 
                    0.001
                }
            }
        }
    }
};
v1["Pink Shades"] = {
    Description = "Flamboyant glasses that protect your eyes while making you look like a rock star.", 
    Rarity = "Common", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 10, 
        Gifted = true, 
        Types = {
            "Basic", 
            "Rad", 
            "Bomber", 
            "Demo", 
            "Honey", 
            "Shy"
        }
    }, 
    Modifiers = {
        {
            Stat = "AbilityPollen", 
            Value = {
                1.15, 
                1.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalPower", 
            Value = {
                0.25, 
                0.5
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalChance", 
            Value = {
                0.2, 
                0.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "SuperCritChance", 
            Value = {
                0.1, 
                0.15
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.25, 
                    0.75
                }
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "CriticalChance", 
            Max = 19, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.55
        }, 
        {
            BeeStat = "SuperCritChance", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.3
        }, 
        {
            BeeStat = "AbilityPollen", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.15
        }, 
        {
            HiveBonusStat = "SuperCritPower", 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.02, 
                    0.03
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.025, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "SuperCritChance", 
            Op = "Add", 
            CausticOnly = true, 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    0.025, 
                    0.1
                }
            }
        }, 
        {
            BeeAbility = "Focus", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.25
                }
            }
        }
    }
};
v1["Charm Bracelet"] = {
    Description = "Bedazzles your bees with a shimmering assortment of symbols that are lucky somehow.", 
    Rarity = "Common", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 12, 
        Rarities = {
            "Legendary"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.15, 
                1.2
            }, 
            Chance = 1
        }, 
        {
            Stat = "CriticalChance", 
            Value = {
                0.1, 
                0.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "MarkDur", 
            Value = {
                1.04, 
                1.08
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.03, 
                1.06
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "Luck", 
            Op = "Add", 
            Value = 0.01, 
            Chance = 1
        }, 
        {
            Type = "HoneyAtHive", 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }, 
        {
            Type = "HoneyFromTokens", 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }, 
        {
            Type = "ConversionAtHive", 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Mushroom Field"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Blue Flower Field"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Sunflower Field"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Dandelion Field"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }
    }, 
    Upgrades = {
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Dandelion Field"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Bias = {
                3, 
                1
            }, 
            Max = 20, 
            Chance = 0.25
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Mushroom Field"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Bias = {
                3, 
                1
            }, 
            Max = 20, 
            Chance = 0.25
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Blue Flower Field"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Max = 20, 
            Chance = 0.25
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
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Bias = {
                3, 
                1
            }, 
            Max = 20, 
            Chance = 0.25
        }, 
        {
            BeeAbility = "Melody", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 2, 
                Value = {
                    0.001, 
                    0.02
                }
            }
        }
    }
};
v1["Bead Lizard"] = {
    Description = "Threaded plastic beads arranged to look like a reptile. Would make a good keychain.", 
    Rarity = "Common", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 9, 
        Rarities = {
            "Common", 
            "Rare"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.2, 
                1.3
            }, 
            Chance = 1
        }, 
        {
            Stat = "FlameChance", 
            Value = {
                0.08, 
                0.12
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "BubbleChance", 
            Value = {
                0.08, 
                0.12
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.02, 
                    0.04
                }, 
                Bias = {
                    3, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "FlameChance", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    3, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "BubbleChance", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    3, 
                    1
                }
            }, 
            Chance = 0.33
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
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Flame"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            BeeAbility = "Token Link", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.33
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Bee Ability"
            }, 
            CausticOnly = true, 
            Op = "Add", 
            Value = 0.01, 
            Max = 5, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.001, 
                    0.05
                }
            }
        }
    }
};
v1["Smiley Sticker"] = {
    Description = "This happy seal of approval is only for the brightest of bees.", 
    Rarity = "Common", 
    EquipLimit = 2, 
    Requirements = {
        Lvl = 7, 
        Gifted = true
    }, 
    Modifiers = {
        {
            Stat = "EnergyMul", 
            Value = {
                1.15, 
                1.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "BombPollen", 
            Value = {
                1.1, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "MarkDur", 
            Value = {
                1.05, 
                1.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "MarkDurationMultiplier", 
            Op = "Add", 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.025, 
                    0.1
                }
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "EnergyMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.03
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "BombPollen", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "MarkDur", 
            Max = 20, 
            Value = 0.01, 
            Chance = 0.33
        }, 
        {
            HiveBonusStat = "MaxBeeEnergy", 
            Op = "Add", 
            Max = 3, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.05
                }
            }
        }, 
        {
            HiveBonusStat = "MarkDurationMultiplier", 
            Op = "Add", 
            Max = 1, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.001, 
                    0.01
                }
            }
        }, 
        {
            BeeAbility = "Blue Bomb", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 0.5, 
                Value = {
                    2.0E-4, 
                    0.002
                }
            }
        }, 
        {
            BeeAbility = "Honey Mark", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 0.5, 
                Value = {
                    2.0E-4, 
                    0.002
                }
            }
        }
    }
};
v1.Kazoo = {
    Description = "A plastic instrument that's kind of like a recorder, but more obnoxious.", 
    Rarity = "Common", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 9, 
        Types = {
            "Brave", 
            "Bumble", 
            "Bubble", 
            "Riley", 
            "Shocked", 
            "Buoyant"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.2, 
                1.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalPower", 
            Value = {
                0.2, 
                0.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.45, 
                0.55
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "CriticalPower", 
            Op = "Add", 
            Value = {
                Value = {
                    0.02, 
                    0.05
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
                    0.05, 
                    0.25
                }
            }
        }
    }, 
    Abilities = {
        {
            Name = "Melody"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.03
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
            BeeStat = "CriticalPower", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.03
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
            HiveBonusStat = "CriticalPower", 
            Op = "Add", 
            Max = 5, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.01, 
                    0.05
                }
            }
        }, 
        {
            HiveBonusStat = "SuperCritPower", 
            Op = "Add", 
            CausticOnly = true, 
            Max = 5, 
            Value = 0.01, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.02, 
                    0.08
                }
            }
        }
    }
};
v1["Camo Bandana"] = {
    Description = "For any bee that wants to be seen looking like it wants to be unseen.", 
    Rarity = "Common", 
    EquipLimit = 3, 
    Requirements = {
        Lvl = 8, 
        AbilityTags = {
            "Bomb"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherMul", 
            Value = {
                1.1, 
                1.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "BuzzBombPollen", 
            Value = {
                1.15, 
                1.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AttackAdd", 
            Value = {
                1, 
                1
            }, 
            Resolution = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.5
                }
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Buzz Bomb"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.02, 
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
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Zone = "Pumpkin Patch"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.04, 
                    0.08
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Zone = "Coconut Field"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.04, 
                    0.08
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.02, 
                    0.04
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "BuzzBombPollen", 
            Max = 20, 
            Value = {
                Value = {
                    0.02, 
                    0.04
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "CriticalPower", 
            Max = 20, 
            Value = {
                Value = {
                    0.02, 
                    0.04
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "SuperCritPower", 
            CausticOnly = true, 
            Max = 20, 
            Value = {
                Value = {
                    0.1, 
                    0.15
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Buzz Bomb"
            }, 
            Op = "Add", 
            Max = 5, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01
            }, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.05, 
                    0.33
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Zone = "Coconut Field"
            }, 
            Op = "Add", 
            Value = 0.01, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Zone = "Pumpkin Patch"
            }, 
            Op = "Add", 
            Max = 5, 
            Value = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "SuperCritPower", 
            Op = "Add", 
            CausticOnly = true, 
            Max = 5, 
            Value = 0.01, 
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
v1["Bang Snap"] = {
    Description = "These are the only explosives suitable for young bees and beekeepers.", 
    Rarity = "Common", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 10, 
        Rarities = {
            "Common", 
            "Rare", 
            "Epic"
        }
    }, 
    Modifiers = {
        {
            Stat = "BombPollen", 
            Value = {
                1.1, 
                1.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalChance", 
            Value = {
                0.01, 
                0.03
            }, 
            Resolution = 0.01, 
            Bias = {
                3, 
                1
            }, 
            Chance = 1
        }
    }, 
    Abilities = {
        {
            NamePool = {
                {
                    "Buzz Bomb", 
                    1
                }, 
                {
                    "Red Bomb", 
                    1
                }, 
                {
                    "Blue Bomb", 
                    1
                }
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "BombPollen", 
            Max = 20, 
            Value = {
                Value = {
                    0.02, 
                    0.04
                }, 
                Resolution = 0.01
            }, 
            Chance = 0.5
        }, 
        {
            BeeStat = "CriticalChance", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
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
                Tag = "Bomb"
            }, 
            Op = "Add", 
            Max = 5, 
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
                ScalingPower = 1.5, 
                Value = {
                    0.005, 
                    0.05
                }
            }
        }, 
        {
            BeeAbilityPool = {
                {
                    "Buzz Bomb+", 
                    1
                }, 
                {
                    "Red Bomb+", 
                    1
                }, 
                {
                    "Blue Bomb+", 
                    1
                }
            }, 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 0.5, 
                Value = {
                    0.001, 
                    0.01
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Params = {
                Tag = "Bomb"
            }, 
            Op = "Add", 
            CausticOnly = true, 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.01, 
                    0.05
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Params = {
                Tag = "Buzz Bomb"
            }, 
            Op = "Add", 
            CausticOnly = true, 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Params = {
                Tag = "Blue Bomb"
            }, 
            Op = "Add", 
            CausticOnly = true, 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenConversion", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Op = "Add", 
            CausticOnly = true, 
            Value = 0.01, 
            Max = 1, 
            Chance = {
                ScalingPower = 1.5, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1.Beret = {
    Description = "Only the blue bees are cool enough to don this comfy cap.", 
    Rarity = "Common", 
    EquipLimit = 2, 
    Requirements = {
        Lvl = 11, 
        Color = "Blue"
    }, 
    Modifiers = {
        {
            Stat = "ConvertAdd", 
            Value = {
                10, 
                20
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "ConvertMul", 
            Value = {
                1.05, 
                1.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityPollen", 
            Value = {
                1.01, 
                1.05
            }, 
            Resolution = 0.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.5
                }
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpace", 
            Op = "Add", 
            Value = {
                10000, 
                20000
            }, 
            Bias = {
                2, 
                1
            }, 
            Resolution = 1000, 
            Chance = 1
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAdd", 
            Max = 20, 
            Value = {
                Value = {
                    1, 
                    2
                }, 
                Resolution = 1, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.5
        }, 
        {
            BeeStat = "ConvertMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01, 
                Bias = {
                    3, 
                    1
                }
            }, 
            Chance = 0.5
        }, 
        {
            HiveBonusStat = "ContainerSpace", 
            Op = "Add", 
            Value = {
                Value = {
                    2000, 
                    3000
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
                    0.25, 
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
            Value = 0.01, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Op = "Add", 
            CausticOnly = true, 
            Value = 0.01, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.001, 
                    0.05
                }
            }
        }, 
        {
            BeeAbility = "Blue Boost", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 0.5, 
                Value = {
                    2.0E-4, 
                    0.002
                }
            }
        }
    }
};
v1.Lei = {
    Description = "Threaded petals to drape around your d\195\169colletage.", 
    Rarity = "Common", 
    EquipLimit = 1, 
    Requirements = {
        Lvl = 14, 
        Types = {
            "Basic", 
            "Looker", 
            "Stubborn", 
            "Hasty", 
            "Exhausted"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherAdd", 
            Value = {
                10, 
                20
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "GatherMul", 
            Value = {
                1.1, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherPollinationChance", 
            Value = {
                0.2, 
                0.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = 1.01, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.5
                }
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Sunflower Field"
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
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Blue Flower Field"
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
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Rose Field"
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
                Linear = true, 
                Value = {
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Coconut Field"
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
                Linear = true, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherAdd", 
            Max = 20, 
            Value = {
                Value = {
                    1, 
                    2
                }, 
                Resolution = 1, 
                Bias = {
                    3, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "GatherMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.01, 
                Bias = {
                    2, 
                    1
                }
            }, 
            Chance = 0.33
        }, 
        {
            BeeStat = "GatherPollinationChance", 
            Max = 20, 
            Value = 0.01, 
            Chance = 0.33
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Sunflower Field"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.02
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Blue Flower Field"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.02
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Rose Field"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.02
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Coconut Field"
            }, 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Resolution = 0.02
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            BeeAbilityPool = {
                {
                    "Blue Boost", 
                    1
                }, 
                {
                    "Red Boost", 
                    1
                }
            }, 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                ScalingPower = 0.5, 
                Value = {
                    0.001, 
                    0.01
                }
            }
        }
    }
};
v1["Elf Cap"] = {
    Description = "A darling cap fitted with a bell to keep the laborer alert.", 
    Rarity = "Common", 
    EquipLimit = 2, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 3
    }, 
    Modifiers = {
        {
            Stat = "ConvertAdd", 
            Value = {
                25, 
                50
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "ConvertAtHiveMul", 
            Value = {
                1.1, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "ConversionAtHive", 
            Op = "Add", 
            Value = {
                0.01, 
                0.03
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
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 1
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "ConvertAtHiveMul", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            HiveBonusStat = "ConversionAtHive", 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "HoneyAtHive", 
            Op = "Add", 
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
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1["Beesmas Top"] = {
    Description = "Younger bees enjoy giving this traditional Beesmas toy a spin.", 
    Rarity = "Common", 
    EquipLimit = 3, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 4, 
        Rarities = {
            "Common", 
            "Rare"
        }
    }, 
    Modifiers = {
        {
            Stat = "CriticalChance", 
            Value = {
                0.05, 
                0.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.05, 
                1.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.75, 
                0.85
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AttackAdd", 
            Value = {
                1, 
                1
            }, 
            Resolution = 1, 
            Chance = 0.1
        }
    }, 
    HiveBonuses = {
        {
            Type = "CriticalPower", 
            Op = "Add", 
            Value = {
                0.02, 
                0.05
            }, 
            Resolution = 0.01
        }
    }, 
    Upgrades = {
        {
            BeeStat = "EnergyMul", 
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
            Max = 15, 
            Chance = 1
        }, 
        {
            BeeStat = "AbilityRate", 
            Max = 10, 
            Value = {
                Value = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.3, 
                    1
                }
            }
        }, 
        {
            BeeStat = "CriticalChance", 
            Max = 10, 
            Value = {
                Value = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.3, 
                    1
                }
            }
        }, 
        {
            HiveBonusStat = "CriticalPower", 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1["Warm Scarf"] = {
    Description = "This winter scarf keeps bees warm in the field.", 
    Rarity = "Rare", 
    EquipLimit = 3, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 5, 
        Types = {
            "Basic", 
            "Rad", 
            "Exhausted", 
            "Frosty", 
            "Shy"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.25, 
                1.35
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                1.25, 
                1.35
            }, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.03
            }
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.03
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertMul", 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "EnergyMul", 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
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
v1["Single Mitten"] = {
    Description = "This winter-themed mitten is missing its partner.", 
    Rarity = "Common", 
    EquipLimit = 3, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 6, 
        Rarities = {
            "Rare", 
            "Epic", 
            "Legendary"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherAdd", 
            Value = {
                5, 
                10
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "BombPollen", 
            Value = {
                1.1, 
                1.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpace", 
            Op = "Add", 
            Resolution = 500, 
            Value = {
                7500, 
                10000
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherAdd", 
            Op = "Add", 
            Value = {
                Value = {
                    1, 
                    2
                }, 
                Bias = {
                    5, 
                    1
                }, 
                Resolution = 1
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "BombPollen", 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.03
                }, 
                Bias = {
                    5, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            HiveBonusStat = "ContainerSpace", 
            Op = "Add", 
            Value = {
                Value = {
                    100, 
                    500
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 50
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.25, 
                    1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Color = "Red"
            }, 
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
            Max = 3, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1.Poinsettia = {
    Description = "A gorgeous red flower so vibrant it is reserved for a special time of the year.", 
    Rarity = "Rare", 
    EquipLimit = 2, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 6, 
        AbilityTags = {
            "Boost"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherRedMul", 
            Value = {
                1.1, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherPollinationChance", 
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
            Type = "PollenBonus", 
            Params = {
                Tag = "Bee Gather"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.01
            }, 
            Chance = {
                0.2, 
                0.5
            }, 
            Resolution = 0.01
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherRedMul", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "GatherPollinationChance", 
            Value = {
                Value = 0.01
            }, 
            Max = 20, 
            Chance = {
                Linear = true, 
                Value = {
                    0.25, 
                    0.75
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Bee Gather"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.03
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
                    0.1, 
                    0.35
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.02, 
                    0.05
                }, 
                Resolution = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1["Electric Candle"] = {
    Description = "A battery powered candle that produces an acceptible flicker.", 
    Rarity = "Epic", 
    EquipLimit = 3, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 6, 
        Color = "Red"
    }, 
    Modifiers = {
        {
            Stat = "GatherRedMul", 
            Value = {
                1.05, 
                1.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "FlamePollen", 
            Value = {
                1.05, 
                1.1
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "FlameChance", 
            Value = {
                0.01, 
                0.05
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                1.05, 
                1.1
            }, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Flame"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.01
            }, 
            Chance = {
                0.01, 
                0.05
            }, 
            Resolution = 0.01
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherRedMul", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "FlamePollen", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "FlameChance", 
            Value = {
                Value = 0.01
            }, 
            Max = 20, 
            Chance = {
                Linear = true, 
                Value = {
                    0.1, 
                    0.5
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Flame"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.05
                }
            }
        }
    }
};
v1["Toy Drum"] = {
    Description = "A small percussion instrument that keeps you in step.", 
    Rarity = "Epic", 
    EquipLimit = 2, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 7, 
        Types = {
            "Brave", 
            "Demo", 
            "Bucko", 
            "Riley"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherAdd", 
            Value = {
                10, 
                20
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "AttackMul", 
            Value = {
                1.01, 
                1.05
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.8, 
                0.9
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalChance", 
            Value = {
                0.01, 
                0.01
            }, 
            Chance = {
                0.05, 
                0.9
            }
        }
    }, 
    Abilities = {
        {
            Name = "Haste"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherAdd", 
            Value = {
                Value = {
                    1, 
                    2
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 1
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "AttackMul", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.5, 
                    0.75
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Bee Ability"
            }, 
            Op = "Add", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1["Peppermint Antennas"] = {
    Description = "These grant a soothing cooling sensation to the bee who wears them.", 
    Rarity = "Common", 
    EquipLimit = 3, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 7
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.02, 
                1.04
            }, 
            Chance = 1
        }, 
        {
            Stat = "GatherMul", 
            Value = {
                1.02, 
                1.04
            }, 
            Chance = 1
        }, 
        {
            Stat = "MovespeedMul", 
            Value = 1.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityPollen", 
            Value = 1.01, 
            Chance = {
                0.2, 
                0.6
            }
        }, 
        {
            Stat = "AbilityRate", 
            Value = 1.01, 
            Chance = {
                0.2, 
                0.6
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertMul", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "GatherMul", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "AbilityPollen", 
            Value = {
                Value = 0.01
            }, 
            Max = 5, 
            Chance = {
                0.01, 
                0.1
            }
        }, 
        {
            BeeStat = "AbilityRate", 
            Value = {
                Value = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "BeeAbilityRate", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 1, 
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
v1["Paper Angel"] = {
    Description = "Designs for this folded paper doll came to you in a dream.", 
    Rarity = "Common", 
    EquipLimit = 2, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 8, 
        Types = {
            "Bomber", 
            "Rascal", 
            "Shy", 
            "Photon"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherWhiteMul", 
            Value = {
                1.1, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityPollen", 
            Value = {
                1.01, 
                1.03
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    Abilities = {
        {
            Name = "Token Link"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherWhiteMul", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "AbilityPollen", 
            Value = {
                Value = 0.01, 
                Bias = {
                    4, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "AbilityTokenLifespan", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.05
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Bee Ability"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 3, 
            Chance = {
                Linear = true, 
                Value = {
                    0.005, 
                    0.05
                }
            }
        }
    }
};
v1.Pinecone = {
    Description = "A seed-producing organ produced by Conifer trees.", 
    Rarity = "Epic", 
    EquipLimit = 2, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 9, 
        Types = {
            "Bumble", 
            "Stubborn", 
            "Bucko", 
            "Frosty", 
            "Carpenter", 
            "Bear"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.2, 
                1.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.01, 
                1.01
            }, 
            Resolution = 0.01, 
            Chance = {
                0.1, 
                0.25
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Zone = "Pine Tree Forest"
            }, 
            Op = "Add", 
            Value = {
                0.08, 
                0.15
            }, 
            Resolution = 0.01
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Pine Tree Forest"
            }, 
            Op = "Add", 
            Value = {
                0.05, 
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
                    0.01, 
                    0.02
                }, 
                Bias = {
                    1, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "AbilityRate", 
            Value = {
                Value = 0.01
            }, 
            Max = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Params = {
                Zone = "Pine Tree Forest"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Pine Tree Forest"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.03, 
                    0.1
                }
            }
        }
    }
};
v1["Horn Ornament"] = {
    DisplayName = "Toy Horn", 
    Description = "This tiny brass instrument can be heard from miles away.", 
    Rarity = "Rare", 
    EquipLimit = 2, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 9, 
        Types = {
            "Brave", 
            "Rage", 
            "Lion", 
            "Cobalt", 
            "Crimson"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertAdd", 
            Value = {
                30, 
                60
            }, 
            Chance = 1
        }, 
        {
            Stat = "AbilityPollen", 
            Value = {
                1.01, 
                1.05
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "EnergyMul", 
            Value = {
                0.8, 
                0.9
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.01, 
                1.01
            }, 
            Chance = {
                0.05, 
                0.9
            }
        }
    }, 
    Abilities = {
        {
            Name = "Melody"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAdd", 
            Value = {
                Value = {
                    3, 
                    6
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 1
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "AbilityPollen", 
            Value = {
                Value = 0.01
            }, 
            Max = 20, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.25
                }
            }
        }, 
        {
            BeeStat = "AbilityRate", 
            Value = {
                Value = 0.01
            }, 
            Max = 3, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "BaseProductionRate", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 20, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Bee Ability"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.05
                }
            }
        }
    }
};
v1["Beesmas Tree Hat"] = {
    Description = "A party hat that's been painted to look like a Beesmas Tree.", 
    Rarity = "Epic", 
    EquipLimit = 3, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 10, 
        Mutation = true
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.1, 
                1.2
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalChance", 
            Value = {
                0.02, 
                0.05
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityPollen", 
            Value = {
                1.02, 
                1.05
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.01, 
                1.01
            }, 
            Resolution = 0.01, 
            Chance = {
                0.05, 
                0.5
            }
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpace", 
            Op = "Add", 
            Resolution = 5000, 
            Value = {
                10000, 
                25000
            }
        }, 
        {
            Type = "ConversionAtHive", 
            Op = "Add", 
            Value = {
                0.03, 
                0.05
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertMul", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "CriticalChance", 
            Max = 5, 
            Value = {
                Value = 0.01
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
            BeeStat = "AbilityPollen", 
            Max = 5, 
            Value = {
                Value = 0.01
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
            BeeStat = "AbilityRate", 
            Max = 1, 
            Value = {
                Value = 0.01, 
                Resolution = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ConversionAtHive", 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpace", 
            Op = "Add", 
            Max = 10, 
            Value = {
                Value = {
                    250, 
                    1000
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 250
            }, 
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
v1["Bubble Light"] = {
    Description = "The incandescent light bulb in this ornament brings methylene chloride to a magical boil.", 
    Rarity = "Epic", 
    EquipLimit = 3, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 8, 
        Mutation = "Energy"
    }, 
    Modifiers = {
        {
            Stat = "ConvertAdd", 
            Value = {
                30, 
                50
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "MovespeedAdd", 
            Value = {
                3, 
                5
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "BubblePollen", 
            Value = {
                1.15, 
                1.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "MarkDur", 
            Value = {
                1.05, 
                1.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bubble"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.01
            }, 
            Chance = {
                0.01, 
                0.1
            }, 
            Resolution = 0.01
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAdd", 
            Value = {
                Value = {
                    2, 
                    6
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 1
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "MovespeedAdd", 
            Value = {
                Value = 1
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }, 
        {
            BeeStat = "BubblePollen", 
            Value = {
                Value = {
                    0.01, 
                    0.03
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
                    0.1, 
                    0.25
                }
            }
        }, 
        {
            BeeStat = "MarkDur", 
            Value = {
                Value = 0.01
            }, 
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
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Bubble"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "BeeMovespeedMultiplier", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 1, 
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
v1.Icicles = {
    Description = "Incredibly cold and incredibly sharp.", 
    Rarity = "Epic", 
    EquipLimit = 2, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 10, 
        Color = "Blue", 
        AbilityTags = {
            "Blue Bomb"
        }
    }, 
    Modifiers = {
        {
            Stat = "AttackMul", 
            Value = {
                1.03, 
                1.05
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "BlueBombPollen", 
            Value = {
                1.2, 
                1.3
            }, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Params = {
                Zone = "Cactus Field"
            }, 
            Value = {
                0.05, 
                0.1
            }, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Blue Bomb"
            }, 
            Value = {
                0.03, 
                0.05
            }, 
            Op = "Add"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "AttackMul", 
            Value = {
                Value = {
                    0.01, 
                    0.02
                }, 
                Bias = {
                    5, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "BlueBombPollen", 
            Value = {
                Value = {
                    0.02, 
                    0.04
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 0.01
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Zone = "Cactus Field"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Params = {
                Tag = "Blue Bomb"
            }, 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.02, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "MonsterCooldownReduction", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 5, 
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
v1.Snowglobe = {
    Description = "Keep a little ball of winter wonder with you all year long.", 
    Rarity = "Epic", 
    EquipLimit = 2, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 7, 
        Types = {
            "Basic", 
            "Bumble", 
            "Cool", 
            "Bucko", 
            "Frosty", 
            "Windy"
        }
    }, 
    Modifiers = {
        {
            Stat = "BombPollen", 
            Value = {
                1.3, 
                1.5
            }, 
            Chance = 1
        }
    }, 
    Abilities = {
        {
            Name = "Snowglobe Shake"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "BombPollen", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "AbilityRate", 
            Value = {
                Value = 0.01
            }, 
            Max = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "BombPollen", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1["Snow Tiara"] = {
    Description = "A beautiful crown perfect for occasions where you build snowbears with your sister.", 
    Rarity = "Epic", 
    EquipLimit = 1, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 12, 
        Gifted = true, 
        Types = {
            "Cool", 
            "Stubborn", 
            "Shocked", 
            "Frosty", 
            "Diamond", 
            "Windy"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.1, 
                1.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "ConvertAtHiveMul", 
            Value = {
                1.1, 
                1.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherBlueMul", 
            Value = {
                1.1, 
                1.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "GatherWhiteMul", 
            Value = {
                1.1, 
                1.25
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "CriticalChance", 
            Value = 0.01, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add", 
            Value = {
                0.02, 
                0.05
            }
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Value = {
                0.02, 
                0.05
            }
        }, 
        {
            Type = "HoneyFromTokens", 
            Op = "Add", 
            Value = {
                0.02, 
                0.05
            }
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertAtHiveMul", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "GatherBlueMul", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "GatherWhiteMul", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "ConvertMul", 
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
            Max = 20, 
            Chance = {
                Linear = true, 
                Value = {
                    0.3, 
                    0.6
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Params = {
                Color = "Blue"
            }, 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Params = {
                Color = "White"
            }, 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }
    }
};
v1["Lump Of Coal"] = {
    Description = "Naughty bees are forced to carry this burdensome load.", 
    Rarity = "Legendary", 
    EquipLimit = 3, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 13
    }, 
    Modifiers = {
        {
            Stat = "EnergyMul", 
            Value = {
                0.2, 
                0.3
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "MovespeedMul", 
            Value = {
                0.5, 
                0.6
            }, 
            Chance = 1
        }
    }, 
    HiveBonuses = {
        {
            Type = "PollenBonus", 
            Op = "Add", 
            Value = {
                0.01, 
                0.01
            }, 
            Chance = 0.05
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Color = "White"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.02
            }, 
            Chance = 0.1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.02
            }, 
            Chance = 0.1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.02
            }, 
            Chance = 0.1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bomb"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.03
            }, 
            Chance = 1
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Buzz Bomb"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.03
            }, 
            Chance = 0.15
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.03
            }, 
            Chance = 0.15
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Blue Bomb"
            }, 
            Op = "Add", 
            Value = {
                0.01, 
                0.03
            }, 
            Chance = 0.15
        }
    }, 
    Upgrades = {
        {
            BeeStat = "BombPollen", 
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
            Max = 20, 
            Chance = 1
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Op = "Add", 
            Params = {
                Tag = "Bomb"
            }, 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Op = "Add", 
            Params = {
                Tag = "Buzz Bomb"
            }, 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Op = "Add", 
            Params = {
                Tag = "Red Bomb"
            }, 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }, 
        {
            HiveBonusStat = "PollenBonus", 
            Op = "Add", 
            Params = {
                Tag = "Blue Bomb"
            }, 
            Value = {
                Value = 0.01
            }, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.2
                }
            }
        }
    }
};
v1["Festive Wreath"] = {
    Description = "This ornate wreath was specially made to suit Festive Bee's tastes.", 
    Rarity = "Legendary", 
    EquipLimit = 1, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 10, 
        Color = "Red", 
        Types = {
            "Festive"
        }
    }, 
    Modifiers = {
        {
            Stat = "GatherAdd", 
            Value = {
                5, 
                15
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "ConvertAdd", 
            Value = {
                15, 
                30
            }, 
            Resolution = 1, 
            Chance = 1
        }, 
        {
            Stat = "RedBombPollen", 
            Value = {
                1.2, 
                1.4
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "MarkDur", 
            Value = {
                1.02, 
                1.08
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityRate", 
            Value = {
                1.01, 
                1.01
            }, 
            Resolution = 0.01, 
            Chance = 0.1
        }
    }, 
    HiveBonuses = {
        {
            Type = "ContainerSpace", 
            Op = "Add", 
            Resolution = 1000, 
            Value = {
                10000, 
                15000
            }
        }
    }, 
    Abilities = {
        {
            Name = "Festive Mark"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "GatherAdd", 
            Value = {
                Value = {
                    1, 
                    2
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 1
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "ConvertAdd", 
            Value = {
                Value = {
                    2, 
                    4
                }, 
                Bias = {
                    3, 
                    1
                }, 
                Resolution = 1
            }, 
            Max = 20, 
            Chance = 1
        }, 
        {
            BeeStat = "MarkDur", 
            Value = {
                Value = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "ContainerSpace", 
            Op = "Add", 
            Value = {
                Value = {
                    1000, 
                    5000
                }, 
                Bias = {
                    2, 
                    1
                }, 
                Resolution = 500
            }, 
            Max = 20, 
            Chance = {
                Linear = true, 
                Value = {
                    0.01, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "TicketChance", 
            Op = "Add", 
            Value = {
                Value = 0.01
            }, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    1.0E-4, 
                    5.0E-4
                }
            }
        }, 
        {
            HiveBonusStat = "BaseProductionRate", 
            CausticOnly = true, 
            Params = {
                Color = "Red"
            }, 
            Op = "Add", 
            Value = 0.02, 
            Max = 5, 
            Chance = {
                Linear = true, 
                Value = {
                    0.04, 
                    0.15
                }
            }
        }, 
        {
            HiveBonusStat = "HoneyAtHive", 
            CausticOnly = true, 
            Op = "Add", 
            Value = 0.01, 
            Max = 10, 
            Chance = {
                Linear = true, 
                Value = {
                    0.08, 
                    0.3
                }
            }
        }
    }, 
    ModelAdd = function(v2) --[[ Line: 4694 ]] --[[ Name: ModelAdd ]]
        require(script.FestiveWreath).AddParts(v2);
    end
};
v1["Reindeer Antlers"] = {
    Description = "These magic antlers and glowing-red nose help Puppy Bee guide you through darkness!", 
    Rarity = "Legendary", 
    EquipLimit = 1, 
    Beesmas = true, 
    OldRNG = true, 
    Requirements = {
        Lvl = 8, 
        Types = {
            "Puppy"
        }
    }, 
    Modifiers = {
        {
            Stat = "ConvertMul", 
            Value = {
                1.1, 
                1.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }, 
        {
            Stat = "AbilityPollen", 
            Value = {
                1.1, 
                1.15
            }, 
            Resolution = 0.01, 
            Chance = 1
        }
    }, 
    Abilities = {
        {
            Name = "Focus"
        }, 
        {
            Name = "Reindeer Fetch"
        }
    }, 
    Upgrades = {
        {
            BeeStat = "ConvertMul", 
            Max = 20, 
            Value = {
                Value = {
                    0.02, 
                    0.04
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
            BeeStat = "AbilityPollen", 
            Max = 20, 
            Value = {
                Value = {
                    0.02, 
                    0.04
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
            HiveBonusStat = "ContainerSpaceMultiplier", 
            Op = "Add", 
            Max = 10, 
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
            Chance = {
                Linear = true, 
                Value = {
                    0.05, 
                    0.1
                }
            }
        }, 
        {
            HiveBonusStat = "TreatBondMultiplier", 
            Op = "Add", 
            Max = 3, 
            Value = {
                Value = 0.01
            }, 
            Chance = {
                Linear = true, 
                Value = {
                    1.0E-4, 
                    5.0E-4
                }
            }
        }, 
        {
            BeeAbility = "Baby Love", 
            CausticOnly = true, 
            Max = 1, 
            Value = 1, 
            Chance = {
                Linear = true, 
                Value = {
                    1.6666666666666666E-4, 
                    5.0E-4
                }
            }
        }
    }, 
    ModelAdd = function(v3) --[[ Line: 4822 ]] --[[ Name: ModelAdd ]]
        require(script.ReindeerPuppy).AddParts(v3);
    end
};
for _, v5 in ipairs(script.BeequipTypeDefs:GetChildren()) do
    local v6 = require(v5);
    if not v6.Unready then
        v1[v6.Name or v5.Name] = v6;
    end;
end;
local l_Icons_0 = script.Icons;
for v8, v9 in pairs(v1) do
    v9.Name = v8;
    if not v9.DisplayName then
        v9.DisplayName = v8;
    end;
    local function v10(v11) --[[ Line: 4868 ]] --[[ Name: validateValue ]]
        -- upvalues: v10 (copy)
        if not v11 then
            return false, "nil value";
        elseif type(v11) == "number" then
            return true;
        else
            local v12 = true;
            if v11.Value then
                v12 = v10(v11.Value);
            elseif not v11[1] then
                return false, "No value min";
            elseif not v11[2] then
                return false, "No value max";
            else
                local v13 = math.abs(v11[2] - v11[1]);
                if v13 ~= 0 then
                    local l_Resolution_0 = v11.Resolution;
                    if l_Resolution_0 and v13 < l_Resolution_0 then
                        return false, "Invalid resolution";
                    end;
                end;
            end;
            if v11.Bias then
                if not v11.Bias[1] then
                    return false, "Invalid bias min";
                elseif not v11.Bias[2] then
                    return false, "Invalid bias max";
                elseif v11.Bias[2] > v11.Bias[1] then
                    return false, "Bias min is greater than bias max";
                end;
            end;
            return v12;
        end;
    end;
    local v15 = require(game.ReplicatedStorage.BeeStats.BeeStatMods).GetTypes();
    if v9.Modifiers then
        for _, v17 in ipairs(v9.Modifiers) do
            if not v17.Stat then
                warn("Beequip " .. v8 .. " has invalid modifier with no stat");
            end;
            if not v15[v17.Stat] then
                warn("Beequip " .. v8 .. " has invalid modifier types " .. tostring(v17.Stat));
            end;
            local l_Value_0 = v17.Value;
            if not l_Value_0 then
                warn("Beequip " .. v8 .. " : modifier " .. tostring(v17.Stat) .. " has no value");
            end;
            if type(l_Value_0) == "table" then
                if l_Value_0.Value then
                    l_Value_0 = l_Value_0.Value;
                end;
                if l_Value_0[1] and l_Value_0[2] then
                    local v19 = math.abs(l_Value_0[2] - l_Value_0[1]);
                    if v19 ~= 0 then
                        local l_Resolution_1 = v17.Resolution;
                        if l_Resolution_1 and v19 < l_Resolution_1 then
                            warn("Beequip " .. v8 .. " : modifier " .. tostring(v17.Stat) .. " has invalid value resolution " .. tostring(l_Resolution_1));
                        end;
                    end;
                end;
            end;
        end;
    end;
    if v9.Upgrades then
        for _, v22 in ipairs(v9.Upgrades) do
            local v23, v24 = v10(v22.Chance);
            if not v23 then
                warn("Beequip " .. v8 .. " upgrade has invalid chance: " .. tostring(v24));
                print(v22);
            end;
            if v22.BeeStat then
                if not v15[v22.BeeStat] then
                    warn("Beequip " .. v8 .. " has invalid BeeStat upgrade of type  " .. tostring(v22.BeeStat));
                end;
                local v25, v26 = v10(v22.Value);
                if not v25 then
                    warn("Beequip " .. v8 .. " BeeStat upgrade of type  " .. tostring(v22.BeeStat) .. " has invalid value: " .. tostring(v26));
                end;
            elseif v22.HiveBonusStat then
                local l_HiveBonusStat_0 = v22.HiveBonusStat;
                local _ = game.ReplicatedStorage.StatModifiers:FindFirstChild(l_HiveBonusStat_0);
                if not l_HiveBonusStat_0 then
                    warn("Beequip " .. v8 .. " has invalid HiveBonusStat upgrade " .. tostring(l_HiveBonusStat_0));
                end;
                local l_Op_0 = v22.Op;
                if not l_Op_0 or l_Op_0 ~= "Add" and l_Op_0 ~= "Mul" and l_Op_0 ~= "Set" then
                    warn("Beequip " .. v8 .. " has invalid HiveBonusStat upgrade " .. tostring(l_HiveBonusStat_0) .. " operator " .. tostring(l_Op_0));
                end;
                local v30, v31 = v10(v22.Value);
                if not v30 then
                    warn("Beequip " .. v8 .. " HiveBonusStat upgrade of type  " .. tostring(l_HiveBonusStat_0) .. " has invalid value: " .. tostring(v31));
                end;
            elseif not v22.BeeAbility and not v22.BeeAbilityPool then
                warn("Beequip " .. v8 .. " upgrade has not been assigned a valid category");
            else
                local v32 = {};
                if v22.BeeAbility then
                    table.insert(v32, {
                        v22.BeeAbility, 
                        1
                    });
                end;
                if v22.BeeAbilityPool then
                    for _, v34 in ipairs(v22.BeeAbilityPool) do
                        table.insert(v32, v34);
                    end;
                end;
                local v35 = require(game.ReplicatedStorage.BeeAbilityDefs)();
                for _, v37 in ipairs(v32) do
                    local v38 = v37[1];
                    if not v35[v38] then
                        warn("Beequip " .. v8 .. " has upgrade with invalid ability " .. tostring(v38));
                    end;
                end;
                local v39, v40 = v10(v22.Value);
                if not v39 then
                    warn("Beequip " .. v8 .. " BeeAbility upgrade has invalid value: " .. tostring(v40));
                end;
            end;
        end;
    end;
    if not v9.Icon then
        v10 = l_Icons_0:FindFirstChild(v9.DisplayName);
        if v10 then
            v9.Icon = v10.Texture;
        else
            v9.Icon = "rbxassetid://2594434716";
        end;
    end;
    setmetatable(v9, v0);
    v10 = v9.Requirements;
    if v10 then
        if v10.Type then
            if not v10.Types then
                v10.Types = {
                    v10.Type
                };
            else
                table.insert(v10.Types, v10.Type);
            end;
        end;
        if v10.AbilityTag then
            if not v10.AbilityTags then
                v10.AbilityTags = {
                    v10.AbilityTag
                };
            else
                table.insert(v10.AbilityTags, v10.AbilityTag);
            end;
        end;
        if v10.Rarity then
            if not v10.Rarities then
                v10.Rarities = {
                    v10.Rarity
                };
            else
                table.insert(v10.Rarities, v10.Rarity);
            end;
        end;
    end;
end;
v0.Get = function(v41) --[[ Line: 5201 ]] --[[ Name: Get ]]
    -- upvalues: v1 (copy)
    return v1[v41];
end;
v0.GetTypes = function() --[[ Line: 5206 ]] --[[ Name: GetTypes ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.Exists = function(v42) --[[ Line: 5210 ]] --[[ Name: Exists ]]
    -- upvalues: v0 (copy)
    return v0.Get(v42) ~= nil;
end;
v0.GetEligableBeeTypes = function(v43) --[[ Line: 5215 ]] --[[ Name: GetEligableBeeTypes ]]
    if not v43.Requirements then
        return nil;
    else
        local v44 = {};
        local l_Requirements_0 = v43.Requirements;
        if l_Requirements_0.Type then
            table.insert(v44, l_Requirements_0.Type);
        end;
        if l_Requirements_0.Types then
            for _, v47 in ipairs(l_Requirements_0.Types) do
                table.insert(v44, v47);
            end;
        end;
        if #v44 <= 0 then
            return nil;
        else
            return v44;
        end;
    end;
end;
v0._CheckReqs = function(v48, v49) --[[ Line: 5246 ]] --[[ Name: _CheckReqs ]]
    -- upvalues: v0 (copy)
    if not v49 then
        return false;
    elseif not v48 then
        return true;
    else
        local v50 = require(game.ReplicatedStorage.BeeTypes);
        local v51 = v50:Get(v49.Type);
        if not v51 then
            return false, 55;
        elseif v48.Lvl and v49.Lvl < v48.Lvl then
            return false;
        else
            if v48.Color then
                if v48.Color == "None" then
                    if v51.ColorType ~= nil then
                        return false, v0.REQ_INVALID_COLOR;
                    end;
                elseif v51.ColorType ~= v48.Color then
                    return false, v0.REQ_INVALID_COLOR;
                end;
            end;
            if v48.Rarities then
                local l_Rarity_0 = v51.Rarity;
                local v53 = false;
                for _, v55 in ipairs(v48.Rarities) do
                    if v55 == l_Rarity_0 then
                        v53 = true;
                        break;
                    end;
                end;
                if not v53 then
                    return false, v0.REQ_INVALID_RARITY;
                end;
            end;
            local l_Types_0 = v48.Types;
            if l_Types_0 then
                local v57 = false;
                for _, v59 in ipairs(l_Types_0) do
                    if v59 == v49.Type then
                        v57 = true;
                        break;
                    end;
                end;
                if not v57 then
                    return false, v0.REQ_INVALID_BEE_TYPE;
                end;
            end;
            local l_AbilityTags_0 = v48.AbilityTags;
            if l_AbilityTags_0 then
                local _ = require(game.ReplicatedStorage.BeeAbilityDefs);
                local v62 = v50.GetAbilityNames(v49.Type);
                local v63 = require(game.ReplicatedStorage.BeeAbilityDefs)();
                local v64 = false;
                for _, v66 in ipairs(v62) do
                    local v67 = v63[v66];
                    for _, v69 in ipairs(l_AbilityTags_0) do
                        if v66 == v69 then
                            v64 = true;
                            break;
                        elseif v67.Collectible and typeof(v67.Collectible) ~= "function" then
                            local l_Tags_0 = v67.Collectible.Tags;
                            if l_Tags_0 then
                                for _, v72 in ipairs(l_Tags_0) do
                                    if v72 == v69 then
                                        v64 = true;
                                        break;
                                    end;
                                end;
                                if v64 == true then
                                    break;
                                end;
                            end;
                        end;
                    end;
                    if v64 == true then
                        break;
                    end;
                end;
                if not v64 then
                    return false, v0.REQ_INVALID_BEE_ABILITIES;
                end;
            end;
            if v48.Gifted and not require(game.ReplicatedStorage.BeeStats).HasTrait(v49, "Gifted") then
                return false, v0.REQ_NOT_GIFTED;
            else
                if v48.Mutation then
                    if not v49.Mutas then
                        return false, v0.REQ_INVALID_MUTATIONS;
                    else
                        local l_Mutation_0 = v48.Mutation;
                        local v74 = typeof(l_Mutation_0);
                        if v74 == "boolean" then
                            local v75 = false;
                            for _, _ in pairs(v49.Mutas) do
                                v75 = true;
                                break;
                            end;
                            if not v75 then
                                return false, v0.REQ_INVALID_MUTATIONS;
                            end;
                        else
                            local v78 = nil;
                            v78 = if v74 == "string" then {
                                l_Mutation_0
                            } else l_Mutation_0;
                            for _, v80 in ipairs(v78) do
                                if not v49.Mutas[v80] then
                                    return false, v0.REQ_INVALID_MUTATIONS;
                                end;
                            end;
                        end;
                    end;
                end;
                if v48.MutationGroup then
                    if not v49.Mutas then
                        return false, v0.REQ_INVALID_MUTATIONS;
                    else
                        local v81 = require(game.ReplicatedStorage.BeeStats.BeeMutations).GetMutationTypes();
                        local v82 = false;
                        for v83, _ in pairs(v49.Mutas) do
                            if v81[v83].Group == v48.MutationGroup then
                                v82 = true;
                                break;
                            end;
                        end;
                        if not v82 then
                            return false, v0.REQ_INVALID_MUTATIONS;
                        end;
                    end;
                end;
                return true;
            end;
        end;
    end;
end;
v0.CheckReqs = function(v85, v86) --[[ Line: 5501 ]] --[[ Name: CheckReqs ]]
    -- upvalues: v0 (copy)
    return v0._CheckReqs(v85.Requirements, v86);
end;
v0.GetAbilitiesForBee = function(v87, v88) --[[ Line: 5510 ]] --[[ Name: GetAbilitiesForBee ]]
    -- upvalues: v0 (copy)
    local l_Abilities_0 = v87.Abilities;
    if not l_Abilities_0 then
        return nil;
    else
        local v90 = {};
        for _, v92 in ipairs(l_Abilities_0) do
            if not v92.NamePool then
                local v93 = true;
                if v92.Reqs and not v0._CheckReqs(v92.Reqs, v88) then
                    v93 = false;
                end;
                if v93 then
                    table.insert(v90, {
                        v92.Name, 
                        false
                    });
                end;
            end;
        end;
        if #v90 <= 0 then
            return nil;
        else
            return v90;
        end;
    end;
end;
return v0;