local v0 = {};
local v1 = require(game.ReplicatedFirst.PlaceInfo);
local v18 = {
    Scooper = {
        Description = "Collects 2 pollen from 2 patches in front of you in 0.8 seconds.", 
        Cost = 0, 
        Cooldown = 0.8, 
        Stamp = "Line2", 
        Power = 2
    }, 
    Rake = {
        Description = "Collects 2 pollen from 3 patches in front of you in 0.7 seconds.", 
        Cost = 800, 
        Cooldown = 0.7, 
        Stamp = "Line3", 
        Power = 2
    }, 
    Clippers = {
        Description = "Collects 9 pollen from the patch in front of you in 0.6 seconds.", 
        Cost = 2200, 
        Cooldown = 0.6, 
        Stamp = "PointOffset1", 
        Power = 9
    }, 
    Magnet = {
        Description = "Collects 2 pollen from 9 surrounding patches in 0.8 seconds.", 
        Cost = 5500, 
        Cooldown = 0.8, 
        Stamp = "Square3", 
        Power = 2
    }, 
    Vacuum = {
        Description = "Collects 2 pollen from 13 surrounding patches in 0.8 second.", 
        Cost = 14000, 
        Cooldown = 0.8, 
        Stamp = "Circle2", 
        Power = 2
    }, 
    ["Super-Scooper"] = {
        Description = "Collects 4 pollen from the 5 patches in front of you in 0.5 seconds.", 
        Cost = 40000, 
        Cooldown = 0.5, 
        Stamp = "Line5", 
        Power = 4, 
        StickerFieldChances = {
            All = 12, 
            ["Hub Field"] = 4, 
            ["Clover Field"] = 2
        }
    }, 
    Pulsar = {
        Description = "Collects 2 pollen from 29 surrounding patches in 1 second.", 
        Cost = 125000, 
        Cooldown = 1, 
        Stamp = "Circle3", 
        Power = 2
    }, 
    ["Electro-Magnet"] = {
        Description = "Collects 4 pollen from 9 surrounding patches in 0.5 seconds.", 
        Cost = 300000, 
        Cooldown = 0.5, 
        Stamp = "Square3", 
        Power = 4
    }, 
    Scissors = {
        Description = "Collects ALL pollen from patch in front of you in 0.5 seconds.", 
        Cost = 850000, 
        Cooldown = 0.5, 
        Stamp = "PointOffset1", 
        Power = 1000
    }, 
    ["Honey Dipper"] = {
        Description = "Collects 2 pollen from 49 surrounding patches in 0.9 seconds.", 
        Cost = 1500000, 
        Cooldown = 0.9, 
        Stamp = "Circle4", 
        Power = 2
    }, 
    Scythe = {
        Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.", 
        Cost = 3500000, 
        Cooldown = 0.47, 
        Stamp = "Line7", 
        Powers = {
            Red = 14, 
            White = 7, 
            Blue = 7
        }, 
        CycleEffects = {
            {
                20, 
                function(v2) --[[ Line: 154 ]]
                    local v3 = require(game.ServerStorage.PlayerTools).GetCFrame(v2);
                    if not v3 then
                        return;
                    else
                        local v4 = {
                            Type = "FlameSpire", 
                            Player = v2, 
                            Pos = v3.Position + Vector3.new(0, -2, 0, 0) + v3.LookVector * 10, 
                            Volume = 0.5
                        };
                        require(game.ServerStorage.GameEffectsServer).Run(v4);
                        return;
                    end;
                end
            }
        }
    }, 
    ["Bubble Wand"] = {
        Description = "Collects 6 pollen from 16 patches in 0.75 seconds. Collects x2 from Blue flowers. Every 10th swing spawns a Bubble somewhere on the field.", 
        Cost = 3500000, 
        Cooldown = 0.75, 
        Stamp = "Ring3", 
        Powers = {
            Red = 6, 
            White = 6, 
            Blue = 12
        }, 
        CycleEffects = {
            {
                10, 
                function(v5) --[[ Line: 203 ]]
                    local v6 = require(game.ServerStorage.PlayerTools).PlayerToFlowerZone(v5);
                    if v6 then
                        local v7 = v6.RandomFlower(2, 2).Pos + Vector3.new(0, 3, 0, 0);
                        require(game.ServerStorage.GameEffectsServer).Run({
                            Type = "Bubble", 
                            Player = v5, 
                            Pos = v7
                        });
                    end;
                end
            }
        }
    }, 
    ["Sticker-Seeker"] = {
        Description = "Collects 10 pollen from 13 patches in 1 second. Has a chance to find Stickers in fields, and unlocks the Sticker-Seeker quests!", 
        Cost = 7000000, 
        Ingredients = {
            {
                "Glue", 
                1
            }, 
            {
                "Oil", 
                1
            }, 
            {
                "SoftWax", 
                5
            }, 
            {
                "Neonberry", 
                5
            }, 
            {
                "Micro-Converter", 
                10
            }
        }, 
        Cooldown = 1, 
        Stamp = "Circle2", 
        LookDirProjection = 10, 
        Powers = {
            Red = 10, 
            White = 10, 
            Blue = 10
        }, 
        OnClientEquip = function() --[[ Line: 263 ]] --[[ Name: OnClientEquip ]]
            print("sticker-seeker equip: Show seeker stickers");
            require(game.ReplicatedStorage.Stickers.HiddenStickers).ShowSeekerStickers();
        end, 
        OnClientUnequip = function() --[[ Line: 272 ]] --[[ Name: OnClientUnequip ]]
            print("sticker-seeker unequip: Hide seeker stickers");
            require(game.ReplicatedStorage.Stickers.HiddenStickers).HideSeekerStickers();
        end
    }, 
    ["Golden Rake"] = {
        Description = "Collects 7 pollen from 4 lines of 4 patches in 0.6 seconds.\n\nEvery 5th scoop is supercharged to reach farther and collect more!", 
        Cost = 20000000, 
        Cooldown = 0.6, 
        Stamp = "Bow Rake", 
        Power = 7, 
        CycleEffects = {
            {
                5, 
                function(v8) --[[ Line: 301 ]]
                    require(game.ReplicatedStorage.GameEffects).PlayerRun(v8, {
                        Type = "GoldenRakeAbility"
                    });
                end
            }
        }
    }, 
    ["Spark Staff"] = {
        Description = "Collects ALL pollen from the 3 tallest nearby flowers in 0.5 seconds and increases it by 20%.", 
        Cost = 60000000, 
        Cooldown = 0.5, 
        Stamp = "Point", 
        Power = 0, 
        Multipliers = {
            Red = 1.2, 
            Blue = 1.2, 
            White = 1.2
        }, 
        CycleEffects = {
            {
                1, 
                function(v9) --[[ Line: 337 ]]
                    require(game.ReplicatedStorage.GameEffects).PlayerRun(v9, {
                        Type = "SparkStaffAbility"
                    });
                end
            }
        }
    }, 
    ["Porcelain Dipper"] = {
        Description = "Collects 3 pollen from 49 patches in 0.7s, increasing white pollen by 50%.\n\nEvery 10th scoop summons a pillar of light that collects massive pollen!", 
        Cost = 150000000, 
        Cooldown = 0.7, 
        Stamp = "Circle4", 
        Powers = {
            Red = 3, 
            White = 3, 
            Blue = 3
        }, 
        Multipliers = {
            Red = 1, 
            Blue = 1, 
            White = 1.5
        }, 
        CycleEffects = {
            {
                10, 
                function(v10) --[[ Line: 378 ]]
                    require(game.ReplicatedStorage.GameEffects).PlayerRun(v10, {
                        Type = "PorcelainDipperAbility"
                    });
                end
            }
        }
    }, 
    ["Petal Wand"] = {
        Description = "Collects 6 pollen from 37 patches in 0.7s and boosts it by 100%.\n\nEvery 3rd swing fires a Petal Shuriken that causes bees to instantly convert pollen!", 
        Cost = 1500000000, 
        Ingredients = {
            {
                "SpiritPetal", 
                1
            }, 
            {
                "StarJelly", 
                10
            }, 
            {
                "Glitter", 
                25
            }, 
            {
                "Enzymes", 
                75
            }
        }, 
        Cooldown = 0.7, 
        Stamp = "Petal", 
        Powers = {
            Red = 6, 
            White = 6, 
            Blue = 6
        }, 
        Multipliers = {
            Red = 2, 
            Blue = 2, 
            White = 2
        }, 
        CycleEffects = {
            {
                3, 
                function(v11) --[[ Line: 439 ]]
                    require(game.ReplicatedStorage.GameEffects).PlayerRun(v11, {
                        Type = "PetalShuriken"
                    });
                end
            }
        }
    }, 
    Gummyballer = {
        Description = "Conjures up a delectable arsenal of gummy wrecking balls. Bombard Marks and Honey Tokens for massive gooey gains.", 
        Cost = 10000000000000, 
        Ingredients = {
            {
                "Glue", 
                1500
            }, 
            {
                "Gumdrops", 
                2000
            }, 
            {
                "CausticWax", 
                50
            }, 
            {
                "SuperSmoothie", 
                50
            }, 
            {
                "Turpentine", 
                5
            }, 
            {
                "SatisfyingVial", 
                3
            }
        }, 
        BuffsToRemoveOnUnequip = {
            "Gummyball", 
            "Gummyball Combo"
        }, 
        BuffsToRemoveOnEquip = {
            "Tide Blessing"
        }, 
        Cooldown = 1, 
        Stamp = "Circle3", 
        LookDirProjection = 16, 
        Powers = {
            Red = 9, 
            White = 9, 
            Blue = 9
        }, 
        Multipliers = {
            Red = 2.5, 
            Blue = 2.5, 
            White = 2.5
        }, 
        CycleEffects = {
            {
                1, 
                function(v12, v13, _) --[[ Line: 503 ]]
                    require(game.ServerStorage.AbilityUtils.Gummyballer).GatherGoo(v12, v13);
                end
            }
        }
    }, 
    ["Dark Scythe"] = {
        Description = "Harvest flames to unlock their Dark potential. Tend a violent field of violet fire to enhance your Super-Crit power and Red Ability Conversion.", 
        Cost = 2500000000000, 
        Ingredients = {
            {
                "RedExtract", 
                1500
            }, 
            {
                "Stinger", 
                150
            }, 
            {
                "HardWax", 
                100
            }, 
            {
                "CausticWax", 
                50
            }, 
            {
                "SuperSmoothie", 
                50
            }, 
            {
                "InvigoratingVial", 
                3
            }
        }, 
        BuffsToRemoveOnUnequip = {
            "Dark Heat"
        }, 
        BuffsToRemoveOnEquip = {
            "Tide Blessing"
        }, 
        Cooldown = 0.47, 
        Stamp = nil, 
        LookDirProjection = 16, 
        Powers = {
            Red = 0, 
            White = 0, 
            Blue = 0
        }, 
        Multipliers = {
            Red = 1, 
            Blue = 1, 
            White = 1
        }, 
        CycleEffects = {
            {
                1, 
                function(v15, v16, v17) --[[ Line: 561 ]]
                    require(game.ServerStorage.GameEffectsServer).Run({
                        Type = "DarkScytheAbility", 
                        Player = v15, 
                        Flower = v16, 
                        GatherPos = v17
                    });
                end
            }
        }
    }
};
if v1.IsReleaseGame then
    v18["Dark Scythe"].Requirements = {
        {
            Type = "Completed Quests", 
            Pool = "Riley Bee", 
            Amount = 250
        }
    };
end;
v18["Tide Popper"] = {
    Description = "Pierce through flowers and bubbles with torrential waves. Ramps up the more you pop, then unleashes tidal waves in a violent surge. Splash Balloons with tall waves to earn Tide Blessing.", 
    Cost = 2500000000000, 
    Ingredients = {
        {
            "BlueExtract", 
            1500
        }, 
        {
            "Stinger", 
            150
        }, 
        {
            "TropicalDrink", 
            150
        }, 
        {
            "SwirledWax", 
            75
        }, 
        {
            "SuperSmoothie", 
            50
        }, 
        {
            "ComfortingVial", 
            3
        }
    }, 
    BuffsToRemoveOnUnequip = {
        "Tidal Surge", 
        "Tide Power"
    }, 
    Cooldown = 1, 
    Stamp = "Lance", 
    Powers = {
        Red = 5, 
        White = 6, 
        Blue = 10
    }, 
    Multipliers = {
        Red = 1, 
        White = 1, 
        Blue = 1.25
    }, 
    CycleEffects = {
        {
            1, 
            function(v19, _) --[[ Line: 639 ]]
                require(game.ServerStorage.AbilityUtils.Aquapopper).Swing(v19);
            end
        }
    }
};
if v1.IsReleaseGame then
    v18["Tide Popper"].Requirements = {
        {
            Type = "Completed Quests", 
            Pool = "Bucko Bee", 
            Amount = 250
        }
    };
end;
v18["Honey Hammer"] = {
    Description = "Collects 10 pollen from 26 patches in 1 second and boosts it by 25%.\n\nEvery 6th scoop slams a HUGE area, collecting massive amounts!\n\nBees hit will instantly convert pollen.", 
    Cost = 1e999, 
    Restricted = true, 
    Cooldown = 1, 
    Stamp = "Honey Hammer 1", 
    Powers = {
        Red = 10, 
        White = 10, 
        Blue = 10
    }, 
    Multipliers = {
        Red = 0, 
        Blue = 0, 
        White = 0; 
        1.25
    }, 
    CycleEffects = {
        {
            1, 
            function(v21) --[[ Line: 696 ]]
                require(game.ReplicatedStorage.GameEffects).PlayerRun(v21, {
                    Type = "HoneyHammerEffect"
                });
            end
        }
    }
};
v18["Elite Scythe"] = {
    Description = "Collects 8 pollen from a line 8 patches in 0.45 seconds, greatly enhanced on red flowers.\n\nEvery 12th swing creates pillars of fire that collect pollen and damage enemies!", 
    Cost = 3500000, 
    Cooldown = 0.45, 
    Stamp = "Line8", 
    Powers = {
        Red = 2, 
        White = 1, 
        Blue = 1
    }, 
    Restricted = true, 
    Multipliers = {
        Red = 0, 
        Blue = 0, 
        White = 0
    }, 
    CycleEffects = {
        {
            12, 
            function(_) --[[ Line: 738 ]]

            end
        }
    }
};
v18["Bow Rake"] = {
    Description = "Collects 6 pollen from 4 lines of 8 patches in 0.7 seconds. Every 5th scoop reaches much farther.", 
    Cost = 12000000, 
    Cooldown = 0.7, 
    Stamp = "Bow Rake", 
    Power = 0, 
    Restricted = true, 
    CycleEffects = {
        {
            5, 
            function(_) --[[ Line: 785 ]]

            end
        }
    }
};
v18["Momentum Magnet"] = {
    Description = "Collects 6 pollen from 9 surrounding patches in 0.5 seconds. Each scoop boosts pollen from collectors by 5% for 30 seconds.", 
    Cost = 35000000, 
    Cooldown = 0.7, 
    Stamp = "Square3", 
    Power = 0, 
    Restricted = true, 
    Multipliers = {
        Red = 2, 
        Blue = 2, 
        White = 2
    }, 
    CycleEffects = {
        {
            1, 
            function(_) --[[ Line: 818 ]]

            end
        }
    }
};
v18.ClassicSword = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.", 
    Cost = 1e999, 
    Restricted = true, 
    Cooldown = 0.7, 
    Stamp = "Line6", 
    Powers = {
        Red = 8, 
        White = 8, 
        Blue = 8
    }
};
v18.ClassicFirebrand = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.", 
    Cost = 1e999, 
    Restricted = true, 
    Cooldown = 0.7, 
    Stamp = "Line7", 
    Powers = {
        Red = 12, 
        White = 12, 
        Blue = 12
    }, 
    Multipliers = {
        Red = 2, 
        Blue = 2, 
        White = 2
    }
};
v18.ClassicIllumina = {
    Description = "Collects 7 pollen from a line 7 patches in 0.47 seconds. Collects x2 from Red flowers. Every 20th swing spawns a Flame.", 
    Cost = 1e999, 
    Restricted = true, 
    Cooldown = 0.7, 
    Stamp = "Line7", 
    Powers = {
        Red = 15, 
        White = 15, 
        Blue = 15
    }, 
    Multipliers = {
        Red = 3, 
        Blue = 3, 
        White = 3
    }
};
local _ = PhysicalProperties.new(0.01, 0, 0, 0, 0);
local function v26(v27) --[[ Line: 903 ]] --[[ Name: unanchor ]]
    -- upvalues: v26 (copy)
    if v27:IsA("BasePart") then
        v27.Anchored = false;
    end;
    for _, v29 in ipairs(v27:GetChildren()) do
        v26(v29);
    end;
end;
init = function() --[[ Line: 917 ]] --[[ Name: init ]]
    -- upvalues: v18 (copy), v26 (copy)
    local l_CollectorModels_0 = game:GetService("ReplicatedStorage"):WaitForChild("CollectorModels");
    for v31, v32 in pairs(v18) do
        if v32.Powers == nil then
            v32.Powers = {
                Red = v32.Power, 
                White = v32.Power, 
                Blue = v32.Power
            };
        end;
        local l_l_CollectorModels_0_FirstChild_0 = l_CollectorModels_0:FindFirstChild(v31);
        if not l_l_CollectorModels_0_FirstChild_0 then
            l_l_CollectorModels_0_FirstChild_0 = l_CollectorModels_0:FindFirstChild("Scooper"):Clone();
            l_l_CollectorModels_0_FirstChild_0.Name = v31;
        end;
        v26(l_l_CollectorModels_0_FirstChild_0);
        local l_BoolValue_0 = Instance.new("BoolValue");
        l_BoolValue_0.Name = "NoMorph";
        l_BoolValue_0.Value = true;
        l_BoolValue_0.Parent = l_l_CollectorModels_0_FirstChild_0;
        l_l_CollectorModels_0_FirstChild_0.DescendantAdded:Connect(v26);
        l_l_CollectorModels_0_FirstChild_0.DescendantRemoving:Connect(v26);
        v32.Model = l_l_CollectorModels_0_FirstChild_0;
        if game:GetService("RunService"):IsServer() then
            require(game.ServerStorage.CollectorItemFinder).AssignCycleEffect(v31, v32);
        end;
    end;
end;
init();
v0.Get = function(v35) --[[ Line: 988 ]] --[[ Name: Get ]]
    -- upvalues: v18 (copy)
    return v18[v35];
end;
v0.GetStat = function(v36, v37) --[[ Line: 992 ]] --[[ Name: GetStat ]]
    -- upvalues: v18 (copy)
    local v38 = v18[v36];
    if not v38 then
        return nil;
    else
        return v38[v37];
    end;
end;
v0.Exists = function(v39) --[[ Line: 1000 ]] --[[ Name: Exists ]]
    -- upvalues: v18 (copy)
    return v18[v39] ~= nil;
end;
v0.Make = function(v40) --[[ Line: 1004 ]] --[[ Name: Make ]]
    -- upvalues: v18 (copy)
    local v41 = v18[v40];
    if not v41 then
        return nil;
    else
        return v41.Model:Clone();
    end;
end;
v0.SyncStats = function(v42) --[[ Line: 1012 ]] --[[ Name: SyncStats ]]
    -- upvalues: v0 (copy)
    local l_Collectors_0 = v42.Collectors;
    if not l_Collectors_0 then
        l_Collectors_0 = {
            "Scooper"
        };
    else
        local v44 = {};
        for _, v46 in ipairs(l_Collectors_0) do
            if v0.Exists(v46) then
                table.insert(v44, v46);
            end;
        end;
        l_Collectors_0 = v44;
    end;
    v42.Collectors = l_Collectors_0;
    local l_EquippedCollector_0 = v42.EquippedCollector;
    if l_EquippedCollector_0 == nil or not v0.Exists(l_EquippedCollector_0) then
        v42.EquippedCollector = "Scooper";
    end;
end;
return v0;