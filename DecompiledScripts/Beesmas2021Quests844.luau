local l_select_0 = select;
local function v6(v1, v2, ...)
    local v3, v4 = {
        ...
    }, l_select_0("#", ...);
    for v5 = v2, v2 + v4 - 1 do
        v1[v5] = v3[v5 - v2 + 1];
    end;
end;
local v7 = {};
local v8 = require(game.ReplicatedStorage.BeesmasDecorations2020);
local function _(v9, v10, v11, v12, v13) --[[ Line: 9 ]] --[[ Name: getToyCutscene ]]
    return function() --[[ Line: 10 ]]
        -- upvalues: v9 (copy), v13 (ref), v12 (ref), v10 (copy), v11 (copy)
        local v14 = require(game.ReplicatedStorage.CameraTools);
        local v15 = game.Workspace.Toys[v9];
        if not v13 then
            v13 = "CameraTarget";
        end;
        local l_v15_FirstChild_0 = v15:FindFirstChild(v13);
        local l_Position_0 = l_v15_FirstChild_0.Position;
        if not v12 then
            v12 = "CameraPos";
        end;
        local l_WorldPosition_0 = l_v15_FirstChild_0:FindFirstChild(v12).WorldPosition;
        local v19 = v14.GetActiveCFrame();
        local v20 = CFrame.new(l_WorldPosition_0, l_Position_0);
        return (v14.Cutscenes.ZoomDisplay(v19, v20, v10 or 1, v11 or 9999999999999));
    end;
end;
v7.InitMotherBear = function(v22) --[[ Line: 37 ]] --[[ Name: InitMotherBear ]]
    v22:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Mother BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "The Honeydays bring the bees so much joy!"
            }
        }, 
        Options = {
            {
                Text = "Give Present to Mother Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Mother BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentMother BearXmas2021", 
                Action = function(v23) --[[ Line: 73 ]] --[[ Name: Action ]]
                    local v24 = require(game.ServerStorage.PlayerTools);
                    local v25 = v24.GetStats(v23);
                    if not v25 then
                        return;
                    else
                        v24.GivePresent(v23, "Mother BearXmas2021");
                        v24.Alert(v23, "\240\159\142\129 Mother Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v26 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Oil", 
                                Amount = 1
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Stuffed Heart"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Dandelion Field Boost", 
                                Amount = 3
                            }
                        };
                        local v27 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v29 in ipairs(v26) do
                            v29.Alert = true;
                            v29.Logged = true;
                            if v27.CanGive(v29, v25, v23) then
                                v27.Give(v29, v25, v23);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Oh! For me?", 
                        "You shouldn't have! Let's see what it is.", 
                        "...(krumple krumple)...", 
                        "Oh my gosh, a precious Cub Buddy salt shaker set!", 
                        "Look, Black Cub for Pepper and Polar Cub for salt. I love it!", 
                        "They remind me of my own cubs. Thank you so much!", 
                        "Now for your gifts! A [Gingerbread Bear], a jar of [Oil]...", 
                        "And the [Stuffed Heart Ornament]!", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Strawberry Field", 
                        "And +10% Pollen from Bees!", 
                        "Now if you'll excuse me, I'm going to go fill these up!"
                    }
                }
            }, 
            {
                Text = "Talk to Mother Bear."
            }
        }
    });
    local v30 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "MotherBearXmas21", 
            DisplayName = "Mother Bear's Gingerbread House", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 2000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Mushroom Field", 
                    Amount = 2000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Treat", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Strawberry", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Blueberry", 
                    Amount = 5
                }, 
                {
                    Type = "Use Items", 
                    Item = "FieldDice", 
                    Amount = 1
                }, 
                {
                    Type = "Use Items", 
                    Item = "Micro-Converter", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 7500
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "Honeysuckle", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v31 = {};
    local v32 = {};
    local v33 = "Sweets are great for eating, but also for decorating and having some fun!";
    local v34 = "My favorite Beesmas activity has to be building Gingerbread Houses";
    local v35 = {
        Text = "But I'm struggling a little bit this year. I'm not the craftiest, but I try!"
    };
    local v36 = nil;
    local v37 = nil;
    local v38 = "Gingerbread House";
    local v39 = nil;
    local v40 = nil;
    local l_v38_0 = v38 --[[ copy: 12 -> 17 ]];
    local l_v39_0 = v39 --[[ copy: 13 -> 18 ]];
    local l_v40_0 = v40 --[[ copy: 14 -> 19 ]];
    local v44;
    do
        local l_v36_0, l_v37_0 = v36, v37;
        v44 = function() --[[ Line: 10 ]]
            -- upvalues: l_v38_0 (copy), l_v37_0 (ref), l_v36_0 (ref), l_v39_0 (copy), l_v40_0 (copy)
            local v47 = require(game.ReplicatedStorage.CameraTools);
            local v48 = game.Workspace.Toys[l_v38_0];
            if not l_v37_0 then
                l_v37_0 = "CameraTarget";
            end;
            local l_v48_FirstChild_0 = v48:FindFirstChild(l_v37_0);
            local l_Position_1 = l_v48_FirstChild_0.Position;
            if not l_v36_0 then
                l_v36_0 = "CameraPos";
            end;
            local l_WorldPosition_1 = l_v48_FirstChild_0:FindFirstChild(l_v36_0).WorldPosition;
            local v52 = v47.GetActiveCFrame();
            local v53 = CFrame.new(l_WorldPosition_1, l_Position_1);
            return (v47.Cutscenes.ZoomDisplay(v52, v53, l_v39_0 or 1, l_v40_0 or 9999999999999));
        end;
    end;
    v35.Cutscene = v44;
    v35.DelayPresses = 1;
    v44 = "Say, would you and your bees be willing to help me complete this year's house?";
    v36 = "If we work as a team, I think we can still salvage it!";
    v37 = "I'll need you to collect some pollen, and a few different types Tokens.";
    v38 = "We'll also need to use a few tools here and there to tie it all together.";
    v39 = "Collect 2,000 pollen in the Dandelion Field...";
    v40 = "Collect 2,000 pollen in the Mushroom Field...";
    local v54 = "Collect 5 Strawberry, Blueberry, and Treat Tokens...";
    local v55 = "And use 1 Field Dice and 1 Micro-Converter!";
    v6(v32, 1, v33, v34, v35, v44, v36, v37, v38, v39, v40, v54, v55);
    v31.Say = v32;
    v30.Start = v31;
    v31 = {};
    v32 = {};
    v33 = "Perfect! This ought to do!";
    v34 = {
        Text = "Let's just stack it all together and..."
    };
    v44 = nil;
    v36 = nil;
    v37 = "Gingerbread House";
    v38 = nil;
    v39 = nil;
    local l_v37_1 = v37 --[[ copy: 11 -> 20 ]];
    local l_v38_1 = v38 --[[ copy: 12 -> 21 ]];
    local l_v39_1 = v39 --[[ copy: 13 -> 22 ]];
    do
        local l_v44_0, l_v36_1 = v44, v36;
        v35 = function() --[[ Line: 10 ]]
            -- upvalues: l_v37_1 (copy), l_v36_1 (ref), l_v44_0 (ref), l_v38_1 (copy), l_v39_1 (copy)
            local v61 = require(game.ReplicatedStorage.CameraTools);
            local v62 = game.Workspace.Toys[l_v37_1];
            if not l_v36_1 then
                l_v36_1 = "CameraTarget";
            end;
            local l_v62_FirstChild_0 = v62:FindFirstChild(l_v36_1);
            local l_Position_2 = l_v62_FirstChild_0.Position;
            if not l_v44_0 then
                l_v44_0 = "CameraPos";
            end;
            local l_WorldPosition_2 = l_v62_FirstChild_0:FindFirstChild(l_v44_0).WorldPosition;
            local v66 = v61.GetActiveCFrame();
            local v67 = CFrame.new(l_WorldPosition_2, l_Position_2);
            return (v61.Cutscenes.ZoomDisplay(v66, v67, l_v38_1 or 1, l_v39_1 or 9999999999999));
        end;
    end;
    v34.Cutscene = v35;
    v34.DelayPresses = 1;
    v34.Action = function() --[[ Line: 206 ]] --[[ Name: Action ]]
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas21");
    end;
    v35 = {
        Text = "There! Looks adorable! And a bit tasty.", 
        Action = function() --[[ Line: 214 ]] --[[ Name: Action ]]
            require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas21");
        end
    };
    v44 = "Now that it's complete, the Gingerbread House will generate [Gingerbread Bears] for you!";
    v36 = "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].";
    v37 = "The [Gingerbread Bears] generate even if you forget to check the house.";
    v38 = "Whenever you do check it, it'll give all the stored [Gingerbread Bears] to you!";
    v39 = "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!";
    v40 = "In addition, you can also use them to purchase special things in Bee Bear's Catalog.";
    v54 = "They're only here during this time of year, so be sure to stock up!";
    v6(v32, 1, v33, v34, v35, v44, v36, v37, v38, v39, v40, v54);
    v31.Say = v32;
    v30.Finish = v31;
    v22:AddOverrideEvent(v30);
end;
v7.InitBlackBear = function(v68) --[[ Line: 235 ]] --[[ Name: InitBlackBear ]]
    -- upvalues: v8 (copy)
    v68:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Black BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "Oh, hello there!"
            }
        }, 
        Options = {
            {
                Text = "Give Present to Black Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Black BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBlack BearXmas2021", 
                Action = function(v69) --[[ Line: 271 ]] --[[ Name: Action ]]
                    local v70 = require(game.ServerStorage.PlayerTools);
                    local v71 = v70.GetStats(v69);
                    if not v71 then
                        return;
                    else
                        v70.GivePresent(v69, "Black BearXmas2021");
                        v70.Alert(v69, "\240\159\142\129 Black Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v72 = {
                            {
                                Category = "Eggs", 
                                Type = "Glitter", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoyalJelly", 
                                Amount = 1
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Honey Jar"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Sunflower Field Boost", 
                                Amount = 3
                            }
                        };
                        local v73 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v75 in ipairs(v72) do
                            v75.Alert = true;
                            v75.Logged = true;
                            if v73.CanGive(v75, v71, v69) then
                                v73.Give(v75, v71, v69);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A present for me? Well thank you!", 
                        "I can't wait to find out what it is...", 
                        "...(krumple krumple)...", 
                        "Oh, it's a honey decanter!", 
                        "Most people don't know this, but letting your honey air out a bit improves the taste.", 
                        "I'm preaching to the choir though. Because you have good taste too!", 
                        "Now let me give you some gifts! Including the [Honey Jar Ornament]!", 
                        "With this on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Sunflower Field", 
                        "and +5% Honey Per Pollen!", 
                        "Hope you like it! Happy Honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Black Bear."
            }
        }
    });
    local v76 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "BlackBearXmas21", 
            DisplayName = "Black Bear's Honey Wreath", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 750
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 750
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Snowflake", 
                    Amount = 3
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2500
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "JellyBeans", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "FieldDice", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v77 = {};
    local v78 = {};
    local v79 = "Winter in Bee Swarm Simulator is the best time for honeymaking!";
    local v80 = "That's because of all the helpful decorations us bears put up around the map.";
    local v81 = "They aren't just for looks: they help the beekeepers make more honey!";
    local v82 = "Every year, I put up a Wreath to motivate everyone,";
    local v83 = {
        Text = "But as you can see, it's looking a bit generic."
    };
    local v84 = nil;
    local v85 = nil;
    local v86 = "Honey Wreath";
    local v87 = nil;
    local v88 = nil;
    local l_v86_0 = v86 --[[ copy: 14 -> 18 ]];
    local l_v87_0 = v87 --[[ copy: 15 -> 19 ]];
    local l_v88_0 = v88 --[[ copy: 16 -> 20 ]];
    local v92;
    do
        local l_v84_0, l_v85_0 = v84, v85;
        v92 = function() --[[ Line: 10 ]]
            -- upvalues: l_v86_0 (copy), l_v85_0 (ref), l_v84_0 (ref), l_v87_0 (copy), l_v88_0 (copy)
            local v95 = require(game.ReplicatedStorage.CameraTools);
            local v96 = game.Workspace.Toys[l_v86_0];
            if not l_v85_0 then
                l_v85_0 = "CameraTarget";
            end;
            local l_v96_FirstChild_0 = v96:FindFirstChild(l_v85_0);
            local l_Position_3 = l_v96_FirstChild_0.Position;
            if not l_v84_0 then
                l_v84_0 = "CameraPos";
            end;
            local l_WorldPosition_3 = l_v96_FirstChild_0:FindFirstChild(l_v84_0).WorldPosition;
            local v100 = v95.GetActiveCFrame();
            local v101 = CFrame.new(l_WorldPosition_3, l_Position_3);
            return (v95.Cutscenes.ZoomDisplay(v100, v101, l_v87_0 or 1, l_v88_0 or 9999999999999));
        end;
    end;
    v83.Cutscene = v92;
    v83.DelayPresses = 1;
    v92 = "If you and your bees help me decorate it, we'll all be able to admire it.";
    v84 = {
        Text = "Once it's done, you'll see why it's so helpful!", 
        EndCutscene = true
    };
    v85 = "Collect 750 Red pollen...";
    v86 = "Collect 750 White pollen...";
    v87 = "Collect 10 Honey Tokens...";
    v88 = "And collect 3 [Snowflake] Tokens!";
    local v102 = "You can find [Snowflakes] falling in the flower fields.";
    v6(v78, 1, v79, v80, v81, v82, v83, v92, v84, v85, v86, v87, v88, v102);
    v77.Say = v78;
    v76.Start = v77;
    v76.Ongoing = nil;
    v77 = {};
    v78 = {};
    v79 = "You gathered the ingredients, now I'll do the hard work.";
    v80 = {
        Text = "...(cut cut)...(snip snip)..."
    };
    v82 = nil;
    v83 = nil;
    v92 = "Honey Wreath";
    v84 = nil;
    v85 = nil;
    local l_v92_0 = v92 --[[ copy: 11 -> 21 ]];
    local l_v84_1 = v84 --[[ copy: 12 -> 22 ]];
    local l_v85_1 = v85 --[[ copy: 13 -> 23 ]];
    do
        local l_v82_0, l_v83_0 = v82, v83;
        v81 = function() --[[ Line: 10 ]]
            -- upvalues: l_v92_0 (copy), l_v83_0 (ref), l_v82_0 (ref), l_v84_1 (copy), l_v85_1 (copy)
            local v108 = require(game.ReplicatedStorage.CameraTools);
            local v109 = game.Workspace.Toys[l_v92_0];
            if not l_v83_0 then
                l_v83_0 = "CameraTarget";
            end;
            local l_v109_FirstChild_0 = v109:FindFirstChild(l_v83_0);
            local l_Position_4 = l_v109_FirstChild_0.Position;
            if not l_v82_0 then
                l_v82_0 = "CameraPos";
            end;
            local l_WorldPosition_4 = l_v109_FirstChild_0:FindFirstChild(l_v82_0).WorldPosition;
            local v113 = v108.GetActiveCFrame();
            local v114 = CFrame.new(l_WorldPosition_4, l_Position_4);
            return (v108.Cutscenes.ZoomDisplay(v113, v114, l_v84_1 or 1, l_v85_1 or 9999999999999));
        end;
    end;
    v80.Cutscene = v81;
    v80.DelayPresses = 1;
    v80.Action = function() --[[ Line: 414 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BlackBearXmas21");
    end;
    v81 = {
        Text = "Ta-dah! The Honey Wreath!", 
        Action = function() --[[ Line: 421 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BlackBearXmas21");
        end
    };
    v82 = "It looks even better than I imagined.";
    v83 = "Now that it's done, you may admire it once every 30 minutes.";
    v92 = "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!";
    v84 = {
        Text = "That'll certainly speed up your honeymaking.", 
        EndCutscene = true
    };
    v85 = "Things are starting to look festive around here!";
    v86 = "If you talk to the other bears, I'm sure they'll have other Beesmas decorations to work on.";
    v87 = "Merry Beesmas!";
    v6(v78, 1, v79, v80, v81, v82, v83, v92, v84, v85, v86, v87);
    v77.Say = v78;
    v76.Finish = v77;
    v68:AddOverrideEvent(v76);
end;
v7.InitBrownBear = function(v115) --[[ Line: 445 ]] --[[ Name: InitBrownBear ]]
    -- upvalues: v8 (copy)
    v115:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Brown BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "Man, it's cold!"
            }
        }, 
        Options = {
            {
                Text = "Give Present to Brown Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Brown BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBrown BearXmas2021", 
                Action = function(v116) --[[ Line: 483 ]] --[[ Name: Action ]]
                    local v117 = require(game.ServerStorage.PlayerTools);
                    local v118 = v117.GetStats(v116);
                    if not v118 then
                        return;
                    else
                        v117.GivePresent(v116, "Brown BearXmas2021");
                        v117.Alert(v116, "\240\159\142\129 Brown Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v119 = {
                            {
                                Category = "Eggs", 
                                Type = "Ticket", 
                                Amount = 5
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoyalJelly", 
                                Amount = 1
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Royal Jelly"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Clover Field Boost", 
                                Amount = 3
                            }
                        };
                        local v120 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v122 in ipairs(v119) do
                            v122.Alert = true;
                            v122.Logged = true;
                            if v120.CanGive(v122, v118, v116) then
                                v120.Give(v122, v118, v116);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "But not too cold for us to exchange gifts!", 
                        "So what is it, huh? What'd you get ol' Brown Bear?", 
                        "Whoa! A 1 year subscription to Bearmazon Prime!", 
                        "I'll get so much out of this, you have NO idea!", 
                        "Thanks bud. Now look at what I got you, including the [Royal Jelly Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Clover Field", 
                        "And +20% Pollen from \"Bomb\" abilities!", 
                        "Happy Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Brown Bear."
            }
        }
    });
    local v123 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "BrownBearXmas21", 
            DisplayName = "Brown Bear's Stockings", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 10000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 7500
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 7500
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ladybug", 
                    Amount = 3
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 3
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Ability", 
                    Amount = 25
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 30000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "MagicBean", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v124 = {};
    local v125 = {};
    local v126 = "Hey there bud! Merry Beesmas!";
    local v127 = "I've been working overtime to try to put together something special for you beekeepers...";
    local v128 = {
        Text = "But I'm falling a bit behind, heh."
    };
    local v129 = nil;
    local v130 = nil;
    local v131 = "Stockings";
    local v132 = nil;
    local v133 = nil;
    local l_v131_0 = v131 --[[ copy: 12 -> 18 ]];
    local l_v132_0 = v132 --[[ copy: 13 -> 19 ]];
    local l_v133_0 = v133 --[[ copy: 14 -> 20 ]];
    local v137;
    do
        local l_v129_0, l_v130_0 = v129, v130;
        v137 = function() --[[ Line: 10 ]]
            -- upvalues: l_v131_0 (copy), l_v130_0 (ref), l_v129_0 (ref), l_v132_0 (copy), l_v133_0 (copy)
            local v140 = require(game.ReplicatedStorage.CameraTools);
            local v141 = game.Workspace.Toys[l_v131_0];
            if not l_v130_0 then
                l_v130_0 = "CameraTarget";
            end;
            local l_v141_FirstChild_0 = v141:FindFirstChild(l_v130_0);
            local l_Position_5 = l_v141_FirstChild_0.Position;
            if not l_v129_0 then
                l_v129_0 = "CameraPos";
            end;
            local l_WorldPosition_5 = l_v141_FirstChild_0:FindFirstChild(l_v129_0).WorldPosition;
            local v145 = v140.GetActiveCFrame();
            local v146 = CFrame.new(l_WorldPosition_5, l_Position_5);
            return (v140.Cutscenes.ZoomDisplay(v145, v146, l_v132_0 or 1, l_v133_0 or 9999999999999));
        end;
    end;
    v128.Cutscene = v137;
    v128.DelayPresses = 1;
    v137 = "See, those hooks are made for Stockings, and that's just what we'll do.";
    v129 = "Help me stuff those Stockings, and some [Royal Jelly] I'll give to you.";
    v130 = "Here's what we'll need:";
    v131 = {
        Text = "Collect 10,000 pollen from the Blue Flower Field...", 
        EndCutscene = true
    };
    v132 = "Collect 10,000 pollen from the Clover Field...";
    v133 = "Collect 7,500 Red pollen...";
    local v147 = "Collect 7,500 Blue pollen...";
    local v148 = "Defeat 3 Ladybugs and 3 Rhino Beetles...";
    local v149 = "And collect 25 Ability Tokens!";
    v6(v125, 1, v126, v127, v128, v137, v129, v130, v131, v132, v133, v147, v148, v149);
    v124.Say = v125;
    v123.Start = v124;
    v123.Ongoing = nil;
    v124 = {};
    v125 = {};
    v126 = "That's all we need. Lets just stuff em right up!";
    v127 = {
        Text = "We're putting a little bit of everything in these..."
    };
    v137 = nil;
    v129 = nil;
    v130 = "Stockings";
    v131 = nil;
    v132 = nil;
    local l_v130_1 = v130 --[[ copy: 11 -> 21 ]];
    local l_v131_1 = v131 --[[ copy: 12 -> 22 ]];
    local l_v132_1 = v132 --[[ copy: 13 -> 23 ]];
    do
        local l_v137_0, l_v129_1 = v137, v129;
        v128 = function() --[[ Line: 10 ]]
            -- upvalues: l_v130_1 (copy), l_v129_1 (ref), l_v137_0 (ref), l_v131_1 (copy), l_v132_1 (copy)
            local v155 = require(game.ReplicatedStorage.CameraTools);
            local v156 = game.Workspace.Toys[l_v130_1];
            if not l_v129_1 then
                l_v129_1 = "CameraTarget";
            end;
            local l_v156_FirstChild_0 = v156:FindFirstChild(l_v129_1);
            local l_Position_6 = l_v156_FirstChild_0.Position;
            if not l_v137_0 then
                l_v137_0 = "CameraPos";
            end;
            local l_WorldPosition_6 = l_v156_FirstChild_0:FindFirstChild(l_v137_0).WorldPosition;
            local v160 = v155.GetActiveCFrame();
            local v161 = CFrame.new(l_WorldPosition_6, l_Position_6);
            return (v155.Cutscenes.ZoomDisplay(v160, v161, l_v131_1 or 1, l_v132_1 or 9999999999999));
        end;
    end;
    v127.Cutscene = v128;
    v127.DelayPresses = 1;
    v127.Action = function() --[[ Line: 619 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BrownBearXmas21");
    end;
    v128 = {
        Text = "Alright!", 
        Action = function() --[[ Line: 626 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BrownBearXmas21");
        end
    };
    v137 = "Those are some well-stuffed Stockings! Double-stuffed with Beesmas fluff!";
    v129 = "Now that there up there, you can use the Stockings once every hour.";
    v130 = "You'll get 3 suprises each time, and you never know what they'll be!";
    v131 = "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.";
    v132 = {
        Text = "Thanks for the help bud! Happy Honeydays!", 
        EndCutscene = true
    };
    v6(v125, 1, v126, v127, v128, v137, v129, v130, v131, v132);
    v124.Say = v125;
    v123.Finish = v124;
    v115:AddOverrideEvent(v123);
end;
v7.InitPandaBear = function(v162) --[[ Line: 647 ]] --[[ Name: InitPandaBear ]]
    -- upvalues: v8 (copy)
    v162:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 5
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Panda BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "Hmm..."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Panda Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Panda BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPanda BearXmas2021", 
                Action = function(v163) --[[ Line: 686 ]] --[[ Name: Action ]]
                    local v164 = require(game.ServerStorage.PlayerTools);
                    local v165 = v164.GetStats(v163);
                    if not v165 then
                        return;
                    else
                        v164.GivePresent(v163, "Panda BearXmas2021");
                        v164.Alert(v163, "\240\159\142\129 Panda Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v166 = {
                            {
                                Category = "Eggs", 
                                Type = "BlueExtract", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "AntPass", 
                                Amount = 1
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Boxing Glove"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Bamboo Field Boost", 
                                Amount = 3
                            }
                        };
                        local v167 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v169 in ipairs(v166) do
                            v169.Alert = true;
                            v169.Logged = true;
                            if v167.CanGive(v169, v165, v163) then
                                v167.Give(v169, v165, v163);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A gift? Oh, that's kind of you. I'll open it now.", 
                        "...(krumple krumple)...", 
                        "WHOA! A bamboo pull-up bar!", 
                        "This'll help me work on my back muscles.", 
                        "Well, I can't take something without giving you something too.", 
                        "I got you a few gifts, including the [Boxing Glove Ornament].", 
                        "With that on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Bamboo Field", 
                        "And +5% Bee Attack Power!", 
                        "Stay safe out there, and Merry Beesmas."
                    }
                }
            }, 
            {
                Text = "Talk to Panda Bear."
            }
        }
    });
    local v170 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 5
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "PandaBearXmas21", 
            DisplayName = "Panda Bear's Snowbear", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 75000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Bamboo Field", 
                    Amount = 50000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 3
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Snowflake", 
                    Amount = 25
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 150000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v171 = {};
    local v172 = {};
    local v173 = "While everyone else is busy dreaming of a White Beesmas...";
    local v174 = "I'm here dreaming of a world where you beekeepers can actually defend yourselves.";
    local v175 = "Danger doesn't take time off for the Honeydays. Neither should we!";
    local v176 = {
        Text = "That's why this Beesmas, I'm putting together a Snowbear that'll help you hone your combat skills."
    };
    local v177 = nil;
    local v178 = nil;
    local v179 = "Snowbear";
    local v180 = nil;
    local v181 = nil;
    local l_v179_0 = v179 --[[ copy: 13 -> 19 ]];
    local l_v180_0 = v180 --[[ copy: 14 -> 20 ]];
    local l_v181_0 = v181 --[[ copy: 15 -> 21 ]];
    local v185;
    do
        local l_v177_0, l_v178_0 = v177, v178;
        v185 = function() --[[ Line: 10 ]]
            -- upvalues: l_v179_0 (copy), l_v178_0 (ref), l_v177_0 (ref), l_v180_0 (copy), l_v181_0 (copy)
            local v188 = require(game.ReplicatedStorage.CameraTools);
            local v189 = game.Workspace.Toys[l_v179_0];
            if not l_v178_0 then
                l_v178_0 = "CameraTarget";
            end;
            local l_v189_FirstChild_0 = v189:FindFirstChild(l_v178_0);
            local l_Position_7 = l_v189_FirstChild_0.Position;
            if not l_v177_0 then
                l_v177_0 = "CameraPos";
            end;
            local l_WorldPosition_7 = l_v189_FirstChild_0:FindFirstChild(l_v177_0).WorldPosition;
            local v193 = v188.GetActiveCFrame();
            local v194 = CFrame.new(l_WorldPosition_7, l_Position_7);
            return (v188.Cutscenes.ZoomDisplay(v193, v194, l_v180_0 or 1, l_v181_0 or 9999999999999));
        end;
    end;
    v176.Cutscene = v185;
    v176.DelayPresses = 1;
    v185 = "So far, it's not looking all that tough...";
    v177 = "But if you help me finish it, you'll be in for a real challenge.";
    v178 = {
        Text = "Let's hustle. Here's what I need:", 
        EndCutscene = true
    };
    v179 = "Collect 75,000 White pollen...";
    v180 = "Collect 75,000 pollen from the Bamboo Field...";
    v181 = "Defeat 3 Spiders...";
    local v195 = "And collect 25 [Snowflake] Tokens.";
    local v196 = "That shouldn't be hard. It's the middle of winter - [Snowflake] are falling all over the fields.";
    v6(v172, 1, v173, v174, v175, v176, v185, v177, v178, v179, v180, v181, v195, v196);
    v171.Say = v172;
    v170.Start = v171;
    v170.Ongoing = nil;
    v171 = {};
    v172 = {};
    v173 = "Good work catching all those [Snowflakes].";
    v174 = {
        Text = "Now we can wrap this up."
    };
    v176 = nil;
    v185 = nil;
    v177 = "Snowbear";
    v178 = nil;
    v179 = nil;
    local l_v177_1 = v177 --[[ copy: 11 -> 22 ]];
    local l_v178_1 = v178 --[[ copy: 12 -> 23 ]];
    local l_v179_1 = v179 --[[ copy: 13 -> 24 ]];
    do
        local l_v176_0, l_v185_0 = v176, v185;
        v175 = function() --[[ Line: 10 ]]
            -- upvalues: l_v177_1 (copy), l_v185_0 (ref), l_v176_0 (ref), l_v178_1 (copy), l_v179_1 (copy)
            local v202 = require(game.ReplicatedStorage.CameraTools);
            local v203 = game.Workspace.Toys[l_v177_1];
            if not l_v185_0 then
                l_v185_0 = "CameraTarget";
            end;
            local l_v203_FirstChild_0 = v203:FindFirstChild(l_v185_0);
            local l_Position_8 = l_v203_FirstChild_0.Position;
            if not l_v176_0 then
                l_v176_0 = "CameraPos";
            end;
            local l_WorldPosition_8 = l_v203_FirstChild_0:FindFirstChild(l_v176_0).WorldPosition;
            local v207 = v202.GetActiveCFrame();
            local v208 = CFrame.new(l_WorldPosition_8, l_Position_8);
            return (v202.Cutscenes.ZoomDisplay(v207, v208, l_v178_1 or 1, l_v179_1 or 9999999999999));
        end;
    end;
    v174.Cutscene = v175;
    v174.DelayPresses = 1;
    v174.Action = function() --[[ Line: 820 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PandaBearXmas21");
    end;
    v175 = "A few buttons here... a few sticks there... annnnd";
    v176 = {
        Text = "BAM! The Snowbear's ready for action.", 
        Action = function() --[[ Line: 828 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PandaBearXmas21");
        end
    };
    v185 = "Now you'll be able to summon a Snowbear in the Spider Field once every 90 minutes.";
    v177 = "You'll have 60 seconds to defeat it before it melts, so be prepared.";
    v178 = "They're as TOUGH as they are cold. You may even need some friends to back you up.";
    v179 = "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.";
    v180 = "They'll just keep growing, leveling up, and getting stronger.";
    v181 = "That makes them the perfect punching bags for putting your bees to the test.";
    v195 = "Oh, and they're also a great source of [Snowflakes]";
    v196 = "The higher level your Snowbear, the more [Snowflakes] you'll get by defeating it.";
    local v209 = {
        Text = "Thanks for the help. Stay safe, keep getting stronger, and have a Happy Honeydays.", 
        EndCutscene = true
    };
    v6(v172, 1, v173, v174, v175, v176, v185, v177, v178, v179, v180, v181, v195, v196, v209);
    v171.Say = v172;
    v170.Finish = v171;
    v162:AddOverrideEvent(v170);
end;
v7.InitScienceBear = function(v210) --[[ Line: 854 ]] --[[ Name: InitScienceBear ]]
    -- upvalues: v8 (copy)
    v210:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 10
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Science BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "Beesmas is amazing! But it sure keeps us busy."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Science Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Science BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentScience BearXmas2021", 
                Action = function(v211) --[[ Line: 894 ]] --[[ Name: Action ]]
                    local v212 = require(game.ServerStorage.PlayerTools);
                    local v213 = v212.GetStats(v211);
                    if not v213 then
                        return;
                    else
                        v212.GivePresent(v211, "Science BearXmas2021");
                        v212.Alert(v211, "\240\159\142\129 Science Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v214 = {
                            {
                                Category = "Eggs", 
                                Type = "Gumdrops", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Neonberry", 
                                Amount = 10
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Conical Flask"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Pineapple Patch Boost", 
                                Amount = 3
                            }
                        };
                        local v215 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v217 in ipairs(v214) do
                            v217.Alert = true;
                            v217.Logged = true;
                            if v215.CanGive(v217, v213, v211) then
                                v215.Give(v217, v213, v211);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Oh, of course! Time to exchange our gifts.", 
                        "Let's see what you've brought me...", 
                        "Fascinating! A BI-84 scientific calculator!", 
                        "These reliable devices are the standard for universities.", 
                        "Despite being unchanged for over 15 years, they still sell for their original price!", 
                        "Anyways, now for your gifts!", 
                        "Some [Gumdrops], [Neonberries]...", 
                        "And the [Conical Flask] ornament!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Pineapple Patch", 
                        "And +25% Convert Rate at the Hive!", 
                        "That ought to help make this Beesmas productive.", 
                        "Thanks again for all your help. Happy Honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Science Bear."
            }
        }
    });
    local v219 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 10
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "ScienceBearXmas21", 
            DisplayName = "Science Bear's Beesmas Lights", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 654321
                }, 
                {
                    Type = "Use Items", 
                    Item = "Micro-Converter", 
                    Amount = 3
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Boost", 
                    Amount = 123
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Fireflies", 
                    Amount = 12, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Collect Nectar", 
                    Amount = 3600
                }
            }, 
            GiveOnStart = {
                {
                    Category = "Eggs", 
                    Type = "PaperPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 567143
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Neonberry", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v218) --[[ Line: 1008 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerAbilitiesManager).Add(v218, "Beesmas Lights");
            end, 
            Expiration = 0
        }
    };
    local v220 = {};
    local v221 = {};
    local v222 = "Oh, good thing you're here! I'll need your help.";
    local v223 = {
        Text = "I'm having some technical difficulties with the Beesmas Lights I recently strung up. They won't turn on."
    };
    local v224 = nil;
    local v225 = nil;
    local v226 = "Beesmas Lights Switch";
    local v227 = nil;
    local v228 = nil;
    local l_v226_0 = v226 --[[ copy: 11 -> 22 ]];
    local l_v227_0 = v227 --[[ copy: 12 -> 23 ]];
    local l_v228_0 = v228 --[[ copy: 13 -> 24 ]];
    local v232;
    do
        local l_v224_0, l_v225_0 = v224, v225;
        v232 = function() --[[ Line: 10 ]]
            -- upvalues: l_v226_0 (copy), l_v225_0 (ref), l_v224_0 (ref), l_v227_0 (copy), l_v228_0 (copy)
            local v235 = require(game.ReplicatedStorage.CameraTools);
            local v236 = game.Workspace.Toys[l_v226_0];
            if not l_v225_0 then
                l_v225_0 = "CameraTarget";
            end;
            local l_v236_FirstChild_0 = v236:FindFirstChild(l_v225_0);
            local l_Position_9 = l_v236_FirstChild_0.Position;
            if not l_v224_0 then
                l_v224_0 = "CameraPos";
            end;
            local l_WorldPosition_9 = l_v236_FirstChild_0:FindFirstChild(l_v224_0).WorldPosition;
            local v240 = v235.GetActiveCFrame();
            local v241 = CFrame.new(l_WorldPosition_9, l_Position_9);
            return (v235.Cutscenes.ZoomDisplay(v240, v241, l_v227_0 or 1, l_v228_0 or 9999999999999));
        end;
    end;
    v223.Cutscene = v232;
    v223.DelayPresses = 1;
    v232 = "I've investigated their circuitry and believe I've identified the problem.";
    v224 = "But in order to solve it, I'll need you and your bees to gather some resources.";
    v225 = "These lights are important! Beesmas decorations have been shown to increase the happiness";
    v226 = "And thus the work yield of bees in many peer-reviewed studies.";
    v227 = "Twinkling Beesmas Lights may inspire a sense of magic...";
    v228 = "But the psychological effects they have on us, inclding their capacity to reduce stress levels,";
    local v242 = "Aren't just magic - they're scientifically verifiable!";
    local v243 = {
        Text = "Ok. Here's what we'll need to get the lights working:", 
        EndCutscene = true
    };
    local v244 = "Collect 654,321 pollen...";
    local v245 = "Use 3 Micro-Converters...";
    local v246 = "Collect 123 \"Boost\" Ability Tokens...";
    local v247 = "Collect 12 tokens from Fireflies...";
    local v248 = "And collect 1 hour of Nectar!";
    local v249 = "You can collect Nectar from Planters placed in flower fields.";
    v6(v221, 1, v222, v223, v232, v224, v225, v226, v227, v228, v242, v243, v244, v245, v246, v247, v248, v249);
    v222 = "Placing a Planter on a flower field allows it to grow while you're in game.";
    v223 = "As it grows, it collects pollen, random items, and Nectar.";
    v232 = "Nectar is a boost that improves your honeymaking. There are 5 types of Nectar, and each field gives a different type.";
    v224 = "Standing near a Planter allows your bees to sip Nectar from it.";
    v225 = "You also gain a good amount of Nectar when you harvest a planter. Be sure to let it grow first!";
    v226 = "To get started, here's a [Paper Planter]. You can purchase more in Pro Bear's shop.";
    v6(v221, 17, v222, v223, v232, v224, v225, v226);
    v220.Say = v221;
    v219.Start = v220;
    v219.Ongoing = nil;
    v220 = {};
    v221 = {};
    v222 = "Fantastic! With these, I believe I should be able to get the lights working.";
    v223 = {
        Text = "Just a moment ...(twist twist)...(click clack)..."
    };
    v224 = nil;
    v225 = nil;
    v226 = "Beesmas Lights Switch";
    v227 = nil;
    v228 = nil;
    local l_v226_1 = v226 --[[ copy: 11 -> 25 ]];
    local l_v227_1 = v227 --[[ copy: 12 -> 26 ]];
    local l_v228_1 = v228 --[[ copy: 13 -> 27 ]];
    do
        local l_v224_1, l_v225_1 = v224, v225;
        v232 = function() --[[ Line: 10 ]]
            -- upvalues: l_v226_1 (copy), l_v225_1 (ref), l_v224_1 (ref), l_v227_1 (copy), l_v228_1 (copy)
            local v255 = require(game.ReplicatedStorage.CameraTools);
            local v256 = game.Workspace.Toys[l_v226_1];
            if not l_v225_1 then
                l_v225_1 = "CameraTarget";
            end;
            local l_v256_FirstChild_0 = v256:FindFirstChild(l_v225_1);
            local l_Position_10 = l_v256_FirstChild_0.Position;
            if not l_v224_1 then
                l_v224_1 = "CameraPos";
            end;
            local l_WorldPosition_10 = l_v256_FirstChild_0:FindFirstChild(l_v224_1).WorldPosition;
            local v260 = v255.GetActiveCFrame();
            local v261 = CFrame.new(l_WorldPosition_10, l_Position_10);
            return (v255.Cutscenes.ZoomDisplay(v260, v261, l_v227_1 or 1, l_v228_1 or 9999999999999));
        end;
    end;
    v223.Cutscene = v232;
    v223.DelayPresses = 1;
    v223.Action = function() --[[ Line: 1063 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("ScienceBearXmas21");
    end;
    v232 = {
        Text = "There they go!", 
        Action = function() --[[ Line: 1070 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("ScienceBearXmas21");
        end
    };
    v224 = "With the Beesmas Lights working, they can occasionally spawn \240\159\140\159 Falling Beesmas Lights \240\159\140\159 as you gather!";
    v225 = "You can see where they're going to fall marked as glowing green disks.";
    v226 = "If you catch them, they'll convert pollen in your bag to honey, and give you a short x2 pollen boost!";
    v227 = {
        Text = "See, decorations aren't just for looks - they're great for productivity as well.", 
        EndCutscene = true
    };
    v228 = "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!";
    v242 = "Anyways, thank you for the help. Happy Honeydays!";
    v6(v221, 1, v222, v223, v232, v224, v225, v226, v227, v228, v242);
    v220.Say = v221;
    v219.Finish = v220;
    v210:AddOverrideEvent(v219);
end;
v7.InitPolarBear = function(v262) --[[ Line: 1094 ]] --[[ Name: InitPolarBear ]]
    -- upvalues: v8 (copy)
    v262:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 15
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Polar BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "I'm just happy it's Winter."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Polar Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Polar BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPolar BearXmas2021", 
                Action = function(v263) --[[ Line: 1134 ]] --[[ Name: Action ]]
                    local v264 = require(game.ServerStorage.PlayerTools);
                    local v265 = v264.GetStats(v263);
                    if not v265 then
                        return;
                    else
                        v264.GivePresent(v263, "Polar BearXmas2021");
                        v264.Alert(v263, "\240\159\142\129 Polar Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v266 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 2
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Enzymes", 
                                Amount = 1
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Cast Iron Skillet"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Pumpkin Patch Boost", 
                                Amount = 3
                            }
                        };
                        local v267 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v269 in ipairs(v266) do
                            v269.Alert = true;
                            v269.Logged = true;
                            if v267.CanGive(v269, v265, v263) then
                                v267.Give(v269, v265, v263);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "My cousin Bee Bear's entire identity is centered around Beesmas.", 
                        "At first our family thought it was weird, but we've become supportive over the years.", 
                        "Beesmas brings Bee Bear joy and gives him a sense of purpose.", 
                        "Who are we to judge? We all have our quirks.", 
                        "Me, I'm obsessed with cooking. So I hope you brought a cooking related gift!", 
                        "Come on, let me see what you brought.", 
                        "...(krumple krumple)...", 
                        "Niiiice! A pressure cooker! I've been wanting one of these for ages.", 
                        "For some dishes, this can cut cooking times in half.", 
                        "Now for your gift! Some [Enzymes], [Gingerbread Bears]...", 
                        "And the [Cast Iron Skillet] Ornament!", 
                        "With this on the tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Pumpkin Patch", 
                        "And +10% White Field Capacity!", 
                        "Well, good luck on the rest of your Bee Bear quests.", 
                        "Happy honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Polar Bear."
            }
        }
    });
    local v270 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 15
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "PolarBearXmas21", 
            DisplayName = "Polar Bear's Beesmas Feast", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 1000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pumpkin Patch", 
                    Amount = 500000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Treat", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Pineapple", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Sunflower Seed", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter", 
                    Amount = 25, 
                    DisplayAsFrom = "Planters"
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "HardWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Honeysuckle", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "Bitterberry", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v271 = {};
    local v272 = {};
    local v273 = "I'm running behind on Beesmas big time.";
    local v274 = "And everyone's depending on me for the most important part of all: the feast!";
    local v275 = {
        Text = "As you can see, I haven't even started. I don't have all the ingredients."
    };
    local v276 = nil;
    local v277 = nil;
    local v278 = "Beesmas Feast";
    local v279 = nil;
    local v280 = nil;
    local l_v278_0 = v278 --[[ copy: 12 -> 22 ]];
    local l_v279_0 = v279 --[[ copy: 13 -> 23 ]];
    local l_v280_0 = v280 --[[ copy: 14 -> 24 ]];
    local v284;
    do
        local l_v276_0, l_v277_0 = v276, v277;
        v284 = function() --[[ Line: 10 ]]
            -- upvalues: l_v278_0 (copy), l_v277_0 (ref), l_v276_0 (ref), l_v279_0 (copy), l_v280_0 (copy)
            local v287 = require(game.ReplicatedStorage.CameraTools);
            local v288 = game.Workspace.Toys[l_v278_0];
            if not l_v277_0 then
                l_v277_0 = "CameraTarget";
            end;
            local l_v288_FirstChild_0 = v288:FindFirstChild(l_v277_0);
            local l_Position_11 = l_v288_FirstChild_0.Position;
            if not l_v276_0 then
                l_v276_0 = "CameraPos";
            end;
            local l_WorldPosition_11 = l_v288_FirstChild_0:FindFirstChild(l_v276_0).WorldPosition;
            local v292 = v287.GetActiveCFrame();
            local v293 = CFrame.new(l_WorldPosition_11, l_Position_11);
            return (v287.Cutscenes.ZoomDisplay(v292, v293, l_v279_0 or 1, l_v280_0 or 9999999999999));
        end;
    end;
    v275.Cutscene = v284;
    v275.DelayPresses = 1;
    v284 = "It's supposed to be the most special meal of the year!";
    v276 = "If I don't whip up something delicious, I'll never be able to live it down.";
    v277 = "With your help, I think we'll still be down for a delicious dinner.";
    v278 = {
        Text = "While I prepare the hors d'oeuvres, you collect ingredients for the main course:", 
        EndCutscene = true
    };
    v279 = "Collect 1,000,000 White pollen...";
    v280 = "Collect 500,000 pollen from the Pumpkin patch...";
    local v294 = "Collect 25 [Treat], [Pineapple], and [Sunflower Seed] Tokens...";
    local v295 = "And collect 10 Tokens from Planters.";
    v6(v272, 1, v273, v274, v275, v284, v276, v277, v278, v279, v280, v294, v295);
    v271.Say = v272;
    v270.Start = v271;
    v270.Ongoing = nil;
    v271 = {};
    v272 = {};
    v273 = "Oh, finally! My hors d'oeuvres have been done for ages. Now, for the main event...";
    v274 = {
        Text = "...(chop)...(chop)..."
    };
    v284 = nil;
    v276 = nil;
    v277 = "Beesmas Feast";
    v278 = nil;
    v279 = nil;
    local l_v277_1 = v277 --[[ copy: 11 -> 25 ]];
    local l_v278_1 = v278 --[[ copy: 12 -> 26 ]];
    local l_v279_1 = v279 --[[ copy: 13 -> 27 ]];
    do
        local l_v284_0, l_v276_1 = v284, v276;
        v275 = function() --[[ Line: 10 ]]
            -- upvalues: l_v277_1 (copy), l_v276_1 (ref), l_v284_0 (ref), l_v278_1 (copy), l_v279_1 (copy)
            local v301 = require(game.ReplicatedStorage.CameraTools);
            local v302 = game.Workspace.Toys[l_v277_1];
            if not l_v276_1 then
                l_v276_1 = "CameraTarget";
            end;
            local l_v302_FirstChild_0 = v302:FindFirstChild(l_v276_1);
            local l_Position_12 = l_v302_FirstChild_0.Position;
            if not l_v284_0 then
                l_v284_0 = "CameraPos";
            end;
            local l_WorldPosition_12 = l_v302_FirstChild_0:FindFirstChild(l_v284_0).WorldPosition;
            local v306 = v301.GetActiveCFrame();
            local v307 = CFrame.new(l_WorldPosition_12, l_Position_12);
            return (v301.Cutscenes.ZoomDisplay(v306, v307, l_v278_1 or 1, l_v279_1 or 9999999999999));
        end;
    end;
    v274.Cutscene = v275;
    v274.DelayPresses = 1;
    v274.Action = function() --[[ Line: 1284 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PolarBearXmas21");
    end;
    v275 = "...(sizzle)...";
    v284 = "Hmm, needs a little honey...";
    v276 = "...(dash dash)...";
    v277 = "...(stir)...";
    v278 = "No! Too much honey!";
    v279 = "...(splash splash)...";
    v280 = "...(chop)...";
    v294 = "You can't rush culinary perfection.";
    v295 = "...(stir)...";
    local v308 = "...(stir stir)...";
    local v309 = "...(chop)...(stir)...";
    local v310 = {
        Text = "(ding!) All done!", 
        Action = function() --[[ Line: 1301 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PolarBearXmas21");
        end
    };
    local v311 = "A big ol' turkey and treat dinner made special for the Honeydays.";
    local v312 = "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v6(v272, 1, v273, v274, v275, v284, v276, v277, v278, v279, v280, v294, v295, v308, v309, v310, v311, v312);
    v273 = "It will grant Bond to ALL your bees, and make them very happy!";
    v274 = "In addition, it'll give you a variety of treats, including [Bitterberries]!";
    v275 = "If you want larger servings, you'll need more Polar Power from completing my quests.";
    v284 = "The more Polar Power you have, the better your rewards from Beesmas Feast will be!";
    v276 = {
        Text = "Thanks for saving our stomachs!", 
        EndCutscene = true
    };
    v277 = "And a special thanks for humoring my eccentric cousin, Bee Bear. Merry Beesmas!";
    v6(v272, 17, v273, v274, v275, v284, v276, v277);
    v271.Say = v272;
    v270.Finish = v271;
    v262:AddOverrideEvent(v270);
end;
v7.InitBuckoBee = function(v313) --[[ Line: 1325 ]] --[[ Name: InitBuckoBee ]]
    -- upvalues: v8 (copy)
    v313:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "BuckoBeeTranslated"
                }
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gifted Bucko BeeXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "I'm just happy it's Winter."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Gifted Bucko Bee.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Gifted Bucko BeeXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Bucko BeeXmas2021", 
                Action = function(v314) --[[ Line: 1363 ]] --[[ Name: Action ]]
                    local v315 = require(game.ServerStorage.PlayerTools);
                    local v316 = v315.GetStats(v314);
                    if not v316 then
                        return;
                    else
                        v315.GivePresent(v314, "Gifted Bucko BeeXmas2021");
                        v315.Alert(v314, "\240\159\142\129 Gifted Bucko Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v317 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "MagicBean", 
                                Amount = 2
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "BlueExtract", 
                                Amount = 3
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Snowman"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Blue Extract"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Blue Flower Field Boost", 
                                Amount = 3
                            }
                        };
                        local v318 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v320 in ipairs(v317) do
                            v320.Alert = true;
                            v320.Logged = true;
                            if v318.CanGive(v320, v316, v314) then
                                v318.Give(v320, v316, v314);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Wait, don't tell me you've brought a [Present]?", 
                        "Of all the beekeepers I've met, you really are the coolest!", 
                        "One second, let me just try to unwrap this with my wings somehow...", 
                        "...(krumple krumple)...", 
                        "Oh, it's a [Snow Tiara] Beequip!", 
                        "Well, this is a little awkward...", 
                        "Bucko Bees can't equip [Snow Tiaras]. But don't worry.", 
                        "I've got plenty of blue bee friends here at the HQ who will make great use out of this!", 
                        "Thanks! And now some gifts for you, including the [Snowman Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Blue Flower Field and Pine Tree Forest", 
                        "and +10% Blue Field Capacity!", 
                        "Hope that helps! Merry blue Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v321 = {
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "BuckoBeeTranslated"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "BuckoXmas21", 
            DisplayName = "Bucko Bee's Snow Machine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 100000000
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Blue Flower Field", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Bamboo Field", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Pine Tree Forest", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Comforting", 
                    Amount = 14400
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Refreshing", 
                    Amount = 14400
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 250
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 250000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlueExtract", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SmoothDice", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v322 = {};
    local v323 = {};
    local v324 = "Winter is when Blue Bees truly excel.";
    local v325 = "We crave the crisp, cool air. We thrive in the soothing snow.";
    local v326 = "But sometimes winters are just a bit too mild for our liking.";
    local v327 = {
        Text = "That's why this year, we're giving nature a helping hand."
    };
    local v328 = nil;
    local v329 = nil;
    local v330 = "Snow Machine";
    local v331 = nil;
    local v332 = nil;
    local l_v330_0 = v330 --[[ copy: 13 -> 21 ]];
    local l_v331_0 = v331 --[[ copy: 14 -> 22 ]];
    local l_v332_0 = v332 --[[ copy: 15 -> 23 ]];
    local v336;
    do
        local l_v328_0, l_v329_0 = v328, v329;
        v336 = function() --[[ Line: 10 ]]
            -- upvalues: l_v330_0 (copy), l_v329_0 (ref), l_v328_0 (ref), l_v331_0 (copy), l_v332_0 (copy)
            local v339 = require(game.ReplicatedStorage.CameraTools);
            local v340 = game.Workspace.Toys[l_v330_0];
            if not l_v329_0 then
                l_v329_0 = "CameraTarget";
            end;
            local l_v340_FirstChild_0 = v340:FindFirstChild(l_v329_0);
            local l_Position_13 = l_v340_FirstChild_0.Position;
            if not l_v328_0 then
                l_v328_0 = "CameraPos";
            end;
            local l_WorldPosition_13 = l_v340_FirstChild_0:FindFirstChild(l_v328_0).WorldPosition;
            local v344 = v339.GetActiveCFrame();
            local v345 = CFrame.new(l_WorldPosition_13, l_Position_13);
            return (v339.Cutscenes.ZoomDisplay(v344, v345, l_v331_0 or 1, l_v332_0 or 9999999999999));
        end;
    end;
    v327.Cutscene = v336;
    v327.DelayPresses = 1;
    v336 = "With this Snow Machine, we'll be able to summon Snow Storms on command!";
    v328 = "Unfortunately, construction is still under way.";
    v329 = "If you and your swarm pitch in, we should have it operational in no time.";
    v330 = {
        Text = "Time to paint this Beesmas white and blue:", 
        EndCutscene = true
    };
    v331 = "Collect 100,000,000 Blue Pollen...";
    v332 = "Defeat 5 Rare Puffshrooms on the Blue Flower Field...";
    local v346 = "Defeat 5 Rare Puffshrooms on the Bamboo Field...";
    local v347 = "Defeat 5 Rare Puffshrooms on the Pine Tree Forest...";
    local v348 = "Collect 4 hours of Comforting Nectar...";
    local v349 = "Collect 4 hours of Refreshing Nectar...";
    local v350 = "And use 250 Snowflakes.";
    v6(v323, 1, v324, v325, v326, v327, v336, v328, v329, v330, v331, v332, v346, v347, v348, v349, v350);
    v322.Say = v323;
    v321.Start = v322;
    v321.Ongoing = nil;
    v322 = {};
    v323 = {};
    v324 = "Beautiful! The Snow Machine is just about ready to go.";
    v325 = {
        Text = "Just a few more adjustments and..."
    };
    v327 = nil;
    v336 = nil;
    v328 = "Snow Machine";
    v329 = nil;
    v330 = nil;
    local l_v328_1 = v328 --[[ copy: 11 -> 24 ]];
    local l_v329_1 = v329 --[[ copy: 12 -> 25 ]];
    do
        local l_v327_0, l_v336_0 = v327, v336;
        v326 = function() --[[ Line: 10 ]]
            -- upvalues: l_v328_1 (copy), l_v336_0 (ref), l_v327_0 (ref), l_v329_1 (copy), v330 (copy)
            local v355 = require(game.ReplicatedStorage.CameraTools);
            local v356 = game.Workspace.Toys[l_v328_1];
            if not l_v336_0 then
                l_v336_0 = "CameraTarget";
            end;
            local l_v356_FirstChild_0 = v356:FindFirstChild(l_v336_0);
            local l_Position_14 = l_v356_FirstChild_0.Position;
            if not l_v327_0 then
                l_v327_0 = "CameraPos";
            end;
            local l_WorldPosition_14 = l_v356_FirstChild_0:FindFirstChild(l_v327_0).WorldPosition;
            local v360 = v355.GetActiveCFrame();
            local v361 = CFrame.new(l_WorldPosition_14, l_Position_14);
            return (v355.Cutscenes.ZoomDisplay(v360, v361, l_v329_1 or 1, v330 or 9999999999999));
        end;
    end;
    v325.Cutscene = v326;
    v325.DelayPresses = 1;
    v325.Action = function() --[[ Line: 1517 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BuckoXmas21");
    end;
    v326 = {
        Text = "It's online! Now that's cool.", 
        Action = function() --[[ Line: 1523 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BuckoXmas21");
        end
    };
    v327 = "Using the Snow Machine, you'll be able to summon Snow Storms on command every 2 hours.";
    v336 = "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.";
    v328 = {
        Text = "We here at the Blue HQ can't thank you enough.", 
        EndCutscene = true
    };
    v329 = "Now it's time to enjoy our Blue Beesmas!";
    v6(v323, 1, v324, v325, v326, v327, v336, v328, v329);
    v322.Say = v323;
    v321.Finish = v322;
    v313:AddOverrideEvent(v321);
end;
v7.InitOnett = function(v362) --[[ Line: 1545 ]] --[[ Name: InitOnett ]]
    -- upvalues: v8 (copy)
    v362:AddOverrideEvent({
        ForceSkipMain = true, 
        Type = "Dialogue", 
        StartReqs = {
            {
                Negate = true, 
                Type = "Have Flags", 
                Flags = {
                    "Xmas2021Boost"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Xmas2022Boost"
                }
            }
        }, 
        Start = {
            Say = {}, 
            Requirements = {
                {
                    Type = "Before Deadline", 
                    Deadline = 0
                }, 
                {
                    Type = "Have Flags", 
                    Flags = {
                        "Xmas2022Boost"
                    }, 
                    Negate = true
                }
            }, 
            ActionTag = "ReceiveXmas2021Boost", 
            Action = function(v363) --[[ Line: 1689 ]] --[[ Name: Action ]]
                local v364 = require(game.ServerStorage.PlayerTools);
                local v365 = v364.GetStats(v363);
                if not v365 then
                    return;
                else
                    local v366 = require(game.ReplicatedStorage.StatTools);
                    if v366.HasFlag(v365, "Xmas2022Boost") then
                        return;
                    else
                        v366.SetFlag(v365, "Xmas2022Boost");
                        v364.Alert(v363, "\240\159\142\129 Happy Honeydays from Bee Swarm Simulator! \240\159\142\129", "Festive");
                        local v367 = {
                            {
                                Category = "Buff", 
                                Type = "Honeyday Event", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "StarJelly", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Glitter", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Honeysuckle", 
                                Amount = 10
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Whirligig", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "SmoothDice", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Micro-Converter", 
                                Amount = 3, 
                                IgnoreCap = true
                            }
                        };
                        local v368 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v370 in ipairs(v367) do
                            v370.Alert = true;
                            v370.Logged = true;
                            if v368.CanGive(v370, v365, v363) then
                                v368.Give(v370, v365, v363);
                            end;
                        end;
                        return;
                    end;
                end;
            end
        }
    });
    v362:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 30
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "OnettXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "Is it snowing? I can't tell from in this... cave.."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Onett.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "OnettXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentOnettXmas2021", 
                Action = function(v371) --[[ Line: 1772 ]] --[[ Name: Action ]]
                    local v372 = require(game.ServerStorage.PlayerTools);
                    local v373 = v372.GetStats(v371);
                    if not v373 then
                        return;
                    else
                        v372.GivePresent(v371, "OnettXmas2021");
                        v372.Alert(v371, "\240\159\142\129 Onett has given you some gifts! \240\159\142\129", "Festive");
                        local v374 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Honeysuckle", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Gumdrops", 
                                Amount = 10
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "JellyBeans", 
                                Amount = 5
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Candy Cane Reindeer"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Super Smoothie"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Mountain Top Field Boost", 
                                Amount = 3
                            }
                        };
                        local v375 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v377 in ipairs(v374) do
                            v377.Alert = true;
                            v377.Logged = true;
                            if v375.CanGive(v377, v373, v371) then
                                v375.Give(v377, v373, v371);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "What's that? Uh oh!", 
                        "You didn't have to get me anything. Increasing the player count is a gift in itself.", 
                        "But I guess it would be rude to not open it, right?", 
                        "Ok well here I go!", 
                        "...(krumple krumple)...", 
                        "Wow!! It's a humidifier!", 
                        "It does get really dry in here during the winter.", 
                        "When it gets dry out, my skin starts acting up - gets really dry.", 
                        "And my contacts start to irritate my eyes. So this is perfect!", 
                        "I hope it's powerful enough to fill up this entire den, or whatever it is were standing in.", 
                        "Anyways, I can't thank you enough. But I can give you this:", 
                        "The [Candy Cane Reindeer Ornament]!", 
                        "With it on the Beesmas Tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity on the Mountain Top Field", 
                        "and +20% Pollen from Tools!", 
                        "Now I'm going to fill this humidifier up see how it works!", 
                        "You keep on honeymaking cause this is the time of year to do it.", 
                        "Make sure you're using your Planters and getting that Nectar.", 
                        "Nectar can increase your pollen and convert rate by over double.", 
                        "Pay attention to the 5 different Nectar types and where to get them, and it'll make progressing way easier.", 
                        "And make sure to check out the Nectar Pot near the gate into this place.", 
                        "For 5 [Tickets], you can store 1 Nectar type of your choice.", 
                        "It'll be preserved until you come back to claim it. [Tickets] are a bit easier to get now so I'd suggest using it.", 
                        "Dapper Bear's supposed to really emphasize all this stuff, but somebody hasn't finished his quests yet...", 
                        "Anyways, thanks a lot! Merry Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v378 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 30
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "OnettXmas21", 
            DisplayName = "Onett's Yard Art on The Lid", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 25000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 25000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 25000000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Motivating", 
                    Amount = 21600
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Clover Field", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Pumpkin Patch", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Pineapple Patch", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Inspire", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Ticket", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Royal Jelly", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Bean Bug", 
                    Amount = 25, 
                    DisplayAsFrom = "Bean Bugs"
                }, 
                {
                    Type = "Catch Falling Beesmas Lights", 
                    Amount = 25
                }, 
                {
                    Type = "Use Items", 
                    Item = "Whirligig", 
                    Amount = 25
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Use Items", 
                    Item = "LoadedDice", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 150000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "HardWax", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "PurplePotion", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glue", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Box-O-Frogs", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlackBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Peppermint Antennas", 
                    Amount = 1
                }, 
                {
                    Category = "Beequip", 
                    Type = "Beesmas Top", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v379 = {};
    local v380 = {};
    local v381 = "It's a new year! And that means it's time to put up my lid art. To celebrate the new year!";
    local v382 = "No, it's not Beesmas related. Not everything is about Beesmas, although I do wish you a Merry Beesmas.";
    local v383 = "Every year I put up some painted cardboard cut-outs on this lid that I've been trying to open";
    local v384 = "It really brings this place together. Plus it provokes some thought, right?";
    local v385 = "But this year I'm not quite done yet but... Here, take a look.";
    local v386 = {
        Text = "This scene is a metaphorical representation of how uh each year, we come together"
    };
    local v387 = nil;
    local v388 = nil;
    local v389 = "Onett's Lid Art";
    local v390 = nil;
    local v391 = nil;
    local l_v389_0 = v389 --[[ copy: 15 -> 22 ]];
    local l_v390_0 = v390 --[[ copy: 16 -> 23 ]];
    local l_v391_0 = v391 --[[ copy: 17 -> 24 ]];
    local v395;
    do
        local l_v387_0, l_v388_0 = v387, v388;
        v395 = function() --[[ Line: 10 ]]
            -- upvalues: l_v389_0 (copy), l_v388_0 (ref), l_v387_0 (ref), l_v390_0 (copy), l_v391_0 (copy)
            local v398 = require(game.ReplicatedStorage.CameraTools);
            local v399 = game.Workspace.Toys[l_v389_0];
            if not l_v388_0 then
                l_v388_0 = "CameraTarget";
            end;
            local l_v399_FirstChild_0 = v399:FindFirstChild(l_v388_0);
            local l_Position_15 = l_v399_FirstChild_0.Position;
            if not l_v387_0 then
                l_v387_0 = "CameraPos";
            end;
            local l_WorldPosition_15 = l_v399_FirstChild_0:FindFirstChild(l_v387_0).WorldPosition;
            local v403 = v398.GetActiveCFrame();
            local v404 = CFrame.new(l_WorldPosition_15, l_Position_15);
            return (v398.Cutscenes.ZoomDisplay(v403, v404, l_v390_0 or 1, l_v391_0 or 9999999999999));
        end;
    end;
    v386.Cutscene = v395;
    v386.DelayPresses = 1;
    v395 = "To look into the \"cradle\" of our upcoming opportunities.";
    v387 = "And, uh... That empty cradle itself symbolizes, the hope we have...";
    v388 = "(Cough) Um...";
    v389 = "So, you see Stick Bug? He's got a crown because he's the oldest and he's seen the most new years.";
    v390 = "And Spirit Bear has one because she's also old, and they're both wise...";
    v391 = "And Bumble Bee has one because of the rule of threes.";
    local v405 = "I used a loose, free-hand, very rough style to embody the, like, the spontaneity";
    local v406 = "We feel when we're, when it's a new year and it's a new you.";
    local v407 = "I'm going for a sort of baroque feel... with the chiaroscuro...";
    local v408 = {
        Text = "But honestly it's just not there yet.", 
        EndCutscene = true
    };
    v6(v380, 1, v381, v382, v383, v384, v385, v386, v395, v387, v388, v389, v390, v391, v405, v406, v407, v408);
    v381 = "There's something missing, not stylistically or metaphorically really";
    v382 = "Some special accent. But I'm at a creative block, OK? I've hit a wall.";
    v383 = "I'll need you and your bees to help inspire me, cause I've tried everything.";
    v384 = "I think I'll need some Motivating Nectar to help me get through this funk.";
    v385 = "You can get some from Planters in the Mushroom, Spider, Stump, or Rose Fields.";
    v386 = "Collect some of this and that and maybe we'll come up with the perfect touch to finish my art.";
    v395 = "What can I add that'll really make it scream \"Happy New Year!\"?";
    v387 = "Oh, and before you go:";
    v388 = "If you notice your Planter plant start to turn brown, that means the field is degraded.";
    v389 = "Every time you harvest a Planter from a field, the field degrades a little bit, slowing growth.";
    v390 = "The browner the bulb, the slower the growth.";
    v391 = "The field will slowly return to normal in a few days, so don't worry.";
    v405 = "For the fastest growth, it's best to rotate your Planters around different fields.";
    v6(v380, 17, v381, v382, v383, v384, v385, v386, v395, v387, v388, v389, v390, v391, v405);
    v379.Say = v380;
    v378.Start = v379;
    v378.Ongoing = nil;
    v379 = {};
    v380 = {};
    v381 = "OOH! I know! Seeing you complete that stuff gave me the perfect idea.";
    v382 = {
        Text = "To symbolize the new year..."
    };
    v384 = "CameraPosBaby";
    v385 = "CameraTargetBaby";
    v386 = "Onett's Lid Art";
    v395 = nil;
    v387 = nil;
    local l_v386_0 = v386 --[[ copy: 11 -> 25 ]];
    local l_v395_0 = v395 --[[ copy: 12 -> 26 ]];
    local l_v387_1 = v387 --[[ copy: 13 -> 27 ]];
    do
        local l_v384_0, l_v385_0 = v384, v385;
        v383 = function() --[[ Line: 10 ]]
            -- upvalues: l_v386_0 (copy), l_v385_0 (ref), l_v384_0 (ref), l_v395_0 (copy), l_v387_1 (copy)
            local v414 = require(game.ReplicatedStorage.CameraTools);
            local v415 = game.Workspace.Toys[l_v386_0];
            if not l_v385_0 then
                l_v385_0 = "CameraTarget";
            end;
            local l_v415_FirstChild_0 = v415:FindFirstChild(l_v385_0);
            local l_Position_16 = l_v415_FirstChild_0.Position;
            if not l_v384_0 then
                l_v384_0 = "CameraPos";
            end;
            local l_WorldPosition_16 = l_v415_FirstChild_0:FindFirstChild(l_v384_0).WorldPosition;
            local v419 = v414.GetActiveCFrame();
            local v420 = CFrame.new(l_WorldPosition_16, l_Position_16);
            return (v414.Cutscenes.ZoomDisplay(v419, v420, l_v395_0 or 1, l_v387_1 or 9999999999999));
        end;
    end;
    v382.Cutscene = v383;
    v382.DelayPresses = 1;
    v382.Action = function() --[[ Line: 1954 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("OnettXmas21");
    end;
    v383 = {
        Text = "Why not add a new bee? A newbie. A new BORN bee! A Baby Bee!", 
        Action = function() --[[ Line: 1960 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("OnettXmas21");
        end
    };
    v384 = "This is perfect! I admit that it's starting to look a little bit uhh festive";
    v385 = "And that really wasn't the goal. New Years is it's own distinct honeyday.";
    v386 = "But you can't fight inspiration, right? And when something fits, it just fits.";
    v395 = "Can't a piece of art be about 2 things at the same time? My art my rules.";
    v387 = "Anyways, now that it's done you can gander at my yard art once every 8 hours.";
    v388 = "When you do, it'll summon 3 temporary bees to join your swarm for 30 minutes.";
    v389 = "It'll also give you a variety of random gifts.";
    v390 = "And best of all, it'll summon a \240\159\140\159 Guiding Star \240\159\140\159 in a random field for you and your friends to use!";
    v391 = "Guiding Stars boost pollen and capacity for all players in the field.";
    v405 = "They usually go to fields you've collected the least in, so they're a great way to catch up on your badges.";
    v406 = {
        Text = "This ought to help start your new year off on the right foot!", 
        EndCutscene = true
    };
    v407 = "Let it always remind you that, each year is a new opportunity to be \"reborn\" as a BETTER beekeeper.";
    v408 = "See? It all came together! Art is awesome.";
    v6(v380, 1, v381, v382, v383, v384, v385, v386, v395, v387, v388, v389, v390, v391, v405, v406, v407, v408);
    v381 = "Happy Honeydays, and Happy New Year!";
    v6(v380, 17, v381);
    v379.Say = v380;
    v378.Finish = v379;
    v362:AddOverrideEvent(v378);
end;
v7.InitRileyBee = function(v421) --[[ Line: 1993 ]] --[[ Name: InitRileyBee ]]
    -- upvalues: v8 (copy)
    v421:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "RileyBeeTranslated"
                }
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gifted Riley BeeXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "Bucko Bee better not use that Snow Machine! It's TOO DANG COLD!"
            }
        }, 
        Options = {
            {
                Text = "Give Present to Gifted Riley Bee.", 
                Requirements = {
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "RileyBeeTranslated"
                        }
                    }, 
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Gifted Riley BeeXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Riley BeeXmas2021", 
                Action = function(v422) --[[ Line: 2034 ]] --[[ Name: Action ]]
                    local v423 = require(game.ServerStorage.PlayerTools);
                    local v424 = v423.GetStats(v422);
                    if not v424 then
                        return;
                    else
                        v423.GivePresent(v422, "Gifted Riley BeeXmas2021");
                        v423.Alert(v422, "\240\159\142\129 Gifted Riley Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v425 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "SwirledWax", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RedExtract", 
                                Amount = 3
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Electric Candle"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Red Extract"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Rose Field Boost", 
                                Amount = 3
                            }
                        };
                        local v426 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v428 in ipairs(v425) do
                            v428.Alert = true;
                            v428.Logged = true;
                            if v426.CanGive(v428, v424, v422) then
                                v426.Give(v428, v424, v422);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "NUH-UH! You didn't! You DID!", 
                        "Let me open it, let me open it!", 
                        "...(krumple krumple)...", 
                        "Whaaat? It's a [Dark Scythe]!!!!", 
                        "How on earth did you afford this?", 
                        "Do you realize how rare these are? We've only got 1 in the whole HQ!", 
                        "Man, now I feel silly. I got you a gift too, but it's not even in the same league.", 
                        "Hope you'll like it anyways. It includes the [Electric Candle Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Rose Field and Mushroom Field", 
                        "and +10% Pollen from Flames!", 
                        "Merry Beesmas! Now if you'll excuse me, I've gotta setup my bPad, oh boy oh boy."
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v429 = {
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "RileyBeeTranslated"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "RileyXmas21", 
            DisplayName = "Riley Bee's Honeyday Candles", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 100000000
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Mushroom Field", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Strawberry Field", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Rose Field", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Satisfying", 
                    Amount = 14400
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Invigorating", 
                    Amount = 14400
                }, 
                {
                    Type = "Spawn Flames", 
                    Amount = 250
                }, 
                {
                    Type = "Use Items", 
                    Item = "SoftWax", 
                    Amount = 10
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 250000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedExtract", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "CausticWax", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v430 = {};
    local v431 = {};
    local v432 = "This is the worst Beesmas ever!";
    local v433 = "It's so cold the Fire Bees can't even ignite the flowers.";
    local v434 = "Demon Bee is threatening to return to the underworld.";
    local v435 = "And Spicy Bee's engine is freezing up!";
    local v436 = "The Blue Bees are trying to make it even WORSE with their Snow Machine!";
    local v437 = "But there's still hope... if we can ignite the Honeyday Candles.";
    local v438 = {
        Text = "They'll provide enough heat to get Red HQ operational again."
    };
    local v439 = nil;
    local v440 = nil;
    local v441 = "Honeyday Candles";
    local v442 = nil;
    local v443 = nil;
    local l_v441_0 = v441 --[[ copy: 16 -> 22 ]];
    local l_v442_0 = v442 --[[ copy: 17 -> 23 ]];
    local l_v443_0 = v443 --[[ copy: 18 -> 24 ]];
    local v447;
    do
        local l_v439_0, l_v440_0 = v439, v440;
        v447 = function() --[[ Line: 10 ]]
            -- upvalues: l_v441_0 (copy), l_v440_0 (ref), l_v439_0 (ref), l_v442_0 (copy), l_v443_0 (copy)
            local v450 = require(game.ReplicatedStorage.CameraTools);
            local v451 = game.Workspace.Toys[l_v441_0];
            if not l_v440_0 then
                l_v440_0 = "CameraTarget";
            end;
            local l_v451_FirstChild_0 = v451:FindFirstChild(l_v440_0);
            local l_Position_17 = l_v451_FirstChild_0.Position;
            if not l_v439_0 then
                l_v439_0 = "CameraPos";
            end;
            local l_WorldPosition_17 = l_v451_FirstChild_0:FindFirstChild(l_v439_0).WorldPosition;
            local v455 = v450.GetActiveCFrame();
            local v456 = CFrame.new(l_WorldPosition_17, l_Position_17);
            return (v450.Cutscenes.ZoomDisplay(v455, v456, l_v442_0 or 1, l_v443_0 or 9999999999999));
        end;
    end;
    v438.Cutscene = v447;
    v438.DelayPresses = 1;
    v447 = "But we'll need your help!";
    v439 = {
        Text = "Hurry up, before we all freeze to death:", 
        EndCutscene = true
    };
    v440 = "Collect 100,000,000 Red Pollen...";
    v441 = "Defeat 5 Rare Puffshrooms on the Mushroom Field...";
    v442 = "Defeat 5 Rare Puffshrooms on the Strawberry Field...";
    v443 = "Defeat 5 Rare Puffshrooms on the Rose Field...";
    local v457 = "Collect 4 hours of Satisfying Nectar...";
    local v458 = "Collect 4 hours of Invigorating Nectar...";
    local v459 = "Spawn 250 Flames...";
    v6(v431, 1, v432, v433, v434, v435, v436, v437, v438, v447, v439, v440, v441, v442, v443, v457, v458, v459);
    v432 = "And use 10 Soft Wax.";
    v6(v431, 17, v432);
    v430.Say = v431;
    v429.Start = v430;
    v429.Ongoing = nil;
    v430 = {};
    v431 = {};
    v432 = "Hurry hurry hurry, light them up!";
    v433 = {
        Text = "Everyone look! The beekeeper's lighting the candles!"
    };
    v435 = nil;
    v436 = nil;
    v437 = "Honeyday Candles";
    v438 = nil;
    v447 = nil;
    local l_v437_0 = v437 --[[ copy: 11 -> 25 ]];
    local l_v438_0 = v438 --[[ copy: 12 -> 26 ]];
    local l_v447_0 = v447 --[[ copy: 13 -> 27 ]];
    do
        local l_v435_0, l_v436_0 = v435, v436;
        v434 = function() --[[ Line: 10 ]]
            -- upvalues: l_v437_0 (copy), l_v436_0 (ref), l_v435_0 (ref), l_v438_0 (copy), l_v447_0 (copy)
            local v465 = require(game.ReplicatedStorage.CameraTools);
            local v466 = game.Workspace.Toys[l_v437_0];
            if not l_v436_0 then
                l_v436_0 = "CameraTarget";
            end;
            local l_v466_FirstChild_0 = v466:FindFirstChild(l_v436_0);
            local l_Position_18 = l_v466_FirstChild_0.Position;
            if not l_v435_0 then
                l_v435_0 = "CameraPos";
            end;
            local l_WorldPosition_18 = l_v466_FirstChild_0:FindFirstChild(l_v435_0).WorldPosition;
            local v470 = v465.GetActiveCFrame();
            local v471 = CFrame.new(l_WorldPosition_18, l_Position_18);
            return (v465.Cutscenes.ZoomDisplay(v470, v471, l_v438_0 or 1, l_v447_0 or 9999999999999));
        end;
    end;
    v433.Cutscene = v434;
    v433.DelayPresses = 1;
    v433.Action = function() --[[ Line: 2184 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RileyXmas21");
    end;
    v434 = {
        Text = "Yaaaaaaaaaaay! We're saved!", 
        Action = function() --[[ Line: 2190 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RileyXmas21");
        end
    };
    v435 = "With the Honeyday Candles lit, the Red Bees are back in action!";
    v436 = "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...";
    v437 = "And it'll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!";
    v438 = "Waxes can be used to upgrade a bee's Beequip.";
    v447 = "Beequips with higher potential are more likely to roll better stats.";
    v439 = "If you have a beequip with high potential and want to test your luck, test them out!";
    v440 = "To use a Wax, just drag it to the hive slot of the bee holding the Beequip you want to alter.";
    v441 = {
        Text = "It's pretty rad! Well, thanks for bringing warmth back to Beesmas.", 
        EndCutscene = true
    };
    v442 = "Tell Bucko Bee the Snow Machine is powerless now! Happy Honeydays!";
    v6(v431, 1, v432, v433, v434, v435, v436, v437, v438, v447, v439, v440, v441, v442);
    v430.Say = v431;
    v429.Finish = v430;
    v421:AddOverrideEvent(v429);
end;
v7.InitStickBug = function(v472) --[[ Line: 2217 ]] --[[ Name: InitStickBug ]]
    -- upvalues: v8 (copy)
    v472:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "StickBugTranslated"
                }
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Stick BugXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "You beekeepers are funny with your seasonal traditions."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Stick Bug.", 
                Requirements = {
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "StickBugTranslated"
                        }
                    }, 
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Stick BugXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentStick BugXmas2021", 
                Action = function(v473) --[[ Line: 2256 ]] --[[ Name: Action ]]
                    local v474 = require(game.ServerStorage.PlayerTools);
                    local v475 = v474.GetStats(v473);
                    if not v475 then
                        return;
                    else
                        v474.GivePresent(v473, "Stick BugXmas2021");
                        v474.Alert(v473, "\240\159\142\129 Stick Bug has given you some gifts! \240\159\142\129", "Festive");
                        local v476 = {
                            {
                                Category = "Eggs", 
                                Type = "Micro-Converter", 
                                Amount = 5, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "TropicalDrink", 
                                Amount = 1
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Partridge In A Stick Bug"
                            }
                        };
                        local v477 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v479 in ipairs(v476) do
                            v479.Alert = true;
                            v479.Logged = true;
                            if v477.CanGive(v479, v475, v473) then
                                v477.Give(v479, v475, v473);
                            end;
                        end;
                        local v480 = require(game.ServerStorage.StickBugChallenge);
                        if v480.IsRunning() then
                            return;
                        else
                            local v481 = require(game.ServerStorage.PlayerTools);
                            local v482 = {
                                {
                                    Type = "Completed Quests", 
                                    Quests = {
                                        "StickBugXmas22"
                                    }
                                }
                            };
                            local v483 = nil;
                            if v481.CheckStatReqs(v473, v482) then
                                v483 = {
                                    Festive = true
                                };
                            end;
                            v480.Run(v473, v483);
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "I won't judge though. We all move to our own beat.", 
                        "So, let's see what you've brought me.", 
                        "...(krumple krumple)...", 
                        "It's a gamelan! A traditional Indonesian percussive instrument.", 
                        "I've always appreciated the far-out hypnotic beats you can accomplish with these things.", 
                        "I really appreciate it and I'll put it to good use.", 
                        "But that'll have to wait."
                    }
                }
            }, 
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v486 = {
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "StickBugTranslated"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "StickBugXmas21", 
            DisplayName = "Stick Bug's Nymph Hats", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 44000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 10000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 6000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 5000000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Bug", 
                    Amount = 250, 
                    DisplayAsFrom = "Stick Bug"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Defense Totem", 
                    Amount = 150, 
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Puffshroom", 
                    Amount = 1000, 
                    DisplayAsFrom = "Puffshrooms"
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Sunflower Field", 
                    Rarity = "Epic", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Level = 15, 
                    Amount = 1
                }, 
                {
                    Type = "Catch Falling Coconuts", 
                    Amount = 500
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 50000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Turpentine", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Bitterberry", 
                    Amount = 250, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Pinecone", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v484) --[[ Line: 2374 ]] --[[ Name: OnComplete ]]
                spawn(function() --[[ Line: 2375 ]]
                    -- upvalues: v484 (copy)
                    wait(2);
                    if not require(game.ServerStorage.PlayerTools).IsActive(v484) then
                        return;
                    else
                        local v485 = require(game.ServerStorage.StickBugChallenge);
                        if v485.IsRunning() then
                            return;
                        else
                            v485.Run(v484, {
                                Festive = true
                            });
                            return;
                        end;
                    end;
                end);
            end, 
            Expiration = 0
        }
    };
    local v487 = {};
    local v488 = {};
    local v489 = "Hey there flesh-bug.";
    local v490 = "Your bees are looking pretty fresh with their Beesmas Beequips.";
    local v491 = {
        Text = "The Stick Nymphs have definitely noticed. And now they want in on the fashion fun."
    };
    local v492 = nil;
    local v493 = nil;
    local v494 = "Festive Nymphs";
    local v495 = nil;
    local v496 = nil;
    local l_v494_0 = v494 --[[ copy: 12 -> 15 ]];
    local l_v495_0 = v495 --[[ copy: 13 -> 16 ]];
    local v499;
    do
        local l_v492_0, l_v493_0 = v492, v493;
        v499 = function() --[[ Line: 10 ]]
            -- upvalues: l_v494_0 (copy), l_v493_0 (ref), l_v492_0 (ref), l_v495_0 (copy), v496 (copy)
            local v502 = require(game.ReplicatedStorage.CameraTools);
            local v503 = game.Workspace.Toys[l_v494_0];
            if not l_v493_0 then
                l_v493_0 = "CameraTarget";
            end;
            local l_v503_FirstChild_0 = v503:FindFirstChild(l_v493_0);
            local l_Position_19 = l_v503_FirstChild_0.Position;
            if not l_v492_0 then
                l_v492_0 = "CameraPos";
            end;
            local l_WorldPosition_19 = l_v503_FirstChild_0:FindFirstChild(l_v492_0).WorldPosition;
            local v507 = v502.GetActiveCFrame();
            local v508 = CFrame.new(l_WorldPosition_19, l_Position_19);
            return (v502.Cutscenes.ZoomDisplay(v507, v508, l_v495_0 or 1, v496 or 9999999999999));
        end;
    end;
    v491.Cutscene = v499;
    v491.DelayPresses = 1;
    v499 = "They're pretty bummed about being left out. Can't even get them to dance.";
    v492 = "We've got to cheer them up. Think you could help me make some hats for the nymphs?";
    v493 = {
        Text = "If you do, I'll make it worth your while.", 
        EndCutscene = true
    };
    v6(v488, 1, v489, v490, v491, v499, v492, v493);
    v487.Say = v488;
    v486.Start = v487;
    v486.Ongoing = nil;
    v487 = {};
    v488 = {};
    v489 = "You pulled through, flesh-bug.";
    v490 = {
        Text = "These hats'll be a perfect fit. Go ahead Nymphs, try them on."
    };
    v499 = nil;
    v492 = nil;
    v493 = "Festive Nymphs";
    v494 = nil;
    v495 = nil;
    local l_v493_1 = v493 --[[ copy: 11 -> 17 ]];
    local l_v494_1 = v494 --[[ copy: 12 -> 18 ]];
    local l_v495_1 = v495 --[[ copy: 13 -> 19 ]];
    do
        local l_v499_0, l_v492_1 = v499, v492;
        v491 = function() --[[ Line: 10 ]]
            -- upvalues: l_v493_1 (copy), l_v492_1 (ref), l_v499_0 (ref), l_v494_1 (copy), l_v495_1 (copy)
            local v514 = require(game.ReplicatedStorage.CameraTools);
            local v515 = game.Workspace.Toys[l_v493_1];
            if not l_v492_1 then
                l_v492_1 = "CameraTarget";
            end;
            local l_v515_FirstChild_0 = v515:FindFirstChild(l_v492_1);
            local l_Position_20 = l_v515_FirstChild_0.Position;
            if not l_v499_0 then
                l_v499_0 = "CameraPos";
            end;
            local l_WorldPosition_20 = l_v515_FirstChild_0:FindFirstChild(l_v499_0).WorldPosition;
            local v519 = v514.GetActiveCFrame();
            local v520 = CFrame.new(l_WorldPosition_20, l_Position_20);
            return (v514.Cutscenes.ZoomDisplay(v519, v520, l_v494_1 or 1, l_v495_1 or 9999999999999));
        end;
    end;
    v490.Cutscene = v491;
    v490.DelayPresses = 1;
    v490.Action = function() --[[ Line: 2421 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("StickBugXmas21");
    end;
    v491 = {
        Text = "Nice! They look dapper in those things, and they're cheering up already.", 
        Action = function() --[[ Line: 2428 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("StickBugXmas21");
        end
    };
    v499 = "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.";
    v492 = "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.";
    v493 = "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.";
    v494 = "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.";
    v495 = {
        Text = "My Stick Nymphs are happy and raring to go. How about we test their new hats out now.", 
        EndCutscene = true
    };
    v6(v488, 1, v489, v490, v491, v499, v492, v493, v494, v495);
    v487.Say = v488;
    v486.Finish = v487;
    v472:AddOverrideEvent(v486);
end;
v7.InitSpiritBear = function(v521) --[[ Line: 2451 ]] --[[ Name: InitSpiritBear ]]
    -- upvalues: v8 (copy)
    v521:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 35
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Spirit BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "Mmmm...mhmm...(she's murmuring to herself with her eyes close)..."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Spirit Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Spirit BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentSpirit BearXmas2021", 
                Action = function(v522) --[[ Line: 2492 ]] --[[ Name: Action ]]
                    local v523 = require(game.ServerStorage.PlayerTools);
                    local v524 = v523.GetStats(v522);
                    if not v524 then
                        return;
                    else
                        v523.GivePresent(v522, "Spirit BearXmas2021");
                        v523.Alert(v522, "\240\159\142\129 Spirit Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v525 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Glitter", 
                                Amount = 3, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Memory Match"
                            }
                        };
                        local v526 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v528 in ipairs(v525) do
                            v528.Alert = true;
                            v528.Logged = true;
                            if v526.CanGive(v528, v524, v522) then
                                v526.Give(v528, v524, v522);
                            end;
                        end;
                        require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                        require(game.ServerStorage.GameEffectsServer).Run({
                            Type = "WindySwarm", 
                            Field = "Dandelion Field", 
                            Count = 1, 
                            Level = 8
                        });
                        spawn(function() --[[ Line: 2536 ]]
                            wait(2);
                            local v529 = require(game.ServerStorage.WindShrine);
                            v529.PlaySound(1);
                            v529.BlowChimes();
                        end);
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "I've been counting [Snowflakes] all day as they fall onto the fields.", 
                        "(Yawn)", 
                        "Oh, it's quite hypnotic! I keep losing count because, well, it's like counting sheep.", 
                        "At one point, though, I counted. What was it... Over 50 [Snowflakes]?", 
                        "I lost count that time though because of a Snow Storm. I mean, I can't keep up with that.", 
                        "...", 
                        "Snow everywhere, like frosting on our Beesmas cake!", 
                        "Decorated with all these delightful contraptions this year. Like that wreath.", 
                        "Hehehh, Black Bear, bless his heart. Look at that Honey Wreath. I won't say more...", 
                        "Oh, but Mother Bear's Gingerbread House! Oh, I like that one.", 
                        "...(she's staring into the distance)...", 
                        "Is that a [Snowflake]? Or...", 
                        "Hmm. I'm tired of counting. I'm bored now.", 
                        "Why bother with something so mundane, during the most exciting time of the year!", 
                        "Bee Bear, oh that precious fool. Don't tell him I called him a fool.", 
                        "Not that he would mind. To think that we mere mortal bears could offend a honeyday deity.", 
                        "Anyways, that sweet, jovial bear, he brightens up the entire mountain during the darkest days of the year.", 
                        "How did we even make it through the winters before him?", 
                        "Well, I mean, I do remember...", 
                        "It wasn't so bad. We still celebrated, we just didn't focus so much on the bees.", 
                        "Not that you bees don't deserve it! Bee Bear is completely right about that.", 
                        "We celebrated the passing of the year in a more general sense.", 
                        "We still ate a lot of the same food, did similar customs, it just felt a little more... off the cusp.", 
                        "We still put ornaments on a tree, you see, we just didn't have a special name for it.", 
                        "Or did we?", 
                        "Hmmm... Was it...", 
                        "Oh, like I'll ever remember.", 
                        "Mother always had a tree, and we always dolled it up for winter.", 
                        "Left it up much longer than we probably should have, we were never... punctual.", 
                        "But it was always so, so full of ornaments! Everyone was jealous of our tree.", 
                        "Perhaps the only time our hoarding tendencies were a source of envy. Hah!", 
                        "And things really took off as Beesmas became more and more of a thing.", 
                        "Mother couldn't help herself, any time she saw an ornament on sale.", 
                        "Mmhmm. And some of those - completely unnecessary, Mother.", 
                        "The only thing more imposing than our tree was the size of our debt.", 
                        "How did we even get approved for so many credit cards? Yaach...", 
                        "But it was worth it. You can't put a price on Beesmas Magic.", 
                        "Well, you can, sort of. Just take a look at Bee Bear's Catalog. But you understand what I mean.", 
                        "Those debts are long gone, and here I am countless years later still reminicing about our trees.", 
                        "Mother's tastes for ornaments - they were well considered.", 
                        "...(she's staring off in the distance)...", 
                        "...32...", 
                        "Or was it?", 
                        "Drats. I've lost count again.", 
                        "I can't help myself! I see the [Snowflakes] and I just start...", 
                        "But it's too hard! And it's boring. Let's do something else.", 
                        "What have you come to see me about, anyhow, dear? What's that you're holding - it's for me?", 
                        "Oh! A gift!", 
                        "Will you open it for Spirit Bear? My hands are full, you know. And sore.", 
                        "...(You open the present for Spirit Bear)...", 
                        "...(krumple krumple)...", 
                        "Oh no! Oh no no no! This - this is just too much!", 
                        "It's a... picture frame? With no picture.", 
                        "...", 
                        "A what now? It's electronic?", 
                        "Oh dear you know I'm no good with electronics.", 
                        "Is this a television? No?", 
                        "What? A digital picture frame?", 
                        "The only digits I understand are the 10 on my paws, dear.", 
                        "I appreciate it, I do! I'll try my best to get some use out of it.", 
                        "I could just, tape a photo on it. Nooo... I'll do it. I'll figure it out.", 
                        "Thank you, you're so sweet.", 
                        "...", 
                        "OK, goodbye now.", 
                        "...", 
                        "Oh! YOUR gift! Yes yes I have one for you!", 
                        "A few things, actually. Including my [Memory Match Ornament]!", 
                        "With that on the tree, well, I don't quite recall what it does.", 
                        "You can check the tree yourself.", 
                        "(Yawn)", 
                        "First, why not go check out that strange [Snowflake] in the Dandelion Field.", 
                        "Merry Beesmas, dear!"
                    }
                }
            }, 
            {
                Text = "Talk to Spirit Bear."
            }
        }
    });
    local v531 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 35
            }, 
            {
                Type = "Completed Quests", 
                Quests = {
                    "Spirit's Starter"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "SpiritBearXmas21b", 
            DisplayName = "Spirit Bear's Galentine's Shrine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 220000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Rose Field", 
                    Amount = 60000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Flower Field", 
                    Amount = 60000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Red", 
                    Amount = 4400000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Windy Bee", 
                    Amount = 100, 
                    DisplayAsFrom = "Wild Windy Bee"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Sparkles", 
                    Amount = 100, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Satisfying", 
                    Amount = 43200
                }, 
                {
                    Type = "Use Items", 
                    Item = "Glitter", 
                    Amount = 3
                }, 
                {
                    Type = "Use Items", 
                    Item = "CloudVial", 
                    Amount = 33
                }, 
                {
                    Type = "Match Pairs", 
                    Amount = 33
                }, 
                {
                    Type = "Share Jelly Beans", 
                    Amount = 33
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "Strawberry", 
                    Amount = 333
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "SoftWax", 
                    Amount = 33
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "HardWax", 
                    Amount = 3
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "RedExtract", 
                    Amount = 3
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "StarJelly", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 500000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "FestivePlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glitter", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "WhiteBalloon", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Horn Ornament", 
                    Amount = 1, 
                    Quality = 0.75
                }, 
                {
                    Category = "Beequip", 
                    Type = "Poinsettia", 
                    Amount = 1, 
                    Quality = 0.75
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 2692 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end, 
            Expiration = 0
        }
    };
    local v532 = {};
    local v533 = {};
    local v534 = "(Yawn)";
    local v535 = "Mmm. One lick of Winter and I can already hear hibernation calling.";
    local v536 = "I am in fact a bear, dear. An already quite tired one at that.";
    local v537 = "I ought to be asleep in a cozy den, snug as a Bean Bug.";
    local v538 = "Poor old Spirit Bear awake all winter, just so that I can help guide you beekeepers";
    local v539 = "Fighting against my nature. A losing battle. I could give out any second!";
    local v540 = "Pity pity pity me. Hah. (Yawn)";
    local v541 = "...";
    local v542 = "No, no. I would never hibernate through Beesmas.";
    local v543 = "Well, maybe through Beesmas. But never, never through Galentine's Day.";
    local v544 = "Not Valentine's Day, dear. We don't do that here. This is a ROBLOX game.";
    local v545 = "GALEntine's Day. Gale is another word for wind. There's another priceless piece of info from Spirit Bear.";
    local v546 = "...(Yawn)...";
    local v547 = "Oooh, anyhow. If you expect me to stay up any longer I'll need your help to get me blood going.";
    local v548 = "I need some Galentine's decorations to remind me why waking life is so worth it.";
    local v549 = {
        Text = "Staring at the Wind Shrine all day is certainly nice, mhmm. But not nicer than sleep."
    };
    local v550 = nil;
    local v551 = nil;
    local v552 = "Galentines Shrine";
    local v553 = nil;
    local v554 = nil;
    local l_v552_0 = v552 --[[ copy: 25 -> 28 ]];
    local l_v553_0 = v553 --[[ copy: 26 -> 29 ]];
    local v557;
    do
        local l_v550_0, l_v551_0 = v550, v551;
        v557 = function() --[[ Line: 10 ]]
            -- upvalues: l_v552_0 (copy), l_v551_0 (ref), l_v550_0 (ref), l_v553_0 (copy), v554 (copy)
            local v560 = require(game.ReplicatedStorage.CameraTools);
            local v561 = game.Workspace.Toys[l_v552_0];
            if not l_v551_0 then
                l_v551_0 = "CameraTarget";
            end;
            local l_v561_FirstChild_0 = v561:FindFirstChild(l_v551_0);
            local l_Position_21 = l_v561_FirstChild_0.Position;
            if not l_v550_0 then
                l_v550_0 = "CameraPos";
            end;
            local l_WorldPosition_21 = l_v561_FirstChild_0:FindFirstChild(l_v550_0).WorldPosition;
            local v565 = v560.GetActiveCFrame();
            local v566 = CFrame.new(l_WorldPosition_21, l_Position_21);
            return (v560.Cutscenes.ZoomDisplay(v565, v566, l_v553_0 or 1, v554 or 9999999999999));
        end;
    end;
    v549.Cutscene = v557;
    v549.DelayPresses = 1;
    v6(v533, 1, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544, v545, v546, v547, v548, v549);
    v534 = "Won't you help me spruce it up for Galentine's Day? Make it look all, mmm, lovey dovey.";
    v535 = "Yes.";
    v536 = "A little bit of pink, a little red...";
    v537 = "Some hearts... Ooooh yes! That ought to do it!";
    v538 = "Nothing says \"reverence for the wind\" like slapping a coat of paint over a sacred site.";
    v539 = {
        Text = "Mmhmm.", 
        EndCutscene = true
    };
    v540 = "No, but honestly. It's all in good fun. Windy Bee knows.";
    v541 = "Don't you know.";
    v542 = "...";
    v543 = "You better know. Because it's Galentine's Day.";
    v544 = "Anyways, if you help me celebrate wind and love - not just romantic love but, you know. Loooooove!";
    v545 = "Love for the wind and love for the bees, love for the sake of love...";
    v546 = "If you help me celebrate it by decorating the Wind Shrine then, well...";
    v547 = "Then, I just might skip hibernation this year completely.";
    v548 = "Think of all the many more months you'll have to spend with me";
    v549 = "All the ramblings and rantings...";
    v6(v533, 17, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544, v545, v546, v547, v548, v549);
    v534 = "Hah. Ok I'll stop before I scare you away.";
    v535 = "Mmhmm, just like the countless others I've scared off in my day.";
    v536 = "(Yawn)";
    v537 = "Ok, well wake me up when it starts coming along...";
    v538 = "You'll need quite a bit of Satisfying Nectar to adhear everything together...";
    v539 = "You do know where to get some, yes?";
    v540 = "From Planters in the Dandelion Field, Bamboo Field, or Pine Tree Forest, yes?";
    v541 = "Did the Dapper Bear not tell you? Tsk tsk.";
    v542 = "Handsome little thing needs to do a little less primping and a lot more teaching.";
    v543 = "Reminds me of a young Spirit Bear, when I was my own priority. And you beekeepers were just background fluff.";
    v544 = "Hah! You're all still fluff, and I'm still dangerously dapper. Hehe.";
    v545 = "Well hurry along now. Doll up that shrine, feel free to get creative.";
    v546 = "(Yawn)";
    v547 = "Do hurry though, before I give into my natural winter tendencies...";
    v6(v533, 33, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544, v545, v546, v547);
    v532.Say = v533;
    v531.Start = v532;
    v531.Ongoing = nil;
    v532 = {};
    v533 = {};
    v534 = "(Yawn)";
    v535 = "All aboard the gravy trai-";
    v536 = "Oh! Oh. I'm up, I'm up.";
    v537 = "Still winter, huh?";
    v538 = "...(She closes her eyes again)...";
    v539 = "...";
    v540 = "Hmmm, just savoring that cool soothing air...";
    v541 = "...";
    v542 = "....";
    v543 = "I'm up. Don't worry.";
    v544 = "...";
    v545 = "(Yawn)";
    v546 = "(She jolts open her eyes and straightens up a bit)";
    v547 = "Ok! Lets see what you've done with the shrine.";
    v548 = {
        Text = "Looks like your bees are finishing it up just now..."
    };
    v557 = nil;
    v550 = nil;
    v551 = "Galentines Shrine";
    v552 = nil;
    v553 = nil;
    do
        local l_v557_0, l_v550_1 = v557, v550;
        v549 = function() --[[ Line: 10 ]]
            -- upvalues: v551 (copy), l_v550_1 (ref), l_v557_0 (ref), v552 (copy), v553 (copy)
            local v569 = require(game.ReplicatedStorage.CameraTools);
            local v570 = game.Workspace.Toys[v551];
            if not l_v550_1 then
                l_v550_1 = "CameraTarget";
            end;
            local l_v570_FirstChild_0 = v570:FindFirstChild(l_v550_1);
            local l_Position_22 = l_v570_FirstChild_0.Position;
            if not l_v557_0 then
                l_v557_0 = "CameraPos";
            end;
            local l_WorldPosition_22 = l_v570_FirstChild_0:FindFirstChild(l_v557_0).WorldPosition;
            local v574 = v569.GetActiveCFrame();
            local v575 = CFrame.new(l_WorldPosition_22, l_Position_22);
            return (v569.Cutscenes.ZoomDisplay(v574, v575, v552 or 1, v553 or 9999999999999));
        end;
    end;
    v548.Cutscene = v549;
    v548.DelayPresses = 1;
    v548.Action = function() --[[ Line: 2785 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("SpiritBearXmas21b");
    end;
    v549 = {
        Text = "Ooo how lovely! Certainly worth getting up for!", 
        Action = function() --[[ Line: 2791 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("SpiritBearXmas21b");
        end
    };
    v6(v533, 1, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544, v545, v546, v547, v548, v549);
    v534 = "It perfectly embodies the winds of love, which blow us around, leave us without a paddle.";
    v535 = "The winds in our sail that casts us away towards exotic shores";
    v536 = "Into embraces that are as warm as they are unfamiliar, might feel as right as they do wrong";
    v537 = "Those gales of chance we call romance - responsible for all love (and hate)";
    v538 = "That've carved us out of formless wax, through an endless series of gentle breezes and violent gusts";
    v539 = "Bent our desires like the branches of a young and unsturdy tree, to conform with a greater movement";
    v540 = "That of love, which is us, became us, brings us together - all without a care for our say!";
    v541 = "A river doesn't ask a bend if it wants to be a pond.";
    v542 = "The moon doesn't ask the sea if it's ready to rise or fall.";
    v543 = "Time doesn't stop when you break your clock";
    v544 = "And the winds don't ask the trees when they'd like to move their leaves!";
    v545 = "The Galentine's Shrine reminds us that we're all just a bunch of lost-in-love fools!";
    v546 = "Blown around by a greater force that both beyond us, and became us. True love!";
    v547 = {
        Text = "(Cough)", 
        EndCutscene = true
    };
    v548 = "Mmhm.";
    v549 = "That's nice.";
    v6(v533, 17, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544, v545, v546, v547, v548, v549);
    v534 = "...(She gazes at the Galentine's Shrine)...";
    v535 = "How can I ever repay you and your bees?";
    v536 = "I know. I knooow.";
    v537 = "...(She digs around in her Petal Belt)...";
    v538 = "...(She pulls out a rolled up piece of paper)...";
    v539 = "...(She leans over and whispers in your ear as she hands it over)...";
    v540 = "my winter memory match password. don't share it...";
    v541 = "with this, you can use the winter memory match. costs snowflakes. gives good stuff. shhhh, just take it.";
    v542 = "Ok! That's it!";
    v543 = "...";
    v544 = "No, no it's not.";
    v545 = "I forgot to mention: I've heard - I can't confirm, but I've heard...";
    v546 = "If you donate enough [Strawberries] to the Galentine's Shrine, you might just fall in love!";
    v547 = "With who or what? Who knows! That's the beauty of it.";
    v548 = "If you're feeling adventurous, you could give it a try.";
    v549 = "I'm not saying you should, I'm no Aphrodite.";
    v6(v533, 33, v534, v535, v536, v537, v538, v539, v540, v541, v542, v543, v544, v545, v546, v547, v548, v549);
    v534 = "But you can, if you like. It's Beesmas, you can do whatever you like during Beesmas.";
    v535 = "Thank you dear for all your hard work! I promise I won't hibernate this winter so that I can admire it.";
    v536 = "(Yawn)";
    v537 = "I won't hibernate, no. I'll just...";
    v538 = "I'll just nap here and there...";
    v539 = "...";
    v540 = "Cause it's so, soo cold in the winter...";
    v6(v533, 49, v534, v535, v536, v537, v538, v539, v540);
    v532.Say = v533;
    v531.Finish = v532;
    v521:AddOverrideEvent(v531);
end;
v7.InitGummyBear = function(v576) --[[ Line: 2847 ]] --[[ Name: InitGummyBear ]]
    -- upvalues: v8 (copy)
    local v577 = {
        {
            Type = "Completed Quests", 
            Quests = {
                "GummyBearXmas21"
            }
        }
    };
    local function v581(v578) --[[ Line: 2860 ]] --[[ Name: tpPlayerBack ]]
        local l_Character_0 = v578.Character;
        if not l_Character_0 then
            return;
        else
            local v580 = v578:WaitForChild("SpawnPos", 1);
            if v580 and v580.Value.p.Y > -1000 then
                l_Character_0:MoveTo(v580.Value.Position);
                return;
            else
                l_Character_0:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0, 0));
                return;
            end;
        end;
    end;
    v576:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gummy BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "A beekeeper approaches, Gummy Bee!"
            }
        }, 
        Options = {
            {
                Text = "Give Present to Gummy Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Gummy BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGummy BearXmas2021", 
                Action = function(v582) --[[ Line: 2915 ]] --[[ Name: Action ]]
                    -- upvalues: v577 (copy)
                    local v583 = require(game.ServerStorage.PlayerTools);
                    if not v583.CheckStatReqs(v582, v577) then
                        return;
                    else
                        local v584 = v583.GetStats(v582);
                        if not v584 then
                            return;
                        else
                            v583.GivePresent(v582, "Gummy BearXmas2021");
                            v583.Alert(v582, "\240\159\142\129 Gummy Bear has given you some gifts! \240\159\142\129", "Festive");
                            local v585 = {
                                {
                                    Category = "Eggs", 
                                    Type = "PurplePotion", 
                                    Amount = 10, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "Neonberry", 
                                    Amount = 50, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "Gumdrops", 
                                    Amount = 150, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Ornament", 
                                    Type = "Gummy Globe"
                                }, 
                                {
                                    Category = "Buff", 
                                    Type = "Coconut Field Boost", 
                                    Amount = 3
                                }
                            };
                            local v586 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v588 in ipairs(v585) do
                                v588.Alert = true;
                                v588.Logged = true;
                                if v586.CanGive(v588, v584, v582) then
                                    v586.Give(v588, v584, v582);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 2953 ]] --[[ Name: Say ]]
                        -- upvalues: v577 (copy)
                        if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v577) then
                            return {
                                "What is that in your two hands, Gummy Soldier?", 
                                "A customary delivery... A gesture of GOO-d will.", 
                                "Gummy Bee and I permit you to open it for us.", 
                                "...(krumple krumple)...", 
                                "OH! You've brought live ammunition. A case of hand GOO-nades!", 
                                "How EXPLOSIVELY sweet. I will put these to good use gumming up a village or two. KABOOM!", 
                                "In exchange, my gooey grunt, I give you this:", 
                                "The [Gummy Globe Ornament]! Let it serve as a constant reminder that better days WILL COME.", 
                                "And the unbearably bitter and salty states of all worlds will give way to a SWEET future.", 
                                "ALL worlds will be GOOnited when Gummy Bee and I are through.", 
                                "And with that ornament on your wooden plant, you'll receive the following boosts to aid in our GOO CRUCADE.", 
                                "+10% Capacity", 
                                "+25% Coconut Field Capacity", 
                                "+1% Critical Chance", 
                                "And +10% Goo!", 
                                "Now go GOO UP the pathetic Beesmas festivities once and for all!"
                            };
                        else
                            return {
                                "A box wrapped in colorful paper... a gift?", 
                                "You believe you're worthy of exchanging gifts with US? HAH", 
                                "We do not accept trifles from meager meat-based civilians.", 
                                "Prove yourself by completing our quest and we may reconsider."
                            };
                        end;
                    end
                }
            }, 
            {
                Text = "Talk to Gummy Bear."
            }, 
            {
                Text = "Return to your hive.", 
                ActionTag = "GBTeleportToHive", 
                Action = v581, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    v576:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gummy BearXmas2021"
                }, 
                Or = {
                    Type = "Have Items", 
                    Negate = true, 
                    Items = {
                        {
                            Category = "Eggs", 
                            Type = "Present", 
                            Amount = 1
                        }
                    }
                }
            }, 
            {
                Type = "Completed Quests", 
                Quests = {
                    "GummyBearXmas21"
                }
            }
        }, 
        Start = {
            Say = {
                "A beekeeper approaches, Gummy Bee!"
            }
        }, 
        Options = {
            {
                Text = "Talk to Gummy Bear."
            }, 
            {
                Text = "Return to your hive.", 
                ActionTag = "GBTeleportToHive", 
                Action = v581, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    local v589 = {
        StartReqs = {
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Accessory", 
                        Type = "Gummy Mask"
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "GummyBearXmas21", 
            DisplayName = "Gummy Bear's Goo Years Beacon", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Amount = 100000000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gumdrops", 
                    Amount = 250
                }, 
                {
                    Type = "Use Items", 
                    Item = "Gumdrops", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gummy Ability", 
                    Amount = 1000, 
                    DisplayAsFrom = "Gummy Bee"
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Mountain Top Field", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Legendary", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Level = 17, 
                    Amount = 1
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Blue Cannon", 
                    Amount = 25
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Yellow Cannon", 
                    Amount = 25
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Red Cannon", 
                    Amount = 25
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 250000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 25, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 500
                }, 
                {
                    Category = "Eggs", 
                    Type = "Neonberry", 
                    Amount = 100, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glue", 
                    Amount = 15, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "PurplePotion", 
                    Amount = 15, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "AtomicTreat", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SuperSmoothie", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "CausticWax", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Icicles", 
                    Amount = 1
                }, 
                {
                    Category = "Beequip", 
                    Type = "Toy Drum", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v590 = {};
    local v591 = {};
    local v592 = "Gummy Bee and I have been watching your progress.";
    local v593 = "You've crafted the mask, and begun your march down the sweet and sticky path of a Gummy Soldier.";
    local v594 = "GOO-d decision, beekeeper. Now PROVE yourself to me!";
    local v595 = "The asinine Bee Bear has overstayed his welcome on your mountain.";
    local v596 = "Let's bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!";
    local v597 = "GUNK UP their gaudy decorations with the might of your [Gumdrops]!";
    local v598 = "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!";
    local v599 = "And pave the way for a full on Goo Year's Invasion.";
    local v600 = {
        Text = "This beacon requires a lot of goo to activate..."
    };
    local v601 = nil;
    local v602 = nil;
    local v603 = "Gummy Beacon";
    local v604 = 0;
    local v605 = nil;
    local l_v603_0 = v603 --[[ copy: 20 -> 23 ]];
    local v607;
    do
        local l_v601_0, l_v602_0 = v601, v602;
        v607 = function() --[[ Line: 10 ]]
            -- upvalues: l_v603_0 (copy), l_v602_0 (ref), l_v601_0 (ref), v604 (copy), v605 (copy)
            local v610 = require(game.ReplicatedStorage.CameraTools);
            local v611 = game.Workspace.Toys[l_v603_0];
            if not l_v602_0 then
                l_v602_0 = "CameraTarget";
            end;
            local l_v611_FirstChild_0 = v611:FindFirstChild(l_v602_0);
            local l_Position_23 = l_v611_FirstChild_0.Position;
            if not l_v601_0 then
                l_v601_0 = "CameraPos";
            end;
            local l_WorldPosition_23 = l_v611_FirstChild_0:FindFirstChild(l_v601_0).WorldPosition;
            local v615 = v610.GetActiveCFrame();
            local v616 = CFrame.new(l_WorldPosition_23, l_Position_23);
            return (v610.Cutscenes.ZoomDisplay(v615, v616, v604 or 1, v605 or 9999999999999));
        end;
    end;
    v600.Cutscene = v607;
    v600.DelayPresses = 1;
    v607 = "You'll also need to defeat many Puffshrooms to collect the intel required for its operation.";
    v601 = "But when it's charged, Gummy Bee and I will be able to begin phase 2!";
    v602 = {
        Text = "YOU are the front line of the Gummy Empire!", 
        EndCutscene = true
    };
    v603 = "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v6(v591, 1, v592, v593, v594, v595, v596, v597, v598, v599, v600, v607, v601, v602, v603);
    v590.Say = v591;
    v589.Start = v590;
    v589.Ongoing = {
        Say = {
            "A new year, a GOO YEAR, has begun!", 
            "Your goo year's resolution: Prepare the beacon at once."
        }, 
        Action = v581
    };
    v590 = {};
    v591 = {};
    v592 = "GOO-d work, soldier! The beacon is nearly charged!";
    v593 = {
        Text = "Gummy Bee, initiate confiGOOration sequence."
    };
    v595 = nil;
    v596 = nil;
    v597 = "Gummy Beacon";
    v598 = 0;
    v599 = nil;
    local l_v597_0 = v597 --[[ copy: 13 -> 24 ]];
    local l_v598_0 = v598 --[[ copy: 14 -> 25 ]];
    local l_v599_0 = v599 --[[ copy: 15 -> 26 ]];
    do
        local l_v595_0, l_v596_0 = v595, v596;
        v594 = function() --[[ Line: 10 ]]
            -- upvalues: l_v597_0 (copy), l_v596_0 (ref), l_v595_0 (ref), l_v598_0 (copy), l_v599_0 (copy)
            local v622 = require(game.ReplicatedStorage.CameraTools);
            local v623 = game.Workspace.Toys[l_v597_0];
            if not l_v596_0 then
                l_v596_0 = "CameraTarget";
            end;
            local l_v623_FirstChild_0 = v623:FindFirstChild(l_v596_0);
            local l_Position_24 = l_v623_FirstChild_0.Position;
            if not l_v595_0 then
                l_v595_0 = "CameraPos";
            end;
            local l_WorldPosition_24 = l_v623_FirstChild_0:FindFirstChild(l_v595_0).WorldPosition;
            local v627 = v622.GetActiveCFrame();
            local v628 = CFrame.new(l_WorldPosition_24, l_Position_24);
            return (v622.Cutscenes.ZoomDisplay(v627, v628, l_v598_0 or 1, l_v599_0 or 9999999999999));
        end;
    end;
    v593.Cutscene = v594;
    v593.DelayPresses = 1;
    v593.Action = function() --[[ Line: 3158 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("GummyBearXmas21");
    end;
    v594 = "Aligning sugar signals... proceeding with pectin protocol...";
    v595 = {
        Text = "HAHAH! The Gummy Beacon is online!", 
        Action = function() --[[ Line: 3165 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("GummyBearXmas21");
        end
    };
    v596 = "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.";
    v597 = "Using my Gummy Cannon, I'll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...";
    v598 = "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!";
    v599 = {
        Text = "Bee Bear was a FOOL to drag Beesmas on this long.", 
        EndCutscene = true
    };
    v600 = "It ends now! Let's usher in the GOO YEAR with a BANG!";
    v6(v591, 1, v592, v593, v594, v595, v596, v597, v598, v599, v600);
    v590.Say = v591;
    v589.Finish = v590;
    v576:AddOverrideEvent(v589);
end;
v7.InitHoneyBee = function(v629) --[[ Line: 3188 ]] --[[ Name: InitHoneyBee ]]
    -- upvalues: v8 (copy)
    local _ = {
        {
            Type = "Equip Accessory", 
            Accessory = "Honey Mask"
        }
    };
    v629:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 15
            }, 
            {
                Type = "Equip Accessory", 
                Accessory = "Honey Mask"
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Honey BeeXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "Bzzz zzz zzuh..."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Honey Bee.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Equip Accessory", 
                        Accessory = "Honey Mask"
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Honey BeeXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentHoney BeeXmas2021", 
                Action = function(v631) --[[ Line: 3235 ]] --[[ Name: Action ]]
                    local v632 = require(game.ServerStorage.PlayerTools);
                    local v633 = v632.GetStats(v631);
                    if not v633 then
                        return;
                    else
                        v632.GivePresent(v631, "Honey BeeXmas2021");
                        v632.Alert(v631, "\240\159\142\129 Honey Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v634 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Micro-Converter", 
                                Amount = 5, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "HoneyBeeJelly", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Bag Of Honey"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Conversion Boost", 
                                Amount = 4
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Pine Tree Forest Boost", 
                                Amount = 3
                            }
                        };
                        local v635 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v637 in ipairs(v634) do
                            v637.Alert = true;
                            v637.Logged = true;
                            if v635.CanGive(v637, v633, v631) then
                                v635.Give(v637, v633, v631);
                            end;
                        end;
                        v632.SetFlag(v631, "Honey BeeXmas2020");
                        v632.SetFlag(v631, "HoneyXmas21Fix", true);
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Bzzz buz ZZ! ZZZZZ BZZ BZZZZ!!!", 
                        "...(krumple krumple)...", 
                        "(You open up the [Present] for Honey Bee)", 
                        "(The box is filled to the brim with honey)", 
                        "BUZZZZZZZUH BZZZZZZZ! Bzz zz zz!", 
                        "(Honey Bee's eye open wide with joy)", 
                        "(You can tell it's very grateful)", 
                        "Bzzzz zzz buzz bz BUZ zz.", 
                        "(Honey Bee pulls out a platic bag full of honey)", 
                        "(Inside floats a crude plastic figurine of Honey Bee)", 
                        "Zzzz!", 
                        "(You can sense that with this on the Beesmas Tree, you'll receive these boosts:)", 
                        "(+10% Convert Rate)", 
                        "(+10% Capacity)", 
                        "(+5% Mark Duration)", 
                        "(And +10% Honey From Tokens)", 
                        "Bzz zuh Buzz buzz BuzzZuhz (Honey Bee smiles warmly)"
                    }
                }
            }, 
            {
                Text = "Talk to Honey Bee."
            }
        }
    });
    local v639 = {
        StartReqs = {
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Accessory", 
                        Type = "Honey Mask"
                    }
                }
            }, 
            {
                Type = "Completed Quests", 
                Quests = {
                    "BlackBearXmas21"
                }
            }, 
            {
                Type = "Have Bees", 
                Amount = 15
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "HoneyBeeXmas21", 
            DisplayName = "Honey Bee's Honey Wreath?", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Conversion Links", 
                    Amount = 99999, 
                    Description = "Complete 99,999 Honey Conversion Links"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 99999
                }, 
                {
                    Type = "Use Items", 
                    Item = "Treat", 
                    Amount = 9999
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey Gift", 
                    Amount = 999
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "HoneysuckleUses", 
                    Amount = 999, 
                    Description = "Use 999 Honeysuckles"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey Wreath", 
                    Amount = 99, 
                    DisplayAsFrom = "the Honey Wreath"
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Honey Dispenser", 
                    Amount = 9
                }, 
                {
                    Type = "Use Items", 
                    Item = "Micro-Converter", 
                    Amount = 9
                }, 
                {
                    Type = "Use Items", 
                    Item = "Enzymes", 
                    Amount = 9
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 99999999
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 99999, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "SoftWax", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SmoothDice", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 3377 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end, 
            Expiration = 0
        }
    };
    local v640 = {};
    local v641 = {};
    local v642 = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?";
    local v643 = "(Honey Bee sounds concerned)";
    local v644 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?"
    };
    local v645 = nil;
    local v646 = nil;
    local v647 = "Honey Bee Wreath";
    local v648 = 0.5;
    local v649 = nil;
    local l_v647_0 = v647 --[[ copy: 13 -> 18 ]];
    local l_v648_0 = v648 --[[ copy: 14 -> 19 ]];
    local l_v649_0 = v649 --[[ copy: 15 -> 20 ]];
    local v653;
    do
        local l_v645_0, l_v646_0 = v645, v646;
        v653 = function() --[[ Line: 10 ]]
            -- upvalues: l_v647_0 (copy), l_v646_0 (ref), l_v645_0 (ref), l_v648_0 (copy), l_v649_0 (copy)
            local v656 = require(game.ReplicatedStorage.CameraTools);
            local v657 = game.Workspace.Toys[l_v647_0];
            if not l_v646_0 then
                l_v646_0 = "CameraTarget";
            end;
            local l_v657_FirstChild_0 = v657:FindFirstChild(l_v646_0);
            local l_Position_25 = l_v657_FirstChild_0.Position;
            if not l_v645_0 then
                l_v645_0 = "CameraPos";
            end;
            local l_WorldPosition_25 = l_v657_FirstChild_0:FindFirstChild(l_v645_0).WorldPosition;
            local v661 = v656.GetActiveCFrame();
            local v662 = CFrame.new(l_WorldPosition_25, l_Position_25);
            return (v656.Cutscenes.ZoomDisplay(v661, v662, l_v648_0 or 1, l_v649_0 or 9999999999999));
        end;
    end;
    v644.Cutscene = v653;
    v644.DelayPresses = 1;
    v653 = "(It's staring longingly towards the Honey Wreath)";
    v645 = "(Its buzz sounds woefully disappointed)";
    v646 = {
        Text = "Buzz bzz zuh... zz...", 
        EndCutscene = true
    };
    v647 = "ZUHZZ BUZZUH!";
    v6(v641, 1, v642, v643, v644, v653, v645, v646, v647);
    v640.Say = v641;
    v639.Start = v640;
    v639.Ongoing = nil;
    v640 = {};
    v641 = {};
    v642 = "Bzz zzuh zuh!";
    v643 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)"
    };
    v653 = nil;
    v645 = nil;
    v646 = "Honey Bee Wreath";
    v647 = nil;
    v648 = nil;
    local l_v646_1 = v646 --[[ copy: 12 -> 21 ]];
    local l_v647_1 = v647 --[[ copy: 13 -> 22 ]];
    local l_v648_1 = v648 --[[ copy: 14 -> 23 ]];
    do
        local l_v653_0, l_v645_1 = v653, v645;
        v644 = function() --[[ Line: 10 ]]
            -- upvalues: l_v646_1 (copy), l_v645_1 (ref), l_v653_0 (ref), l_v647_1 (copy), l_v648_1 (copy)
            local v668 = require(game.ReplicatedStorage.CameraTools);
            local v669 = game.Workspace.Toys[l_v646_1];
            if not l_v645_1 then
                l_v645_1 = "CameraTarget";
            end;
            local l_v669_FirstChild_0 = v669:FindFirstChild(l_v645_1);
            local l_Position_26 = l_v669_FirstChild_0.Position;
            if not l_v653_0 then
                l_v653_0 = "CameraPos";
            end;
            local l_WorldPosition_26 = l_v669_FirstChild_0:FindFirstChild(l_v653_0).WorldPosition;
            local v673 = v668.GetActiveCFrame();
            local v674 = CFrame.new(l_WorldPosition_26, l_Position_26);
            return (v668.Cutscenes.ZoomDisplay(v673, v674, l_v647_1 or 1, l_v648_1 or 9999999999999));
        end;
    end;
    v643.Cutscene = v644;
    v643.DelayPresses = 1;
    v643.Action = function() --[[ Line: 3414 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("HoneyBeeXmas21");
    end;
    v644 = "(Its smile grows more and more grotesquely wide)";
    v653 = {
        Text = "BUZZZUH!!", 
        Action = function() --[[ Line: 3421 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("HoneyBeeXmas21");
        end
    };
    v645 = "(Pure satisfaction can be felt in the bee's gaze)";
    v646 = "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.";
    v647 = {
        Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.", 
        EndCutscene = true
    };
    v648 = "(You aren't sure what the bee is trying to say)";
    v649 = "(But somehow you can sense that the Honey Wreath will now grant 50% more honey)";
    local v675 = "(And that it'll summon a Lvl 20 Honey Bee with each use... maybe)";
    local v676 = "Buzz buzz!";
    v6(v641, 1, v642, v643, v644, v653, v645, v646, v647, v648, v649, v675, v676);
    v640.Say = v641;
    v639.Finish = v640;
    v629:AddOverrideEvent(v639);
end;
v7.InitBubbleBeeMan = function(v677) --[[ Line: 3450 ]] --[[ Name: InitBubbleBeeMan ]]
    -- upvalues: v8 (copy)
    local v678 = {
        {
            Type = "Give Presents", 
            Amount = 14
        }
    };
    v677:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Present", 
                        Amount = 1
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Bubble Bee ManXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "\240\159\152\144"
            }
        }, 
        Options = {
            {
                Text = "Give Present to Bubble Bee Man.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Bubble Bee ManXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBubble Bee ManXmas2021", 
                Action = function(v679) --[[ Line: 3496 ]] --[[ Name: Action ]]
                    -- upvalues: v678 (copy)
                    local v680 = require(game.ServerStorage.PlayerTools);
                    if not v680.CheckStatReqs(v679, v678) then
                        return;
                    else
                        local v681 = v680.GetStats(v679);
                        if not v681 then
                            return;
                        else
                            v680.GivePresent(v679, "Bubble Bee ManXmas2021");
                            v680.Alert(v679, "\240\159\142\129 Bubble Bee Man has given you some gifts! \240\159\142\129", "Festive");
                            local v682 = {
                                {
                                    Category = "Eggs", 
                                    Type = "Box-O-Frogs", 
                                    Amount = 5, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "TicketPlanter", 
                                    Amount = 1, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "BuoyantBeeJelly", 
                                    Amount = 1, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Ornament", 
                                    Type = "Bread Climp"
                                }, 
                                {
                                    Category = "Buff", 
                                    Type = "Mushroom Field Boost", 
                                    Amount = 4
                                }, 
                                {
                                    Category = "Buff", 
                                    Type = "Cactus Field Boost", 
                                    Amount = 4
                                }
                            };
                            local v683 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v685 in ipairs(v682) do
                                v685.Alert = true;
                                v685.Logged = true;
                                if v683.CanGive(v685, v681, v679) then
                                    v683.Give(v685, v681, v679);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 3538 ]] --[[ Name: Say ]]
                        -- upvalues: v678 (copy)
                        if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v678) then
                            return {
                                "Ooooh... uh...", 
                                "Ok, well. Yeah, first, thanks.", 
                                "But uhhh no thanks. No. Just no.", 
                                "I mean, er... I'm the one whose supposed to make you give the gifts", 
                                "You give them out, you spread that Beesmas cheer, that's on you", 
                                "And, right. Ok so you're doing that now, but don't do it to me.", 
                                "I don't need gifts, like - What's the point? What?", 
                                "Have you given a present to everyone else yet?? Huh? Huh??", 
                                "Huh?", 
                                "...", 
                                "I didn;'t; think so"
                            };
                        else
                            return {
                                "Wow... so you're really out of characters to give presents too...", 
                                "Kind of suspicious not going to lie", 
                                "I mean, uhhhhhhhh", 
                                "Thaaaaaaanks... friend...", 
                                "Just, er, could you open it for me I don't really have a body", 
                                "...(krumple krumple)...", 
                                "Oh, it's a, it's a $10 ROBLOX gift card", 
                                "I've never played ROBLOX. I'm a man, not a baby.", 
                                "I mean uh - I mean - that came out kind of mean...", 
                                "You're not a baby. You're, uh.. you're Bee Bear's special helper", 
                                "(cough)", 
                                "And thanks to you and your cool bee swarm\226\132\162, everyone got a present this year", 
                                "And uh, yeah. I guess the spirit of Beesmas is, it's a good thing right", 
                                "...", 
                                "So, like, do you want this gift card?", 
                                "Actually wait, no I'll... I'm going to sell it... sorry. but thanks", 
                                "Bye"
                            };
                        end;
                    end
                }
            }, 
            {
                Text = "Talk to Bubble Bee Man."
            }
        }
    });
    local v686 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "BeeBear21_20"
                }
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Xmas2021Tracker", 
                        Amount = 14
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            DisplayName = "B.B.M's Naughty List", 
            Name = "BBM21", 
            Theme = "Xmas", 
            Requirements = {
                {
                    Type = "Completed Quests", 
                    Quests = {
                        "BeeBear21_20"
                    }
                }, 
                {
                    Type = "Have Items", 
                    Items = {
                        {
                            Category = "Eggs", 
                            Type = "Xmas2021Tracker", 
                            Amount = 14
                        }
                    }
                }, 
                {
                    Type = "Before Deadline", 
                    Deadline = 0
                }
            }, 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 1800088675309
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 555808090210
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Stump Field", 
                    Amount = 7779311
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Zone = "Stump Field", 
                    Amount = 13333333337
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Zone = "Dandelion Field", 
                    Amount = 13333333337
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Zone = "Coconut Field", 
                    Amount = 13333333337
                }, 
                {
                    Type = "Collect Tokens", 
                    Amount = 779311
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Invigorating", 
                    Amount = 366587
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Blue Flower Field", 
                    Amount = 72, 
                    DisplayAsFrom = "Planters in the Blue Flower Field"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Pumpkin Patch", 
                    Amount = 70, 
                    DisplayAsFrom = "Planters in the Pumpkin Patch"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Clover Field", 
                    Amount = 68, 
                    DisplayAsFrom = "Planters in the Clover Field"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Strawberry Field", 
                    Amount = 66, 
                    DisplayAsFrom = "Planters in the Strawberry Field"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Mountain Top Field", 
                    Amount = 64, 
                    DisplayAsFrom = "Planters in the Mountain Top Field"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Dandelion Field", 
                    Amount = 62, 
                    DisplayAsFrom = "Planters in the Dandelion Field"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Puffshroom", 
                    Amount = 24221, 
                    DisplayAsFrom = "Puffshrooms"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Festive Nymph", 
                    Amount = 1234, 
                    DisplayAsFrom = "Festive Nymphs"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Soft Wax", 
                    Amount = 555
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Whirligig", 
                    Amount = 146
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Blue Extract", 
                    Amount = 8
                }, 
                {
                    Type = "Use Items", 
                    Item = "FieldDice", 
                    Amount = 123
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 4321
                }, 
                {
                    Type = "Use Items", 
                    Item = "CausticWax", 
                    Amount = 9
                }, 
                {
                    Type = "Pop Bubbles", 
                    Amount = 33331
                }, 
                {
                    Type = "Catch Mythic Meteors", 
                    Amount = 888
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Pepper Patch", 
                    Amount = 22
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Epic", 
                    Zone = "Bamboo Field", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Epic", 
                    Zone = "Pine Tree Forest", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Level = 18, 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Level = 19, 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "King Beetle", 
                    Amount = 2
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Tunnel Bear", 
                    Amount = 2
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Stump Snail", 
                    Amount = 2
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 19
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 5111999999995
                }, 
                {
                    Category = "Eggs", 
                    Type = "Blueberry", 
                    Amount = 11117, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "PinkBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "WhiteBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlackBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Box-O-Frogs", 
                    Amount = 11, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "PreciseBeeJelly", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BubbleBee", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }, 
        Unready = {
            Say = {
                "\240\159\142\181 I C U When youre.. when you're asleeping and \240\159\142\181 (?)", 
                "I KNOW when you';re, not asleep... you're awake", 
                "\240\159\142\181 And when you've been bad or good. I know I know I know. \240\159\142\181", 
                "So be good for the sake of.. just making the world how you'd want it to be...", 
                "(couhg)", 
                "And from everything I've seen you are NOT ready for my quest.", 
                "So Why don't you make like a bus, and drive to the next bus stop", 
                "DRive to each bus stop and pick up the passengers,", 
                " and by bus stop I mean the other NPCs. Like go talk to the other NPCs and uh", 
                "By passengers, I mean their quest... like the different tasks of their quests", 
                "And deliver them to their \"destinations\" i.e. complete their quests.", 
                "And then maybe drive that bus back over to me", 
                "And by that bus... I mean you...", 
                "??????"
            }
        }
    };
    local v687 = {};
    local v688 = {
        "Nice and naught y", 
        "good and evil", 
        "WHat's it all mean?", 
        "What wha whys it gotta be so black and white?", 
        "(cough) uhh why? Whu whu where's the nuance?", 
        "I'll tell you why: I've got a list to write.", 
        "Each n every bodys either THIS or THAT", 
        "Have they been a GOOD one? Or a you know what", 
        "You know it when you see it, man", 
        "Good is good - like, did you do you chores?", 
        "Sitting on here playing ROBLOX but did you do you chores?", 
        "How about donating to 1000 charities? Huh?", 
        "Any naughty thoughts? thoughts count too. you got something to hide huh???", 
        "You think yuor nice???? I'll be the judge", 
        "Theres no hiding from me buster I see right through your game", 
        "..."
    };
    local v689 = "Naaaaah I'm.. err/.. I'm just joshing you";
    local v690 = "But really I do need your help here, like for real.";
    local v691 = {
        Text = "This is my Naughty List. It's uh.. work in progress"
    };
    local v692 = nil;
    local v693 = nil;
    local v694 = "Naughty List";
    local v695 = 1;
    local v696 = nil;
    local l_v694_0 = v694 --[[ copy: 13 -> 23 ]];
    local l_v695_0 = v695 --[[ copy: 14 -> 24 ]];
    local l_v696_0 = v696 --[[ copy: 15 -> 25 ]];
    local v700;
    do
        local l_v692_0, l_v693_0 = v692, v693;
        v700 = function() --[[ Line: 10 ]]
            -- upvalues: l_v694_0 (copy), l_v693_0 (ref), l_v692_0 (ref), l_v695_0 (copy), l_v696_0 (copy)
            local v703 = require(game.ReplicatedStorage.CameraTools);
            local v704 = game.Workspace.Toys[l_v694_0];
            if not l_v693_0 then
                l_v693_0 = "CameraTarget";
            end;
            local l_v704_FirstChild_0 = v704:FindFirstChild(l_v693_0);
            local l_Position_27 = l_v704_FirstChild_0.Position;
            if not l_v692_0 then
                l_v692_0 = "CameraPos";
            end;
            local l_WorldPosition_27 = l_v704_FirstChild_0:FindFirstChild(l_v692_0).WorldPosition;
            local v708 = v703.GetActiveCFrame();
            local v709 = CFrame.new(l_WorldPosition_27, l_Position_27);
            return (v703.Cutscenes.ZoomDisplay(v708, v709, l_v695_0 or 1, l_v696_0 or 9999999999999));
        end;
    end;
    v691.Cutscene = v700;
    v691.DelayPresses = 1;
    v700 = "I need yoiur help to finish it, we need to see whose been naughty huh";
    v692 = "So complete my quest and somehow that'll give me the info I need";
    v693 = "You do a bunch of stupid stuff while I straight up spy on the entire world";
    v694 = "Togetherr..... we'll be unstoppable. We'll have this list done in no time.";
    v695 = "no naughties getting away from us this year no way no how";
    v696 = "They do the deeds, they get the coal.";
    local v710 = {
        Text = "So lets get to it whose been naughty or nice", 
        EndCutscene = true
    };
    local v711 = "Check em all out then check em all twice (???)";
    v6(v688, 17, v689, v690, v691, v700, v692, v693, v694, v695, v696, v710, v711);
    v687.Say = v688;
    v686.Start = v687;
    v686.Ongoing = {
        Say = {
            "I dropped my pen off the bear gate"
        }
    };
    v687 = {};
    v688 = {};
    v689 = "So whose been naughty? everybody?";
    v690 = "Brown Bear? Stick Bug? Your own grandma?";
    v691 = "All the children in the entire world?";
    v700 = "All of them naughty. just like I thought.";
    v692 = "ju Just lkie I thought. The whole dang lot";
    v693 = {
        Text = "Well I'd better get to writing names down then"
    };
    v695 = nil;
    v696 = nil;
    v710 = "Naughty List";
    v711 = nil;
    local v712 = nil;
    local l_v710_0 = v710 --[[ copy: 16 -> 26 ]];
    local l_v711_0 = v711 --[[ copy: 17 -> 27 ]];
    local l_v712_0 = v712 --[[ copy: 18 -> 28 ]];
    do
        local l_v695_1, l_v696_1 = v695, v696;
        v694 = function() --[[ Line: 10 ]]
            -- upvalues: l_v710_0 (copy), l_v696_1 (ref), l_v695_1 (ref), l_v711_0 (copy), l_v712_0 (copy)
            local v718 = require(game.ReplicatedStorage.CameraTools);
            local v719 = game.Workspace.Toys[l_v710_0];
            if not l_v696_1 then
                l_v696_1 = "CameraTarget";
            end;
            local l_v719_FirstChild_0 = v719:FindFirstChild(l_v696_1);
            local l_Position_28 = l_v719_FirstChild_0.Position;
            if not l_v695_1 then
                l_v695_1 = "CameraPos";
            end;
            local l_WorldPosition_28 = l_v719_FirstChild_0:FindFirstChild(l_v695_1).WorldPosition;
            local v723 = v718.GetActiveCFrame();
            local v724 = CFrame.new(l_WorldPosition_28, l_Position_28);
            return (v718.Cutscenes.ZoomDisplay(v723, v724, l_v711_0 or 1, l_v712_0 or 9999999999999));
        end;
    end;
    v693.Cutscene = v694;
    v693.DelayPresses = 1;
    v693.Action = function() --[[ Line: 3815 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Naughty List");
    end;
    v694 = "Don't worry, uh... I'm magic so it'll only take a second.";
    v695 = "...(scribble scribble)...";
    v696 = {
        Text = "OK that's good enough.", 
        Action = function() --[[ Line: 3825 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Naughty List");
        end
    };
    v710 = "Now that we've got their names, you can  punish everyone using the Naughty List every 8 hours.";
    v711 = "You'll just have to try it to see what it does. Because I'm over this.";
    v712 = {
        Text = "Whose idea was it to drag out Beesmas into march anyways?", 
        EndCutscene = true
    };
    local v725 = "Like, I'm sort of the boss of Beesmas, and even I'm sick of it.";
    local v726 = "Bee Bear's the one who won't let it go. He's... he has a problem.";
    local v727 = "Besmas Beesmas is special to me too, but like, too much of a good thing, you know";
    local v728 = "But whatever? Merry Beesmas.";
    v6(v688, 1, v689, v690, v691, v700, v692, v693, v694, v695, v696, v710, v711, v712, v725, v726, v727, v728);
    v689 = "Keep beliving in me and, uh... never be naughty or else";
    v6(v688, 17, v689);
    v687.Say = v688;
    v686.Finish = v687;
    v677:AddEvent(v686);
end;
v7.InitDapperBear = function(v729) --[[ Line: 3852 ]] --[[ Name: InitDapperBear ]]
    -- upvalues: v8 (copy)
    v729:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "MetDapper"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Dapper BearXmas2021"
                }
            }
        }, 
        Start = {
            Say = {
                "You're free to warm yourself up in my shop."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Dapper Bear.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Present", 
                                Amount = 1
                            }
                        }
                    }, 
                    {
                        Type = "Have Flags", 
                        Flags = {
                            "Dapper BearXmas2021"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentDapper BearXmas2021", 
                Action = function(v730) --[[ Line: 3889 ]] --[[ Name: Action ]]
                    local v731 = require(game.ServerStorage.PlayerTools);
                    local v732 = v731.GetStats(v730);
                    if not v732 then
                        return;
                    else
                        v731.GivePresent(v730, "Dapper BearXmas2021");
                        v731.Alert(v730, "\240\159\142\129 Dapper Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v733 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "TicketPlanter", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Beequip", 
                                Type = "Warm Scarf", 
                                Amount = 1, 
                                Quality = 0.85
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Potpourri"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Spider Field Boost", 
                                Amount = 3
                            }
                        };
                        local v734 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v736 in ipairs(v733) do
                            v736.Alert = true;
                            v736.Logged = true;
                            if v734.CanGive(v736, v732, v730) then
                                v734.Give(v736, v732, v730);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A gift for me? But we hardly know each other.", 
                        "That must mean whatever's in this box is based off first impressions.", 
                        "Well, let's see how you've sized me up.", 
                        "...(krumple krumple)...", 
                        "Ah! So you think I look smart, huh?", 
                        "It's a book: a Brief History of The Bee Swarm Simulator Mountain.", 
                        "Guess you'll be relieved to hear that I do in fact dabble in books,", 
                        "And I often turn to history as a primary source for inspiration.", 
                        "Thanks, cool stranger.", 
                        "Would you think it weird if I had some gifts waiting for you too?", 
                        "If you did - I wouldn't mind.", 
                        "I got you some [Snowflakes], a [Ticket Planter],", 
                        "A [Warm Scarf], and something I made myself:", 
                        "The [Potpourri Ornament].", 
                        "It's filled with flowers and leaves I grew in my Planters.", 
                        "The fragrance is pretty strong... but hey, smells like Beesmas.", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Dandelion Field", 
                        "And +5% Nectar.", 
                        "You're not the only one who judges a book by it's cover.", 
                        "That's why I think we'll be good friends soon enough."
                    }
                }
            }, 
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v737 = {
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "MetDapper"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = 0
            }
        }, 
        Quest = {
            Name = "DapperBearXmas21", 
            DisplayName = "Dapper Bear's Samovar", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 500000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Rose Field", 
                    Amount = 300000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Cactus Field", 
                    Amount = 300000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 300000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Paper Planter", 
                    Amount = 15, 
                    DisplayAsFrom = "Paper Planters"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Plastic Planter", 
                    Amount = 20, 
                    DisplayAsFrom = "Plastic Planters"
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Comforting", 
                    Amount = 7200
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Satisfying", 
                    Amount = 7200
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Refreshing", 
                    Amount = 7200
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Invigorating", 
                    Amount = 7200
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Motivating", 
                    Amount = 7200
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "SmoothDice", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Honeysuckle", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Single Mitten", 
                    Amount = 1, 
                    Quality = 0.75
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2021Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = 0
        }
    };
    local v738 = {};
    local v739 = {};
    local v740 = "So as you can probably tell, I'm still setting this place up.";
    local v741 = "But I'd like to participate too. In the Beesmas festivities.";
    local v742 = "You'd welcome me in, right? Couldn't turn a stranger away on a honeyday.";
    local v743 = "Heh. Well, what if I had something to share?";
    local v744 = {
        Text = "Something that'll warm you right up straight down to your bones."
    };
    local v745 = "CamDialoguePos";
    local v746 = nil;
    local v747 = "Samovar";
    local v748 = nil;
    local v749 = nil;
    local l_v747_0 = v747 --[[ copy: 14 -> 22 ]];
    local l_v748_0 = v748 --[[ copy: 15 -> 23 ]];
    local l_v749_0 = v749 --[[ copy: 16 -> 24 ]];
    local v753;
    do
        local l_v745_0, l_v746_0 = v745, v746;
        v753 = function() --[[ Line: 10 ]]
            -- upvalues: l_v747_0 (copy), l_v746_0 (ref), l_v745_0 (ref), l_v748_0 (copy), l_v749_0 (copy)
            local v756 = require(game.ReplicatedStorage.CameraTools);
            local v757 = game.Workspace.Toys[l_v747_0];
            if not l_v746_0 then
                l_v746_0 = "CameraTarget";
            end;
            local l_v757_FirstChild_0 = v757:FindFirstChild(l_v746_0);
            local l_Position_29 = l_v757_FirstChild_0.Position;
            if not l_v745_0 then
                l_v745_0 = "CameraPos";
            end;
            local l_WorldPosition_29 = l_v757_FirstChild_0:FindFirstChild(l_v745_0).WorldPosition;
            local v761 = v756.GetActiveCFrame();
            local v762 = CFrame.new(l_WorldPosition_29, l_Position_29);
            return (v756.Cutscenes.ZoomDisplay(v761, v762, l_v748_0 or 1, l_v749_0 or 9999999999999));
        end;
    end;
    v744.Cutscene = v753;
    v744.DelayPresses = 1;
    v753 = "This is a Samovar. A bit derelict, not unlike some of you beekeepers I see trotting around.";
    v745 = "But with a little TLC, we can use it to brew up some potent spiced Nectar. Perfect for winter.";
    v746 = "Nectar is absolutely essential for collecting pollen fast, and of course for making honey.";
    v747 = "And this Samovar is a perfect supplemental source for Nectar of all types.";
    v748 = {
        Text = "I can tell you're intrigued. I was too on my first trip to Tula.", 
        EndCutscene = true
    };
    v749 = "If you and your bees help me gather some pollen and Nectar,";
    local v763 = "I'll play host and heat it up for us.";
    v6(v739, 1, v740, v741, v742, v743, v744, v753, v745, v746, v747, v748, v749, v763);
    v738.Say = v739;
    v737.Start = v738;
    v737.Ongoing = nil;
    v738 = {};
    v739 = {};
    v740 = "Nice to see you didn't come back empty handed.";
    v741 = {
        Text = "That's all I'll need to polish this thing up."
    };
    v743 = "CamDialoguePos";
    v744 = nil;
    v753 = "Samovar";
    v745 = nil;
    v746 = nil;
    local l_v753_0 = v753 --[[ copy: 11 -> 25 ]];
    local l_v745_1 = v745 --[[ copy: 12 -> 26 ]];
    local l_v746_1 = v746 --[[ copy: 13 -> 27 ]];
    do
        local l_v743_0, l_v744_0 = v743, v744;
        v742 = function() --[[ Line: 10 ]]
            -- upvalues: l_v753_0 (copy), l_v744_0 (ref), l_v743_0 (ref), l_v745_1 (copy), l_v746_1 (copy)
            local v769 = require(game.ReplicatedStorage.CameraTools);
            local v770 = game.Workspace.Toys[l_v753_0];
            if not l_v744_0 then
                l_v744_0 = "CameraTarget";
            end;
            local l_v770_FirstChild_0 = v770:FindFirstChild(l_v744_0);
            local l_Position_30 = l_v770_FirstChild_0.Position;
            if not l_v743_0 then
                l_v743_0 = "CameraPos";
            end;
            local l_WorldPosition_30 = l_v770_FirstChild_0:FindFirstChild(l_v743_0).WorldPosition;
            local v774 = v769.GetActiveCFrame();
            local v775 = CFrame.new(l_WorldPosition_30, l_Position_30);
            return (v769.Cutscenes.ZoomDisplay(v774, v775, l_v745_1 or 1, l_v746_1 or 9999999999999));
        end;
    end;
    v741.Cutscene = v742;
    v741.DelayPresses = 1;
    v741.Action = function() --[[ Line: 4044 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("DapperBearXmas21", "CamDialoguePos");
    end;
    v742 = "...(scrub scrub)...";
    v743 = {
        Text = "Mmhmm. See, a Diamond Bee in the rough.", 
        Action = function() --[[ Line: 4051 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("DapperBearXmas21", "CamDialoguePos");
        end
    };
    v744 = "I lugged this antique Samovar in my carry-on on my way back from Moscow.";
    v753 = "Had to leave a few Beequips behind to make room. Worth it though.";
    v745 = "You can use the Samovar once every 6 hours for some Nectar, Honeysuckles, and other rewards";
    v746 = "The Nectar you get will always be a random type, and starts at 1 hour.";
    v747 = "Each time you use it over the Winter event, the amount of Nectar goes up by 5 minutes (up to 4 hours).";
    v748 = "As the Samovar's brew gets stronger, you'll also get more Honeysuckles.";
    v749 = {
        Text = "Use it enough and you might be surprised how much joy it can bring you.", 
        EndCutscene = true
    };
    v763 = "Just don't drink it too fast - pace yourself. Samovar is something you're supposed to savor, I've heard.";
    local v776 = "Oh, and if you aren't familiar with Honeysuckles...";
    local v777 = "Honeysuckles cause half of your bees to instantly convert pollen from your bag when your bag becomes full.";
    local v778 = "This can help you stay on the field longer before having to return to the hive.";
    local v779 = "To use them, you can toggle them on in your Egg Menu. I'll give you a few to try out.";
    v6(v739, 1, v740, v741, v742, v743, v744, v753, v745, v746, v747, v748, v749, v763, v776, v777, v778, v779);
    v740 = "Well, thank you for including me in this year's Beesmas fun.";
    v741 = "I'll have more quests for you over the coming weeks.";
    v742 = "Happy Honeydays! Stay warm out there.";
    v6(v739, 17, v740, v741, v742);
    v738.Say = v739;
    v737.Finish = v738;
    v729:AddOverrideEvent(v737);
end;
return v7;