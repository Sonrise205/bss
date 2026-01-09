return function(v0) --[[ Line: 7 ]] --[[ Name: init ]]
    local _ = function(_) --[[ Line: 11 ]] --[[ Name: prepPlayer ]]

    end;
    v0:AddEvent({
        Type = "Options", 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "ContestChoseTeam2"
                }
            }
        }, 
        Start = {
            Say = {
                "Stats reset and we're doing a small contest!", 
                "Choose your team: Red, Blue, or White", 
                "Compete to get onto your team's Top Honeymaker leaderboard.", 
                "Top 100 on each board when Beesmas releases will win small prizes in the main game!", 
                "The team with the most honey made will also get a small bonus.", 
                "Every team's Top 100 Honeymakers: 5 Loaded Dice, 25 JBs, at least 10 Micro-Converters,", 
                "And at least 50 Tickets (25 Micros and 500 Tickets for #1).", 
                "Top 100 Players on the winning team color: 5 Smooth Dice and 25 Jellybeans", 
                "Which team do you want to be on?"
            }
        }, 
        Unready = {
            Say = {
                "Tsk tsk tsk tsk 1."
            }
        }, 
        Finish = {
            Say = {
                "Stats reset and we're doing a small contest!", 
                "Choose your team: Red, Blue, or White", 
                "Compete to get onto your team's Top Honeymaker leaderboard.", 
                "Top 100 on each board when Beesmas releases will win small prizes in the main game!", 
                "The team with the most honey made will also get a small bonus.", 
                "Every team's Top 100 Honeymakers: 5 Loaded Dice, 25 JBs, at least 10 Micro-Converters,", 
                "And at least 50 Tickets (25 Micros and 500 Tickets for #1).", 
                "Top 100 Players on the winning team color: 5 Smooth Dice and 25 Jellybeans"
            }
        }, 
        Options = {
            {
                Text = "Red Team", 
                SafeSelectionText = "Join the Red Team?", 
                ActionTag = "ChooseRedTeam", 
                Requirements = {
                    {
                        Negate = true, 
                        Type = "Have Flags", 
                        Flags = {
                            "ContestChoseTeam2"
                        }
                    }
                }, 
                Action = function(v3) --[[ Line: 74 ]] --[[ Name: Action ]]
                    local v4 = require(game.ServerStorage.PlayerTools);
                    v4.SetFlag(v3, "ContestChoseTeam2");
                    v4.SetFlag(v3, "RedTeam2");
                    local v5 = require(game.ReplicatedStorage.ItemPackages);
                    local v6 = {
                        {
                            Category = "HiveSlot", 
                            Amount = 25
                        }, 
                        {
                            Category = "Honey", 
                            Amount = 100000000000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Stinger", 
                            Amount = 1000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Gumdrops", 
                            Amount = 10000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "SuperSmoothie", 
                            Amount = 10
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "BeequipCase", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "BeequipCaseSlot", 
                            Amount = 15
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Micro-Converter", 
                            Amount = 50, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "AtomicTreat", 
                            Amount = 250, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "SwirledWax", 
                            Amount = 100, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Festive Wreath", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Reindeer Antlers", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Toy Drum", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Horn Ornament", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Beesmas Tree Hat", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "PlasticPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "TestPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "DebugPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "NectarTester", 
                            Amount = 1
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Coconut Canister"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Petal Belt"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Crimson Guard"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Cobalt Guard"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Coconut Clogs"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Gummy Boots"
                        }, 
                        {
                            Category = "Sprinkler", 
                            Type = "The Supreme Saturator"
                        }, 
                        {
                            Category = "Parachute", 
                            Type = "Glider"
                        }, 
                        {
                            Category = "CubBuddy", 
                            Type = "Black", 
                            Amount = 1
                        }, 
                        {
                            Category = "Collector", 
                            Type = "Dark Scythe"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Fire Mask"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Demon Mask"
                        }
                    };
                    local v7 = v4.GetStats(v3);
                    for _, v9 in ipairs(v6) do
                        v5.Give(v9, v7, v3);
                        if v9.Category ~= "Eggs" and v9.Category ~= "Beequip" then
                            v5.Equip(v9, v7, v3);
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "Ok then, you're on the Red Team! I will give you Red stuff to get you started.", 
                        "You can generate amulets and change your collector with the boxes near the 20 Bee Gate.", 
                        "Try to make enough honey to get on the Red Team Top Honeymakers board behind me!", 
                        "GO GO GO GO GOOOOG OOOO  GOOOOO NOW! :)"
                    }
                }
            }, 
            {
                Text = "Blue Team", 
                SafeSelectionText = "Join the Blue Team?", 
                ActionTag = "ChooseBlueTeam", 
                Requirements = {
                    {
                        Negate = true, 
                        Type = "Have Flags", 
                        Flags = {
                            "ContestChoseTeam2"
                        }
                    }
                }, 
                Action = function(v10) --[[ Line: 163 ]] --[[ Name: Action ]]
                    local v11 = require(game.ServerStorage.PlayerTools);
                    v11.SetFlag(v10, "ContestChoseTeam2");
                    v11.SetFlag(v10, "BlueTeam2");
                    local v12 = require(game.ReplicatedStorage.ItemPackages);
                    local v13 = {
                        {
                            Category = "HiveSlot", 
                            Amount = 25
                        }, 
                        {
                            Category = "Honey", 
                            Amount = 100000000000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Stinger", 
                            Amount = 1000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Gumdrops", 
                            Amount = 10000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "SuperSmoothie", 
                            Amount = 10
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "BeequipCase", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "BeequipCaseSlot", 
                            Amount = 15
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Micro-Converter", 
                            Amount = 50, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "AtomicTreat", 
                            Amount = 250, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "SwirledWax", 
                            Amount = 100, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Festive Wreath", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Reindeer Antlers", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Toy Drum", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Horn Ornament", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Beesmas Tree Hat", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "PlasticPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "TestPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "DebugPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "NectarTester", 
                            Amount = 1
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Coconut Canister"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Petal Belt"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Crimson Guard"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Cobalt Guard"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Coconut Clogs"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Gummy Boots"
                        }, 
                        {
                            Category = "Sprinkler", 
                            Type = "The Supreme Saturator"
                        }, 
                        {
                            Category = "Parachute", 
                            Type = "Glider"
                        }, 
                        {
                            Category = "CubBuddy", 
                            Type = "Black", 
                            Amount = 1
                        }, 
                        {
                            Category = "Collector", 
                            Type = "Tide Popper"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Bubble Mask"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Diamond Mask"
                        }
                    };
                    local v14 = v11.GetStats(v10);
                    for _, v16 in ipairs(v13) do
                        v12.Give(v16, v14, v10);
                        if v16.Category ~= "Eggs" and v16.Category ~= "Beequip" then
                            v12.Equip(v16, v14, v10);
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "Ok then, you're on the Blue Team! I will give you Blue stuff to get you started.", 
                        "You can generate amulets and change your collector with the boxes near the 20 Bee Gate.", 
                        "Try to make enough honey to get on the Blue Team Top Honeymakers board behind me!", 
                        "GO GO GO GO GOOOOG OOOO  GOOOOO NOW! :)"
                    }
                }
            }, 
            {
                Text = "White Team", 
                SafeSelectionText = "Join the White Team?", 
                ActionTag = "ChooseWhiteTeam", 
                Requirements = {
                    {
                        Negate = true, 
                        Type = "Have Flags", 
                        Flags = {
                            "ContestChoseTeam2"
                        }
                    }
                }, 
                Action = function(v17) --[[ Line: 250 ]] --[[ Name: Action ]]
                    local v18 = require(game.ServerStorage.PlayerTools);
                    v18.SetFlag(v17, "ContestChoseTeam2");
                    v18.SetFlag(v17, "WhiteTeam2");
                    local v19 = require(game.ReplicatedStorage.ItemPackages);
                    local v20 = {
                        {
                            Category = "HiveSlot", 
                            Amount = 25
                        }, 
                        {
                            Category = "Honey", 
                            Amount = 100000000000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Stinger", 
                            Amount = 1000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Gumdrops", 
                            Amount = 10000
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "SuperSmoothie", 
                            Amount = 10
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "Micro-Converter", 
                            Amount = 50, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "AtomicTreat", 
                            Amount = 250, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "BeequipCase", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "BeequipCaseSlot", 
                            Amount = 15
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "SwirledWax", 
                            Amount = 100, 
                            IgnoreCap = true
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Festive Wreath", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Reindeer Antlers", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Toy Drum", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Horn Ornament", 
                            Amount = 1
                        }, 
                        {
                            Category = "Beequip", 
                            Type = "Beesmas Tree Hat", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "PlasticPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "TestPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "DebugPlanter", 
                            Amount = 1
                        }, 
                        {
                            Category = "Eggs", 
                            Type = "NectarTester", 
                            Amount = 1
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Coconut Canister"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Petal Belt"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Crimson Guard"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Cobalt Guard"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Coconut Clogs"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Gummy Boots"
                        }, 
                        {
                            Category = "Sprinkler", 
                            Type = "The Supreme Saturator"
                        }, 
                        {
                            Category = "Parachute", 
                            Type = "Glider"
                        }, 
                        {
                            Category = "CubBuddy", 
                            Type = "Black", 
                            Amount = 1
                        }, 
                        {
                            Category = "Collector", 
                            Type = "Gummyballer"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Honey Mask"
                        }, 
                        {
                            Category = "Accessory", 
                            Type = "Gummy Mask"
                        }
                    };
                    local v21 = v18.GetStats(v17);
                    for _, v23 in ipairs(v20) do
                        v19.Give(v23, v21, v17);
                        if v23.Category ~= "Eggs" and v23.Category ~= "Beequip" then
                            v19.Equip(v23, v21, v17);
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "Ok then, you're on the White Team! I will give you White stuff to get you started.", 
                        "You can generate amulets and change your collector with the boxes near the 20 Bee Gate.", 
                        "Try to make enough honey to get on the White Team Top Honeymakers board behind me!", 
                        "GO GO GO GO GOOOOG OOOO  GOOOOO NOW! :)"
                    }
                }
            }
        }
    });
    v0:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "Compete to get onto your team's Top Honeymaker leaderboard.", 
                "Top 100 on each board when Beesmas releases will win small prizes in the main game!", 
                "The team with the most honey made will also get a small bonus.", 
                "Every team's Top 100 Honeymakers: 5 Loaded Dice, 25 JBs, at least 10 Micro-Converters,", 
                "And at least 50 Tickets (25 Micros and 500 Tickets for #1).", 
                "Top 100 Players on the winning team color: 5 Smooth Dice and 25 Jellybeans", 
                "If you want to start over and change teams, you can reset on top of the hives.", 
                "z('-')--O <(') \"Owww\""
            }
        }
    });
end;