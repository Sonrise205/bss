local v0 = {};
local v1 = {};
local v2 = require(game.ReplicatedStorage.StatModifiers);
local v3 = {
    {
        Type = "BaseProductionRate", 
        Value = {
            1.05, 
            1.15
        }, 
        Op = "Mul"
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.05, 
            0.15
        }, 
        Op = "Add"
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.15, 
            0.5
        }, 
        Op = "Add", 
        Params = {
            Color = "White"
        }
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.15, 
            0.5
        }, 
        Op = "Add", 
        Params = {
            Color = "Red"
        }
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.15, 
            0.5
        }, 
        Op = "Add", 
        Params = {
            Color = "Blue"
        }
    }, 
    {
        Type = "BeeAbilityRate", 
        Value = {
            0.01, 
            0.05
        }, 
        Op = "Add"
    }, 
    {
        Type = "CriticalChance", 
        Value = {
            0.01, 
            0.05
        }, 
        Op = "Add"
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.15, 
            0.5
        }, 
        Op = "Add", 
        Params = {
            Tag = "Bee Gather"
        }
    }, 
    {
        Type = "PollenConversion", 
        Value = {
            0.03, 
            0.1
        }, 
        Op = "Add"
    }
};
local v4 = {
    {
        Type = "PlayerAbility", 
        Value = {
            1
        }, 
        Op = "Add", 
        Params = {
            Ability = "Guiding Star"
        }
    }, 
    {
        Type = "PlayerAbility", 
        Value = {
            1
        }, 
        Op = "Add", 
        Params = {
            Ability = "Pop Star"
        }
    }, 
    {
        Type = "PlayerAbility", 
        Value = {
            1
        }, 
        Op = "Add", 
        Params = {
            Ability = "Star Shower"
        }
    }, 
    {
        Type = "PlayerAbility", 
        Value = {
            1
        }, 
        Op = "Add", 
        Params = {
            Ability = "Gummy Star"
        }
    }, 
    {
        Type = "PlayerAbility", 
        Value = {
            1
        }, 
        Op = "Add", 
        Params = {
            Ability = "Scorching Star"
        }
    }, 
    {
        Type = "PlayerAbility", 
        Value = {
            1
        }, 
        Op = "Add", 
        Params = {
            Ability = "Star Saw"
        }
    }
};
local v5 = {
    {
        Type = "PlayerAbility", 
        Value = {
            1
        }, 
        Op = "Add", 
        Params = {
            Ability = "Guiding Star"
        }
    }, 
    {
        Type = "PlayerAbility", 
        Value = {
            1
        }, 
        Op = "Add", 
        Params = {
            Ability = "Star Shower"
        }
    }
};
local v6 = {
    {
        Type = "BaseProductionRate", 
        Value = {
            1.05, 
            1.25
        }, 
        Op = "Mul"
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.05, 
            0.2
        }, 
        Op = "Add"
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.15, 
            0.7
        }, 
        Op = "Add", 
        Params = {
            Color = "White"
        }
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.15, 
            0.7
        }, 
        Op = "Add", 
        Params = {
            Color = "Red"
        }
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.15, 
            0.7
        }, 
        Op = "Add", 
        Params = {
            Color = "Blue"
        }
    }, 
    {
        Type = "BeeAbilityRate", 
        Value = {
            0.01, 
            0.07
        }, 
        Op = "Add"
    }, 
    {
        Type = "CriticalChance", 
        Value = {
            0.01, 
            0.07
        }, 
        Op = "Add"
    }, 
    {
        Type = "PollenBonus", 
        Value = {
            0.15, 
            0.7
        }, 
        Op = "Add", 
        Params = {
            Tag = "Bee Gather"
        }
    }, 
    {
        Type = "PollenConversion", 
        Value = {
            0.03, 
            0.12
        }, 
        Op = "Add"
    }
};
local function v13() --[[ Line: 93 ]] --[[ Name: createStarAmuletMods ]]
    -- upvalues: v3 (copy)
    local v7 = {};
    for _, v9 in ipairs(v3) do
        local v10 = {};
        for v11, v12 in pairs(v9) do
            v10[v11] = v12;
        end;
        table.insert(v7, v10);
    end;
    return v7;
end;
local function v20() --[[ Line: 108 ]] --[[ Name: createStarAmuletPassives ]]
    -- upvalues: v4 (copy)
    local v14 = {};
    for _, v16 in ipairs(v4) do
        local v17 = {};
        for v18, v19 in pairs(v16) do
            v17[v18] = v19;
        end;
        table.insert(v14, v17);
    end;
    return v14;
end;
v1["Bronze Star Amulet"] = {
    Group = "Star", 
    Model = "Bronze Star", 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = {
                1.25
            }, 
            Op = "Mul"
        }, 
        {
            Select = 2, 
            Pool = v13()
        }
    }
};
v1["Silver Star Amulet"] = {
    Group = "Star", 
    Model = "Silver Star", 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = {
                1.5
            }, 
            Op = "Mul"
        }, 
        {
            Select = 3, 
            Pool = v13()
        }
    }
};
v1["Gold Star Amulet"] = {
    Group = "Star", 
    Model = "Gold Star", 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = {
                1.75
            }, 
            Op = "Mul"
        }, 
        {
            Select = 4, 
            Pool = v13()
        }
    }
};
v1["Diamond Star Amulet"] = {
    Group = "Star", 
    Model = "Diamond Star", 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = {
                2
            }, 
            Op = "Mul"
        }, 
        {
            Select = 5, 
            Pool = v13()
        }, 
        {
            Chance = 0.01, 
            Select = 1, 
            Pool = v5
        }
    }
};
v1["Supreme Star Amulet"] = {
    Group = "Star", 
    Model = "Supreme Star", 
    Mods = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = {
                2.5
            }, 
            Op = "Mul"
        }, 
        {
            Select = 5, 
            Pool = v6
        }, 
        {
            Select = function(v21, _) --[[ Line: 169 ]] --[[ Name: Select ]]
                if v21.Transient and v21.Transient.GenerateSupremeDualPassive then
                    return 2;
                elseif math.random() < 0.02 then
                    return 2;
                else
                    return 1;
                end;
            end, 
            Pool = v20()
        }
    }
};
v1["King Beetle Amulet"] = {
    Group = "King Beetle", 
    Model = "King Beetle", 
    Mods = {
        {
            Type = "BaseProductionRate", 
            Value = {
                0.25, 
                1
            }, 
            Op = "Add"
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttack", 
                    Params = {
                        Color = "Red"
                    }, 
                    Value = {
                        0, 
                        1
                    }, 
                    Op = "Add", 
                    Bias = {
                        1.5, 
                        1
                    }, 
                    Resolution = 1
                }, 
                {
                    Type = "BeeAttack", 
                    Params = {
                        Color = "Blue"
                    }, 
                    Value = {
                        0, 
                        1
                    }, 
                    Op = "Add", 
                    Bias = {
                        1.5, 
                        1
                    }, 
                    Resolution = 1
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        0, 
                        1
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }, 
                    Resolution = 1
                }
            }
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Mushroom Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Blue Flower Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Clover Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Strawberry Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Bamboo Field"
                    }
                }
            }
        }
    }
};
v1["Moon Amulet"] = {
    Group = "Moon", 
    Model = "Moon", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                25000, 
                250000
            }, 
            Op = "Add", 
            LinearWithQuality = 0.24874999999999997, 
            Resolution = 25000
        }, 
        {
            Type = "TicketChance", 
            Value = {
                0.01, 
                0.05
            }, 
            Op = "Add", 
            Chance = 0.01, 
            Bias = {
                20, 
                1
            }
        }, 
        {
            Type = "MovementCollection", 
            Value = {
                1, 
                3
            }, 
            Op = "Add", 
            Chance = 0.02, 
            Bias = {
                20, 
                1
            }, 
            Resolution = 1
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "TreatBondMultiplier", 
                    Value = {
                        0.03, 
                        0.1
                    }, 
                    Op = "Add", 
                    Bias = {
                        5, 
                        1
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.5
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.05
                    }, 
                    Op = "Add", 
                    Bias = {
                        10, 
                        1
                    }
                }, 
                {
                    Type = "PollenValue", 
                    Value = {
                        0.02, 
                        0.08
                    }, 
                    Op = "Add", 
                    Bias = {
                        10, 
                        1
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.01, 
                        0.05
                    }, 
                    Op = "Add", 
                    Bias = {
                        10000, 
                        1
                    }
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.05, 
                        0.12
                    }, 
                    Op = "Add", 
                    Bias = {
                        5, 
                        1
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Tool"
                    }, 
                    Value = {
                        0.1, 
                        0.2
                    }, 
                    Op = "Add", 
                    Bias = {
                        10, 
                        1
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bee Gather"
                    }, 
                    Bias = {
                        10, 
                        1
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.5, 
                        1.5
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }
            }
        }
    }
};
v1["Moon Test Amulet"] = {
    Group = "Moon", 
    Model = "Moon", 
    Mods = {
        {
            Type = "PollenBonus", 
            Value = {
                0.01, 
                0.05
            }, 
            Op = "Add", 
            Bias = {
                20, 
                1
            }
        }
    }
};
v1["Bronze Ant Amulet"] = {
    Group = "Ant", 
    Model = "Bronze Ant", 
    Mods = {
        {
            Type = "BaseProductionRate", 
            Value = {
                0.15, 
                0.35
            }, 
            Op = "Add"
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Silver Ant Amulet"] = {
    Group = "Ant", 
    Model = "Silver Ant", 
    Mods = {
        {
            Type = "BaseProductionRate", 
            Value = {
                0.4, 
                0.6
            }, 
            Op = "Add"
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PlayerMovespeed", 
                    Value = {
                        1
                    }, 
                    Op = "Add", 
                    Resolution = 1
                }, 
                {
                    Type = "CriticalChance", 
                    Value = {
                        0.01
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "CriticalPower", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }
            }
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Gold Ant Amulet"] = {
    Group = "Ant", 
    Model = "Gold Ant", 
    Mods = {
        {
            Type = "BaseProductionRate", 
            Value = {
                0.6, 
                0.8
            }, 
            Op = "Add"
        }, 
        {
            Type = "BeeAttack", 
            Value = {
                0, 
                1
            }, 
            Op = "Add", 
            Resolution = 1, 
            Bias = {
                20, 
                1
            }, 
            Chance = 0.05
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PlayerMovespeed", 
                    Value = {
                        1, 
                        2
                    }, 
                    Op = "Add", 
                    Resolution = 1
                }, 
                {
                    Type = "CriticalChance", 
                    Value = {
                        0.01, 
                        0.02
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }, 
                {
                    Type = "CriticalPower", 
                    Value = {
                        0.1, 
                        0.25
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }
            }
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Diamond Ant Amulet"] = {
    Group = "Ant", 
    Model = "Diamond Ant", 
    Mods = {
        {
            Type = "BaseProductionRate", 
            Value = {
                0.8, 
                0.9
            }, 
            Op = "Add"
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PlayerMovespeed", 
                    Value = {
                        2
                    }, 
                    Op = "Add", 
                    Resolution = 1
                }, 
                {
                    Type = "CriticalChance", 
                    Value = {
                        0.01, 
                        0.02
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }, 
                {
                    Type = "CriticalPower", 
                    Value = {
                        0.25, 
                        0.4
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }
            }
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Supreme Ant Amulet"] = {
    Group = "Ant", 
    Model = "Supreme Ant", 
    Mods = {
        {
            Type = "BaseProductionRate", 
            Value = {
                0.9, 
                1.1
            }, 
            Op = "Add"
        }, 
        {
            Select = 3, 
            Pool = {
                {
                    Type = "PlayerMovespeed", 
                    Value = {
                        2, 
                        3
                    }, 
                    Op = "Add", 
                    Resolution = 1, 
                    Bias = {
                        20, 
                        1
                    }
                }, 
                {
                    Type = "CriticalChance", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add", 
                    Bias = {
                        10, 
                        1
                    }
                }, 
                {
                    Type = "CriticalPower", 
                    Value = {
                        0.35, 
                        0.5
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1
                    }, 
                    Op = "Add", 
                    Resolution = 1, 
                    Bias = {
                        20, 
                        1
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.05
                    }, 
                    Op = "Add", 
                    Bias = {
                        10, 
                        1
                    }
                }
            }
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Bronze Shell Amulet"] = {
    Group = "Shell", 
    Model = "Bronze Shell", 
    Mods = {
        {
            Type = "GooAmount", 
            Value = {
                0.01, 
                0.02
            }, 
            Op = "Add"
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.01, 
                        0.05
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BaseConversionRate", 
                    Value = {
                        2, 
                        6
                    }, 
                    Op = "Add", 
                    Resolution = 1
                }, 
                {
                    Type = "DamageReduction", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Tool"
                    }, 
                    Value = {
                        0.01, 
                        0.03
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.01
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.14
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "GooConversion", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = {
                0.1, 
                0.25
            }, 
            Op = "Add", 
            Params = {
                Zone = "Stump Field"
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Clover Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Spider Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Sunflower Field"
                    }
                }
            }
        }
    }
};
v1["Silver Shell Amulet"] = {
    Group = "Shell", 
    Model = "Silver Shell", 
    Mods = {
        {
            Type = "GooAmount", 
            Value = {
                0.02, 
                0.04
            }, 
            Op = "Add"
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.15, 
                        0.25
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.03, 
                        0.08
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BaseConversionRate", 
                    Value = {
                        6, 
                        10
                    }, 
                    Op = "Add", 
                    Resolution = 1
                }, 
                {
                    Type = "DamageReduction", 
                    Value = {
                        0.03, 
                        0.04
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Tool"
                    }, 
                    Value = {
                        0.03, 
                        0.06
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.02
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "GooConversion", 
                    Value = {
                        0.03, 
                        0.04
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = {
                0.26, 
                0.35
            }, 
            Op = "Add", 
            Params = {
                Zone = "Stump Field"
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Clover Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Spider Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Sunflower Field"
                    }
                }
            }
        }
    }
};
v1["Gold Shell Amulet"] = {
    Group = "Shell", 
    Model = "Gold Shell", 
    Mods = {
        {
            Type = "GooAmount", 
            Value = {
                0.05, 
                0.08
            }, 
            Op = "Add"
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.25, 
                        0.35
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.08, 
                        0.12
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BaseConversionRate", 
                    Value = {
                        12, 
                        15
                    }, 
                    Op = "Add", 
                    Resolution = 1
                }, 
                {
                    Type = "DamageReduction", 
                    Value = {
                        0.04, 
                        0.05
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Tool"
                    }, 
                    Value = {
                        0.06, 
                        0.1
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.21, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "GooConversion", 
                    Value = {
                        0.04, 
                        0.06
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = {
                0.36, 
                0.45
            }, 
            Op = "Add", 
            Params = {
                Zone = "Stump Field"
            }
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Clover Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Spider Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Sunflower Field"
                    }
                }
            }
        }
    }
};
v1["Diamond Shell Amulet"] = {
    Group = "Shell", 
    Model = "Diamond Shell", 
    Mods = {
        {
            Type = "GooAmount", 
            Value = {
                0.08, 
                0.1
            }, 
            Op = "Add"
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.35, 
                        0.4
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.12, 
                        0.15
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BaseConversionRate", 
                    Value = {
                        15, 
                        20
                    }, 
                    Op = "Add", 
                    Resolution = 1
                }, 
                {
                    Type = "DamageReduction", 
                    Value = {
                        0.05, 
                        0.05
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Tool"
                    }, 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.03, 
                        0.04
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.26, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "GooConversion", 
                    Value = {
                        0.06, 
                        0.08
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = {
                0.46, 
                0.55
            }, 
            Bias = {
                5, 
                1
            }, 
            Op = "Add", 
            Params = {
                Zone = "Stump Field"
            }
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Clover Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Spider Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Sunflower Field"
                    }
                }
            }
        }
    }
};
v1["Supreme Shell Amulet"] = {
    Group = "Shell", 
    Model = "Supreme Shell", 
    Mods = {
        {
            Type = "GooAmount", 
            Value = {
                0.11, 
                0.15
            }, 
            Op = "Add"
        }, 
        {
            Select = 2, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.41, 
                        0.5
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.16, 
                        0.2
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BaseConversionRate", 
                    Value = {
                        21, 
                        25
                    }, 
                    Op = "Add", 
                    Resolution = 1
                }, 
                {
                    Type = "DamageReduction", 
                    Value = {
                        0.05, 
                        0.05
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Tool"
                    }, 
                    Value = {
                        0.16, 
                        0.2
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.04, 
                        0.05
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.32, 
                        0.4
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "GooConversion", 
                    Value = {
                        0.08, 
                        0.1
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = {
                0.56, 
                0.65
            }, 
            Bias = {
                5, 
                1
            }, 
            Op = "Add", 
            Params = {
                Zone = "Stump Field"
            }
        }, 
        {
            Select = 3, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.26, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Cactus Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.26, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pineapple Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.26, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Pumpkin Patch"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.26, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Dandelion Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.26, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Clover Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.26, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Spider Field"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.26, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Zone = "Sunflower Field"
                    }
                }
            }
        }
    }
};
v1["Bronze Stick Bug Amulet"] = {
    Group = "Stick Bug", 
    Model = "Bronze Stick Bug", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                25000, 
                100000
            }, 
            Op = "Add", 
            Resolution = 25000
        }, 
        {
            Type = "BaseProductionRate", 
            Value = {
                1.05, 
                1.1
            }, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Tool"
            }, 
            Value = {
                0.01, 
                0.04
            }, 
            Op = "Add", 
            Chance = 0.01
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }, 
                    Chance = 0.02
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }, 
                    Chance = 0.02
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.03
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.2, 
                        0.4
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.03, 
                        0.05
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Blue Bomb"
                    }, 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Red Bomb"
                    }, 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Buzz Bomb"
                    }, 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Bomb"
                    }, 
                    Value = {
                        0.05, 
                        0.08
                    }, 
                    Op = "Add"
                }
            }
        }
    }
};
v1["Silver Stick Bug Amulet"] = {
    Group = "Stick Bug", 
    Model = "Silver Stick Bug", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                100000, 
                150000
            }, 
            Op = "Add", 
            Resolution = 25000
        }, 
        {
            Type = "BaseProductionRate", 
            Value = {
                1.1, 
                1.15
            }, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Tool"
            }, 
            Value = {
                0.05, 
                0.1
            }, 
            Op = "Add", 
            Chance = 0.01
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "MonsterCooldownReduction", 
                    Value = {
                        0.01, 
                        0.03
                    }, 
                    Op = "Add", 
                    Chance = 0.3333333333333333
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add", 
                    Chance = 0.3333333333333333
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }, 
                    Chance = 0.1
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }, 
                    Chance = 0.1
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.03, 
                        0.05
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.41, 
                        0.6
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.05, 
                        0.07
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Blue Bomb"
                    }, 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Red Bomb"
                    }, 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Buzz Bomb"
                    }, 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Bomb"
                    }, 
                    Value = {
                        0.08, 
                        0.12
                    }, 
                    Op = "Add"
                }
            }
        }
    }
};
v1["Gold Stick Bug Amulet"] = {
    Group = "Stick Bug", 
    Model = "Gold Stick Bug", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                150000, 
                200000
            }, 
            Op = "Add", 
            Resolution = 25000
        }, 
        {
            Type = "BaseProductionRate", 
            Value = {
                1.15, 
                1.2
            }, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Tool"
            }, 
            Value = {
                0.1, 
                0.15
            }, 
            Op = "Add", 
            Chance = 0.01
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "MonsterCooldownReduction", 
                    Value = {
                        0.03, 
                        0.04
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.04, 
                        0.06
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Op = "Add", 
                    Chance = 0.25
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }, 
                    Chance = 0.3333333333333333
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }, 
                    Chance = 0.3333333333333333
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        2
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }, 
                    Chance = 0.1
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        2
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }, 
                    Chance = 0.1
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.08
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.61, 
                        0.8
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.07, 
                        0.09
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Blue Bomb"
                    }, 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Red Bomb"
                    }, 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Buzz Bomb"
                    }, 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Bomb"
                    }, 
                    Value = {
                        0.12, 
                        0.15
                    }, 
                    Op = "Add"
                }
            }
        }
    }
};
v1["Diamond Stick Bug Amulet"] = {
    Group = "Stick Bug", 
    Model = "Diamond Stick Bug", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                200000, 
                300000
            }, 
            Bias = {
                3, 
                1
            }, 
            Op = "Add", 
            Resolution = 25000
        }, 
        {
            Type = "BaseProductionRate", 
            Value = {
                1.2, 
                1.25
            }, 
            Op = "Mul"
        }, 
        {
            Type = "PollenBonus", 
            Params = {
                Tag = "Tool"
            }, 
            Value = {
                0.15, 
                0.2
            }, 
            Op = "Add", 
            Chance = 0.01
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "MonsterCooldownReduction", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Bias = {
                        5, 
                        1
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BattleBondMultiplier", 
                    Value = {
                        0.08, 
                        0.15
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }, 
                    Chance = 1
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        1, 
                        1
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }, 
                    Chance = 1
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        2, 
                        2
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }, 
                    Chance = 1
                }, 
                {
                    Type = "BeeAttack", 
                    Value = {
                        2, 
                        2
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }, 
                    Chance = 1
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.1
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.81, 
                        1
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.09, 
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
                        0.25, 
                        0.3
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Red Bomb"
                    }, 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Buzz Bomb"
                    }, 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "PollenBonus", 
                    Params = {
                        Tag = "Bomb"
                    }, 
                    Value = {
                        0.15, 
                        0.15
                    }, 
                    Op = "Add"
                }
            }
        }
    }
};
v1["Bronze Cog Amulet"] = {
    Group = "Cog", 
    Model = "Bronze Cog", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                22500, 
                27500
            }, 
            Op = "Add", 
            Resolution = 500
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.03, 
                        0.06
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.04, 
                        0.08
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bubble"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.04, 
                        0.08
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Flame"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.04, 
                        0.08
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.03, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Event Bee"
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.01, 
                        0.02
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.01, 
                        0.02
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.01, 
                        0.02
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Silver Cog Amulet"] = {
    Group = "Cog", 
    Model = "Silver Cog", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                45000, 
                55000
            }, 
            Op = "Add", 
            Resolution = 500
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.05, 
                        0.08
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.01, 
                        0.02
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bubble"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Flame"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.06, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Event Bee"
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Gold Cog Amulet"] = {
    Group = "Cog", 
    Model = "Gold Cog", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                90000, 
                110000
            }, 
            Op = "Add", 
            Resolution = 1000
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.08, 
                        0.1
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }, 
                {
                    Type = "BeeAttack", 
                    Params = {
                        Color = {
                            "Red", 
                            "Colorless", 
                            "Blue"
                        }
                    }, 
                    Value = {
                        1, 
                        1
                    }, 
                    Op = "Add", 
                    RandomizedParams = true
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.02, 
                        0.03
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bubble"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Flame"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Mark Ability"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.08, 
                        0.1
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Event Bee"
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.03, 
                        0.04
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.03, 
                        0.04
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.03, 
                        0.04
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Diamond Cog Amulet"] = {
    Group = "Cog", 
    Model = "Diamond Cog", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                125000, 
                175000
            }, 
            Op = "Add", 
            Resolution = 2500
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.09, 
                        0.12
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }, 
                {
                    Type = "BeeAttack", 
                    Params = {
                        Color = {
                            "Red", 
                            "Colorless", 
                            "Blue"
                        }
                    }, 
                    Value = {
                        1, 
                        1
                    }, 
                    Op = "Add", 
                    RandomizedParams = true
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.03, 
                        0.05
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bubble"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Flame"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.2, 
                        0.25
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Mark Ability"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Event Bee"
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "SuperCritPower", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.25, 
                        0.5
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "NectarMultiplier", 
                    Value = {
                        0.05, 
                        0.05
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "AbilityTokenLifespan", 
                    Value = {
                        0.05, 
                        0.05
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.04, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.04, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.04, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
v1["Supreme Cog Amulet"] = {
    Group = "Cog", 
    Model = "Supreme Cog", 
    Mods = {
        {
            Type = "ContainerSpace", 
            Value = {
                200000, 
                250000
            }, 
            Op = "Add", 
            Resolution = 5000
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "BeeAttackMultiplier", 
                    Value = {
                        0.1, 
                        0.15
                    }, 
                    Op = "Add", 
                    Bias = {
                        3, 
                        1
                    }
                }, 
                {
                    Type = "BeeAttack", 
                    Params = {
                        Color = {
                            "Red", 
                            "Colorless", 
                            "Blue"
                        }
                    }, 
                    Value = {
                        1, 
                        2
                    }, 
                    Resolution = 1, 
                    Op = "Add", 
                    RandomizedParams = true
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.06, 
                        0.1
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bubble"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Flame"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.25, 
                        0.3
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Bee Gather"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Mark Ability"
                    }
                }, 
                {
                    Type = "PollenBonus", 
                    Value = {
                        0.15, 
                        0.2
                    }, 
                    Op = "Add", 
                    Params = {
                        Tag = "Event Bee"
                    }
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "SuperCritPower", 
                    Value = {
                        0.15, 
                        0.25
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "HoneyFromTokens", 
                    Value = {
                        0.5, 
                        0.75
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "NectarMultiplier", 
                    Value = {
                        0.05, 
                        0.05
                    }, 
                    Op = "Add"
                }, 
                {
                    Type = "AbilityTokenLifespan", 
                    Value = {
                        0.05, 
                        0.1
                    }, 
                    Op = "Add"
                }
            }
        }, 
        {
            Select = 1, 
            Pool = {
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.04, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "White"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.04, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Red"
                    }
                }, 
                {
                    Type = "PollenConversion", 
                    Value = {
                        0.04, 
                        0.05
                    }, 
                    Op = "Add", 
                    Params = {
                        Color = "Blue"
                    }
                }
            }
        }
    }
};
local v23 = false;
(function() --[[ Line: 1235 ]] --[[ Name: initTypes ]]
    -- upvalues: v23 (ref), v1 (copy)
    if v23 then
        return;
    else
        v23 = true;
        local _ = require(game.ReplicatedStorage.Welder);
        for v25, v26 in pairs(v1) do
            local l_FirstChild_0 = script.Icons:FindFirstChild(v25);
            if not l_FirstChild_0 then
                v26.Icon = script.Icons:FindFirstChild("Bronze Ant Amulet").Texture;
            else
                v26.Icon = l_FirstChild_0.Texture;
            end;
            for _, v29 in ipairs(v26.Mods) do
                if v29.Select ~= nil then
                    for _, v31 in ipairs(v29.Pool) do
                        v31.Src = v25;
                        v31.Stack = "Refresh";
                        v31.Transient = true;
                    end;
                else
                    v29.Src = v25;
                    v29.Stack = "Refresh";
                    v29.Transient = true;
                end;
            end;
            require(game.ReplicatedStorage.Buffs).AddType({
                Name = v25, 
                Stack = "Refresh", 
                Mute = true, 
                Equip = true, 
                Color = Color3.fromRGB(0, 241, 255), 
                Icon = v26.Icon, 
                DisplayPermanent = true, 
                BackgroundTransparency = 1, 
                Mods = {}
            });
            if not v26.Icon then
                v26.Icon = "http://www.roblox.com/asset/?id=400591438";
            end;
        end;
        return;
    end;
end)();
local v32 = require(game.ReplicatedStorage.RandomBias);
v0.InitiateModels = function() --[[ Line: 1441 ]] --[[ Name: InitiateModels ]]
    -- upvalues: v1 (copy)
    local v33 = {};
    for _, v35 in pairs(v1) do
        local l_FirstChild_1 = script.Models:FindFirstChild(v35.Model);
        if not l_FirstChild_1 then
            error("no amulet model named " .. v35.Model);
        end;
        if not v33[l_FirstChild_1] then
            v33[l_FirstChild_1] = true;
            local v37 = nil;
            if l_FirstChild_1:FindFirstChild("Rotate") then
                local l_Rotate_0 = l_FirstChild_1.Rotate;
                local l_Value_0 = l_Rotate_0.Value;
                l_Rotate_0:Destroy();
                v37 = Instance.new("CFrameValue");
                v37.Name = "Rotate";
                v37.Value = CFrame.Angles(l_Value_0.X, l_Value_0.Y, l_Value_0.Z);
                v37.Parent = l_FirstChild_1;
            end;
            local l_PrimaryPart_0 = l_FirstChild_1.PrimaryPart;
            if l_PrimaryPart_0 then
                local l_Forward_0 = l_PrimaryPart_0:FindFirstChild("Forward");
                if l_Forward_0 then
                    local l_Unit_0 = l_Forward_0.Position.Unit;
                    local v43, v44, v45 = CFrame.new(Vector3.new(0, 0, 0, 0), l_Unit_0):toEulerAnglesXYZ();
                    if not v37 then
                        v37 = Instance.new("CFrameValue");
                    end;
                    print(v43 .. "," .. v44 .. "," .. v45);
                    v37.Name = "Rotate";
                    v37.Value = CFrame.Angles(v43, v44, v45);
                    v37.Parent = l_FirstChild_1;
                end;
            end;
            require(game.ReplicatedStorage.Welder)(l_FirstChild_1, {
                Anchored = false, 
                CanCollide = false, 
                Lightweight = true
            });
            local v46 = Instance.new("BodyPosition", l_FirstChild_1.PrimaryPart);
            v46.D = 200;
            v46.MaxForce = Vector3.new(30, 30, 30, 0);
            v46.P = 1000;
            local v47 = Instance.new("BodyGyro", l_FirstChild_1.PrimaryPart);
            v47.D = 200;
            v47.MaxTorque = Vector3.new(40, 40, 40, 0);
            v47.P = 1000;
        end;
    end;
end;
v0.GetTypeDef = function(v48) --[[ Line: 1517 ]] --[[ Name: GetTypeDef ]]
    -- upvalues: v1 (copy)
    return v1[v48];
end;
v0.GetGroup = function(v49) --[[ Line: 1522 ]] --[[ Name: GetGroup ]]
    -- upvalues: v1 (copy)
    local v50 = v1[v49];
    if not v50 then
        return nil;
    else
        return v50.Group;
    end;
end;
v0.Generate = function(v51, v52, v53, v54) --[[ Line: 1529 ]] --[[ Name: Generate ]]
    -- upvalues: v1 (copy), v32 (copy), v2 (copy)
    local v55 = v1[v51];
    if not v55 then
        return nil;
    else
        if not v52 then
            v52 = 0;
        end;
        local v56 = {};
        local function v70(v57) --[[ Line: 1557 ]] --[[ Name: pushTemplates ]]
            -- upvalues: v56 (copy), v54 (copy), v52 (ref)
            if not v57.Select then
                table.insert(v56, v57);
                return;
            elseif v57.Chance and math.random() >= v57.Chance then
                return;
            else
                local l_Select_0 = v57.Select;
                if typeof(l_Select_0) == "function" then
                    l_Select_0 = l_Select_0(v54, v52);
                end;
                local v59 = {};
                for _, v61 in ipairs(v57.Pool) do
                    table.insert(v59, v61);
                end;
                local v62 = 0;
                while v62 < l_Select_0 do
                    local v63 = math.random(#v59);
                    local v64 = v59[v63];
                    if v64.RandomizedParams then
                        local v65 = require(game.ReplicatedStorage.DeepCopy)(v64);
                        for v66, v67 in pairs(v65) do
                            v65[v66] = v67;
                        end;
                        for v68, v69 in pairs(v64.Params) do
                            v65.Params[v68] = v69[math.random(#v69)];
                        end;
                        v64 = v65;
                    end;
                    table.remove(v59, v63);
                    table.insert(v56, v64);
                    v62 = v62 + 1;
                end;
                return;
            end;
        end;
        for _, v72 in ipairs(v55.Mods) do
            v70(v72);
        end;
        local v73 = {};
        for _, v75 in ipairs(v56) do
            local v76 = 0;
            local v77 = true;
            if v75.Chance and math.random() >= v75.Chance then
                v77 = false;
            end;
            if v77 then
                if #v75.Value > 1 then
                    local v78 = v75.Value[1];
                    local v79 = v75.Value[2];
                    if v75.LinearWithQuality then
                        local v80 = v79 - v78;
                        local v81 = 1;
                        local l_LinearWithQuality_0 = v75.LinearWithQuality;
                        v76 = v78 + v80 * math.min(v81, v52 / l_LinearWithQuality_0);
                    else
                        local v83 = v75.Bias or {
                            1, 
                            1
                        };
                        local v84 = v83[2] * v52 / math.max(1, v83[1] * (1 - v52));
                        local v85 = v78 + (v79 - v78) * v84;
                        v76 = v32(v78, v79, v85, 1);
                    end;
                    local v86 = v75.Resolution or 0.01;
                    v76 = math.floor(v76 / v86 + 0.5) * v86;
                else
                    v76 = v75.Value[1];
                end;
            end;
            if v76 ~= 0 then
                local v87 = v2.Clone(v75);
                v87.Bias = nil;
                v87.Resolution = nil;
                v87.Value = v76;
                table.insert(v73, v87);
            end;
        end;
        local v88 = {
            Type = v51, 
            Mods = v73
        };
        if v53 then
            v88.Category = "Amulet";
        end;
        return v88;
    end;
end;
v0.Test = function(v89) --[[ Line: 1802 ]] --[[ Name: Test ]]
    -- upvalues: v0 (copy)
    local v90 = v0.Generate("Diamond Ant Pendant", 1);
    require(game.ReplicatedStorage.Buffs).Apply("Diamond Ant Pendant", v89, v90);
end;
v0.Give = function() --[[ Line: 1813 ]] --[[ Name: Give ]]

end;
v0.ModsDescription = function(v91) --[[ Line: 1817 ]] --[[ Name: ModsDescription ]]
    -- upvalues: v2 (copy)
    local v92 = "";
    for _, v94 in ipairs(v91.Mods) do
        v92 = v92 .. "\n" .. v2.Description(v94);
    end;
    return v92;
end;
v0.Init = function(v95, v96) --[[ Line: 1826 ]] --[[ Name: Init ]]
    local l_Pendant_0 = v96.Pendant;
    if not l_Pendant_0 then
        l_Pendant_0 = {
            Type = "None", 
            Mods = {}
        };
        v96.Pendant = l_Pendant_0;
    end;
    if l_Pendant_0.Type ~= "None" then
        require(game.ReplicatedStorage.Buffs).Apply(l_Pendant_0.Type, v95, l_Pendant_0.Mods);
    end;
end;
v0.Exists = function(v98) --[[ Line: 1846 ]] --[[ Name: Exists ]]
    -- upvalues: v1 (copy)
    return v1[v98] ~= nil;
end;
v0.CreateModel = function(v99) --[[ Line: 1850 ]] --[[ Name: CreateModel ]]
    -- upvalues: v1 (copy)
    local v100 = v1[v99];
    if not v100 then
        print("Theres no amulet of type " .. v99);
        return nil;
    else
        local l_FirstChild_2 = script.Models:FindFirstChild(v100.Model);
        if not l_FirstChild_2 then
            print("theres no model of type " .. v100.Model);
            return nil;
        else
            return l_FirstChild_2:Clone();
        end;
    end;
end;
return v0;