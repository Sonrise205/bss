local v0 = {};
local l_Children_0 = game:GetService("Workspace"):WaitForChild("FlowerZones"):GetChildren();
local v2 = {
    White = Color3.fromRGB(250, 250, 250), 
    Red = Color3.fromRGB(225, 51, 16), 
    Blue = Color3.fromRGB(35, 114, 248)
};
for _, v4 in ipairs(l_Children_0) do
    local v5 = "White";
    local l_ColorGroup_0 = v4:FindFirstChild("ColorGroup");
    if l_ColorGroup_0 then
        v5 = l_ColorGroup_0.Value;
    end;
    local _ = v2[v5];
    local l_FirstChild_0 = game.ReplicatedStorage.SmallFieldIcons:FindFirstChild(v4.Name);
    if l_FirstChild_0 then
        l_FirstChild_0 = l_FirstChild_0.Texture;
    end;
    v0[v4.Name .. " Boost"] = {
        Dur = 900, 
        Stack = "Combo", 
        MaxCombo = 4, 
        Color = Color3.fromRGB(255, 228, 81), 
        BackgroundTransparency = 0.4, 
        StacksTracked = true, 
        FieldBoost = true, 
        Icon = l_FirstChild_0, 
        IconColor = Color3.fromRGB(255, 255, 255), 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }
        }
    };
    v0[v4.Name .. " Conversion"] = {
        Dur = 900, 
        Stack = "Combo", 
        MaxCombo = 9, 
        Color = Color3.fromRGB(250, 201, 23), 
        BackgroundTransparency = 0.4, 
        Icon = l_FirstChild_0, 
        IconColor = Color3.fromRGB(255, 255, 255), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "PollenConversion", 
                Value = 0.1, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }
        }
    };
    v0[v4.Name .. " Capacity"] = {
        Dur = 1800, 
        Stack = "Combo", 
        MaxCombo = 9, 
        Color = Color3.fromRGB(170, 138, 109), 
        BackgroundTransparency = 0.4, 
        Icon = l_FirstChild_0, 
        IconColor = Color3.fromRGB(255, 255, 255), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }
        }
    };
    v0[v4.Name .. " Code Buff"] = {
        Dur = 1800, 
        Stack = "Extend", 
        Color = Color3.fromRGB(66, 255, 70), 
        BackgroundTransparency = 0.4, 
        Icon = game.ReplicatedStorage.SmallFieldIcons[v4.Name].Texture, 
        IconColor = Color3.fromRGB(179, 255, 226), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }, 
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }
        }
    };
    v0[v4.Name .. " Code"] = {
        Dur = 1800, 
        Stack = "Extend", 
        Color = Color3.fromRGB(66, 255, 70), 
        BackgroundTransparency = 0.4, 
        Icon = game.ReplicatedStorage.SmallFieldIcons[v4.Name].Texture, 
        IconColor = Color3.fromRGB(179, 255, 226), 
        RBCDisable = true, 
        Mods = {
            {
                Type = "PollenBonus", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }, 
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }
        }
    };
    local v9 = {
        ["Dandelion Field"] = {
            {
                Type = "BeeAbilityRate", 
                Value = 0.1, 
                Op = "Add"
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Sunflower Field"] = {
            {
                Type = "PollenBonus", 
                Value = 1.05, 
                Op = "Mul"
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Spider Field"] = {
            {
                Type = "MonsterCooldownReduction", 
                Value = 0.05, 
                Op = "Add"
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Pineapple Patch"] = {
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Color = "White"
                }
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Pumpkin Patch"] = {
            {
                Type = "ContainerSpaceMultiplier", 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "BaseConversionRate", 
                Value = 50, 
                Op = "Add"
            }
        }, 
        ["Clover Field"] = {
            {
                Type = "BeePollenBonus", 
                Value = 1.25, 
                Op = "Mul"
            }, 
            {
                Type = "Luck", 
                Value = 0.15, 
                Op = "Add"
            }
        }, 
        ["Mushroom Field"] = {
            {
                Type = "PollenBonus", 
                Value = 1.1, 
                Op = "Mul", 
                Params = {
                    Color = "Red"
                }
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Blue Flower Field"] = {
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul", 
                Params = {
                    Tag = "Bubble"
                }
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Bamboo Field"] = {
            {
                Type = "PollenBonus", 
                Value = 1.1, 
                Op = "Mul", 
                Params = {
                    Color = "Blue"
                }
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Strawberry Field"] = {
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Tag = "Red Bomb"
                }
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Rose Field"] = {
            {
                Type = "BeeAttackMultiplier", 
                Value = 0.1, 
                Op = "Add"
            }, 
            {
                Type = "BaseConversionRate", 
                Value = 50, 
                Op = "Add"
            }
        }, 
        ["Pine Tree Forest"] = {
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Tag = "Blue Bomb"
                }
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Coconut Field"] = {
            {
                Type = "CoconutPollen", 
                Value = 2.5, 
                Op = "Mul"
            }, 
            {
                Type = "PollenBonus", 
                Value = 1.1, 
                Op = "Mul", 
                Params = {
                    Color = "White"
                }
            }
        }, 
        ["Mountain Top Field"] = {
            {
                Type = "PollenBonus", 
                Params = {
                    Tag = "Tool"
                }, 
                Value = 0.25, 
                Op = "Add"
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Cactus Field"] = {
            {
                Type = "PollenBonus", 
                Value = 1.5, 
                Op = "Mul", 
                Params = {
                    Tag = "Buzz Bomb"
                }
            }, 
            {
                Type = "BaseConversionRate", 
                Value = 50, 
                Op = "Add"
            }
        }, 
        ["Stump Field"] = {
            {
                Type = "GooAmount", 
                Value = 1.1, 
                Op = "Mul"
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }, 
        ["Pepper Patch"] = {
            {
                Type = "PollenBonus", 
                Value = 1.25, 
                Op = "Mul", 
                Params = {
                    Tag = "Flame"
                }
            }, 
            {
                Type = "ConversionAtHive", 
                Value = 1.25, 
                Op = "Mul"
            }
        }
    };
    local v10 = {
        {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.5, 
            Op = "Mul", 
            Params = {
                Zone = v4.Name
            }
        }, 
        {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Zone = v4.Name
            }
        }
    };
    local v11 = v9[v4.Name];
    if v11 then
        for _, v13 in ipairs(v11) do
            table.insert(v10, v13);
        end;
    end;
    v0[v4.Name .. " Market Boost"] = {
        Dur = 1800, 
        Stack = "Extend", 
        Color = Color3.fromRGB(66, 255, 70), 
        BackgroundTransparency = 0.4, 
        Icon = l_FirstChild_0, 
        IconColor = Color3.fromRGB(255, 255, 255), 
        RBCDisable = true, 
        Mods = v10
    };
    local _ = {
        ["Dandelion Field"] = 0.25, 
        ["Sunflower Field"] = 0.25, 
        ["Mushroom Field"] = 0.25, 
        ["Blue Flower Field"] = 0.25, 
        ["Spider Field"] = 0.2, 
        ["Pineapple Patch"] = 0.2, 
        ["Pumpkin Patch"] = 0.2, 
        ["Clover Field"] = 0.2, 
        ["Bamboo Field"] = 0.15, 
        ["Strawberry Field"] = 0.15, 
        ["Rose Field"] = 0.15, 
        ["Pine Tree Forest"] = 0.15, 
        ["Cactus Field"] = 0.15, 
        ["Stump Field"] = 0.1, 
        ["Coconut Field"] = 0.1, 
        ["Mountain Top Field"] = 0.1, 
        ["Pepper Patch"] = 0.1
    };
    local v15 = ({
        ["Dandelion Field"] = 0.06, 
        ["Sunflower Field"] = 0.06, 
        ["Mushroom Field"] = 0.06, 
        ["Blue Flower Field"] = 0.06, 
        ["Spider Field"] = 0.05, 
        ["Pineapple Patch"] = 0.05, 
        ["Pumpkin Patch"] = 0.05, 
        ["Clover Field"] = 0.05, 
        ["Bamboo Field"] = 0.04, 
        ["Strawberry Field"] = 0.04, 
        ["Rose Field"] = 0.04, 
        ["Pine Tree Forest"] = 0.04, 
        ["Cactus Field"] = 0.06, 
        ["Stump Field"] = 0.03, 
        ["Coconut Field"] = 0.03, 
        ["Mountain Top Field"] = 0.03, 
        ["Pepper Patch"] = 0.03
    })[v4.Name] or 0.1;
    v0[v4.Name .. " Winds"] = {
        Dur = 1800, 
        Stack = "Combo", 
        MaxCombo = 15, 
        Color = Color3.fromRGB(231, 248, 255), 
        BackgroundTransparency = 0.4, 
        Icon = l_FirstChild_0, 
        IconColor = Color3.fromRGB(255, 255, 255), 
        Mods = {
            {
                Type = "PollenConversion", 
                MinValue = 0.2, 
                ValuePerStack = 0.0214286, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }, 
            {
                Type = "PollenBonus", 
                MinValue = 0.25 + v15, 
                ValuePerStack = v15, 
                Op = "Add", 
                Params = {
                    Zone = v4.Name
                }
            }, 
            {
                Type = "PollenBonus", 
                MinValue = 0.01, 
                ValuePerStack = 0.01, 
                Op = "Add", 
                Params = {
                    Color = "White"
                }
            }
        }
    };
end;
return v0;