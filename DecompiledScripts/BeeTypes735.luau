local v0 = {};
local v1 = {
    "Common", 
    "Rare", 
    "Epic", 
    "Legendary", 
    "Mythic", 
    "Event"
};
local v2 = false;
local v3 = {};
for _, v5 in ipairs(v1) do
    v3[v5] = script:FindFirstChild("Color" .. v5).Value;
end;
local v6 = {
    None = Color3.fromRGB(230, 235, 238), 
    Red = Color3.fromRGB(234, 75, 71), 
    Blue = Color3.fromRGB(91, 159, 237)
};
local v7 = {
    "None", 
    "Red", 
    "Blue"
};
local function _(v8, v9, v10) --[[ Line: 40 ]] --[[ Name: rgb ]]
    return Color3.fromRGB(v8, v9, v10);
end;
local v12 = {
    Black = Color3.fromRGB(27, 42, 53), 
    Yellow = Color3.fromRGB(229, 207, 56), 
    Grey = Color3.fromRGB(159, 159, 159), 
    White = Color3.fromRGB(241, 241, 241), 
    LionOrange = Color3.fromRGB(229, 178, 56), 
    TabbyOrange = Color3.fromRGB(249, 157, 39), 
    TabbyBrown = Color3.fromRGB(100, 73, 38), 
    RagePeach = Color3.fromRGB(231, 167, 105), 
    Maroon = Color3.fromRGB(157, 41, 22), 
    Blue = Color3.fromRGB(59, 142, 209), 
    Red = Color3.fromRGB(243, 73, 45), 
    DarkBlue = Color3.fromRGB(59, 94, 157), 
    LightBlue = Color3.fromRGB(175, 215, 246), 
    Green = Color3.fromRGB(50, 190, 78), 
    Teal = Color3.fromRGB(33, 255, 172), 
    Pink = Color3.fromRGB(242, 129, 255), 
    BabyBlue = Color3.fromRGB(136, 220, 232), 
    BearBrown = Color3.fromRGB(160, 95, 53)
};
local v13 = {};
v0.GetSpecialDiscoveryTypes = function() --[[ Line: 68 ]] --[[ Name: GetSpecialDiscoveryTypes ]]
    -- upvalues: v13 (copy)
    return v13;
end;
local l_Description_0 = require(game.ReplicatedStorage.FlameReference).Description;
local v15 = {
    ["Gathering Bubbles"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Gathering Bubbles ]</font></stroke>\n35% chance (50% if Gifted) to spawn a Bubble when gathering. If any player touches it, it pops, collecting [4 Red / 6 White / 8 Blue] pollen (+5% per bee's level, +15% per Gifted Blue Bee type in your hive) from 29 nearby flowers and causing them to replenish.", 
    ["Gathering Bubbles+"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Gathering Bubbles+ ]</font></stroke>\n65% chance (85% if Gifted) to spawn a Bubble when gathering. If any player touches it, it pops, collecting [4 Red / 6 White / 8 Blue] pollen (+5% per bee's level, +15% per Gifted Blue Bee type in your hive) from 29 nearby flowers and causing them to replenish.", 
    ["Gathering Flames"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">" .. "[ Passive: Gathering Flames ]" .. "</font></stroke>" .. "\n35% chance (50% if Gifted) to spawn a Flame when gathering. " .. l_Description_0, 
    ["Gathering Flames+"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">" .. "[ Passive: Gathering Flames+ ]" .. "</font></stroke>" .. "\n65% chance (85% if Gifted) to spawn a Flame when gathering. " .. l_Description_0, 
    ["Steam Engine"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Steam Engine ]</font></stroke>\nThis bee's movespeed and gather speed dramatically increase by up to 100% with Flame Heat.", 
    ["Fuzzy Coat"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Fuzzy Coat ]</font></stroke>\nThis bee may pollinate up to 5 nearby flowers (9 if Gifted) every time it gathers. Pollinated flowers are temporarily upgraded to grant and store more pollen and grow faster. Lower tier flowers have a higher chance of being pollinated.", 
    ["Balloon Enthusiast"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Balloon Enthusiast ]</font></stroke>\nWhen converting from Balloons, this bee has x3 convert amount. Additionally, this bee's base attack scales up to x3 with Balloon Blessing.", 
    ["Shimmering Honey"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Shimmering Honey ]</font></stroke>\nWhen converting at the hive, this bee grants 25% bonus honey (+2.5% per lvl). This bonus is doubled if Gifted.", 
    Sniper = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Sniper ]</font></stroke>\nIn battle, this bee uses slow long ranged shots that are more accurate and deal x2 damage. The accuracy is calculated as if the bee was 1 level higher (2 if Gifted), and it can never be below 5%. If the shot is a Critical Hit, the reload time after shots is reduced by half. If it's a Super-Crit, it's reduced by 75%.", 
    ["Nectar Lover"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Nectar Lover ]</font></stroke>\nThis bee is twice as likely to sip Nectar from Planters. When it does, it gathers twice as much Nectar.", 
    ["Drive Expansion"] = "<stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\">[ Passive: Drive Expansion ]</font></stroke>\nUsing a Drive <stroke color=\"#1b2a35\" joins=\"round\" thickness=\"1.5\" transparency=\"0\"><font color=\"#f5e264\"> while this bee is active in Robo Bear's Challenge </font></stroke> permanently enhances the bee, increasing the Corruption of its abilities and granting it stats. Additionally, it Corrupts the field you're standing in by an amount proportional to the number of flowers that match the Drive's color (Glitched Drives corrupt all fields equally). The stats gained per Drive are:\n\n- Red Drive: +0.03 Attack\n- Blue Drive: +2 Convert Amount\n- White Drive: +0.25 Gather Amount\n- Glitched Drive: +0.05% Ability Rate\n\n\226\128\162 Every 10 Glitched Drive Enhancements also grants a Hive Bonus of 0.03% Ability Duplication Chance.\n\n\226\128\162 Digital Bee can be enhanced with up to 500 of each type of Drive. You can view the number of enhancements by clicking on Digital Bee's hive slot.\n\n\226\128\162 Upon maxing out with all 2000 Drives, Digital Bee gains +10 movespeed, and its Ability Duplication Chance Hive Bonus is increased by 0.5%."
};
local v16 = {
    GatherTime = 4, 
    GatherAmount = 10, 
    GatherRange = 16, 
    HoneyProductionTime = 4, 
    HoneyProductionAmount = 80, 
    SleepTime = 15, 
    Description = "An ordinary bee. Well rounded and hard working!", 
    Rarity = "Common", 
    FaceTexture = "rbxgameasset://Images/BeeFace1 (1)", 
    AttackPower = 1, 
    AttackMultiplier = 1, 
    AttackDelay = 0.5, 
    MaxEnergy = 20, 
    Movespeed = 14, 
    AbilityRate = 1, 
    ColorType = "None", 
    FaceColor = v12.White, 
    Stripped = true, 
    WhiteGatherBonus = 1, 
    RedGatherBonus = 1, 
    BlueGatherBonus = 1, 
    CriticalChance = 0, 
    SuperCritChance = 0, 
    InstantConversion = 0, 
    GatherBubbleChance = 0, 
    GatherFlameSpireChance = 0, 
    GatherPollinateChance = 0, 
    PlanterVisitMultiplier = 1, 
    PlanterNectarMultiplier = 1, 
    PlanterGrowthMultiplier = 1, 
    GatherPowers = {
        White = 10, 
        Red = 10, 
        Blue = 10
    }, 
    Tastes = {
        Fields = {
            Likes = {
                "Clover Field", 
                "Sunflower Field", 
                "Mountain Top Field"
            }, 
            Hates = {
                "Spider Field"
            }
        }, 
        Treats = {
            Likes = {
                "SunflowerSeed"
            }
        }
    }, 
    Bonuses = {}, 
    BonusesDesc = "", 
    Abilities = {
        {
            "Inspire", 
            1
        }
    }, 
    PassiveAbilityDescriptions = {}, 
    GiftedBonuses = {}, 
    GiftedPerk = nil, 
    GiftedPerks = nil, 
    GiftedPerkDesc = "x1.2 Pollen", 
    HiveConvertBonusHoney = 0, 
    HiveConvertBonusHoneyPerLvl = 0, 
    BalloonConvertMul = 1, 
    BalloonConvertBonusHoney = 0
};
local v17 = {
    Basic = {
        ID = 1, 
        StripeColor = Color3.fromRGB(229, 207, 56), 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 1.2, 
            Op = "Mul"
        }, 
        Abilities = {}
    }, 
    Bomber = {
        Description = "This crafty bee makes bombs which collect pollen from all nearby flowers.", 
        FaceTexture = "rbxgameasset://Images/BeeFaceBomber", 
        ID = 2, 
        Rarity = "Rare", 
        StripeColor = v12.Black, 
        Bonuses = {
            Movespeed = {
                Mul = 1.1
            }, 
            HoneyProductionAmount = {
                Add = 40
            }, 
            AttackPower = {
                Add = 1
            }
        }, 
        BonusesDesc = "+10% Movespeed, +40 Convert Amount, +1 Attack", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 1.1, 
            Op = "Mul", 
            Params = {
                Tag = "Bomb"
            }
        }, 
        GiftedPerkDesc = "x1.1 Bomb Pollen", 
        Abilities = {
            {
                "Buzz Bomb", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Dandelion Field", 
                    "Cactus Field"
                }, 
                Hates = {
                    "Pumpkin Patch"
                }
            }, 
            Treats = {
                Likes = {
                    "SunflowerSeed"
                }
            }
        }
    }, 
    Rascal = {
        Description = "A mischevious bee who moves quick and hits hard. Keep an eye out on this one!", 
        FaceTexture = "rbxgameasset://Images/rascal", 
        Rarity = "Rare", 
        ColorType = "Red", 
        ID = 3, 
        FaceColor = v12.Red, 
        StripeColor = v12.Red, 
        Bonuses = {
            Movespeed = {
                Mul = 1.15
            }, 
            AttackPower = {
                Add = 2
            }
        }, 
        BonusesDesc = "+15% Movespeed, +2 Attack", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "Red Bomb"
            }
        }, 
        GiftedPerkDesc = "x1.25 Red Bomb Pollen", 
        Abilities = {
            {
                "Red Bomb", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Rose Field", 
                    "Mushroom Field"
                }, 
                Hates = {
                    "Pine Tree Forest"
                }
            }, 
            Treats = {
                Likes = {
                    "Strawberry"
                }
            }
        }
    }, 
    Bumble = {
        Description = "A mellow fellow who moves a little slow, but works harder and longer than others.", 
        FaceTexture = "rbxgameasset://Images/BeeFaceBumble", 
        Rarity = "Rare", 
        ColorType = "Blue", 
        FaceColor = v12.Blue, 
        StripeColor = v12.Blue, 
        ID = 4, 
        Bonuses = {
            MaxEnergy = {
                Mul = 2
            }, 
            GatherAmount = {
                Add = 8
            }, 
            Movespeed = {
                Mul = 0.75
            }
        }, 
        BonusesDesc = "+100% Energy, +8 Gather Amount, -25% Movespeed", 
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.1, 
            Op = "Mul"
        }, 
        GiftedPerkDesc = "x1.1 Capacity", 
        Abilities = {
            {
                "Blue Bomb", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Blue Flower Field", 
                    "Stump Field"
                }, 
                Hates = {
                    "Mushroom Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Cool = {
        Description = "A sarcastic bee who's a little better than the others. Sometimes boosts pollen from Blue flowers.", 
        FaceTexture = "rbxgameasset://Images/cool", 
        Rarity = "Rare", 
        ColorType = "Blue", 
        BodyColor = v12.DarkBlue, 
        FaceColor = v12.LightBlue, 
        StripeColor = v12.Blue, 
        ID = 5, 
        Bonuses = {
            GatherTime = {
                Mul = 0.75
            }, 
            HoneyProductionAmount = {
                Add = 40
            }, 
            AttackPower = {
                Add = 1
            }
        }, 
        BonusesDesc = "+25% Gather Speed, +40 Convert Amount, +1 Attack", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 1.1, 
            Op = "Mul", 
            Params = {
                Color = "Blue"
            }
        }, 
        GiftedPerkDesc = "x1.1 Blue Pollen", 
        Abilities = {
            {
                "Blue Boost", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Bamboo Field", 
                    "Pine Tree Forest"
                }, 
                Hates = {
                    "Strawberry Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Brave = {
        Description = "This loyal bee will do anything to protect its owner.", 
        FaceTexture = "rbxgameasset://Images/BeeFaceBrave", 
        Rarity = "Rare", 
        BodyColor = v12.Grey, 
        FaceColor = v12.Black, 
        StripeColor = v12.White, 
        ID = 6, 
        Bonuses = {
            Movespeed = {
                Mul = 1.2
            }, 
            MaxEnergy = {
                Mul = 1.5
            }, 
            HoneyProductionAmount = {
                Add = 120
            }, 
            AttackPower = {
                Add = 5
            }
        }, 
        BonusesDesc = "+20% Movespeed, +50% Energy, +120 Convert Amount, +5 Attack", 
        GiftedPerk = {
            Type = "BeeAttack", 
            Value = 1, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+1 Bee Attack", 
        Abilities = {}, 
        Tastes = {
            Fields = {
                Likes = {
                    "Spider Field", 
                    "Clover Field"
                }, 
                Hates = {
                    "Dandelion Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }, 
                Hates = {
                    "Blueberry"
                }
            }
        }
    }, 
    Hasty = {
        Description = "A quick bee who always zips arounds. Sometimes it even makes YOU move faster.", 
        FaceTexture = "rbxgameasset://Images/hasty", 
        Rarity = "Rare", 
        BodyColor = v12.White, 
        FaceColor = v12.Black, 
        StripeColor = v12.Yellow, 
        ID = 7, 
        Bonuses = {
            Movespeed = {
                Mul = 1.4
            }, 
            GatherTime = {
                Mul = 0.75
            }, 
            HoneyProductionTime = {
                Mul = 0.75
            }
        }, 
        BonusesDesc = "+40% Movespeed, +25% Gather and Convert Speed", 
        GiftedPerk = {
            Type = "PlayerMovespeed", 
            Value = 1.15, 
            Op = "Mul"
        }, 
        GiftedPerkDesc = "+15% Player Movespeed", 
        Abilities = {
            {
                "Haste", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Sunflower Field", 
                    "Cactus Field"
                }, 
                Hates = {
                    "Pumpkin Patch", 
                    "Stump Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }, 
                Hates = {
                    "Strawberry"
                }
            }
        }
    }, 
    Rad = {
        Description = "A stylish bee with a taste for red flowers. Everyone wants to be this bee.", 
        FaceTexture = "rbxgameasset://Images/rad", 
        Rarity = "Rare", 
        ColorType = "Red", 
        FaceColor = v12.Maroon, 
        StripeColor = v12.Maroon, 
        ID = 8, 
        Bonuses = {
            HoneyProductionTime = {
                Mul = 0.75
            }, 
            GatherAmount = {
                Add = 3
            }
        }, 
        BonusesDesc = "+25% Convert Speed, +3 Gather Amount", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 1.1, 
            Op = "Mul", 
            Params = {
                Color = "Red"
            }
        }, 
        GiftedPerkDesc = "x1.1 Red Pollen", 
        Abilities = {
            {
                "Red Boost", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Rose Field", 
                    "Mushroom Field"
                }, 
                Hates = {
                    "Pine Tree Forest"
                }
            }, 
            Treats = {
                Likes = {
                    "Strawberry"
                }, 
                Hates = {
                    "Blueberry"
                }
            }
        }
    }, 
    Looker = {
        Description = "This silent bee is always watching and gaining valuable insights.", 
        Rarity = "Rare", 
        StripeColor = v12.Black, 
        ID = 9, 
        PrecoloredFace = true, 
        Bonuses = {
            HoneyProductionAmount = {
                Add = 80
            }, 
            GatherAmount = {
                Add = 3
            }, 
            CriticalChance = {
                Add = 0.05
            }
        }, 
        BonusesDesc = "+80 Convert Amount, +3 Gather Amount, +5% Critical Chance", 
        GiftedPerk = {
            Type = "CriticalPower", 
            Value = 0.25, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+25% Critical Power", 
        Abilities = {
            {
                "Focus", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Clover Field", 
                    "Mountain Top Field"
                }, 
                Hates = {
                    "Sunflower Field", 
                    "Pepper Patch"
                }
            }, 
            Treats = {
                Likes = {
                    "SunflowerSeed"
                }
            }
        }
    }, 
    Stubborn = {
        Description = "A hardheaded bee who can't be bossed around. It tells others where to go.", 
        Rarity = "Rare", 
        ID = 10, 
        Bonuses = {
            Movespeed = {
                Mul = 0.85
            }, 
            HoneyProductionTime = {
                Mul = 0.75
            }, 
            AttackPower = {
                Add = 1
            }
        }, 
        BonusesDesc = "-15% Movespeed, +25% Convert Speed, +1 Attack", 
        GiftedPerk = {
            Type = "AbilityTokenLifespan", 
            Value = 0.15, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+15% Ability Token Lifespan", 
        Abilities = {
            {
                "Pollen Mark", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Dandelion Field", 
                    "Pineapple patch"
                }, 
                Hates = {
                    "Rose Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Strawberry"
                }
            }
        }
    }, 
    Shocked = {
        Description = "This bee is startled by everything it comes acrossed. It has learned special talents to cope.", 
        FaceTexture = "rbxgameasset://Images/shocked", 
        Rarity = "Epic", 
        ID = 11, 
        StripeColor = v12.White, 
        Bonuses = {
            Movespeed = {
                Mul = 1.4
            }, 
            HoneyProductionTime = {
                Mul = 0.5
            }, 
            SleepTime = {
                Mul = 0.5
            }, 
            AttackPower = {
                Add = 1
            }
        }, 
        BonusesDesc = "+40% Movespeed, +50% Convert Speed, +1 Attack, -50% Sleep Time", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 1.1, 
            Op = "Mul", 
            Params = {
                Color = "White"
            }
        }, 
        GiftedPerkDesc = "x1.1 White Pollen", 
        Abilities = {
            {
                "Haste", 
                1
            }, 
            {
                "Token Link", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Spider Field", 
                    "Pineapple Patch"
                }, 
                Hates = {
                    "Mushroom Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }
            }
        }
    }, 
    Demo = {
        Description = "An elite Bomber Bee who has worked its way up the ranks. It is an expert in explosives.", 
        FaceTexture = "rbxgameasset://Images/demo", 
        Rarity = "Epic", 
        FaceColor = v12.Yellow, 
        StripeColor = v12.Yellow, 
        ID = 12, 
        Bonuses = {
            Movespeed = {
                Mul = 1.2
            }, 
            HoneyProductionAmount = {
                Add = 250
            }, 
            AttackPower = {
                Add = 2
            }
        }, 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "Buzz Bomb"
            }
        }, 
        GiftedPerkDesc = "x1.25 Buzz Bomb Pollen", 
        BonusesDesc = "+20% Movespeed, +170 Convert Amount, +2 Attack", 
        Abilities = {
            {
                "Buzz Bomb+", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Cactus Field", 
                    "Dandelion Field"
                }, 
                Hates = {
                    "Rose Field"
                }
            }, 
            Treats = {
                Likes = {
                    "SunflowerSeed"
                }
            }
        }
    }, 
    Bubble = {
        Description = "As a larva, this bee lived in the ocean. It loves Blue flowers cause they remind it of home.", 
        FaceTexture = "rbxgameasset://Images/BeeFaceBubble", 
        Rarity = "Epic", 
        ColorType = "Blue", 
        FaceColor = v12.Blue, 
        StripeColor = v12.Blue, 
        ID = 13, 
        Bonuses = {
            Movespeed = {
                Mul = 1.15
            }, 
            HoneyProductionAmount = {
                Add = 80
            }, 
            AttackPower = {
                Add = 2
            }, 
            GatherBubbleChance = {
                Add = 0.35
            }
        }, 
        GiftedBonues = {
            GatherBubbleChance = {
                Add = 0.15
            }
        }, 
        BonusesDesc = "+15% Movespeed, +80 Convert Amount, +2 Attack.", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bubble"
            }, 
            Value = 1.25, 
            Op = "Mul"
        }, 
        GiftedPerkDesc = "x1.25 Bubble Pollen", 
        Abilities = {
            {
                "Blue Bomb", 
                1
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Gathering Bubbles"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pine Tree Forest", 
                    "Blue Flower Field"
                }, 
                Hates = {
                    "Strawberry Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Rage = {
        Description = "A very angry bee who has been wronged its whole life. It harnesses its rage to become more powerful.", 
        FaceTexture = "rbxgameasset://Images/rage", 
        Rarity = "Epic", 
        ColorType = "Red", 
        ID = 14, 
        FaceColor = v12.Red, 
        StripeColor = v12.Red, 
        Bonuses = {
            Movespeed = {
                Mul = 1.1
            }, 
            AttackPower = {
                Add = 4
            }
        }, 
        BonusesDesc = "+4 Attack, +10% Movespeed", 
        GiftedPerk = {
            Type = "BeeAttackMultiplier", 
            Value = 0.1, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+10% Bee Attack", 
        Abilities = {
            {
                "Rage", 
                1
            }, 
            {
                "Token Link", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Rose Field", 
                    "Spider Field"
                }, 
                Hates = {
                    "Blue Flower Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Strawberry"
                }
            }
        }
    }, 
    Frosty = {
        Description = "A bee made of snow. It magically came to life after someone put a top hat on its head.", 
        FaceTexture = "rbxgameasset://Images/frosty", 
        Rarity = "Epic", 
        ColorType = "Blue", 
        ID = 15, 
        FaceColor = v12.Blue, 
        StripeColor = v12.Blue, 
        Bonuses = {
            MaxEnergy = {
                Mul = 1.25
            }, 
            Movespeed = {
                Mul = 0.8
            }, 
            AttackPower = {
                Add = 1
            }
        }, 
        BonusesDesc = "+25% Energy, -20% Movespeed, +1 Attack", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 1.25, 
            Op = "Mul", 
            Params = {
                Tag = "Blue Bomb"
            }
        }, 
        GiftedPerkDesc = "x1.25 Blue Bomb Pollen", 
        Abilities = {
            {
                "Blue Boost", 
                1
            }, 
            {
                "Blue Bomb+", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Blue Flower Field", 
                    "Mountain Top Field"
                }, 
                Hates = {
                    "Mushroom Field", 
                    "Pepper Patch"
                }
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Exhausted = {
        Description = "This bee suffers from insomnia. It moves slowly, but it never has to sleep.", 
        FaceTexture = "rbxgameasset://Images/exhausted", 
        Rarity = "Epic", 
        ID = 16, 
        StripeColor = v12.Grey, 
        Bonuses = {
            Movespeed = {
                Mul = 0.75
            }, 
            GatherTime = {
                Mul = 1.15
            }, 
            HoneyProductionAmount = {
                Add = 160
            }, 
            AttackPower = {
                Add = 1
            }, 
            MaxEnergy = {
                Mul = 999999999999, 
                Desc = "Never has to sleep."
            }
        }, 
        BonusesDesc = "-15% Movespeed and Gather Speed, +160 Convert Amount, +1 Attack.\n Doesn't require sleep.", 
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier", 
            Value = 0.2, 
            Params = {
                Color = "White"
            }, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+20% White Field Capacity", 
        Abilities = {
            {
                "Buzz Bomb", 
                1
            }, 
            {
                "Token Link", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Sunflower Field", 
                    "Dandelion Field", 
                    "Stump Field"
                }, 
                Hates = {
                    "Cactus Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }
            }
        }
    }, 
    Bucko = {
        Description = "Leader of the Blue bees, and a long time rival of Riley Bee. Its tenacity is its greatest strength.", 
        FaceTexture = "rbxgameasset://Images/BeeFaceBucko", 
        Rarity = "Epic", 
        ColorType = "Blue", 
        FaceColor = v12.Blue, 
        StripeColor = v12.Blue, 
        ID = 17, 
        Bonuses = {
            Movespeed = {
                Mul = 1.1
            }, 
            MaxEnergy = {
                Mul = 1.5
            }, 
            AttackPower = {
                Add = 5
            }, 
            HoneyProductionTime = {
                Mul = 0.75
            }, 
            GatherAmount = {
                Add = 7
            }
        }, 
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier", 
            Value = 0.2, 
            Params = {
                Color = "Blue"
            }, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+20% Blue Field Capacity", 
        BonusesDesc = "+10% Movespeed, +50% Energy, +5 Attack, +7 Gather Amount, +25% Convert Speed", 
        Abilities = {
            {
                "Blue Boost", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pine Tree Forest", 
                    "Bamboo Field", 
                    "Blue Flower Field"
                }, 
                Hates = {
                    "Rose Field", 
                    "Strawberry Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Riley = {
        Description = "Leader of the Red bees, and a long time rival of Bucko Bee. Its fiery nature has elevated it above the rest.", 
        FaceTexture = "rbxgameasset://Images/riley", 
        Rarity = "Epic", 
        ColorType = "Red", 
        FaceColor = v12.Red, 
        StripeColor = v12.Red, 
        ID = 18, 
        Bonuses = {
            Movespeed = {
                Mul = 1.1
            }, 
            MaxEnergy = {
                Mul = 1.25
            }, 
            AttackPower = {
                Add = 5
            }, 
            HoneyProductionAmount = {
                Add = 60
            }, 
            GatherTime = {
                Mul = 0.5
            }
        }, 
        BonusesDesc = "+10% Movespeed, +25% Energy, +5 Attack, +50% Gather Speed, +60 Convert Amount", 
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier", 
            Value = 0.2, 
            Params = {
                Color = "Red"
            }, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+20% Red Field Capacity", 
        Abilities = {
            {
                "Red Boost", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Rose Field", 
                    "Strawberry Field", 
                    "Mushroom Field"
                }, 
                Hates = {
                    "Pine Tree Forest", 
                    "Bamboo Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Strawberry"
                }
            }
        }
    }, 
    Honey = {
        Description = "A satisfied bee always full with the finest honey. If you're lucky it will share some.", 
        Rarity = "Epic", 
        FaceColor = v12.Black, 
        StripeColor = v12.Black, 
        ID = 19, 
        Bonuses = {
            HoneyProductionAmount = {
                Add = 280
            }, 
            HoneyProductionTime = {
                Mul = 0.5
            }, 
            AttackPower = {
                Add = 1
            }
        }, 
        BonusesDesc = "+280 Convert Amount, +50% Convert Speed, +1 Attack", 
        GiftedPerk = {
            Type = "HoneyFromTokens", 
            Value = 1.5, 
            Op = "Mul"
        }, 
        GiftedPerkDesc = "x1.5 Honey From Tokens", 
        Abilities = {
            {
                "Honey Gift", 
                1
            }, 
            {
                "Honey Mark", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Mountain Top Field", 
                    "Pumpkin Patch"
                }, 
                Hates = {
                    "Spider Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }
            }
        }
    }, 
    Fire = {
        Description = "As an egg, this bee was accidentally left in the trunk of a car in the middle of the summer for over 3 days!", 
        FaceTexture = "", 
        Rarity = "Epic", 
        ColorType = "Red", 
        FaceColor = v12.Yellow, 
        StripeColor = v12.Red, 
        ID = 20, 
        Bonuses = {
            Movespeed = {
                Mul = 0.8
            }, 
            MaxEnergy = {
                Mul = 1.25
            }, 
            AttackPower = {
                Add = 3
            }, 
            GatherFlameSpireChance = {
                Add = 0.35
            }
        }, 
        GiftedBonuses = {
            GatherFlameSpireChance = {
                Add = 0.15
            }
        }, 
        BonusesDesc = "-20% Movespeed, +25% Energy, +3 Attack.", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Params = {
                Tag = "Flame"
            }, 
            Value = 1.25, 
            Op = "Mul"
        }, 
        GiftedPerkDesc = "x1.25 Flame Pollen", 
        Abilities = {
            {
                "Red Bomb+", 
                1
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Gathering Flames"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Mushroom Field", 
                    "Strawberry Field"
                }, 
                Hates = {
                    "Pine Tree Forest"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }
            }
        }
    }, 
    Commander = {
        Description = "A strong, no-nonsense bee who stays level headed when things get rough.", 
        Rarity = "Epic", 
        FaceColor = v12.Black, 
        StripeColor = v12.Black, 
        ID = 21, 
        Bonuses = {
            MaxEnergy = {
                Mul = 1.5
            }, 
            GatherAmount = {
                Add = 5
            }, 
            AttackPower = {
                Add = 3
            }, 
            CriticalChance = {
                Add = 0.05
            }
        }, 
        BonusesDesc = "+50% Energy, +5 Gather Amount, +5% Critical Chance, +3 Attack", 
        GiftedPerk = {
            Type = "CriticalChance", 
            Value = 0.03, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+3% Critical Chance", 
        Abilities = {
            {
                "Focus", 
                1
            }, 
            {
                "Buzz Bomb", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Cactus Field", 
                    "Spider Field"
                }, 
                Hates = {
                    "Dandelion Field"
                }
            }, 
            Treats = {
                Likes = {
                    "SunflowerSeed"
                }
            }
        }
    }, 
    Baby = {
        Description = "This little bee isn't very good at bee tasks yet, but it's guaranteed to bring you joy (and luck).", 
        FaceTexture = "rbxgameasset://Images/baby", 
        Rarity = "Legendary", 
        ID = 22, 
        StripeColor = v12.BabyBlue, 
        Attackless = true, 
        Bonuses = {
            Movespeed = {
                Mul = 0.75
            }, 
            GatherTime = {
                Mul = 1.25
            }, 
            HoneyProductionTime = {
                Mul = 1.25
            }, 
            MaxEnergy = {
                Mul = 0.75
            }, 
            AttackPower = {
                Add = -1
            }
        }, 
        BonusesDesc = "-25% Speed and Energy. Can't attack.", 
        GiftedPerk = {
            Type = "Luck", 
            Value = 0.25, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+25% Loot Luck", 
        Abilities = {
            {
                "Baby Love", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Dandelion Field", 
                    "Sunflower Field", 
                    "Mushroom Field", 
                    "Blue Flower Field"
                }, 
                Hates = {
                    "Spider Field", 
                    "Cactus Field", 
                    "Pine Tree Forest", 
                    "Rose Field", 
                    "Stump Field", 
                    "Pepper Patch"
                }
            }, 
            Treats = {
                Likes = {
                    "Strawberry"
                }
            }
        }
    }, 
    Diamond = {
        Description = "An extremely wealthy and pompous bee who has the money and talent to justify its attitude.", 
        FaceTexture = "rbxgameasset://Images/diamond", 
        Rarity = "Legendary", 
        ColorType = "Blue", 
        ID = 23, 
        StripeColor = v12.White, 
        BonusesDesc = "+920 Convert Amount", 
        Bonuses = {
            HoneyProductionAmount = {
                Add = 920
            }, 
            HiveConvertBonusHoney = {
                Add = 0.25
            }, 
            HiveConvertBonusHoneyPerLvl = {
                Add = 0.025
            }
        }, 
        GiftedPerkDesc = "x1.2 Convert Rate", 
        GiftedPerk = {
            Type = "BaseProductionRate", 
            Value = 1.2, 
            Op = "Mul"
        }, 
        Abilities = {
            {
                "Blue Boost", 
                1
            }, 
            {
                "Honey Gift+", 
                1
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Shimmering Honey"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Blue Flower Field", 
                    "Pineapple Patch"
                }, 
                Hates = {
                    "Rose Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Lion = {
        Description = "Half lion, half bee. This is the king of both the jungle and the bee hive.", 
        FaceTexture = "rbxgameasset://Images/lion", 
        Rarity = "Legendary", 
        ID = 24, 
        FaceColor = v12.Black, 
        StripeColor = v12.Yellow, 
        Bonuses = {
            Movespeed = {
                Mul = 1.4
            }, 
            MaxEnergy = {
                Mul = 3
            }, 
            HoneyProductionTime = {
                Mul = 0.5
            }, 
            HoneyProductionAmount = {
                Add = 100
            }, 
            GatherAmount = {
                Add = 10
            }, 
            AttackPower = {
                Add = 9
            }
        }, 
        BonusesDesc = "+200% Energy, +40% Movespeed, +50% Convert Speed, +100 Convert Amount, +10 Gather Amount, +9 Attack", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 0.05, 
            Op = "Add", 
            Params = {
                Tag = "Gifted Bee"
            }
        }, 
        GiftedPerkDesc = "+5% Gifted Bee Pollen", 
        Abilities = {
            {
                "Buzz Bomb+", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pineapple Patch", 
                    "Ant Field"
                }, 
                Hates = {
                    "Clover Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }
            }
        }
    }, 
    Shy = {
        Description = "This talented bee doesn't like to socialize, it just wants to work and be left alone.", 
        FaceTexture = "rbxgameasset://Images/shy", 
        Rarity = "Legendary", 
        ColorType = "Red", 
        ID = 25, 
        StripeColor = v12.Red, 
        Stripped = false, 
        Bonuses = {
            Movespeed = {
                Mul = 1.3
            }, 
            MaxEnergy = {
                Mul = 2
            }, 
            GatherTime = {
                Mul = 0.5
            }, 
            HoneyProductionAmount = {
                Add = 240
            }, 
            AttackPower = {
                Add = 1
            }, 
            PlanterVisitMultiplier = {
                Add = 1
            }, 
            PlanterNectarMultiplier = {
                Add = 1
            }
        }, 
        BonusesDesc = "+100% Energy, +30% Movespeed, +50% Gather Speed, +240 Convert Amount, +1 Attack", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 0.05, 
            Op = "Add", 
            Params = {
                Tag = "Bee Ability"
            }
        }, 
        GiftedPerkDesc = "+5% Bee Ability Pollen", 
        Abilities = {
            {
                "Red Boost", 
                1
            }, 
            {
                "Red Bomb", 
                1
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Nectar Lover"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Strawberry Field", 
                    "Pumpkin Patch"
                }, 
                Hates = {
                    "Pine Tree Forest"
                }
            }, 
            Treats = {
                Likes = {
                    "Strawberry"
                }
            }
        }
    }, 
    Demon = {
        Description = "A powerful bee with magical powers fueled by pure hatred.", 
        FaceTexture = "rbxgameasset://Images/demon", 
        Rarity = "Legendary", 
        ColorType = "Red", 
        FaceColor = v12.Red, 
        StripeColor = v12.Red, 
        ID = 26, 
        Bonuses = {
            Movespeed = {
                Mul = 0.75
            }, 
            AttackPower = {
                Add = 7
            }, 
            GatherAmount = {
                Add = 25
            }, 
            HoneyProductionAmount = {
                Add = -20
            }, 
            GatherFlameSpireChance = {
                Add = 0.65
            }, 
            InstantConversion = {
                Add = 0.2
            }
        }, 
        GiftedBonuses = {
            GatherFlameSpireChance = {
                Add = 0.2
            }, 
            InstantConversion = {
                Add = 0.1
            }
        }, 
        BonusesDesc = "-25% Movespeed, +25 Gather Amount, -20 Convert Amount, +10% Instant Conversion (20% if Gifted), +6 Attack", 
        GiftedPerk = {
            Type = "PollenConversion", 
            Value = 0.2, 
            Op = "Add", 
            Params = {
                Tag = "Bomb"
            }
        }, 
        GiftedPerkDesc = "+20% Instant Bomb Conversion", 
        Abilities = {
            {
                "Red Bomb", 
                1
            }, 
            {
                "Red Bomb+", 
                1
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Gathering Flames+"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Mushroom Field", 
                    "Spider Field"
                }, 
                Hates = {
                    "Mountain Top Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }
            }
        }
    }, 
    Ninja = {
        ColorType = "Blue", 
        Description = "This bee trained vigorously for years to become the swiftest bee that has ever lived.", 
        FaceTexture = "rbxgameasset://Images/ninja", 
        Rarity = "Legendary", 
        ID = 27, 
        FaceColor = v12.Blue, 
        StripeColor = v12.Blue, 
        Stripped = false, 
        Bonuses = {
            Movespeed = {
                Mul = 1.5
            }, 
            GatherTime = {
                Mul = 0.5
            }, 
            HoneyProductionTime = {
                Mul = 0.5
            }, 
            AttackPower = {
                Add = 3
            }, 
            CriticalChance = {
                Add = 0.1
            }
        }, 
        BonusesDesc = "+50% Movespeed, Gather Speed, and Convert Speed, +3 Attack, +10% Critical Chance", 
        GiftedPerk = {
            Type = "BeeMovespeedMultiplier", 
            Value = 0.05, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+5% Bee Movespeed", 
        Abilities = {
            {
                "Haste", 
                1
            }, 
            {
                "Blue Bomb+", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Bamboo Field", 
                    "Blue Flower Field"
                }, 
                Hates = {
                    "Mushroom Field"
                }
            }, 
            Treats = {
                Likes = {
                    "SunflowerSeed"
                }
            }
        }
    }, 
    Music = {
        Description = "This bee's buzz is so beautiful it can bring anyone to tears. It uses this gift to motivate others.", 
        Rarity = "Legendary", 
        FaceColor = v12.White, 
        StripeColor = v12.White, 
        ID = 28, 
        Bonuses = {
            Movespeed = {
                Mul = 1.15
            }, 
            GatherAmount = {
                Add = 6
            }, 
            HoneyProductionAmount = {
                Add = 160
            }
        }, 
        BonusesDesc = "+15% Movespeed, +6 Gather Amount, +160 Convert Amount", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Params = {
                Tag = "Bee Gather"
            }, 
            Value = 0.25, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+25% Pollen From Bee Gathering", 
        Abilities = {
            {
                "Melody", 
                1
            }, 
            {
                "Focus", 
                1
            }, 
            {
                "Token Link", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Clover Field", 
                    "Dandelion Field"
                }, 
                Hates = {
                    "Cactus Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Carpenter = {
        Description = "A bee with a knack for construction. It built its own body out of wood.", 
        Rarity = "Legendary", 
        ID = 29, 
        PrecoloredFace = true, 
        Bonuses = {
            Movespeed = {
                Mul = 0.8
            }, 
            MaxEnergy = {
                Mul = 1.25
            }, 
            GatherTime = {
                Mul = 0.75
            }, 
            HoneyProductionAmount = {
                Add = 40
            }, 
            AttackPower = {
                Add = 4
            }
        }, 
        BonusesDesc = "-20% Movespeed, +25% Energy, +25% Gather Speed, +40 Convert Amount, +4 Attack", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Params = {
                Tag = "Tool"
            }, 
            Value = 0.25, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+25% Tool Pollen", 
        Abilities = {
            {
                "Honey Mark+", 
                1
            }, 
            {
                "Pollen Mark", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pine Tree Forest", 
                    "Bamboo Field"
                }, 
                Hates = {
                    "Mountain Top Field"
                }
            }, 
            Treats = {
                Likes = {
                    "SunflowerSeed"
                }
            }
        }
    }, 
    Bear = {
        Description = "A friendly bee who periodically transforms you into a bear!", 
        Rarity = "Event", 
        Unique = true, 
        Permanent = true, 
        ID = 30, 
        FaceColor = v12.Black, 
        StripeColor = v12.Black, 
        Bonuses = {
            GatherTime = {
                Mul = 0.5
            }, 
            GatherAmount = {
                Add = 5
            }, 
            HoneyProductionAmount = {
                Add = 120
            }, 
            HoneyProductionTime = {
                Mul = 0.5
            }, 
            MaxEnergy = {
                Mul = 1.75
            }, 
            AttackPower = {
                Add = 4
            }
        }, 
        BonusesDesc = "+75% Energy, +50% Gather and Convert Speed, +5 Gather Amount, +120 Convert Amount, +4 Attack", 
        GiftedPerk = {
            Type = "PollenBonus", 
            Value = 0.1, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+10% Pollen", 
        Abilities = {
            {
                "Bear Morph", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pumpkin Patch", 
                    "Pine Tree Forest"
                }, 
                Hates = {
                    "Blue Flower Field"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Photon = {
        Description = "An entity made of pure light temporarily taking on the form of a bee.", 
        Rarity = "Event", 
        ID = 31, 
        PromoDescription = "An entity made of pure light! Fires beams from the sky to collect massive amounts of pollen at once.", 
        Unique = true, 
        Permanent = true, 
        FaceColor = v12.Black, 
        StripeColor = v12.White, 
        TicketCost = 500, 
        Bonuses = {
            Movespeed = {
                Mul = 1.5
            }, 
            GatherTime = {
                Mul = 0.5
            }, 
            GatherAmount = {
                Add = 10
            }, 
            HoneyProductionTime = {
                Mul = 0.5
            }, 
            HoneyProductionAmount = {
                Add = 160
            }, 
            AttackPower = {
                Add = 3
            }, 
            MaxEnergy = {
                Mul = 999999999999999, 
                Desc = "Never has to sleep."
            }
        }, 
        BonusesDesc = "+50% Movespeed, +50% Gather and Convert Speed, +10 Gather Amount, +160 Convert Amount, +20% Instant Conversion, +3 Attack. Doesn't require sleep.", 
        GiftedPerk = {
            Type = "PollenConversion", 
            Value = 0.05, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+5% Instant Conversion", 
        Abilities = {
            {
                "Beamstorm", 
                1
            }, 
            {
                "Haste", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pineapple Patch", 
                    "Pumpkin Patch"
                }, 
                Hates = {
                    "Clover Field"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Tabby = {
        Description = "This affectionate bee was raised by cats. It becomes a better worker as it warms up to you.", 
        Rarity = "Event", 
        ID = 32, 
        PromoDescription = "An affectionate bee who becomes a harder worker as it warms up to you.", 
        Unique = true, 
        Permanent = true, 
        TicketCost = 500, 
        FaceColor = v12.Black, 
        StripeColor = v12.TabbyBrown, 
        Bonuses = {
            MaxEnergy = {
                Mul = 1.4
            }, 
            Movespeed = {
                Mul = 1.15
            }, 
            HoneyProductionAmount = {
                Add = 80
            }, 
            HoneyProductionTime = {
                Mul = 0.75
            }, 
            AttackPower = {
                Add = 3
            }
        }, 
        BonusesDesc = "+50% Energy, +15% Movespeed, +25% Convert Speed, +3 Attack, up to +1680 Convert Amount, up to +100 Gather Amount.", 
        GiftedPerk = {
            Type = "CriticalPower", 
            Value = 0.5, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+50% Critical Power", 
        Abilities = {
            {
                "Scratch", 
                1
            }, 
            {
                "Tabby Love", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Clover Field", 
                    "Spider Field"
                }, 
                Hates = {
                    "Cactus Field"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Gummy = {
        Description = "A squishy bee who's sweet as sugar. Covers flowers in goo to grant you bonus honey!", 
        Rarity = "Event", 
        ID = 33, 
        PromoDescription = "A squishy bee who's sweet as sugar. Covers flowers in goo to grant you bonus honey!", 
        Unique = true, 
        Permanent = true, 
        TicketCost = 500, 
        FaceColor = v12.Teal, 
        StripeColor = v12.Teal, 
        Bonuses = {
            MaxEnergy = {
                Mul = 2.5
            }, 
            HoneyProductionAmount = {
                Add = 620
            }, 
            AttackPower = {
                Add = 3
            }
        }, 
        BonusesDesc = "+150% Energy, +720 Convert Amount, +3 Attack", 
        GiftedPerk = {
            Type = "PollenValue", 
            Value = 0.05, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+5% Honey Per Pollen", 
        Abilities = {
            {
                "Gumdrop Barrage", 
                1
            }, 
            {
                "Glob", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Mountain Top Field", 
                    "Pineapple Patch", 
                    "Stump Field"
                }, 
                Hates = {
                    "Pumpkin Patch"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Cobalt = {
        Description = "A superhero and defender of all things Blue! Together with Crimson Bee it works to unite bees of all colors.", 
        Rarity = "Event", 
        ColorType = "Blue", 
        ID = 34, 
        PromoDescription = "Defender of all things Blue! Excels in hives with many Blue Bees. Has enhanced abilities when working with Crimson Bee.", 
        Unique = true, 
        Permanent = true, 
        FaceColor = v12.White, 
        StripeColor = v12.White, 
        TicketCost = 250, 
        Bonuses = {
            MaxEnergy = {
                Mul = 1.75
            }, 
            Movespeed = {
                Mul = 1.3
            }, 
            HoneyProductionAmount = {
                Add = 60
            }, 
            HoneyProductionTime = {
                Mul = 0.75
            }, 
            AttackPower = {
                Add = 6
            }, 
            CriticalChance = {
                Add = 0.05
            }, 
            InstantConversion = {
                Add = 0.1
            }
        }, 
        BonusesDesc = "+75% Energy, +30% Movespeed, +25% Convert Speed, +60 Convert Amount, +10% Instant Conversion, +6 Attack, +5% Critical Chance", 
        GiftedPerk = {
            Type = "PollenConversion", 
            Value = 0.15, 
            Op = "Add", 
            Params = {
                Color = "Blue"
            }
        }, 
        GiftedPerkDesc = "+15% Instant Blue Conversion", 
        Abilities = {
            {
                "Blue Pulse", 
                1
            }, 
            {
                "Blue Bomb Sync", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pine Tree Forest", 
                    "Clover Field"
                }, 
                Hates = {
                    "Pineapple Patch"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Crimson = {
        Description = "A superhero and defender of all things Red! Together with Cobalt Bee it works to unite bees of all colors.", 
        Rarity = "Event", 
        ColorType = "Red", 
        ID = 35, 
        PromoDescription = "Defender of all things Red! Excels in hives with many Red Bees. Has enhanced abilities when working with Cobalt Bee.", 
        Unique = true, 
        Permanent = true, 
        FaceColor = v12.White, 
        StripeColor = v12.White, 
        TicketCost = 250, 
        Bonuses = {
            MaxEnergy = {
                Mul = 1.75
            }, 
            Movespeed = {
                Mul = 1.3
            }, 
            HoneyProductionAmount = {
                Add = 60
            }, 
            HoneyProductionTime = {
                Mul = 0.75
            }, 
            AttackPower = {
                Add = 6
            }, 
            CriticalChance = {
                Add = 0.05
            }, 
            InstantConversion = {
                Add = 0.1
            }
        }, 
        BonusesDesc = "+75% Energy, +30% Movespeed, +25% Convert Speed, +60 Convert Amount, +10% Instant Conversion, +6 Attack, +5% Critical Chance", 
        GiftedPerk = {
            Type = "PollenConversion", 
            Value = 0.15, 
            Op = "Add", 
            Params = {
                Color = "Red"
            }
        }, 
        GiftedPerkDesc = "+15% Instant Red Conversion", 
        Abilities = {
            {
                "Red Pulse", 
                1
            }, 
            {
                "Red Bomb Sync", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Rose Field", 
                    "Clover Field"
                }, 
                Hates = {
                    "Pineapple Patch"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Puppy = {
        Rarity = "Event", 
        Description = "A playful bee who only cares about two things, its tennis ball and you!", 
        PromoDescription = "This bee loves to play! Throw it's tennis ball around to collect pollen! Keep the ball going to win Treats!", 
        Unique = true, 
        Permanent = true, 
        ID = 36, 
        TicketCost = 500, 
        Sale = {
            Expiration = 1537664400, 
            Discount = 0.5
        }, 
        Bonuses = {
            MaxEnergy = {
                Mul = 2
            }, 
            GatherAmount = {
                Add = 15
            }, 
            Movespeed = {
                Mul = 1.15
            }, 
            HoneyProductionAmount = {
                Add = 200
            }, 
            AttackPower = {
                Add = 1
            }
        }, 
        BonusesDesc = "+100% Energy, +15% Movespeed, +15 Gather Amount, +200 Convert Amount, +1 Attack", 
        GiftedPerk = {
            Type = "TreatBondMultiplier", 
            Value = 0.2, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+20% Bond From Treats", 
        Abilities = {
            {
                "Fetch", 
                1
            }, 
            {
                "Puppy Love", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Clover Field", 
                    "Pumpkin Field"
                }, 
                Hates = {
                    "Rose Field"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Vicious = {
        Rarity = "Event", 
        Description = "This cold-blooded bee takes great pleasure in inflicting pain.", 
        ColorType = "Blue", 
        ID = 37, 
        Unique = true, 
        Permanent = true, 
        TicketCost = 50000000000000, 
        Bonuses = {
            MaxEnergy = {
                Mul = 2.5
            }, 
            Movespeed = {
                Mul = 1.25
            }, 
            AttackPower = {
                Add = 8
            }
        }, 
        BonusesDesc = "+150% Energy, +25% Movespeed, +8 Attack", 
        GiftedPerk = {
            Type = "MonsterCooldownReduction", 
            Value = 0.15, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "-15% Monster Respawn Times", 
        Abilities = {
            {
                "Impale", 
                1
            }, 
            {
                "Blue Bomb+", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Cactus Field", 
                    "Rose Field"
                }, 
                Hates = {
                    "Dandelion Field"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Festive = {
        Description = "A jolly bee who loves giving gifts! It's purely motivated by the joy of others.", 
        Rarity = "Event", 
        PromoDescription = "A generous bee who hands out random gifts to every player on your server!", 
        ID = 38, 
        FirstEditionDeadline = 1549172804, 
        FirstEditionChecks = {
            {
                Type = "Bought Robux Deal", 
                Name = "Festive Bee Pack"
            }, 
            {
                Type = "Completed Quests", 
                Quests = {
                    "Festive Bee Workshop 3"
                }
            }
        }, 
        ColorType = "Red", 
        FlagOffset = Vector3.new(0, 0, 0.75, 0), 
        Unique = true, 
        Permanent = true, 
        TicketCost = 500, 
        Bonuses = {
            Movespeed = {
                Mul = 1.15
            }, 
            GatherAmount = {
                Add = 30
            }, 
            HoneyProductionAmount = {
                Add = 70
            }, 
            HoneyProductionTime = {
                Mul = 0.25
            }
        }, 
        BonusesDesc = "+20% Movespeed, +30 Gather Amount, +70 Convert Amount, +75% Convert Speed", 
        GiftedPerk = {
            Type = "ConversionAtHive", 
            Value = 1.25, 
            Op = "Mul"
        }, 
        GiftedPerkDesc = "x1.25 Convert Rate at Hive", 
        Abilities = {
            {
                "Festive Gift", 
                1
            }, 
            {
                "Honey Mark", 
                1
            }, 
            {
                "Red Bomb+", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Mountain Top Field", 
                    "Pine Tree Forest", 
                    "Mushroom Field"
                }, 
                Hates = {
                    "Blue Flower Field"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Windy = {
        Description = "An ethereal bee as powerful and unpredictable as the weather.", 
        Rarity = "Event", 
        ID = 39, 
        PromoDescription = "Placeholder", 
        FirstEditionDeadline = 1572328800, 
        FirstEditionChecks = {
            {
                Type = "Bought Robux Deal", 
                Name = "Windy Bee"
            }
        }, 
        Unique = true, 
        Permanent = true, 
        Bonuses = {
            Movespeed = {
                Mul = 1.4
            }, 
            GatherTime = {
                Mul = 0.75
            }, 
            HoneyProductionTime = {
                Mul = 0.5
            }, 
            HoneyProductionAmount = {
                Add = 100
            }, 
            AttackPower = {
                Add = 3
            }
        }, 
        BonusesDesc = "+40% Movespeed, +50% Convert Speed, +25% Gather Speed, +100 Convert Amount, +3 Attack.", 
        GiftedPerk = {
            Type = "PollenConversion", 
            Value = 0.15, 
            Op = "Add", 
            Params = {
                Color = "White"
            }
        }, 
        GiftedPerkDesc = "+15% Instant White Conversion, x2 Boosts From Clouds", 
        Abilities = {
            {
                "White Boost", 
                1
            }, 
            {
                "Rain Cloud", 
                1
            }, 
            {
                "Tornado", 
                1
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Dandelion Field", 
                    "Coconut Field"
                }, 
                Hates = {
                    "Bamboo Field", 
                    "Strawberry Field"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Digital = {
        Description = "A virtual bee with malfunctioning AI. It corrupts the game itself.", 
        Rarity = "Event", 
        ID = 46, 
        FirstEditionDeadline = 1682838000, 
        FlagOffset = Vector3.new(0, 0, 0.1899999976158142, 0), 
        PromoDescription = "Placeholder", 
        BodyColor = Color3.fromRGB(22, 70, 31), 
        GiftedBodyColor = Color3.fromRGB(14, 0, 213), 
        Unique = true, 
        Permanent = true, 
        Bonuses = {
            Movespeed = {
                Mul = 0.85
            }, 
            CriticalChance = {
                Add = 0.1
            }
        }, 
        BonusesDesc = "-15% Movespeed, +10% Critical Chance, up to +1000 Convert Amount, up to +125 Gather Amount, up to +15 Attack, up to +25% Ability Rate", 
        GiftedPerk = {
            Type = "AbilityDupeChance", 
            Value = 0.01, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+1% Ability Duplication Chance", 
        Abilities = {
            {
                "Glitch", 
                1
            }, 
            {
                "Mind Hack", 
                1
            }, 
            {
                "Map Corruption", 
                1, 
                true
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Drive Expansion"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Coconut Field", 
                    "Mountain Top Field", 
                    "Dandelion Field"
                }, 
                Hates = {
                    "Pine Tree Forest"
                }
            }, 
            Treats = {
                Likes = {}
            }
        }
    }, 
    Tadpole = {
        Description = "A tiny amphibious bee who wants to become a frog when it grows up.", 
        Rarity = "Mythic", 
        ColorType = "Blue", 
        ID = 40, 
        Bonuses = {
            Movespeed = {
                Mul = 0.8
            }, 
            GatherTime = {
                Mul = 1.5
            }, 
            MaxEnergy = {
                Mul = 0.5
            }, 
            GatherBubbleChance = {
                Add = 0.65
            }, 
            HoneyProductionAmount = {
                Add = 40
            }
        }, 
        GiftedBonues = {
            GatherBubbleChance = {
                Add = 0.2
            }
        }, 
        BonusesDesc = "+40 Convert Amount, -20% Movespeed, -50% Gather Speed and Energy.", 
        GiftedPerks = {
            {
                Type = "BubbleDurationMultiplier", 
                Value = 0.25, 
                Op = "Add"
            }
        }, 
        GiftedPerkDesc = "+25% Bubble Duration", 
        Abilities = {
            {
                "Blue Boost", 
                1
            }, 
            {
                "Summon Frog", 
                1
            }, 
            {
                "Baby Love", 
                1, 
                true
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Gathering Bubbles+"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pine Tree Forest", 
                    "Stump Field"
                }, 
                Hates = {
                    "Cactus Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Vector = {
        Description = "A bee brought to life by an extremely complex trigonometric equation.", 
        Rarity = "Mythic", 
        ID = 41, 
        Bonuses = {
            AttackPower = {
                Add = 4
            }, 
            GatherAmount = {
                Add = 8
            }, 
            Movespeed = {
                Mul = 1.16
            }, 
            HoneyProductionTime = {
                Mul = 0.68
            }, 
            HoneyProductionAmount = {
                Add = 64
            }, 
            MaxEnergy = {
                Mul = 2.28
            }
        }, 
        BonusesDesc = "+4 Attack, +8 Gather Amount, +16% Movespeed, +32% Convert Speed, +64 Convert Amount, +128% Energy", 
        GiftedPerk = {
            Type = "MarkDurationMultiplier", 
            Value = 0.15, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+15% Mark Duration", 
        Abilities = {
            {
                "Pollen Mark+", 
                1
            }, 
            {
                "Triangulate", 
                1
            }, 
            {
                "Mark Surge", 
                1, 
                true
            }
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Coconut Field", 
                    "Spider Field"
                }, 
                Hates = {
                    "Pineapple Patch"
                }
            }, 
            Treats = {
                Likes = {
                    "SunflowerSeed"
                }
            }
        }
    }, 
    Spicy = {
        Description = "Some like it hot - this bee likes it scorching. Even the honey it makes is spicy.", 
        Rarity = "Mythic", 
        ColorType = "Red", 
        ID = 42, 
        Gifted2DColors = {
            Body = Color3.fromRGB(255, 75, 51), 
            Face = Color3.fromRGB(86, 25, 17)
        }, 
        Bonuses = {
            AttackPower = {
                Add = 4
            }, 
            HoneyProductionTime = {
                Mul = 0.5
            }, 
            HoneyProductionAmount = {
                Add = 220
            }, 
            GatherAmount = {
                Add = 4
            }
        }, 
        BonusesDesc = "+220 Convert Amount, +50% Convert Speed, +4 Gather Amount, +4 Attack", 
        GiftedPerk = {
            Type = "FlameDurationMultiplier", 
            Value = 0.25, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+25% Flame Duration", 
        Abilities = {
            {
                "Inferno", 
                1
            }, 
            {
                "Rage", 
                1
            }, 
            {
                "Flame Fuel", 
                1, 
                true
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Steam Engine"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Pepper Patch"
                }, 
                Hates = {
                    "Stump Field"
                }
            }, 
            Treats = {
                Likes = {
                    "Strawberry"
                }
            }
        }
    }, 
    Fuzzy = {
        Description = "This unkempt ball of fluff is actually a bee. Its fur aids in the pollination of flowers.", 
        Rarity = "Mythic", 
        ID = 43, 
        Bonuses = {
            MaxEnergy = {
                Mul = 2.5
            }, 
            AttackPower = {
                Add = 2
            }, 
            GatherTime = {
                Mul = 1.5
            }, 
            GatherAmount = {
                Add = 90
            }, 
            Movespeed = {
                Mul = 0.85
            }, 
            HoneyProductionTime = {
                Mul = 1.5
            }, 
            HoneyProductionAmount = {
                Add = -40
            }, 
            GatherPollinateChance = {
                Add = 1
            }
        }, 
        BonusesDesc = "+150% Energy, -15% Movespeed, -50% Gather and Convert Speed, -40 Convert Amount, +90 Gather Amount, +2 Attack", 
        GiftedPerk = {
            Type = "BombPower", 
            Value = 1.1, 
            Op = "Mul", 
            Transient = true
        }, 
        GiftedPerkDesc = "x1.1 Bomb Power", 
        Abilities = {
            {
                "Fuzz Bombs", 
                1
            }, 
            {
                "Buzz Bomb+", 
                1
            }, 
            {
                "Pollen Haze", 
                1, 
                true
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Fuzzy Coat"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Dandelion Field", 
                    "Pine Tree Forest"
                }, 
                Hates = {
                    "Pepper Patch"
                }
            }, 
            Treats = {
                Likes = {
                    "Pineapple"
                }
            }
        }
    }, 
    Buoyant = {
        Description = "Just like a balloon, nothing can keep this bee down. It's always ready to party!", 
        Rarity = "Mythic", 
        ColorType = "Blue", 
        Gifted2DColors = {
            Body = Color3.fromRGB(89, 76, 230), 
            Face = Color3.fromRGB(214, 213, 170)
        }, 
        ID = 44, 
        Bonuses = {
            MaxEnergy = {
                Mul = 3
            }, 
            GatherAmount = {
                Add = 5
            }, 
            GatherTime = {
                Mul = 1.25
            }, 
            HoneyProductionAmount = {
                Add = 70
            }, 
            HoneyProductionTime = {
                Mul = 0.75
            }, 
            AttackPower = {
                Add = 3
            }, 
            BalloonConvertMul = {
                Add = 2
            }
        }, 
        BonusesDesc = "+200% Energy, +5 Gather Amount, -25% Gather Speed, +70 Convert Amount, +25% Convert Speed, +3 Attack", 
        GiftedPerk = {
            Type = "ContainerSpaceMultiplier", 
            Value = 1.2, 
            Op = "Mul"
        }, 
        GiftedPerkDesc = "x1.2 Capacity", 
        Abilities = {
            {
                "Blue Bomb", 
                1
            }, 
            {
                "Inflate Balloons", 
                1
            }, 
            {
                "Surprise Party", 
                1, 
                true
            }
        }, 
        PassiveAbilityDescriptions = {
            v15["Balloon Enthusiast"]
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Bamboo Field", 
                    "Blue Flower Field", 
                    "Mountain Top Field", 
                    "Coconut Field"
                }, 
                Hates = {}
            }, 
            Treats = {
                Likes = {
                    "Blueberry"
                }
            }
        }
    }, 
    Precise = {
        Description = "This sharpshooting bee is always on point and expects the same of you.", 
        Rarity = "Mythic", 
        ColorType = "Red", 
        ID = 45, 
        Bonuses = {
            MaxEnergy = {
                Mul = 2
            }, 
            GatherAmount = {
                Add = 10
            }, 
            Movespeed = {
                Mul = 0.8
            }, 
            AttackPower = {
                Add = 7
            }, 
            CriticalChance = {
                Add = 0.05
            }, 
            SuperCritChance = {
                Add = 0.03
            }
        }, 
        BonusesDesc = "+100% Energy, -20% Movespeed, +10 Gather Amount, +5% Critical Chance, +3% Super-Crit Chance, +7 Attack", 
        GiftedPerk = {
            Type = "SuperCritChance", 
            Value = 0.03, 
            Op = "Add"
        }, 
        GiftedPerkDesc = "+3% Super-Crit Chance", 
        Abilities = {
            {
                "Target Practice", 
                1
            }
        }, 
        PassiveAbilityDescriptions = {
            v15.Sniper
        }, 
        Tastes = {
            Fields = {
                Likes = {
                    "Rose Field", 
                    "Mountain Top Field"
                }, 
                Hates = {
                    "Bamboo Field", 
                    "Pine Tree Forest"
                }
            }, 
            Treats = {
                Likes = {
                    "SunflowerSeed"
                }
            }
        }
    }
};
local v18 = 0;
local v19 = {};
local v20 = {};
local _ = script:WaitForChild("TopDecals");
local _ = script:WaitForChild("RightDecals");
local _ = script:WaitForChild("LeftDecals");
local l_Thumbnails_0 = script:WaitForChild("Thumbnails");
local l_GiftedThumbnails_0 = script:WaitForChild("GiftedThumbnails");
local l_BeeModels_0 = game.ReplicatedStorage:WaitForChild("BeeModels");
local l_GiftedBeeModels_0 = game.ReplicatedStorage:WaitForChild("GiftedBeeModels");
if not v2 then
    v2 = true;
    for v28, v29 in pairs(v17) do
        v29.Name = v28;
        v18 = v18 + 1;
        v19[v18] = v29;
        for v30, v31 in pairs(v16) do
            if v29[v30] == nil then
                v29[v30] = v31;
            end;
        end;
        for v32, v33 in pairs(v29.Bonuses) do
            local v34 = v29[v32];
            if v34 == nil then
                error("no stat named " .. v32);
            end;
            if v33.Add then
                v34 = v34 + v33.Add;
            end;
            if v33.Mul then
                v34 = v34 * v33.Mul;
            end;
            v29[v32] = v34;
        end;
        for v35, v36 in pairs(v29.GiftedBonuses) do
            local v37 = 0;
            if v36.Add then
                v37 = v37 + v36.Add;
            end;
            if v36.Mul then
                v37 = v37 * v36.Mul;
            end;
            v29.GiftedBonuses[v35] = v37;
        end;
        local v38 = 1;
        local v39 = 1;
        if v29.ColorType == "Blue" then
            v29.ColorTag = "Blue";
            v38 = 2;
        elseif v29.ColorType == "Red" then
            v29.ColorTag = "Red";
            v39 = 2;
        else
            v29.ColorTag = "Colorless";
        end;
        local l_GatherAmount_0 = v29.GatherAmount;
        v29.GatherPowers = {
            White = l_GatherAmount_0, 
            Red = math.floor(l_GatherAmount_0 * v39 + 0.5), 
            Blue = math.floor(l_GatherAmount_0 * v38 + 0.5)
        };
        v29.GatherMultipliers = {
            White = 1, 
            Red = v39, 
            Blue = v38
        };
        if v29.ColorType ~= "None" then
            v29[v29.ColorType .. "GatherBonus"] = 2;
        end;
        v29.RarityColor3 = v3[v29.Rarity];
        v29.ColorType3 = v6[v29.ColorType];
        local l_l_Thumbnails_0_FirstChild_0 = l_Thumbnails_0:FindFirstChild(v28);
        if not l_l_Thumbnails_0_FirstChild_0 then
            v29.Thumbnail = l_Thumbnails_0:FindFirstChild("Basic").Texture;
        else
            v29.Thumbnail = l_l_Thumbnails_0_FirstChild_0.Texture;
        end;
        local l_l_GiftedThumbnails_0_FirstChild_0 = l_GiftedThumbnails_0:FindFirstChild(v28);
        if not l_l_GiftedThumbnails_0_FirstChild_0 then
            v29.GiftedThumbnail = l_GiftedThumbnails_0:FindFirstChild("Basic").Texture;
        else
            v29.GiftedThumbnail = l_l_GiftedThumbnails_0_FirstChild_0.Texture;
        end;
        local v43 = l_BeeModels_0[v28]:Clone();
        v29.FaceOutline = v43.FaceTexture.Texture;
        if not v29.BodyColor then
            if v43:FindFirstChild("BodyColor") then
                v29.BodyColor = v43.BodyColor.Value;
            else
                v29.BodyColor = v43.Color;
            end;
        end;
        v29.FaceColor = v43.FaceTexture.Color3;
        require(game.ReplicatedStorage.Welder)(v43, {
            Lightweight = true, 
            CastShadow = false, 
            CanTouch = false
        });
        v43.BodyVelocity.P = 800;
        v43.BodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000, 0);
        local v44 = l_GiftedBeeModels_0[v28]:Clone();
        if not v29.GiftedBodyColor then
            if v44:FindFirstChild("BodyColor") then
                v29.GiftedBodyColor = v44.BodyColor.Value;
            else
                v29.GiftedBodyColor = if v29.Gifted2DColors then v29.Gifted2DColors.Body else v44.Color;
            end;
        end;
        v29.GiftedFaceColor = if v29.Gifted2DColors then v29.Gifted2DColors.Face else v44.FaceTexture.Color3;
        v29.Model = v43;
        if v29.DiscoveryOdds then
            table.insert(v13, v29);
        end;
        if v29.ID then
            v20[v29.ID] = v29;
        end;
        v29.Tags = {
            "Bee", 
            v28 .. " Bee", 
            v29.Rarity .. " Bee", 
            v29.ColorTag .. " Bee"
        };
    end;
end;
local v45 = {};
assembleRarityGroup = function(v46) --[[ Line: 3655 ]] --[[ Name: assembleRarityGroup ]]
    -- upvalues: v17 (copy), v45 (copy)
    local v47 = {};
    for v48, _ in pairs(v17) do
        if v17[v48].Rarity == v46 then
            table.insert(v47, v48);
        end;
    end;
    v45[v46] = v47;
end;
assembleRarityGroup("Common");
assembleRarityGroup("Rare");
assembleRarityGroup("Epic");
assembleRarityGroup("Legendary");
assembleRarityGroup("Mythic");
assembleRarityGroup("Event");
local function v52(v50, v51) --[[ Line: 3682 ]]
    return v50 < v51;
end;
for _, v54 in pairs(v45) do
    table.sort(v54, v52);
end;
local v55 = {};
for _, v57 in ipairs(v45.Common) do
    table.insert(v55, v57);
end;
for _, v59 in ipairs(v45.Rare) do
    table.insert(v55, v59);
end;
for _, v61 in ipairs(v45.Epic) do
    table.insert(v55, v61);
end;
for _, v63 in ipairs(v45.Legendary) do
    table.insert(v55, v63);
end;
for _, v65 in ipairs(v45.Mythic) do
    table.insert(v55, v65);
end;
for _, v67 in ipairs(v45.Event) do
    table.insert(v55, v67);
end;
v0.GetSorted = function(_) --[[ Line: 3700 ]] --[[ Name: GetSorted ]]
    -- upvalues: v55 (copy)
    return v55;
end;
v0.GetTypes = function(_) --[[ Line: 3711 ]] --[[ Name: GetTypes ]]
    -- upvalues: v17 (copy)
    return v17;
end;
v0.GetByID = function(_, v71) --[[ Line: 3716 ]] --[[ Name: GetByID ]]
    -- upvalues: v20 (copy)
    return v20[v71];
end;
v0.GetNumberedTypes = function(_) --[[ Line: 3722 ]] --[[ Name: GetNumberedTypes ]]
    -- upvalues: v19 (copy)
    return v19;
end;
v0.GetType = function(_, v74) --[[ Line: 3727 ]] --[[ Name: GetType ]]
    -- upvalues: v17 (copy)
    return v17[v74];
end;
v0.Get = function(_, v76) --[[ Line: 3731 ]] --[[ Name: Get ]]
    -- upvalues: v17 (copy)
    return v17[v76];
end;
v0.GetAllTypes = function(_) --[[ Line: 3735 ]] --[[ Name: GetAllTypes ]]
    -- upvalues: v17 (copy)
    return v17;
end;
v0.GetTypesOfRarity = function(_, v79) --[[ Line: 3739 ]] --[[ Name: GetTypesOfRarity ]]
    -- upvalues: v45 (copy)
    return v45[v79];
end;
v0.GetStat = function(_, v81, v82) --[[ Line: 3744 ]] --[[ Name: GetStat ]]
    -- upvalues: v17 (copy)
    local v83 = v17[v81];
    if not v83 then
        return nil;
    else
        return v83[v82];
    end;
end;
v0.GetGiftedStat = function(_, v85, v86) --[[ Line: 3753 ]] --[[ Name: GetGiftedStat ]]
    -- upvalues: v17 (copy)
    local v87 = v17[v85];
    if not v87 then
        return nil;
    else
        return v87.GiftedBonuses[v86];
    end;
end;
v0.GetRarityNames = function() --[[ Line: 3762 ]] --[[ Name: GetRarityNames ]]
    -- upvalues: v1 (copy)
    return v1;
end;
v0.GetRarityColors = function(_) --[[ Line: 3767 ]] --[[ Name: GetRarityColors ]]
    -- upvalues: v3 (copy)
    return v3;
end;
v0.RarityColor = function(v89) --[[ Line: 3772 ]] --[[ Name: RarityColor ]]
    -- upvalues: v3 (copy)
    return v3[v89];
end;
v0.ColorNameToColor3 = function(v90) --[[ Line: 3776 ]] --[[ Name: ColorNameToColor3 ]]
    -- upvalues: v6 (copy)
    return v6[v90];
end;
v0.GetColorNames = function() --[[ Line: 3780 ]] --[[ Name: GetColorNames ]]
    -- upvalues: v7 (copy)
    return v7;
end;
v0.GetAbilityNames = function(v91) --[[ Line: 3785 ]] --[[ Name: GetAbilityNames ]]
    -- upvalues: v0 (copy)
    local v92 = v0:Get(v91);
    if not v92 then
        return {};
    elseif not v92.Abilities then
        return {};
    else
        local v93 = {};
        for _, v95 in ipairs(v92.Abilities) do
            table.insert(v93, v95[1]);
        end;
        return v93;
    end;
end;
v0.GetTasteFor = function(v96, v97, v98) --[[ Line: 3801 ]] --[[ Name: GetTasteFor ]]
    -- upvalues: v17 (copy)
    local v99 = v17[v96];
    if not v99 then
        return nil;
    else
        local v100 = v99.Tastes[v97];
        if not v99 then
            return nil;
        else
            for _, v102 in ipairs(v100.Likes) do
                if v102 == v98 then
                    return "Like";
                end;
            end;
            for _, v104 in ipairs(v100.Hates) do
                if v104 == v98 then
                    return "Hate";
                end;
            end;
            return nil;
        end;
    end;
end;
v0.GetLvlStats = function(v105, v106) --[[ Line: 3824 ]] --[[ Name: GetLvlStats ]]
    -- upvalues: v17 (copy)
    local v107 = v17[v105];
    if not v107 then
        return nil;
    else
        local l_BonusesPerLevel_0 = require(game.ReplicatedStorage.BeeStats).BonusesPerLevel;
        local v109 = v106 - 1;
        return {
            Gather = 1 + v109 * l_BonusesPerLevel_0.Gather, 
            Conversion = math.floor(v107.HoneyProductionAmount * (1 + v109 * l_BonusesPerLevel_0.Conversion) + 0.5), 
            Movespeed = v107.Movespeed * (1 + v109 * l_BonusesPerLevel_0.Movespeed), 
            Energy = math.floor(v107.MaxEnergy * (1 + v109 * l_BonusesPerLevel_0.Energy) + 0.5)
        };
    end;
end;
v0.GetLvlStats("Basic", 5);
v0.GetLvlSummary = function(v110, v111, v112) --[[ Line: 3863 ]] --[[ Name: GetLvlSummary ]]
    -- upvalues: v0 (copy), v17 (copy)
    local v113 = v0.GetLvlStats(v110, v111);
    if not v113 then
        return nil;
    else
        local v114 = {
            Energy = v113.Energy, 
            Movespeed = v113.Movespeed
        };
        local v115 = v17[v110];
        local v116 = require(game.ReplicatedStorage.BeeStats);
        local l_GatherAmount_1 = v115.GatherAmount;
        local l_Conversion_0 = v113.Conversion;
        if v112 then
            l_GatherAmount_1 = l_GatherAmount_1 * (1 + v116.GiftedBonuses.Gather);
            l_Conversion_0 = l_Conversion_0 * (1 + v116.GiftedBonuses.Conversion);
        end;
        v114.GatherPerSecond = math.floor(l_GatherAmount_1 * v113.Gather + 0.5) / v115.GatherTime;
        v114.ConversionPerSecond = l_Conversion_0 / v115.HoneyProductionTime;
        return v114;
    end;
end;
v0.GetTags = function(v119) --[[ Line: 3908 ]] --[[ Name: GetTags ]]
    -- upvalues: v0 (copy)
    local v120 = v0:Get(v119);
    if not v120 then
        return {
            "Bee"
        };
    else
        local l_Tags_0 = v120.Tags;
        return {
            l_Tags_0[1], 
            l_Tags_0[2], 
            l_Tags_0[3], 
            l_Tags_0[4]
        };
    end;
end;
return v0;