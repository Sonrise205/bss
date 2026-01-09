local v0 = {
    Haste = {
        Dur = 20, 
        Stack = "Combo", 
        MaxCombo = 10, 
        SoundId = "rbxassetid://151414336", 
        SoundPlaybackSpeed = 0.75, 
        StacksTracked = true, 
        Color = Color3.fromRGB(240, 240, 240), 
        SparkleColor = Color3.fromRGB(248, 249, 10), 
        Icon = "http://www.roblox.com/asset/?id=65867881", 
        Mods = {
            {
                Type = "PlayerMovespeed", 
                Value = 1.1, 
                Op = "Mul"
            }
        }
    }, 
    ["Proxy Bonus"] = {
        Dur = 20, 
        Stack = "Combo", 
        MaxCombo = 10, 
        SoundId = "rbxassetid://151414336", 
        SoundPlaybackSpeed = 0.75, 
        Color = Color3.fromRGB(112, 112, 112), 
        NoSparkles = true, 
        Icon = "http://www.roblox.com/asset/?id=65867881", 
        Mods = {
            {
                Type = "DodgeChance", 
                Value = 0.02, 
                Op = "Add"
            }
        }
    }, 
    ["APM Bonus"] = {
        Dur = 20, 
        Stack = "Combo", 
        MaxCombo = 10, 
        SoundId = "rbxassetid://151414336", 
        SoundPlaybackSpeed = 0.75, 
        Color = Color3.fromRGB(112, 112, 112), 
        Transient = true, 
        NoSparkles = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Tool"
                }, 
                Value = 1.03, 
                Op = "Mul"
            }, 
            {
                Type = "CollectorSpeed", 
                Value = 1.03, 
                Op = "Mul"
            }
        }
    }, 
    ["Haste+"] = {
        Dur = 60, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://151414336", 
        SoundPlaybackSpeed = 0.75, 
        Color = Color3.fromRGB(237, 219, 76), 
        Icon = "http://www.roblox.com/asset/?id=65867881", 
        Mods = {
            {
                Type = "PlayerMovespeed", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Splinter Trap"] = {
        Dur = nil, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://151414336", 
        SoundPlaybackSpeed = 0.75, 
        Color = Color3.fromRGB(237, 219, 76), 
        Transient = true, 
        LostOnDeath = true, 
        Icon = "http://www.roblox.com/asset/?id=65867881", 
        Mods = {
            {
                Type = "PlayerDamagePerSecond", 
                Value = 3, 
                Op = "Add"
            }, 
            {
                Type = "PlayerMovespeed", 
                Value = 0.75, 
                Op = "Mul"
            }, 
            {
                Type = "JumpPower", 
                Value = 0.75, 
                Op = "Mul"
            }
        }
    }, 
    Frozen = {
        Dur = 2.5, 
        Stack = "Refresh", 
        Transient = true, 
        LostOnDeath = true, 
        SoundId = "rbxassetid://151414336", 
        SoundPlaybackSpeed = 0.75, 
        Color = Color3.fromRGB(229, 234, 234), 
        Icon = "http://www.roblox.com/asset/?id=5705167189", 
        Mods = {
            {
                Type = "PlayerMovespeed", 
                Value = 0, 
                Op = "Mul"
            }, 
            {
                Type = "JumpPower", 
                Value = 0, 
                Op = "Mul"
            }, 
            {
                Type = "BeeMovespeedMultiplier", 
                Value = 0.2, 
                Op = "Mul"
            }
        }
    }, 
    Rage = {
        Dur = 45, 
        Stack = "Combo", 
        MaxCombo = 4, 
        SoundId = "rbxassetid://565208983", 
        SoundPlaybackSpeed = 1.65, 
        Color = Color3.fromRGB(228, 10, 5), 
        Transient = true, 
        Mods = {
            {
                Type = "BeeAttack", 
                Value = 1, 
                Op = "Add"
            }
        }
    }, 
    ["Extreme Undying Rage"] = {
        Dur = 900, 
        Stack = "Refresh", 
        MaxCombo = 3, 
        SoundId = "rbxassetid://565208983", 
        SoundPlaybackSpeed = 1.65, 
        Color = Color3.fromRGB(228, 10, 5), 
        Transient = true, 
        Mods = {
            {
                Type = "BeeAttackMultiplier", 
                Value = 10, 
                Op = "Mul"
            }, 
            {
                Type = "BeeAttack", 
                Value = 3, 
                Op = "Add"
            }
        }
    }, 
    Stinger = {
        Dur = 30, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://186311262", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(228, 10, 5), 
        Mods = {
            {
                Type = "BeeAttackMultiplier", 
                Value = 1.5, 
                Op = "Mul"
            }
        }
    }, 
    ["Red Extract"] = {
        Dur = 600, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(166, 85, 198), 
        OverriddenBy = {
            "Purple Potion", 
            "Super Smoothie"
        }, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }
            }
        }
    }, 
    ["Blue Extract"] = {
        Dur = 600, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(228, 10, 5), 
        OverriddenBy = {
            "Purple Potion", 
            "Super Smoothie"
        }, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }
        }
    }, 
    Glue = {
        Dur = 600, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(228, 10, 5), 
        OverriddenBy = {
            "Purple Potion", 
            "Super Smoothie"
        }, 
        Mods = {
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Bee Gather"
                }, 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Tool"
                }, 
                Value = 1.25, 
                Op = "Mul"
            }
        }
    }, 
    ["Purple Potion"] = {
        Dur = 900, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(228, 10, 5), 
        OverriddenBy = {
            "Super Smoothie"
        }, 
        Overrides = {
            "Red Extract", 
            "Blue Extract", 
            "Glue"
        }, 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.3, 
                Op = "Mul", 
                Params = {
                    Tag = "Bee Gather"
                }
            }, 
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Tool"
                }, 
                Value = 1.3, 
                Op = "Mul"
            }
        }
    }, 
    Enzymes = {
        Dur = 600, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(228, 10, 5), 
        OverriddenBy = {
            "Super Smoothie"
        }, 
        Mods = {
            {
                Type = "PollenConversion", 
                Value = 0.1, 
                Op = "Add"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 1.25, 
                Op = "Mul"
            }
        }
    }, 
    Oil = {
        Dur = 600, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(228, 10, 5), 
        OverriddenBy = {
            "Super Smoothie"
        }, 
        Mods = {
            {
                Type = "BeeMovespeedMultiplier", 
                Value = 1.2, 
                Op = "Mul"
            }, 
            {
                Type = "PlayerMovespeed", 
                Value = 1.2, 
                Op = "Mul"
            }
        }
    }, 
    ["Tropical Drink"] = {
        Dur = 600, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(228, 10, 5), 
        OverriddenBy = {
            "Super Smoothie"
        }, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Color = "White"
                }
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.1, 
                Op = "Add"
            }, 
            {
                Type = "CriticalChance", 
                Value = 0.05, 
                Op = "Add"
            }
        }
    }, 
    ["Super Smoothie"] = {
        Dur = 1200, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(169, 227, 122), 
        Overrides = {
            "Red Extract", 
            "Blue Extract", 
            "Glue", 
            "Enzymes", 
            "Oil", 
            "Purple Potion", 
            "Tropical Drink"
        }, 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1.5, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.6, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.6, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.6, 
                Op = "Mul", 
                Params = {
                    Color = "White"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.4, 
                Op = "Mul", 
                Params = {
                    Tag = "Bee Gather"
                }
            }, 
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Tool"
                }, 
                Value = 1.4, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 1.5, 
                Op = "Mul"
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.5, 
                Op = "Mul"
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.2, 
                Op = "Add"
            }, 
            {
                Type = "SuperCritChance", 
                Value = 0.01, 
                Op = "Add"
            }, 
            {
                Type = "CriticalChance", 
                Value = 0.06, 
                Op = "Add"
            }, 
            {
                Type = "BeeMovespeedMultiplier", 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "PlayerMovespeed", 
                Value = 1.25, 
                Op = "Mul"
            }
        }
    }, 
    ["Marshmallow Bee"] = {
        Dur = 1800, 
        Stack = "Refresh", 
        SoundId = "rbxassetid://2495935291", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(228, 10, 5), 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 0.5, 
                Op = "Add", 
                Params = {
                    Color = "White"
                }
            }, 
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 0.5, 
                Op = "Add"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 2.5, 
                Op = "Add"
            }
        }
    }, 
    ["Rage+"] = {
        Dur = 60, 
        Stack = "Parallel", 
        SoundId = "rbxassetid://565208983", 
        SoundPlaybackSpeed = 1.65, 
        Color = Color3.fromRGB(228, 10, 5), 
        Icon = "http://www.roblox.com/asset/?id=65867881", 
        Mods = {
            {
                Type = "BeeAttack", 
                Value = 2, 
                Op = "Add"
            }
        }
    }, 
    ["Pollen Boost"] = {
        Dur = 600, 
        Stack = "Extend", 
        Color = Color3.fromRGB(237, 219, 76), 
        Icon = "http://www.roblox.com/asset/?id=65867881", 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Conversion Boost"] = {
        Dur = 900, 
        Stack = "Extend", 
        Color = Color3.fromRGB(237, 219, 76), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "BaseProductionRate", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Hive Conversion Boost"] = {
        Dur = 900, 
        Stack = "Extend", 
        Color = Color3.fromRGB(237, 219, 76), 
        Mods = {
            {
                Type = "ConversionAtHive", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Capacity Boost"] = {
        Dur = 900, 
        Stack = "Extend", 
        Color = Color3.fromRGB(237, 219, 76), 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Capacity Code"] = {
        Dur = 900, 
        Stack = "Extend", 
        Color = Color3.fromRGB(237, 219, 76), 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 2, 
                Op = "Mul"
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Unlimited Gumdrops"] = {
        Dur = 60, 
        Stack = "Extend", 
        Mods = {
            {
                Type = "FreeGumdrops", 
                Value = 1, 
                Op = "Add"
            }
        }
    }, 
    ["Wealth Clock"] = {
        MaxCombo = 5, 
        Stack = "Combo", 
        OfflineLimit = 900, 
        Mods = {
            {
                Type = "PollenValue", 
                Value = 1.01, 
                Op = "Mul"
            }
        }
    }, 
    ["Conversion Link"] = {
        MaxCombo = 100, 
        Stack = "Combo", 
        Color = Color3.fromRGB(237, 219, 76), 
        Transient = true, 
        Mods = {
            {
                Type = "ConversionLinks", 
                Value = 1, 
                Op = "Add", 
                Transient = true
            }
        }
    }, 
    ["Honey Mark"] = {
        MaxCombo = 3, 
        Stack = "Combo", 
        Color = Color3.fromRGB(250, 250, 250), 
        Transient = true, 
        Mods = {
            {
                Type = "ConversionLinks", 
                Value = 2, 
                Op = "Add", 
                Transient = true
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 1.25, 
                Op = "Mul"
            }
        }
    }, 
    ["Pollen Mark"] = {
        MaxCombo = 3, 
        Stack = "Combo", 
        Color = Color3.fromRGB(250, 250, 250), 
        Transient = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul", 
                Transient = true
            }
        }
    }, 
    ["Precise Mark"] = {
        MaxCombo = 3, 
        Stack = "Combo", 
        Color = Color3.fromRGB(250, 250, 250), 
        Transient = true, 
        Mods = {
            {
                Type = "SuperCritChance", 
                Value = 0.07, 
                Op = "Add", 
                Transient = true
            }, 
            {
                Type = "CriticalChance", 
                Value = 0.07, 
                Op = "Add", 
                Transient = true
            }
        }
    }, 
    ["Festive Mark"] = {
        MaxCombo = 1, 
        Stack = "Combo", 
        Color = Color3.fromRGB(204, 44, 44), 
        Transient = true, 
        Mods = {
            {
                Type = "ConversionLinks", 
                Value = 5, 
                Op = "Add", 
                Transient = true
            }, 
            {
                Type = "PollenValue", 
                Value = 0.1, 
                Op = "Add", 
                Transient = true
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.4, 
                Op = "Mul", 
                Params = {
                    Tag = "Bomb"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.4, 
                Op = "Mul", 
                Params = {
                    Tag = "Red Bomb"
                }
            }, 
            {
                Type = "PollenConversion", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Tag = "Bomb"
                }
            }
        }
    }, 
    ["Cloud Boost"] = {
        MaxCombo = 1, 
        Stack = "Extend", 
        FillDur = true, 
        Dur = 1, 
        MaxDur = 8, 
        Color = Color3.fromRGB(250, 250, 250), 
        Transient = true, 
        NoSparkles = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 0.25, 
                Op = "Add", 
                Transient = true
            }, 
            {
                Type = "PollenPreserved", 
                Value = 0.9, 
                Op = "Mul", 
                Transient = true
            }
        }
    }, 
    ["Cloud Boost+"] = {
        MaxCombo = 1, 
        Stack = "Extend", 
        FillDur = true, 
        Dur = 1, 
        MaxDur = 8, 
        Color = Color3.fromRGB(250, 250, 250), 
        Transient = true, 
        NoSparkles = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 0.5, 
                Op = "Add", 
                Transient = true
            }, 
            {
                Type = "PollenPreserved", 
                Value = 0.8, 
                Op = "Mul", 
                Transient = true
            }
        }
    }, 
    ["Cool Breeze"] = {
        MaxCombo = 1, 
        Stack = "Extend", 
        FillDur = true, 
        ScaleModsWithDur = true, 
        NoSparkles = true, 
        ShowTimePercentText = true, 
        MinDurInc = 0, 
        Dur = 10, 
        MaxDur = 900, 
        Icon = "rbxassetid://6087969886", 
        Color = Color3.fromRGB(237, 237, 237), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "ConversionAtHive", 
                MinValue = 0.1, 
                MaxValue = 0.25, 
                Op = "Add", 
                ScalingPower = 1
            }, 
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Tool"
                }, 
                MinValue = 0.05, 
                MaxValue = 0.25, 
                Op = "Add", 
                ScalingPower = 1
            }, 
            {
                Type = "PollenBonus", 
                MinValue = 0.05, 
                MaxValue = 0.25, 
                Op = "Add", 
                Params = {
                    Tag = "Bee Gather"
                }, 
                ScalingPower = 1
            }, 
            {
                Type = "PollenValue", 
                MinValue = 0.01, 
                MaxValue = 0.05, 
                Op = "Add", 
                ScalingPower = 1
            }, 
            {
                Type = "Luck", 
                MinValue = 0.01, 
                MaxValue = 0.1, 
                Op = "Add", 
                ScalingPower = 1
            }, 
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1.25, 
                Constant = true, 
                Op = "Mul"
            }
        }
    }, 
    ["Bubble Bloat"] = {
        MaxCombo = 1, 
        Stack = "Extend", 
        FillDur = true, 
        ScaleModsWithDur = true, 
        NoSparkles = true, 
        MinDurInc = 0, 
        Dur = 1, 
        MaxDur = 9000, 
        Color = Color3.fromRGB(50, 60, 255), 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                MinValue = 1, 
                MaxValue = 6, 
                ScalingPower = 1, 
                Params = {
                    Color = "Blue"
                }, 
                Op = "Mul"
            }, 
            {
                Type = "ConversionAtHive", 
                MinValue = 1, 
                MaxValue = 6, 
                ScalingPower = 1, 
                Op = "Mul"
            }
        }
    }, 
    ["Flame Heat"] = {
        MaxCombo = 1, 
        Stack = "Extend", 
        FillDur = true, 
        ScaleModsWithDur = true, 
        MinDurInc = 0.4, 
        Dur = 0.035, 
        MaxDur = 20, 
        IconColor = Color3.fromRGB(250, 219, 9), 
        Transient = true, 
        NoSparkles = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                MinValue = 1.2, 
                MaxValue = 2, 
                ScalingPower = 1.5, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }, 
                Transient = true
            }, 
            {
                Type = "BeeAttackMultiplier", 
                MinValue = 0.02, 
                MaxValue = 0.25, 
                ScalingPower = 2, 
                Op = "Add"
            }, 
            {
                Type = "FlameHeat", 
                MinValue = 0, 
                MaxValue = 1, 
                ScalingPower = 1, 
                Op = "Add"
            }
        }
    }, 
    ["Whirligig Boost"] = {
        MaxCombo = 1, 
        Stack = "Extend", 
        FillDur = true, 
        ScaleModsWithDur = true, 
        DisplayAsPercent = true, 
        Dur = 1, 
        MaxDur = 20, 
        Icon = "rbxassetid://8277898895", 
        Color = Color3.fromRGB(184, 144, 99), 
        Transient = true, 
        NoSparkles = true, 
        Mods = {
            {
                Type = "ConversionAtHive", 
                MinValue = 0.01, 
                MaxValue = 1, 
                Op = "Add", 
                ScalingPower = 1, 
                Transient = true
            }
        }
    }, 
    ["Blue Balloon"] = {
        Stack = "Combo", 
        MaxCombo = 100, 
        Color = Color3.fromRGB(50, 60, 255), 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1.1, 
                Op = "Mul"
            }
        }
    }, 
    Honeycomb = {
        MaxCombo = 100, 
        Stack = "Combo", 
        Color = Color3.fromRGB(237, 219, 76), 
        Transient = true, 
        Mods = {
            {
                Type = "ConversionLinks", 
                Value = 1, 
                Op = "Add", 
                Transient = true
            }, 
            {
                Type = "PollenValue", 
                Value = 1.05, 
                Op = "Mul", 
                Transient = true
            }
        }
    }, 
    Inspire = {
        Dur = 5, 
        Stack = "Combo", 
        MaxCombo = 50, 
        StacksTracked = true, 
        SoundId = "rbxassetid://2052716008", 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Red Boost"] = {
        Dur = 15, 
        Stack = "Combo", 
        MaxCombo = 10, 
        SparkleColor = Color3.fromRGB(234, 75, 71), 
        BeeSparkles = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.2, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }
            }
        }
    }, 
    ["Blue Boost"] = {
        Dur = 15, 
        Stack = "Combo", 
        MaxCombo = 10, 
        SparkleColor = Color3.fromRGB(91, 159, 237), 
        BeeSparkles = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.2, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }
        }
    }, 
    ["Blue Screen Bonus"] = {
        Dur = 15, 
        Stack = "Combo", 
        MaxCombo = 10, 
        Transient = true, 
        SparkleColor = Color3.fromRGB(91, 159, 237), 
        BeeSparkles = false, 
        Mods = {
            {
                Type = "BeeAttackMultiplier", 
                Value = 1.03, 
                Op = "Mul"
            }, 
            {
                Type = "BeeAttackMultiplier", 
                Value = 1.03, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }
        }
    }, 
    ["Demarcate Bonus"] = {
        Dur = 15, 
        Stack = "Combo", 
        MaxCombo = 10, 
        Transient = true, 
        SparkleColor = Color3.fromRGB(91, 159, 237), 
        BeeSparkles = false, 
        Mods = {
            {
                Type = "CriticalPower", 
                Value = 1.03, 
                Op = "Mul"
            }
        }
    }, 
    ["White Boost"] = {
        Dur = 15, 
        Stack = "Combo", 
        MaxCombo = 10, 
        SparkleColor = Color3.fromRGB(91, 159, 237), 
        BeeSparkles = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.2, 
                Op = "Mul", 
                Params = {
                    Color = "White"
                }
            }
        }
    }, 
    ["Baby Love"] = {
        Dur = 30, 
        SoundId = "rbxassetid://2280978635", 
        SoundVolume = 0.4, 
        SoundPlaybackSpeed = 1.15, 
        Stack = "Refresh", 
        SparkleColor = Color3.fromRGB(245, 147, 233), 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 2, 
                Op = "Mul"
            }, 
            {
                Type = "Luck", 
                Value = 0.5, 
                Op = "Add"
            }
        }
    }, 
    Precision = {
        Dur = 60, 
        Stack = "Combo", 
        MaxCombo = 10, 
        SoundId = "rbxassetid://1629678616", 
        SoundPlaybackSpeed = 1.25, 
        Color = Color3.fromRGB(143, 78, 180), 
        SparkleColor = Color3.fromRGB(143, 78, 180), 
        BeeSparkles = false, 
        IconColor = Color3.fromRGB(20, 20, 20), 
        Mods = {
            {
                Type = "SuperCritChance", 
                Value = 0.02, 
                Op = "Add"
            }
        }
    }, 
    ["Polar Power"] = {
        Stack = "Combo", 
        Color = Color3.fromRGB(244, 169, 13), 
        Mods = {
            {
                Type = "MaxBeeEnergy", 
                Value = 1.05, 
                Op = "Mul"
            }
        }
    }, 
    ["Science Enhancement"] = {
        Stack = "Combo", 
        MaxCombo = 31, 
        Color = Color3.fromRGB(244, 169, 13), 
        Icon = "rbxassetid://247421250", 
        Mods = {
            {
                Type = "BaseProductionRate", 
                Value = 0.25, 
                Op = "Add"
            }
        }
    }, 
    ["Bomb Combo"] = {
        Dur = 5, 
        Stack = "Combo", 
        MaxCombo = 10, 
        Color = Color3.fromRGB(100, 100, 100), 
        Mods = {
            {
                Type = "BombPower", 
                Value = 1.25, 
                Op = "Mul", 
                Transient = true
            }
        }
    }, 
    ["x2 Bee Pollen"] = {
        Stack = "Refresh", 
        Color = Color3.fromRGB(255, 241, 128), 
        DisplayPermanent = true, 
        BackgroundTransparency = 1, 
        Hidden = true, 
        OverriddenBy = {
            "x2 Bee Gather Voucher"
        }, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 2, 
                Op = "Mul", 
                Params = {
                    Tag = "Bee Gather"
                }
            }
        }
    }, 
    ["Cheater Debuff"] = {
        Stack = "Refresh", 
        SoundId = "rbxassetid://2280978635", 
        SoundVolume = 0.4, 
        SoundPlaybackSpeed = 1.15, 
        SparkleColor = Color3.fromRGB(245, 147, 233), 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 0.1, 
                Op = "Mul"
            }
        }
    }, 
    ["x2 Ticket Chance"] = {
        Stack = "Refresh", 
        Color = Color3.fromRGB(255, 241, 128), 
        DisplayPermanent = true, 
        BackgroundTransparency = 1, 
        Mods = {
            {
                Type = "TicketChance", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    Rally = {
        Stack = "Combo", 
        Dur = 15, 
        MaxCombo = 10, 
        Color = Color3.fromRGB(255, 241, 128), 
        Mods = {
            {
                Type = "BeePollenBonus", 
                Value = 0.1, 
                Op = "Add"
            }
        }
    }, 
    ["x2 Honey Speed"] = {
        Stack = "Refresh", 
        Color = Color3.fromRGB(255, 241, 128), 
        BackgroundTransparency = 1, 
        DisplayPermanent = true, 
        Hidden = true, 
        OverriddenBy = {
            "x2 Convert Speed Voucher"
        }, 
        Mods = {
            {
                Type = "HoneymakingSpeed", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Ant Challenge"] = {
        Stack = "Refresh", 
        Dur = 300, 
        Mute = true, 
        LostOnDeath = true, 
        Icon = "rbxassetid://2060626811", 
        Color = Color3.fromRGB(255, 241, 128), 
        BackgroundTransparency = 1, 
        Transient = true, 
        Mods = {
            {
                Type = "PollenConversion", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Zone = "Ant Field"
                }, 
                Transient = true, 
                LostOnDeath = true
            }
        }
    }, 
    ["Guiding Star Aura"] = {
        Stack = "Refresh", 
        Mute = true, 
        LostOnDeath = true, 
        BackgroundTransparency = 0.75, 
        Transient = true, 
        OverriddenBy = {
            "Guiding Star Aura+"
        }, 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                MinValue = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul"
            }
        }
    }, 
    ["Guiding Star Aura+"] = {
        Stack = "Refresh", 
        Mute = true, 
        LostOnDeath = true, 
        BackgroundTransparency = 0.75, 
        Transient = true, 
        Overrides = {
            "Guiding Star Aura"
        }, 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 2.5, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                MinValue = 2.5, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Value = 2.5, 
                Op = "Mul"
            }
        }
    }, 
    ["Festive Blessing"] = {
        Stack = "Extend", 
        Dur = 10, 
        MaxDur = 300, 
        SoundId = "rbxassetid://2652234894", 
        SoundPlaybackSpeed = 1, 
        Glow = true, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "PollenConversion", 
                Value = 1, 
                Op = "Add"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Triangulate Boost"] = {
        Stack = "Extend", 
        Dur = 0.5, 
        MaxDur = 30, 
        SoundId = "rbxassetid://2652234894", 
        SoundPlaybackSpeed = 1, 
        Glow = true, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul"
            }
        }
    }, 
    ["Bug Blessing"] = {
        Stack = "Extend", 
        Dur = 60, 
        MaxDur = 60, 
        SoundId = "rbxassetid://2652234894", 
        SoundPlaybackSpeed = 1, 
        Glow = true, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul"
            }
        }
    }, 
    ["Jelly Bean Sharing Bonus"] = {
        Stack = "Extend", 
        Dur = 45, 
        MaxDur = 1800, 
        SoundId = "rbxassetid://2652234894", 
        SoundPlaybackSpeed = 1, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "BaseProductionRate", 
                Value = 1, 
                Op = "Add"
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.1, 
                Op = "Add", 
                Params = {
                    Color = "White"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.1, 
                Op = "Add", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.1, 
                Op = "Add", 
                Params = {
                    Color = "Blue"
                }
            }
        }
    }, 
    ["Aphid Boost"] = {
        Stack = "Refresh", 
        Dur = 60, 
        MaxDur = 600, 
        SoundId = "rbxassetid://2652234894", 
        SoundPlaybackSpeed = 1, 
        Glow = true, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul"
            }
        }
    }, 
    ["Beesmas Cheer"] = {
        Stack = "Extend", 
        Dur = 10, 
        MaxDur = 300, 
        SoundId = "rbxassetid://2652235264", 
        SoundPlaybackSpeed = 1, 
        Glow = true, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "BeeMovespeedMultiplier", 
                Value = 2, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul"
            }
        }
    }, 
    ["Coconut Haste Surge"] = {
        Dur = 2, 
        Stack = "Refresh", 
        MaxCombo = 10, 
        SoundId = "rbxassetid://151414336", 
        SoundPlaybackSpeed = 0.75, 
        Color = Color3.fromRGB(240, 240, 240), 
        SparkleColor = Color3.fromRGB(248, 249, 10), 
        Icon = "http://www.roblox.com/asset/?id=65867881", 
        Mods = {
            {
                Type = "BeeMovespeedMultiplier", 
                Value = 1.5, 
                Op = "Mul"
            }, 
            {
                Type = "PlayerMovespeed", 
                Value = 10, 
                Op = "Add"
            }
        }
    }, 
    ["Honeyday Event"] = {
        Stack = "Refresh", 
        Dur = 172800, 
        Color = Color3.fromRGB(18, 93, 34), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 2, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 2, 
                Op = "Mul"
            }
        }
    }, 
    ["Galentine's Blessing"] = {
        Stack = "Refresh", 
        Dur = 172800, 
        Color = Color3.fromRGB(255, 197, 238), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 0.5, 
                Op = "Add"
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.15, 
                Op = "Add", 
                Params = {
                    Tag = "Bee Ability"
                }, 
                Constant = true
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.5, 
                Op = "Add", 
                Params = {
                    Zone = "Rose Field"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.5, 
                Op = "Add", 
                Params = {
                    Zone = "Blue Flower Field"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.5, 
                Op = "Add", 
                Params = {
                    Zone = "Sunflower Field"
                }
            }, 
            {
                Type = "TicketChance", 
                Value = 0.05, 
                Op = "Add"
            }, 
            {
                Type = "Luck", 
                Value = 0.05, 
                Op = "Add"
            }, 
            {
                Type = "SuperCritChance", 
                Value = 0.01, 
                Op = "Add"
            }
        }
    }, 
    ["Console Launch Boost"] = {
        Stack = "Refresh", 
        Dur = 172800, 
        IconColor = Color3.fromRGB(227, 227, 227), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Tool"
                }, 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Tag = "Bee Gather"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Tag = "Event Bee Ability"
                }
            }, 
            {
                Type = "BaseConversionRate", 
                Value = 100, 
                Op = "Add"
            }, 
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 0.5, 
                Op = "Add"
            }, 
            {
                Type = "NectarMultiplier", 
                Value = 0.1, 
                Op = "Add"
            }, 
            {
                Type = "CriticalChance", 
                Value = 0.01, 
                Op = "Add"
            }, 
            {
                Type = "SuperCritChance", 
                Value = 0.01, 
                Op = "Add"
            }
        }
    }, 
    ["Test Realm Megaboost"] = {
        Stack = "Refresh", 
        Dur = 86400, 
        Color = Color3.fromRGB(18, 93, 34), 
        Transient = true, 
        RBCDisable = true, 
        ModsTesting = {
            {
                Type = "PollenBonus", 
                Value = 5000, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 5000, 
                Op = "Mul"
            }, 
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 10000, 
                Op = "Mul"
            }, 
            {
                Type = "Luck", 
                Value = 5, 
                Op = "Mul"
            }, 
            {
                Type = "TicketChance", 
                Value = 10, 
                Op = "Mul"
            }, 
            {
                Type = "MonsterCooldownReduction", 
                Value = 0.65, 
                Op = "Add"
            }, 
            {
                Type = "BeeAttackMultiplier", 
                Value = 1000, 
                Op = "Mul"
            }
        }, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 5, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 5, 
                Op = "Mul"
            }, 
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 10, 
                Op = "Mul"
            }, 
            {
                Type = "Luck", 
                Value = 5, 
                Op = "Mul"
            }, 
            {
                Type = "TicketChance", 
                Value = 10, 
                Op = "Mul"
            }, 
            {
                Type = "MonsterCooldownReduction", 
                Value = 0.65, 
                Op = "Add"
            }, 
            {
                Type = "BeeAttackMultiplier", 
                Value = 10, 
                Op = "Mul"
            }, 
            {
                Type = "PollenConversion", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Zone = "Hub Field"
                }
            }
        }
    }, 
    ["Monster Fast Spawn"] = {
        Stack = "Refresh", 
        Transient = true, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "MonsterCooldownReduction", 
                Value = 0.7, 
                Op = "Add"
            }
        }
    }, 
    ["Market Megaboost"] = {
        Stack = "Refresh", 
        Dur = 3600, 
        Color = Color3.fromRGB(18, 93, 34), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 4, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 3, 
                Op = "Mul"
            }, 
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 2, 
                Op = "Mul"
            }, 
            {
                Type = "PlayerMovespeed", 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "BeeMovespeedMultiplier", 
                Value = 1.25, 
                Op = "Mul"
            }
        }
    }, 
    ["Crit Chance Market Boost"] = {
        Stack = "Refresh", 
        Dur = 3600, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "CriticalChance", 
                Value = 0.25, 
                Op = "Add"
            }
        }
    }, 
    ["Test Realm Boost"] = {
        Stack = "Refresh", 
        Dur = 43200, 
        Color = Color3.fromRGB(18, 93, 34), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 3, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 3, 
                Op = "Mul"
            }, 
            {
                Type = "TicketChance", 
                Value = 5, 
                Op = "Mul"
            }, 
            {
                Type = "Luck", 
                Value = 10, 
                Op = "Add"
            }, 
            {
                Type = "BeeAttackMultiplier", 
                Value = 3, 
                Op = "Mul"
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.4, 
                Op = "Add", 
                Params = {
                    Color = "White"
                }
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.4, 
                Op = "Add", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.4, 
                Op = "Add", 
                Params = {
                    Color = "Blue"
                }
            }
        }
    }, 
    ["Test Realm Megaboost 2"] = {
        Stack = "Refresh", 
        Dur = 172800, 
        Color = Color3.fromRGB(18, 93, 34), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 3, 
                Op = "Mul"
            }, 
            {
                Type = "BaseProductionRate", 
                Value = 3, 
                Op = "Mul"
            }, 
            {
                Type = "TicketChance", 
                Value = 5, 
                Op = "Mul"
            }, 
            {
                Type = "Luck", 
                Value = 1000000, 
                Op = "Mul"
            }, 
            {
                Type = "BeeAttackMultiplier", 
                Value = 10, 
                Op = "Mul"
            }, 
            {
                Type = "BeeAttack", 
                Value = 3, 
                Op = "Add"
            }, 
            {
                Type = "BeeMovespeedMultiplier", 
                Value = 1.2, 
                Op = "Mul"
            }, 
            {
                Type = "PlayerMovespeed", 
                Value = 1.2, 
                Op = "Mul"
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.4, 
                Op = "Add", 
                Params = {
                    Color = "White"
                }
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.4, 
                Op = "Add", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "PollenConversion", 
                Value = 0.4, 
                Op = "Add", 
                Params = {
                    Color = "Blue"
                }
            }
        }
    }, 
    ["Coconut Shield"] = {
        Stack = "Refresh", 
        Dur = 10, 
        Transient = true, 
        Color = Color3.fromRGB(18, 93, 34), 
        Mods = {
            {
                Type = "DamageReduction", 
                Value = 1, 
                Op = "Add"
            }, 
            {
                Type = "BeeAttackMultiplier", 
                Value = 1.25, 
                Op = "Mul"
            }
        }
    }, 
    ["Reindeer Guidance"] = {
        Dur = 900, 
        Stack = "Combo", 
        MaxCombo = 10, 
        Transient = true, 
        Color = Color3.fromRGB(204, 44, 44), 
        SparkleColor = Color3.fromRGB(91, 159, 237), 
        BeeSparkles = false, 
        Icon = "rbxassetid://6077286858", 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1.01, 
                Op = "Mul"
            }
        }
    }, 
    ["Beesmas Repentance"] = {
        Dur = 7200, 
        Stack = "Extend", 
        Color = Color3.fromRGB(71, 172, 83), 
        SparkleColor = Color3.fromRGB(91, 159, 237), 
        BeeSparkles = false, 
        Icon = "rbxassetid://6126057730", 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1.05, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Bubble"
                }, 
                Value = 0.01, 
                Op = "Add"
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.01, 
                Op = "Add", 
                Params = {
                    Color = "Blue"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.01, 
                Op = "Add", 
                Params = {
                    Zone = "Blue Flower Field"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.01, 
                Op = "Add", 
                Params = {
                    Zone = "Pine Tree Forest"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.01, 
                Op = "Add", 
                Params = {
                    Zone = "Stump Field"
                }
            }, 
            {
                Type = "PollenBonus", 
                Value = 0.01, 
                Op = "Add", 
                Params = {
                    Tag = "Movement Collection"
                }
            }, 
            {
                Type = "BeeAttackMultiplier", 
                Value = 0.01, 
                Op = "Add"
            }, 
            {
                Type = "Luck", 
                Value = 0.01, 
                Op = "Add"
            }
        }
    }, 
    ["Festive Nymph Blessing"] = {
        Dur = 28800, 
        Stack = "Combo", 
        MaxCombo = 250, 
        SoundId = "rbxassetid://151414336", 
        SoundPlaybackSpeed = 0.75, 
        Color = Color3.fromRGB(71, 172, 83), 
        SparkleColor = Color3.fromRGB(172, 249, 131), 
        Icon = "rbxassetid://6299503651", 
        RBCDisable = true, 
        Mods = {
            {
                Type = "ContainerSpace", 
                Value = 1000, 
                Op = "Add"
            }, 
            {
                Type = "PollenConversion", 
                MinValue = 0.01, 
                ValuePerStack = 5.6225E-4, 
                Op = "Add", 
                Params = {
                    Tag = "Bee Gather"
                }
            }, 
            {
                Type = "PollenValue", 
                MinValue = 0.01, 
                ValuePerStack = 1.6065E-4, 
                Op = "Add"
            }, 
            {
                Type = "BeeAttackMultiplier", 
                MinValue = 0.01, 
                ValuePerStack = 1.6065E-4, 
                Op = "Add"
            }
        }
    }, 
    Pendant = {
        Stack = "Refresh", 
        Mute = true, 
        Equip = true, 
        Color = Color3.fromRGB(255, 241, 128), 
        BackgroundTransparency = 1, 
        Mods = {}
    }
};
local function v2(v1) --[[ Line: 2027 ]] --[[ Name: bearMorphMods ]]
    return {
        {
            Type = "Morph", 
            Value = v1 .. " Bear", 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "PollenBonus", 
            Value = 2, 
            Op = "Mul", 
            LostOnDeath = true
        }, 
        {
            Type = "PlayerMovespeed", 
            Value = 24, 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "JumpPower", 
            Value = 65, 
            Op = "Set", 
            LostOnDeath = true
        }
    };
end;
v0["Brown Bear Morph"] = {
    Dur = 30, 
    LostOnDeath = true, 
    Transient = true, 
    Stack = "Refresh", 
    Mods = v2("Brown")
};
v0["Black Bear Morph"] = {
    Dur = 30, 
    LostOnDeath = true, 
    Transient = true, 
    Stack = "Refresh", 
    Color = Color3.fromRGB(255, 0, 250), 
    Mods = v2("Black")
};
v0["Polar Bear Morph"] = {
    Dur = 30, 
    LostOnDeath = true, 
    Transient = true, 
    Stack = "Refresh", 
    Color = Color3.fromRGB(255, 255, 250), 
    Mods = v2("Polar")
};
v0["Panda Bear Morph"] = {
    Dur = 30, 
    LostOnDeath = true, 
    Transient = true, 
    Stack = "Refresh", 
    Color = Color3.fromRGB(255, 255, 250), 
    Mods = v2("Panda")
};
v0["Gummy Bear Morph"] = {
    Dur = 10, 
    LostOnDeath = true, 
    Transient = true, 
    Stack = "Refresh", 
    Color = Color3.fromRGB(255, 255, 250), 
    Mods = {
        {
            Type = "Morph", 
            Value = "Gummy Bear", 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "PlayerMovespeed", 
            Value = 24, 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "JumpPower", 
            Value = 60, 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "GooAmount", 
            Value = 0.75, 
            Op = "Add", 
            LostOnDeath = true
        }, 
        {
            Type = "GooConversion", 
            Value = 2, 
            Op = "Add", 
            LostOnDeath = true
        }, 
        {
            Type = "GummyPower", 
            Value = 2, 
            Op = "Add", 
            LostOnDeath = true
        }
    }
};
v0["Mother Bear Morph"] = {
    Dur = 30, 
    LostOnDeath = true, 
    Transient = true, 
    Stack = "Refresh", 
    Color = Color3.fromRGB(255, 255, 250), 
    Mods = {
        {
            Type = "Morph", 
            Value = "Mother Bear", 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "PollenBonus", 
            Value = 2.5, 
            Op = "Mul", 
            LostOnDeath = true
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Tag = "Bee Gather"
            }, 
            LostOnDeath = true
        }, 
        {
            Type = "PlayerMovespeed", 
            Value = 24, 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "JumpPower", 
            Value = 65, 
            Op = "Set", 
            LostOnDeath = true
        }
    }
};
v0["Science Bear Morph"] = {
    Dur = 30, 
    LostOnDeath = true, 
    Transient = true, 
    Stack = "Refresh", 
    Color = Color3.fromRGB(255, 255, 250), 
    Mods = {
        {
            Type = "Morph", 
            Value = "Science Bear", 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "PollenBonus", 
            Value = 2, 
            Op = "Mul", 
            LostOnDeath = true
        }, 
        {
            Type = "ConversionLinks", 
            Value = 1, 
            Op = "Add", 
            LostOnDeath = true
        }, 
        {
            Type = "PlayerMovespeed", 
            Value = 24, 
            Op = "Set", 
            LostOnDeath = true
        }, 
        {
            Type = "JumpPower", 
            Value = 65, 
            Op = "Set", 
            LostOnDeath = true
        }
    }
};
v0["Gummy Star Aura"] = {
    Dur = game.ReplicatedStorage.Config.GummyStarDur.Value, 
    Stack = "Combo", 
    FixedDur = true, 
    MaxCombo = game.ReplicatedStorage.Config.GummyStarMaxStacks.Value, 
    Color = Color3.fromRGB(236, 198, 212), 
    BackgroundTransparency = 0.4, 
    Transient = true, 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "PollenConversion", 
            Value = 0.1, 
            Op = "Add", 
            Constant = true, 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "GooConversion", 
            Value = 0.1, 
            Op = "Add", 
            Constant = true
        }, 
        {
            Type = "GooAmount", 
            MinValue = 1, 
            ValuePerStack = 0.01, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1, 
            ValuePerStack = 0.01, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }
    }
};
v0["Pop Star Aura"] = {
    Dur = game.ReplicatedStorage.Config.PopStarDur.Value, 
    Stack = "Combo", 
    FixedDur = true, 
    MaxCombo = game.ReplicatedStorage.Config.PopStarMaxStacks.Value, 
    Color = Color3.fromRGB(236, 198, 212), 
    BackgroundTransparency = 0.4, 
    Transient = true, 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "PopStarAura", 
            Value = 1, 
            Constant = true, 
            Op = "Add"
        }, 
        {
            Type = "PollenConversion", 
            Value = 0.1, 
            Op = "Add", 
            Constant = true, 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 2, 
            ValuePerStack = 0.01, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }
    }
};
v0["Scorching Star Aura"] = {
    Dur = game.ReplicatedStorage.Config.ScorchingStarDur.Value, 
    Stack = "Combo", 
    FixedDur = true, 
    MaxCombo = game.ReplicatedStorage.Config.ScorchingStarMaxStacks.Value, 
    Color = Color3.fromRGB(236, 198, 212), 
    BackgroundTransparency = 0.4, 
    Transient = true, 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "PollenConversion", 
            Value = 0.5, 
            Op = "Add", 
            Params = {
                Tag = "Flame"
            }, 
            Constant = true
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 2, 
            ValuePerStack = 0.012048, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }, 
        {
            Type = "BaseProductionRate", 
            MinValue = 2, 
            ValuePerStack = 0.012048, 
            Op = "Mul"
        }, 
        {
            Type = "ConversionLinks", 
            MinValue = 5, 
            ValuePerStack = 0.1005, 
            Op = "Add", 
            Transient = true
        }
    }
};
v0["Pop Star Capacity"] = {
    Stack = "Refresh", 
    MaxStacks = 1, 
    MaxCombo = game.ReplicatedStorage.Config.PopStarMaxStacks.Value, 
    Color = Color3.fromRGB(236, 198, 212), 
    BackgroundTransparency = 0.4, 
    Hidden = true, 
    Transient = true, 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }
    }
};
v0["Scorching Star Capacity"] = {
    Stack = "Refresh", 
    MaxStacks = 1, 
    MaxCombo = game.ReplicatedStorage.Config.PopStarMaxStacks.Value, 
    Color = Color3.fromRGB(236, 198, 212), 
    BackgroundTransparency = 0.4, 
    Hidden = true, 
    Transient = true, 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }
    }
};
v0["Gummy Star Capacity"] = {
    Stack = "Refresh", 
    MaxStacks = 1, 
    MaxCombo = game.ReplicatedStorage.Config.PopStarMaxStacks.Value, 
    Color = Color3.fromRGB(236, 198, 212), 
    BackgroundTransparency = 0.4, 
    Hidden = true, 
    Transient = true, 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }
    }
};
v0["Star Shower Capacity"] = {
    Stack = "Refresh", 
    MaxStacks = 1, 
    MaxCombo = game.ReplicatedStorage.Config.PopStarMaxStacks.Value, 
    Color = Color3.fromRGB(236, 198, 212), 
    BackgroundTransparency = 0.4, 
    Hidden = true, 
    Transient = true, 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.25, 
            Op = "Mul"
        }
    }
};
v0["Guiding Star Capacity"] = {
    Stack = "Refresh", 
    MaxStacks = 1, 
    MaxCombo = game.ReplicatedStorage.Config.PopStarMaxStacks.Value, 
    Color = Color3.fromRGB(236, 198, 212), 
    BackgroundTransparency = 0.4, 
    Hidden = true, 
    Transient = true, 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.25, 
            Op = "Mul"
        }
    }
};
v0["Balloon Blessing"] = {
    Dur = 3600, 
    Stack = "Combo", 
    MaxCombo = 100, 
    Color = Color3.fromRGB(250, 253, 56), 
    BackgroundTransparency = 0.4, 
    IconColor = Color3.fromRGB(35, 75, 255), 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.03, 
            Op = "Mul"
        }, 
        {
            Type = "HoneyAtHive", 
            Value = 1.015, 
            Op = "Mul"
        }, 
        {
            Type = "BalloonBlessing", 
            Value = 0.01, 
            Op = "Add"
        }
    }
};
v0["Balloon Aura"] = {
    MaxCombo = 10, 
    Stack = "Combo", 
    Color = Color3.fromRGB(250, 253, 56), 
    IconColor = Color3.fromRGB(35, 75, 255), 
    Transient = true, 
    Mods = {
        {
            Type = "PollenBonus", 
            Value = 1.02, 
            Op = "Mul"
        }, 
        {
            Type = "HoneyFromTokens", 
            Value = 0.02, 
            Op = "Add"
        }
    }
};
v0.Gummyball = {
    Dur = 12, 
    Stack = "Combo", 
    MaxCombo = 1000, 
    SoundId = "rbxassetid://2052716008", 
    Color = Color3.fromRGB(96, 255, 229), 
    IconColor = Color3.fromRGB(255, 116, 253), 
    Mods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.01, 
            ValuePerStack = 9.009009009009009E-5, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "Gummyball", 
            MinValue = 0.01, 
            ValuePerStack = 9.90990990990991E-4, 
            Op = "Add"
        }
    }
};
v0["Gummyball Combo"] = {
    Dur = 10, 
    Stack = "Combo", 
    MaxCombo = 1000, 
    SoundId = "rbxassetid://2052716008", 
    Transient = true, 
    Color = Color3.fromRGB(96, 255, 229), 
    IconColor = Color3.fromRGB(255, 116, 253), 
    Mods = {
        {
            Type = "PollenBonus", 
            Value = 1.1, 
            Op = "Mul", 
            Constant = true, 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "GooAmount", 
            Value = 1.01, 
            Op = "Mul"
        }
    }
};
v0["Dark Heat"] = {
    MaxCombo = 100, 
    Stack = "Combo", 
    IconColor = Color3.fromRGB(227, 0, 0), 
    Transient = true, 
    NoSparkles = true, 
    Mods = {
        {
            Type = "SuperCritPower", 
            Value = 1.05, 
            Op = "Mul", 
            Transient = true
        }, 
        {
            Type = "PollenConversion", 
            MinValue = 0.1, 
            ValuePerStack = 0.01, 
            Op = "Add", 
            Params = {
                Tag = "Red Ability"
            }
        }
    }
};
v0["Tide Power"] = {
    Stack = "Combo", 
    MaxCombo = 500, 
    SoundId = "rbxassetid://2052716008", 
    Transient = true, 
    Color = Color3.fromRGB(179, 236, 253), 
    IconColor = Color3.fromRGB(249, 249, 249), 
    OverriddenBy = {
        "Tidal Surge"
    }, 
    Mods = {
        {
            Type = "CollectorSpeed", 
            MinValue = 1.01, 
            ValuePerStack = 0.0019839679358717435, 
            Op = "Mul"
        }, 
        {
            Type = "TidePower", 
            MinValue = 0.01, 
            ValuePerStack = 0.002004008016032064, 
            Op = "Add"
        }
    }
};
v0["Tidal Surge"] = {
    MaxCombo = 1, 
    Stack = "Extend", 
    FillDur = true, 
    ScaleModsWithDur = true, 
    ShowTimePercentText = true, 
    Transient = true, 
    Dur = 0.01, 
    MaxDur = 10, 
    Color = Color3.fromRGB(96, 146, 253), 
    IconColor = Color3.fromRGB(249, 249, 249), 
    Overrides = {
        "Tide Power"
    }, 
    Mods = {
        {
            Type = "CollectorSpeed", 
            MinValue = 1.5, 
            MaxValue = 2.5, 
            Op = "Mul"
        }, 
        {
            Type = "TidePower", 
            Value = 1, 
            Constant = true, 
            Op = "Set"
        }, 
        {
            Type = "TidalSurge", 
            MinValue = 0.01, 
            MaxValue = 2, 
            Op = "Set"
        }
    }
};
v0["Tide Blessing"] = {
    MaxCombo = 1, 
    Stack = "Extend", 
    FillDur = true, 
    ScaleModsWithDur = true, 
    NoSparkles = true, 
    Color = Color3.fromRGB(145, 194, 253), 
    IconColor = Color3.fromRGB(249, 249, 249), 
    MinDurInc = 0, 
    Dur = 10, 
    MaxDur = 14400, 
    Mods = {
        {
            Type = "PollenBonus", 
            MinValue = 1.01, 
            MaxValue = 1.2, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "HoneyFromTokens", 
            MinValue = 1.01, 
            MaxValue = 1.2, 
            Op = "Mul"
        }, 
        {
            Type = "ConversionAtHive", 
            MinValue = 1.01, 
            MaxValue = 1.2, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.01, 
            MaxValue = 1.2, 
            Op = "Mul", 
            Params = {
                Tag = "Bee Gather"
            }
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Tool"
            }, 
            MinValue = 1.01, 
            MaxValue = 1.2, 
            Op = "Mul"
        }
    }
};
v0["Puppy Love"] = {
    MaxCombo = 1, 
    Stack = "Extend", 
    NoSparkles = true, 
    Transient = true, 
    Color = game.ReplicatedStorage.BeeModels.Puppy.Color, 
    IconColor = game.ReplicatedStorage.BeeModels.Puppy.FaceTexture.Color3, 
    Icon = game.ReplicatedStorage.BeeModels.Puppy.FaceTexture.Texture, 
    MinDurInc = 0, 
    Dur = 1, 
    MaxDur = 34, 
    Mods = {
        {
            Type = "BeeMovespeedMultiplier", 
            Value = 0.1, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            Value = 0.5, 
            Op = "Add", 
            Params = {
                Tag = "Bee Gather"
            }
        }
    }
};
v0["Tabby Blessing"] = {
    MaxCombo = 1, 
    Stack = "Extend", 
    NoSparkles = true, 
    Transient = true, 
    Color = Color3.fromRGB(249, 157, 39), 
    Icon = "rbxassetid://1753904608", 
    IconColor = Color3.fromRGB(0, 0, 0), 
    MinDurInc = 0, 
    Dur = 1, 
    MaxDur = 68, 
    Mods = {
        {
            Type = "CriticalChance", 
            Value = 0.01, 
            Op = "Add"
        }, 
        {
            Type = "CriticalPower", 
            Value = 0.25, 
            Op = "Add"
        }
    }
};
v0["Tabby Blessing+"] = {
    MaxCombo = 1, 
    Stack = "Extend", 
    NoSparkles = true, 
    Transient = true, 
    Color = Color3.fromRGB(249, 157, 39), 
    Icon = "rbxassetid://1753904608", 
    IconColor = Color3.fromRGB(0, 0, 0), 
    MinDurInc = 0, 
    Dur = 1, 
    MaxDur = 34, 
    Mods = {
        {
            Type = "CriticalChance", 
            Value = 0.01, 
            Op = "Add"
        }, 
        {
            Type = "SuperCritChance", 
            Value = 0.01, 
            Op = "Add"
        }, 
        {
            Type = "CriticalPower", 
            Value = 0.25, 
            Op = "Add"
        }
    }
};
v0["Coconut Combo"] = {
    Dur = 30, 
    Stack = "Combo", 
    MaxCombo = 100, 
    Transient = true, 
    NoSparkles = true, 
    Color = Color3.fromRGB(240, 240, 240), 
    StacksTracked = true, 
    Mods = {
        {
            Type = "PollenPreserved", 
            MinValue = 0.75, 
            MaxValue = 0.25, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 1.2, 
            MaxValue = 2, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add", 
            Params = {
                Color = "Red"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add", 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add", 
            Params = {
                Color = "Blue"
            }
        }, 
        {
            Type = "BeeAttackMultiplier", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add"
        }, 
        {
            Type = "HoneyFromTokens", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add"
        }
    }
};
v0["Robo Party Blessing"] = {
    Dur = 3600, 
    Stack = "Combo", 
    MaxCombo = 100, 
    StacksTracked = true, 
    SoundId = "rbxassetid://151414336", 
    SoundPlaybackSpeed = 0.75, 
    NoSparkles = true, 
    SparkleColor = Color3.fromRGB(248, 249, 10), 
    RBCDisable = true, 
    Mods = {
        {
            Type = "ContainerSpace", 
            MinValue = 1000, 
            MaxValue = 100000, 
            Op = "Add"
        }, 
        {
            Type = "CriticalPower", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add", 
            Params = {
                Color = "White"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add", 
            Params = {
                Color = "Red"
            }
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.01, 
            MaxValue = 0.5, 
            Op = "Add", 
            Params = {
                Color = "Blue"
            }
        }
    }
};
v0["Sticker Stack"] = {
    VariableDur = true, 
    Dur = nil, 
    VisualCombo = true, 
    Stack = "Refresh", 
    ModifierDescriptionResolution = 10000, 
    SoundId = "rbxassetid://151414336", 
    SoundPlaybackSpeed = 0.75, 
    NoSparkles = true, 
    Color = Color3.fromRGB(240, 240, 240), 
    SparkleColor = Color3.fromRGB(248, 249, 10), 
    ModSorter = require(game.ReplicatedStorage.StatModHeap).StandardModSort, 
    Mods = {}
};
v0["Hive Hub Conversion"] = {
    Stack = "Refresh", 
    Mute = true, 
    Hidden = true, 
    LostOnDeath = true, 
    Transient = true, 
    Mods = {
        {
            Type = "PollenConversion", 
            Value = 1, 
            Op = "Add", 
            Params = {
                Zone = "Hub Field"
            }, 
            Transient = true, 
            LostOnDeath = true
        }
    }
};
v0["Puffshroom Blessing"] = {
    Dur = 10800, 
    Stack = "Combo", 
    StacksTracked = true, 
    MaxCombo = 100, 
    NoSparkles = true, 
    Color = Color3.fromRGB(190, 154, 104), 
    Icon = "rbxassetid://15460474729", 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "PollenPreserved", 
            MinValue = 0.99, 
            MaxValue = 0.9, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            MinValue = 0.01, 
            MaxValue = 0.1, 
            Op = "Add"
        }, 
        {
            Type = "ContainerSpaceMultiplier", 
            MinValue = 0.01, 
            MaxValue = 0.1, 
            Op = "Add"
        }, 
        {
            Type = "HoneyFromTokens", 
            MinValue = 0.01, 
            MaxValue = 0.1, 
            Op = "Add"
        }
    }
};
v0["New Golfer's Luck"] = {
    Dur = 3600, 
    Stack = "Refresh", 
    SoundId = "rbxassetid://151414336", 
    SoundPlaybackSpeed = 0.75, 
    RBCDisable = true, 
    NoSparkles = true, 
    Color = Color3.fromRGB(23, 181, 45), 
    Icon = "rbxassetid://18742562354", 
    IconColor = Color3.fromRGB(255, 255, 255), 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = 300, 
            Op = "Add"
        }, 
        {
            Type = "BaseProductionRate", 
            Value = 0.25, 
            Op = "Add"
        }, 
        {
            Type = "PlayerMovespeed", 
            Value = 2, 
            Op = "Add"
        }
    }
};
return v0;