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
local l_Value_0 = game.ReplicatedStorage.Xmas2024BDeadline.Value;
local function _(v10, v11, v12, v13, v14) --[[ Line: 9 ]] --[[ Name: getToyCutscene ]]
    return function() --[[ Line: 10 ]]
        -- upvalues: v10 (copy), v14 (ref), v13 (ref), v11 (copy), v12 (copy)
        local v15 = require(game.ReplicatedStorage.CameraTools);
        local v16 = game.Workspace.Toys[v10];
        if not v14 then
            v14 = "CameraTarget";
        end;
        local l_v16_FirstChild_0 = v16:FindFirstChild(v14);
        local l_Position_0 = l_v16_FirstChild_0.Position;
        if not v13 then
            v13 = "CameraPos";
        end;
        local l_WorldPosition_0 = l_v16_FirstChild_0:FindFirstChild(v13).WorldPosition;
        local v20 = v15.GetActiveCFrame();
        local v21 = CFrame.new(l_WorldPosition_0, l_Position_0);
        return (v15.Cutscenes.ZoomDisplay(v20, v21, v11 or 1, v12 or 9999999999999));
    end;
end;
v7.InitMotherBear = function(v23) --[[ Line: 37 ]] --[[ Name: InitMotherBear ]]
    -- upvalues: l_Value_0 (copy)
    v23:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Mother BearXmas2024B"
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
                            "Mother BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentMother BearXmas2024B", 
                Action = function(v24) --[[ Line: 73 ]] --[[ Name: Action ]]
                    local v25 = require(game.ServerStorage.PlayerTools);
                    local v26 = v25.GetStats(v24);
                    if not v26 then
                        return;
                    else
                        v25.GivePresent(v24, "Mother BearXmas2024B");
                        v25.Alert(v24, "\240\159\142\129 Mother Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v27 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Glue", 
                                Amount = 3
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
                        local v28 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v30 in ipairs(v27) do
                            v30.Alert = true;
                            v30.Logged = true;
                            if v28.CanGive(v30, v26, v24) then
                                v28.Give(v30, v26, v24);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "What's this! Oooh you shouldn't have!", 
                        "Now let's see what you got me.", 
                        "...(krumple krumple)...", 
                        "Ohhh! It's a little pendant necklace!", 
                        "Just what could be inside?", 
                        "...(click)...", 
                        "Aww! It's a picture of my cubs having fun at camp!", 
                        "Boy do I miss them. This'll help though!", 
                        "Thank you so much! I've got some presents for you as well, including the [Stuffed Heart Ornament]!", 
                        "With that on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Strawberry Field", 
                        "And +10% Pollen from Bee Gathering!", 
                        "Make sure to cherish the time with your bees this Beemas! That's what it's all about!"
                    }
                }
            }, 
            {
                Text = "Talk to Mother Bear."
            }
        }
    });
    local v35 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "MotherBearXmas24B", 
            DisplayName = "Mother Bear's Gingerbread House", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Amount = 5000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Treat", 
                    Amount = 40
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Strawberry", 
                    Amount = 20
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Blueberry", 
                    Amount = 20
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gumdrops", 
                    Amount = 10
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 50000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 100, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glitter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v31) --[[ Line: 195 ]] --[[ Name: OnComplete ]]
                local v32 = require(game.ServerStorage.PlayerTools);
                local v33 = v32.GetStats(v31);
                if not v33 then
                    return;
                else
                    local v34 = v32.GetTotalPlaytime(v31, true);
                    if not v34 then
                        return;
                    else
                        v33.SystemTimes.GingerbreadPlaytime = v34;
                        return;
                    end;
                end;
            end, 
            Expiration = l_Value_0
        }
    };
    local v36 = {};
    local v37 = {};
    local v38 = "Sweets are great for eating, but also for decorating and having some fun!";
    local v39 = "My favorite Beesmas activity has to be building Gingerbread Houses";
    local v40 = {
        Text = "But I'm struggling a little bit this year. I'm not the craftiest, but I try!"
    };
    local v41 = nil;
    local v42 = nil;
    local v43 = "Gingerbread House";
    local v44 = nil;
    local v45 = nil;
    local l_v43_0 = v43 --[[ copy: 12 -> 18 ]];
    local l_v44_0 = v44 --[[ copy: 13 -> 19 ]];
    local l_v45_0 = v45 --[[ copy: 14 -> 20 ]];
    local v49;
    do
        local l_v41_0, l_v42_0 = v41, v42;
        v49 = function() --[[ Line: 10 ]]
            -- upvalues: l_v43_0 (copy), l_v42_0 (ref), l_v41_0 (ref), l_v44_0 (copy), l_v45_0 (copy)
            local v52 = require(game.ReplicatedStorage.CameraTools);
            local v53 = game.Workspace.Toys[l_v43_0];
            if not l_v42_0 then
                l_v42_0 = "CameraTarget";
            end;
            local l_v53_FirstChild_0 = v53:FindFirstChild(l_v42_0);
            local l_Position_1 = l_v53_FirstChild_0.Position;
            if not l_v41_0 then
                l_v41_0 = "CameraPos";
            end;
            local l_WorldPosition_1 = l_v53_FirstChild_0:FindFirstChild(l_v41_0).WorldPosition;
            local v57 = v52.GetActiveCFrame();
            local v58 = CFrame.new(l_WorldPosition_1, l_Position_1);
            return (v52.Cutscenes.ZoomDisplay(v57, v58, l_v44_0 or 1, l_v45_0 or 9999999999999));
        end;
    end;
    v40.Cutscene = v49;
    v40.DelayPresses = 1;
    v49 = "Say, would you and your bees be willing to help me complete this year's house?";
    v41 = "If we work as a team, I think we can still salvage it!";
    v42 = {
        Text = "I'll need some Goo to act as glue, and a few different types Tokens!", 
        EndCutscene = true
    };
    v43 = "Use [Gumdrops] to cover flowers in Goo, then gather from those flowers to get bonus honey.";
    v44 = "Collect 5,000 Goo...";
    v45 = "Collect 40 [Treat] Tokens...";
    local v59 = "Collect 20 [Strawberry] Tokens...";
    local v60 = "Collect 20 [Blueberry] Tokens...";
    local v61 = "And collect 10 [Gumdrops] Tokens!";
    v6(v37, 1, v38, v39, v40, v49, v41, v42, v43, v44, v45, v59, v60, v61);
    v36.Say = v37;
    v35.Start = v36;
    v36 = {};
    v37 = {};
    v38 = "Perfect! This ought to do!";
    v39 = {
        Text = "Let's just stack it all together and..."
    };
    v49 = nil;
    v41 = nil;
    v42 = "Gingerbread House";
    v43 = nil;
    v44 = nil;
    local l_v42_1 = v42 --[[ copy: 11 -> 21 ]];
    local l_v43_1 = v43 --[[ copy: 12 -> 22 ]];
    local l_v44_1 = v44 --[[ copy: 13 -> 23 ]];
    do
        local l_v49_0, l_v41_1 = v49, v41;
        v40 = function() --[[ Line: 10 ]]
            -- upvalues: l_v42_1 (copy), l_v41_1 (ref), l_v49_0 (ref), l_v43_1 (copy), l_v44_1 (copy)
            local v67 = require(game.ReplicatedStorage.CameraTools);
            local v68 = game.Workspace.Toys[l_v42_1];
            if not l_v41_1 then
                l_v41_1 = "CameraTarget";
            end;
            local l_v68_FirstChild_0 = v68:FindFirstChild(l_v41_1);
            local l_Position_2 = l_v68_FirstChild_0.Position;
            if not l_v49_0 then
                l_v49_0 = "CameraPos";
            end;
            local l_WorldPosition_2 = l_v68_FirstChild_0:FindFirstChild(l_v49_0).WorldPosition;
            local v72 = v67.GetActiveCFrame();
            local v73 = CFrame.new(l_WorldPosition_2, l_Position_2);
            return (v67.Cutscenes.ZoomDisplay(v72, v73, l_v43_1 or 1, l_v44_1 or 9999999999999));
        end;
    end;
    v39.Cutscene = v40;
    v39.DelayPresses = 1;
    v39.Action = function() --[[ Line: 250 ]] --[[ Name: Action ]]
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas24B");
    end;
    v40 = {
        Text = "There! Looks so adorably tasty.", 
        Action = function() --[[ Line: 258 ]] --[[ Name: Action ]]
            require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas24B");
        end
    };
    v49 = "Now that it's complete, the Gingerbread House will generate [Gingerbread Bears] for you!";
    v41 = "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].";
    v42 = "The [Gingerbread Bears] generate even if you forget to check the house.";
    v43 = "Whenever you do check it, it'll give all the stored [Gingerbread Bears] to you!";
    v44 = "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!";
    v45 = "In addition, you can also use them to purchase special things in Bee Bear's Catalog.";
    v59 = "They're only here during this time of year, so be sure to stock up!";
    v6(v37, 1, v38, v39, v40, v49, v41, v42, v43, v44, v45, v59);
    v36.Say = v37;
    v35.Finish = v36;
    v23:AddOverrideEvent(v35);
end;
v7.InitBlackBear = function(v74) --[[ Line: 278 ]] --[[ Name: InitBlackBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v74:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Black BearXmas2024B"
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
                            "Black BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBlack BearXmas2024B", 
                Action = function(v75) --[[ Line: 314 ]] --[[ Name: Action ]]
                    local v76 = require(game.ServerStorage.PlayerTools);
                    local v77 = v76.GetStats(v75);
                    if not v77 then
                        return;
                    else
                        v76.GivePresent(v75, "Black BearXmas2024B");
                        v76.Alert(v75, "\240\159\142\129 Black Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v78 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Micro-Converter", 
                                Amount = 10, 
                                IgnoreCap = true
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
                        local v79 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v81 in ipairs(v78) do
                            v81.Alert = true;
                            v81.Logged = true;
                            if v79.CanGive(v81, v77, v75) then
                                v79.Give(v81, v77, v75);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A present for me? How thoughtful!", 
                        "I wonder what it could be...", 
                        "...(krumple krumple)...", 
                        "Wow! It's a Vicious Bee themed back scratcher!", 
                        "The prongs look like [Stingers]. Yikes!", 
                        "I've never been a fan of Vicious Bee. It's straight up scary and rude.", 
                        "But my arms are pretty short, so this will really come in handy. Thanks!", 
                        "I've got gifts for you as well! Including the [Honey Jar Ornament]!", 
                        "With this on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Sunflower Field", 
                        "and +5% Honey Per Pollen!", 
                        "That should help your honeymaking this Beesmas! Happy Honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Black Bear."
            }
        }
    });
    local v82 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "BlackBearXmas24B", 
            DisplayName = "Black Bear's Honey Wreath", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 10000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Flower Field", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Mushroom Field", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Leaves", 
                    Amount = 5, 
                    DisplayAsFrom = true
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 20000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Whirligig", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v83 = {};
    local v84 = {};
    local v85 = "Winter in Bee Swarm Simulator is the best time for honeymaking!";
    local v86 = "That's because of all the helpful decorations us bears put up around the map.";
    local v87 = "They aren't just for looks: they help the beekeepers make more honey!";
    local v88 = "Every year, I put up a Wreath to motivate everyone,";
    local v89 = {
        Text = "But as you can see, it's looking a bit generic."
    };
    local v90 = nil;
    local v91 = nil;
    local v92 = "Honey Wreath";
    local v93 = nil;
    local v94 = nil;
    local l_v92_0 = v92 --[[ copy: 14 -> 19 ]];
    local l_v93_0 = v93 --[[ copy: 15 -> 20 ]];
    local l_v94_0 = v94 --[[ copy: 16 -> 21 ]];
    local v98;
    do
        local l_v90_0, l_v91_0 = v90, v91;
        v98 = function() --[[ Line: 10 ]]
            -- upvalues: l_v92_0 (copy), l_v91_0 (ref), l_v90_0 (ref), l_v93_0 (copy), l_v94_0 (copy)
            local v101 = require(game.ReplicatedStorage.CameraTools);
            local v102 = game.Workspace.Toys[l_v92_0];
            if not l_v91_0 then
                l_v91_0 = "CameraTarget";
            end;
            local l_v102_FirstChild_0 = v102:FindFirstChild(l_v91_0);
            local l_Position_3 = l_v102_FirstChild_0.Position;
            if not l_v90_0 then
                l_v90_0 = "CameraPos";
            end;
            local l_WorldPosition_3 = l_v102_FirstChild_0:FindFirstChild(l_v90_0).WorldPosition;
            local v106 = v101.GetActiveCFrame();
            local v107 = CFrame.new(l_WorldPosition_3, l_Position_3);
            return (v101.Cutscenes.ZoomDisplay(v106, v107, l_v93_0 or 1, l_v94_0 or 9999999999999));
        end;
    end;
    v89.Cutscene = v98;
    v89.DelayPresses = 1;
    v98 = "If you and your bees help me decorate it, we'll all be able to admire it.";
    v90 = {
        Text = "Once it's done, you'll see why it's so helpful!", 
        EndCutscene = true
    };
    v91 = "Convert 10,000 Pollen into Honey at the Hive...";
    v92 = "Collect 2,500 Pollen from the Sunflower Field...";
    v93 = "Collect 2,500 Pollen from the Dandelion Field...";
    v94 = "Collect 25 Honey Tokens...";
    local v108 = "And collect 5 Tokens from Leaves!";
    local v109 = "When you see Leaves jumping up from specific flowers, be sure to scoop around them!";
    v6(v84, 1, v85, v86, v87, v88, v89, v98, v90, v91, v92, v93, v94, v108, v109);
    v83.Say = v84;
    v82.Start = v83;
    v82.Ongoing = nil;
    v83 = {};
    v84 = {};
    v85 = "That's all we need to finish the wreath!";
    v86 = {
        Text = "I'll just go ahead and stick them on..."
    };
    v88 = nil;
    v89 = nil;
    v98 = "Honey Wreath";
    v90 = nil;
    v91 = nil;
    local l_v98_0 = v98 --[[ copy: 11 -> 22 ]];
    local l_v90_1 = v90 --[[ copy: 12 -> 23 ]];
    local l_v91_1 = v91 --[[ copy: 13 -> 24 ]];
    do
        local l_v88_0, l_v89_0 = v88, v89;
        v87 = function() --[[ Line: 10 ]]
            -- upvalues: l_v98_0 (copy), l_v89_0 (ref), l_v88_0 (ref), l_v90_1 (copy), l_v91_1 (copy)
            local v115 = require(game.ReplicatedStorage.CameraTools);
            local v116 = game.Workspace.Toys[l_v98_0];
            if not l_v89_0 then
                l_v89_0 = "CameraTarget";
            end;
            local l_v116_FirstChild_0 = v116:FindFirstChild(l_v89_0);
            local l_Position_4 = l_v116_FirstChild_0.Position;
            if not l_v88_0 then
                l_v88_0 = "CameraPos";
            end;
            local l_WorldPosition_4 = l_v116_FirstChild_0:FindFirstChild(l_v88_0).WorldPosition;
            local v120 = v115.GetActiveCFrame();
            local v121 = CFrame.new(l_WorldPosition_4, l_Position_4);
            return (v115.Cutscenes.ZoomDisplay(v120, v121, l_v90_1 or 1, l_v91_1 or 9999999999999));
        end;
    end;
    v86.Cutscene = v87;
    v86.DelayPresses = 1;
    v86.Action = function() --[[ Line: 496 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BlackBearXmas24B");
    end;
    v87 = "...(cut cut)...(snip snip)...";
    v88 = {
        Text = "Ta-dah! The Honey Wreath in all its glory!", 
        Action = function() --[[ Line: 503 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BlackBearXmas24B");
        end
    };
    v89 = "Now that it's done, you can admire it once every 30 minutes.";
    v98 = "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!";
    v90 = {
        Text = "That'll certainly speed up your honeymaking.", 
        EndCutscene = true
    };
    v91 = "Things are starting to look festive around here!";
    v92 = "If you talk to the other bears, they'll have other Beesmas decorations to work on.";
    v93 = "Merry Beesmas!";
    v6(v84, 1, v85, v86, v87, v88, v89, v98, v90, v91, v92, v93);
    v83.Say = v84;
    v82.Finish = v83;
    v74:AddOverrideEvent(v82);
end;
v7.InitBrownBear = function(v122) --[[ Line: 528 ]] --[[ Name: InitBrownBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v122:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Brown BearXmas2024B"
                }
            }
        }, 
        Start = {
            Say = {
                "Brrrr, it's cold!"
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
                            "Brown BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBrown BearXmas2024B", 
                Action = function(v123) --[[ Line: 566 ]] --[[ Name: Action ]]
                    local v124 = require(game.ServerStorage.PlayerTools);
                    local v125 = v124.GetStats(v123);
                    if not v125 then
                        return;
                    else
                        v124.GivePresent(v123, "Brown BearXmas2024B");
                        v124.Alert(v123, "\240\159\142\129 Brown Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v126 = {
                            {
                                Category = "Eggs", 
                                Type = "StarJelly", 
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
                        local v127 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v129 in ipairs(v126) do
                            v129.Alert = true;
                            v129.Logged = true;
                            if v127.CanGive(v129, v125, v123) then
                                v127.Give(v129, v125, v123);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "But not too cold for us to exchange gifts!", 
                        "So what is it, huh? What'd you get ol' Brown Bear?", 
                        "...(krumple krumple)...", 
                        "Whoa! A 12 month subscription to ChatGPBee!", 
                        "Not sure exactly how I'll use this, but I'll try it out!", 
                        "Maybe it can come up with quests to give you. Or maybe it can just keep me company.", 
                        "Thanks bud! Now look at what I got you, including the [Royal Jelly Ornament]!", 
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
    local v130 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "BrownBearXmas24B", 
            DisplayName = "Brown Bear's Stockings", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 750000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 250000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ladybug", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Bomb", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Items", 
                    Item = "FieldDice", 
                    Amount = 3
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    UnitName = "Stickers", 
                    Tag = {
                        "Stickers", 
                        "AnyReceived"
                    }, 
                    SubtractTag = {
                        "Stickers", 
                        "ReceivedBySource", 
                        "Trade"
                    }, 
                    Amount = 3, 
                    Description = "Collect 3 Stickers (without Trading)."
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 4000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SmoothDice", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "HardWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v131 = {};
    local v132 = {};
    local v133 = "Hey there bud! Happy Honeydays!";
    local v134 = "I'm trying to make things cozy around the Clover Field by setting up a fireplace.";
    local v135 = {
        Text = "But there's something missing..."
    };
    local v136 = nil;
    local v137 = nil;
    local v138 = "Stockings";
    local v139 = nil;
    local v140 = nil;
    local l_v138_0 = v138 --[[ copy: 12 -> 19 ]];
    local l_v139_0 = v139 --[[ copy: 13 -> 20 ]];
    local l_v140_0 = v140 --[[ copy: 14 -> 21 ]];
    local v144;
    do
        local l_v136_0, l_v137_0 = v136, v137;
        v144 = function() --[[ Line: 10 ]]
            -- upvalues: l_v138_0 (copy), l_v137_0 (ref), l_v136_0 (ref), l_v139_0 (copy), l_v140_0 (copy)
            local v147 = require(game.ReplicatedStorage.CameraTools);
            local v148 = game.Workspace.Toys[l_v138_0];
            if not l_v137_0 then
                l_v137_0 = "CameraTarget";
            end;
            local l_v148_FirstChild_0 = v148:FindFirstChild(l_v137_0);
            local l_Position_5 = l_v148_FirstChild_0.Position;
            if not l_v136_0 then
                l_v136_0 = "CameraPos";
            end;
            local l_WorldPosition_5 = l_v148_FirstChild_0:FindFirstChild(l_v136_0).WorldPosition;
            local v152 = v147.GetActiveCFrame();
            local v153 = CFrame.new(l_WorldPosition_5, l_Position_5);
            return (v147.Cutscenes.ZoomDisplay(v152, v153, l_v139_0 or 1, l_v140_0 or 9999999999999));
        end;
    end;
    v135.Cutscene = v144;
    v135.DelayPresses = 1;
    v144 = "We need some Stockings to hang on those hooks! Will you help me stuff some up?";
    v136 = "Here's what we'll need:";
    v137 = {
        Text = "Collect 750,000 Red Pollen...", 
        EndCutscene = true
    };
    v138 = "Collect 250,000 pollen from the Clover Field...";
    v139 = "Defeat 10 Ladybugs...";
    v140 = "Collect 50 Bomb Tokens...";
    local v154 = "Collect 3 Field Dice...";
    local v155 = "And collect 3 Stickers!";
    local v156 = "You can find hidden Stickers stuck to walls around the map, and from many other sources.";
    local v157 = "Check the Sticker Index in your Egg Menu for more information.";
    v6(v132, 1, v133, v134, v135, v144, v136, v137, v138, v139, v140, v154, v155, v156, v157);
    v131.Say = v132;
    v130.Start = v131;
    v130.Ongoing = nil;
    v131 = {};
    v132 = {};
    v133 = "That's all we need. Let's stuff those Stockings!";
    v134 = "...(crump crump)...";
    v135 = {
        Text = "And now let's hang em up!"
    };
    v136 = nil;
    v137 = nil;
    v138 = "Stockings";
    v139 = nil;
    v140 = nil;
    local l_v138_1 = v138 --[[ copy: 12 -> 22 ]];
    local l_v139_1 = v139 --[[ copy: 13 -> 23 ]];
    local l_v140_1 = v140 --[[ copy: 14 -> 24 ]];
    do
        local l_v136_1, l_v137_1 = v136, v137;
        v144 = function() --[[ Line: 10 ]]
            -- upvalues: l_v138_1 (copy), l_v137_1 (ref), l_v136_1 (ref), l_v139_1 (copy), l_v140_1 (copy)
            local v163 = require(game.ReplicatedStorage.CameraTools);
            local v164 = game.Workspace.Toys[l_v138_1];
            if not l_v137_1 then
                l_v137_1 = "CameraTarget";
            end;
            local l_v164_FirstChild_0 = v164:FindFirstChild(l_v137_1);
            local l_Position_6 = l_v164_FirstChild_0.Position;
            if not l_v136_1 then
                l_v136_1 = "CameraPos";
            end;
            local l_WorldPosition_6 = l_v164_FirstChild_0:FindFirstChild(l_v136_1).WorldPosition;
            local v168 = v163.GetActiveCFrame();
            local v169 = CFrame.new(l_WorldPosition_6, l_Position_6);
            return (v163.Cutscenes.ZoomDisplay(v168, v169, l_v139_1 or 1, l_v140_1 or 9999999999999));
        end;
    end;
    v135.Cutscene = v144;
    v135.DelayPresses = 1;
    v135.Action = function() --[[ Line: 754 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BrownBearXmas24B");
    end;
    v144 = {
        Text = "Alright! Now that's a cozy fireplace!", 
        Action = function() --[[ Line: 760 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BrownBearXmas24B");
        end
    };
    v136 = "There's a little bit of everything in those Stockings.";
    v137 = "Now that there up there, you can use them once every hour.";
    v138 = "You'll get 3 suprises each time, and you never know what they'll be!";
    v139 = "But 1 will almost always be a Beequip for your bees to enjoy.";
    v140 = {
        Text = "Thanks for the help bud! Happy Honeydays!", 
        EndCutscene = true
    };
    v6(v132, 1, v133, v134, v135, v144, v136, v137, v138, v139, v140);
    v131.Say = v132;
    v130.Finish = v131;
    v122:AddOverrideEvent(v130);
end;
v7.InitPandaBear = function(v170) --[[ Line: 781 ]] --[[ Name: InitPandaBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v170:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Panda BearXmas2024B"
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
                            "Panda BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPanda BearXmas2024B", 
                Action = function(v171) --[[ Line: 820 ]] --[[ Name: Action ]]
                    local v172 = require(game.ServerStorage.PlayerTools);
                    local v173 = v172.GetStats(v171);
                    if not v173 then
                        return;
                    else
                        v172.GivePresent(v171, "Panda BearXmas2024B");
                        v172.Alert(v171, "\240\159\142\129 Panda Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v174 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "AntPass", 
                                Amount = 5, 
                                IgnoreCap = true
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
                        local v175 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v177 in ipairs(v174) do
                            v177.Alert = true;
                            v177.Logged = true;
                            if v175.CanGive(v177, v173, v171) then
                                v175.Give(v177, v173, v171);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A gift? Oh, that's kind of you. I'll open it now.", 
                        "...(krumple krumple)...", 
                        "WHOA! It's 5 [Invigorating Vials]!", 
                        "With these, I can instantly gain Invigorating Nectar to temporarily boost my attack power. Thanks!", 
                        "Well, I can't take something without giving you something back.", 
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
    local v178 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 5
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "PandaBearXmas24B", 
            DisplayName = "Panda Bear's Snowbear", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 2
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterTypes = {
                        "Vicious Bee", 
                        "Gifted Vicious Bee"
                    }, 
                    Amount = 3, 
                    MonsterType = "Vicious Bee"
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Snowflake", 
                    Amount = 75
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Panda Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "Snowflake", 
                        Amount = 50
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Panda Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "Blueberry", 
                        Amount = 2
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 500000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "LoadedDice", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v179 = {};
    local v180 = {};
    local v181 = "While everyone else is busy dreaming of a White Beesmas...";
    local v182 = "I'm here dreaming of a world where you beekeepers can actually defend yourselves.";
    local v183 = "Danger doesn't take time off for the Honeydays. Neither should we!";
    local v184 = {
        Text = "That's why this Beesmas, I'm putting together a Snowbear that'll help you hone your combat skills."
    };
    local v185 = nil;
    local v186 = nil;
    local v187 = "Snowbear";
    local v188 = nil;
    local v189 = nil;
    local l_v187_0 = v187 --[[ copy: 13 -> 19 ]];
    local l_v188_0 = v188 --[[ copy: 14 -> 20 ]];
    local l_v189_0 = v189 --[[ copy: 15 -> 21 ]];
    local v193;
    do
        local l_v185_0, l_v186_0 = v185, v186;
        v193 = function() --[[ Line: 10 ]]
            -- upvalues: l_v187_0 (copy), l_v186_0 (ref), l_v185_0 (ref), l_v188_0 (copy), l_v189_0 (copy)
            local v196 = require(game.ReplicatedStorage.CameraTools);
            local v197 = game.Workspace.Toys[l_v187_0];
            if not l_v186_0 then
                l_v186_0 = "CameraTarget";
            end;
            local l_v197_FirstChild_0 = v197:FindFirstChild(l_v186_0);
            local l_Position_7 = l_v197_FirstChild_0.Position;
            if not l_v185_0 then
                l_v185_0 = "CameraPos";
            end;
            local l_WorldPosition_7 = l_v197_FirstChild_0:FindFirstChild(l_v185_0).WorldPosition;
            local v201 = v196.GetActiveCFrame();
            local v202 = CFrame.new(l_WorldPosition_7, l_Position_7);
            return (v196.Cutscenes.ZoomDisplay(v201, v202, l_v188_0 or 1, l_v189_0 or 9999999999999));
        end;
    end;
    v184.Cutscene = v193;
    v184.DelayPresses = 1;
    v193 = "So far, it's not looking all that tough...";
    v185 = "But if you help me finish it, you'll be in for a real challenge.";
    v186 = {
        Text = "Let's hustle. Here's what I need:", 
        EndCutscene = true
    };
    v187 = "Defeat 2 Spiders...";
    v188 = "Defeat 3 Vicious Bees...";
    v189 = "Collect 75 Snowflakes...";
    local v203 = "And obtain 50 Snowflakes and 2 Blueberries to add to the Snowbear!";
    v6(v180, 1, v181, v182, v183, v184, v193, v185, v186, v187, v188, v189, v203);
    v179.Say = v180;
    v178.Start = v179;
    v178.Ongoing = nil;
    v179 = {};
    v180 = {};
    v181 = "Good work catching all those [Snowflakes].";
    v182 = {
        Text = "Now we can wrap this up."
    };
    v184 = nil;
    v193 = nil;
    v185 = "Snowbear";
    v186 = nil;
    v187 = nil;
    local l_v185_1 = v185 --[[ copy: 11 -> 22 ]];
    local l_v186_1 = v186 --[[ copy: 12 -> 23 ]];
    local l_v187_1 = v187 --[[ copy: 13 -> 24 ]];
    do
        local l_v184_0, l_v193_0 = v184, v193;
        v183 = function() --[[ Line: 10 ]]
            -- upvalues: l_v185_1 (copy), l_v193_0 (ref), l_v184_0 (ref), l_v186_1 (copy), l_v187_1 (copy)
            local v209 = require(game.ReplicatedStorage.CameraTools);
            local v210 = game.Workspace.Toys[l_v185_1];
            if not l_v193_0 then
                l_v193_0 = "CameraTarget";
            end;
            local l_v210_FirstChild_0 = v210:FindFirstChild(l_v193_0);
            local l_Position_8 = l_v210_FirstChild_0.Position;
            if not l_v184_0 then
                l_v184_0 = "CameraPos";
            end;
            local l_WorldPosition_8 = l_v210_FirstChild_0:FindFirstChild(l_v184_0).WorldPosition;
            local v214 = v209.GetActiveCFrame();
            local v215 = CFrame.new(l_WorldPosition_8, l_Position_8);
            return (v209.Cutscenes.ZoomDisplay(v214, v215, l_v186_1 or 1, l_v187_1 or 9999999999999));
        end;
    end;
    v182.Cutscene = v183;
    v182.DelayPresses = 1;
    v182.Action = function() --[[ Line: 1007 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PandaBearXmas24B");
    end;
    v183 = "A few buttons here... a few sticks there... annnnd";
    v184 = {
        Text = "BAM! The Snowbear's ready for action.", 
        Action = function() --[[ Line: 1015 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PandaBearXmas24B");
        end
    };
    v193 = "Now you'll be able to summon a Snowbear in the Spider Field once every 90 minutes.";
    v185 = "You'll have 60 seconds to defeat it before it melts, so be prepared.";
    v186 = "They're as TOUGH as they are cold. You may even need some friends to back you up.";
    v187 = "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.";
    v188 = "They'll just keep growing, leveling up, and getting stronger.";
    v189 = "That makes them the perfect punching bags for putting your bees to the test.";
    v203 = "Oh, and they're also a great source of [Snowflakes]";
    local v216 = "The higher level your Snowbear, the more [Snowflakes] you'll get by defeating it.";
    local v217 = {
        Text = "Thanks for the help. Stay safe, keep getting stronger, and have a Happy Honeydays.", 
        EndCutscene = true
    };
    v6(v180, 1, v181, v182, v183, v184, v193, v185, v186, v187, v188, v189, v203, v216, v217);
    v179.Say = v180;
    v178.Finish = v179;
    v170:AddOverrideEvent(v178);
end;
v7.InitScienceBear = function(v218) --[[ Line: 1041 ]] --[[ Name: InitScienceBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v218:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Science BearXmas2024B"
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
                            "Science BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentScience BearXmas2024B", 
                Action = function(v219) --[[ Line: 1083 ]] --[[ Name: Action ]]
                    local v220 = require(game.ServerStorage.PlayerTools);
                    local v221 = v220.GetStats(v219);
                    if not v221 then
                        return;
                    else
                        v220.GivePresent(v219, "Science BearXmas2024B");
                        v220.Alert(v219, "\240\159\142\129 Science Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v222 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "PurplePotion", 
                                Amount = 1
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
                        local v223 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v225 in ipairs(v222) do
                            v225.Alert = true;
                            v225.Logged = true;
                            if v223.CanGive(v225, v221, v219) then
                                v223.Give(v225, v221, v219);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Oh, of course! Time to exchange our gifts.", 
                        "Let's see what you've brought me...", 
                        "Fascinating! It's a 3D Printer!", 
                        "Imagine all the useful tools I'll be able to make with this. Like, hmm...", 
                        "I'll come up with some. Anyways, now for your gift: The [Conical Flask] ornament!", 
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
    local v227 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 10
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "ScienceBearXmas24B", 
            DisplayName = "Science Bear's Beesmas Lights", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 8100100
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Bamboo Field", 
                    Amount = 4100100
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Pulsar", 
                    Amount = 410100, 
                    Desc = "Collect 410,100 Pollen with the Pulsar."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Happenings", 
                        "ChasedFireflies"
                    }, 
                    Amount = 61, 
                    Description = "Chase 61 Fireflies."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "FieldBoostStacks", 
                    Amount = 11, 
                    Description = "Apply 11 Stacks of Field Boosts."
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Micro-Converter", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Neonberry", 
                    Amount = 4
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 14142135
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Bitterberry", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glue", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v226) --[[ Line: 1254 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerAbilitiesManager).Add(v226, "Beesmas Lights");
            end, 
            Expiration = l_Value_0
        }
    };
    local v228 = {};
    local v229 = {};
    local v230 = "Oh, good thing you're here! I'll need your help.";
    local v231 = {
        Text = "I'm having some technical difficulties with the Beesmas Lights I recently strung up. They won't turn on."
    };
    local v232 = nil;
    local v233 = nil;
    local v234 = "Beesmas Lights Switch";
    local v235 = nil;
    local v236 = nil;
    local l_v234_0 = v234 --[[ copy: 11 -> 16 ]];
    local l_v235_0 = v235 --[[ copy: 12 -> 17 ]];
    local l_v236_0 = v236 --[[ copy: 13 -> 18 ]];
    local v240;
    do
        local l_v232_0, l_v233_0 = v232, v233;
        v240 = function() --[[ Line: 10 ]]
            -- upvalues: l_v234_0 (copy), l_v233_0 (ref), l_v232_0 (ref), l_v235_0 (copy), l_v236_0 (copy)
            local v243 = require(game.ReplicatedStorage.CameraTools);
            local v244 = game.Workspace.Toys[l_v234_0];
            if not l_v233_0 then
                l_v233_0 = "CameraTarget";
            end;
            local l_v244_FirstChild_0 = v244:FindFirstChild(l_v233_0);
            local l_Position_9 = l_v244_FirstChild_0.Position;
            if not l_v232_0 then
                l_v232_0 = "CameraPos";
            end;
            local l_WorldPosition_9 = l_v244_FirstChild_0:FindFirstChild(l_v232_0).WorldPosition;
            local v248 = v243.GetActiveCFrame();
            local v249 = CFrame.new(l_WorldPosition_9, l_Position_9);
            return (v243.Cutscenes.ZoomDisplay(v248, v249, l_v235_0 or 1, l_v236_0 or 9999999999999));
        end;
    end;
    v231.Cutscene = v240;
    v231.DelayPresses = 1;
    v240 = "I've investigated their circuitry and believe I've identified the problem.";
    v232 = "But in order to solve it, I'll need you and your bees to gather some resources.";
    v233 = "These lights are important! Beesmas decorations have been shown to increase the happiness";
    v234 = "And thus the work yield of bees in many peer-reviewed studies.";
    v235 = "Twinkling Beesmas Lights may inspire a sense of magic...";
    v236 = "But the psychological effects they have on us, inclding their capacity to reduce stress levels,";
    local v250 = "Aren't just magic - they're scientifically verifiable!";
    local v251 = {
        Text = "I've added everything needed to get the lights working to your Quest Menu.", 
        EndCutscene = true
    };
    v6(v229, 1, v230, v231, v240, v232, v233, v234, v235, v236, v250, v251);
    v228.Say = v229;
    v227.Start = v228;
    v227.Ongoing = nil;
    v228 = {};
    v229 = {};
    v230 = "Fantastic! With these, I believe I should be able to get the lights working.";
    v231 = {
        Text = "Just a moment ...(twist twist)...(click clack)..."
    };
    v232 = nil;
    v233 = nil;
    v234 = "Beesmas Lights Switch";
    v235 = nil;
    v236 = nil;
    local l_v234_1 = v234 --[[ copy: 11 -> 19 ]];
    local l_v235_1 = v235 --[[ copy: 12 -> 20 ]];
    local l_v236_1 = v236 --[[ copy: 13 -> 21 ]];
    do
        local l_v232_1, l_v233_1 = v232, v233;
        v240 = function() --[[ Line: 10 ]]
            -- upvalues: l_v234_1 (copy), l_v233_1 (ref), l_v232_1 (ref), l_v235_1 (copy), l_v236_1 (copy)
            local v257 = require(game.ReplicatedStorage.CameraTools);
            local v258 = game.Workspace.Toys[l_v234_1];
            if not l_v233_1 then
                l_v233_1 = "CameraTarget";
            end;
            local l_v258_FirstChild_0 = v258:FindFirstChild(l_v233_1);
            local l_Position_10 = l_v258_FirstChild_0.Position;
            if not l_v232_1 then
                l_v232_1 = "CameraPos";
            end;
            local l_WorldPosition_10 = l_v258_FirstChild_0:FindFirstChild(l_v232_1).WorldPosition;
            local v262 = v257.GetActiveCFrame();
            local v263 = CFrame.new(l_WorldPosition_10, l_Position_10);
            return (v257.Cutscenes.ZoomDisplay(v262, v263, l_v235_1 or 1, l_v236_1 or 9999999999999));
        end;
    end;
    v231.Cutscene = v240;
    v231.DelayPresses = 1;
    v231.Action = function() --[[ Line: 1298 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("ScienceBearXmas24B");
    end;
    v240 = {
        Text = "There they go!", 
        Action = function() --[[ Line: 1305 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("ScienceBearXmas24B");
        end
    };
    v232 = "With the Beesmas Lights working, they can occasionally spawn \240\159\140\159 Falling Beesmas Lights \240\159\140\159 as you gather!";
    v233 = "You can see where they're going to fall marked as glowing green disks.";
    v234 = "If you catch them, they'll convert pollen in your bag to honey, and give you a short x2 pollen boost!";
    v235 = {
        Text = "See, decorations aren't just for looks - they're great for productivity as well.", 
        EndCutscene = true
    };
    v236 = "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!";
    v250 = "Anyways, thank you for the help. Happy Honeydays!";
    v6(v229, 1, v230, v231, v240, v232, v233, v234, v235, v236, v250);
    v228.Say = v229;
    v227.Finish = v228;
    v218:AddOverrideEvent(v227);
end;
v7.InitPolarBear = function(v264) --[[ Line: 1328 ]] --[[ Name: InitPolarBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v264:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Polar BearXmas2024B"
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
                            "Polar BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPolar BearXmas2024B", 
                Action = function(v265) --[[ Line: 1369 ]] --[[ Name: Action ]]
                    local v266 = require(game.ServerStorage.PlayerTools);
                    local v267 = v266.GetStats(v265);
                    if not v267 then
                        return;
                    else
                        v266.GivePresent(v265, "Polar BearXmas2024B");
                        v266.Alert(v265, "\240\159\142\129 Polar Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v268 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Oil", 
                                Amount = 3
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
                        local v269 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v271 in ipairs(v268) do
                            v271.Alert = true;
                            v271.Logged = true;
                            if v269.CanGive(v271, v267, v265) then
                                v269.Give(v271, v267, v265);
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
                        "Niiiice! An air fryer! I've been wanting one of these for ages.", 
                        "This can crisp up stuff fast, and'll let me cut back on [Oil].", 
                        "Now for your gift! The [Cast Iron Skillet] Ornament!", 
                        "With this on the tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Pumpkin Patch", 
                        "And +3% Pollen from Colorless Bees! Works for their gathering and abilities!", 
                        "Well, good luck on the rest of your Bee Bear quests.", 
                        "Merry Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Polar Bear."
            }
        }
    });
    local v272 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 15
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "PolarBearXmas24B", 
            DisplayName = "Polar Bear's Beesmas Feast", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pumpkin Patch", 
                    Amount = 15000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Strawberry Field", 
                    Amount = 10000000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Satisfying", 
                    Amount = 3600
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SunflowerSeed", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Pineapple", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "GingerbreadBear", 
                    Amount = 10
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 75000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "AtomicTreat", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v273 = {};
    local v274 = {};
    local v275 = "I'm running behind on Beesmas big time.";
    local v276 = "And everyone's depending on me for the most important part of all: the feast!";
    local v277 = {
        Text = "As you can see, I haven't even started. I don't have all the ingredients."
    };
    local v278 = nil;
    local v279 = nil;
    local v280 = "Beesmas Feast";
    local v281 = nil;
    local v282 = nil;
    local l_v280_0 = v280 --[[ copy: 12 -> 22 ]];
    local l_v281_0 = v281 --[[ copy: 13 -> 23 ]];
    local l_v282_0 = v282 --[[ copy: 14 -> 24 ]];
    local v286;
    do
        local l_v278_0, l_v279_0 = v278, v279;
        v286 = function() --[[ Line: 10 ]]
            -- upvalues: l_v280_0 (copy), l_v279_0 (ref), l_v278_0 (ref), l_v281_0 (copy), l_v282_0 (copy)
            local v289 = require(game.ReplicatedStorage.CameraTools);
            local v290 = game.Workspace.Toys[l_v280_0];
            if not l_v279_0 then
                l_v279_0 = "CameraTarget";
            end;
            local l_v290_FirstChild_0 = v290:FindFirstChild(l_v279_0);
            local l_Position_11 = l_v290_FirstChild_0.Position;
            if not l_v278_0 then
                l_v278_0 = "CameraPos";
            end;
            local l_WorldPosition_11 = l_v290_FirstChild_0:FindFirstChild(l_v278_0).WorldPosition;
            local v294 = v289.GetActiveCFrame();
            local v295 = CFrame.new(l_WorldPosition_11, l_Position_11);
            return (v289.Cutscenes.ZoomDisplay(v294, v295, l_v281_0 or 1, l_v282_0 or 9999999999999));
        end;
    end;
    v277.Cutscene = v286;
    v277.DelayPresses = 1;
    v286 = "It's supposed to be the most special meal of the year!";
    v278 = "If I don't whip up something delicious, I'll never be able to live it down.";
    v279 = "With your help, I think we'll still be down for a delicious dinner.";
    v280 = {
        Text = "While I prepare the hors d'oeuvres, you collect ingredients for the main course.", 
        EndCutscene = true
    };
    v281 = "I'll add everything I need to your Quest Menu. Good luck!";
    v6(v274, 1, v275, v276, v277, v286, v278, v279, v280, v281);
    v273.Say = v274;
    v272.Start = v273;
    v272.Ongoing = nil;
    v273 = {};
    v274 = {};
    v275 = "Oh, finally! My hors d'oeuvres have been done for ages. Now, for the main event...";
    v276 = {
        Text = "...(chop)...(chop)..."
    };
    v286 = nil;
    v278 = nil;
    v279 = "Beesmas Feast";
    v280 = nil;
    v281 = nil;
    local l_v279_1 = v279 --[[ copy: 11 -> 25 ]];
    local l_v280_1 = v280 --[[ copy: 12 -> 26 ]];
    local l_v281_1 = v281 --[[ copy: 13 -> 27 ]];
    do
        local l_v286_0, l_v278_1 = v286, v278;
        v277 = function() --[[ Line: 10 ]]
            -- upvalues: l_v279_1 (copy), l_v278_1 (ref), l_v286_0 (ref), l_v280_1 (copy), l_v281_1 (copy)
            local v301 = require(game.ReplicatedStorage.CameraTools);
            local v302 = game.Workspace.Toys[l_v279_1];
            if not l_v278_1 then
                l_v278_1 = "CameraTarget";
            end;
            local l_v302_FirstChild_0 = v302:FindFirstChild(l_v278_1);
            local l_Position_12 = l_v302_FirstChild_0.Position;
            if not l_v286_0 then
                l_v286_0 = "CameraPos";
            end;
            local l_WorldPosition_12 = l_v302_FirstChild_0:FindFirstChild(l_v286_0).WorldPosition;
            local v306 = v301.GetActiveCFrame();
            local v307 = CFrame.new(l_WorldPosition_12, l_Position_12);
            return (v301.Cutscenes.ZoomDisplay(v306, v307, l_v280_1 or 1, l_v281_1 or 9999999999999));
        end;
    end;
    v276.Cutscene = v277;
    v276.DelayPresses = 1;
    v276.Action = function() --[[ Line: 1578 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PolarBearXmas24B");
    end;
    v277 = "...(sizzle)...";
    v286 = "Hmm, needs a little honey...";
    v278 = "...(dash dash)...";
    v279 = "...(stir)...";
    v280 = "No! Too much honey!";
    v281 = "...(splash splash)...";
    v282 = "...(chop)...";
    local v308 = "You can't rush culinary perfection.";
    local v309 = "...(stir)...";
    local v310 = "...(stir stir)...";
    local v311 = "...(chop)...(stir)...";
    local v312 = {
        Text = "(ding!) All done!", 
        Action = function() --[[ Line: 1595 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PolarBearXmas24B");
        end
    };
    local v313 = "A big ol' turkey and treat dinner made special for the Honeydays.";
    local v314 = "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v6(v274, 1, v275, v276, v277, v286, v278, v279, v280, v281, v282, v308, v309, v310, v311, v312, v313, v314);
    v275 = "It will grant Bond to ALL your bees, and make them very happy!";
    v276 = "In addition, it'll give you a variety of treats, including [Bitterberries]!";
    v277 = "If you want larger servings, you'll need more Polar Power from completing my quests.";
    v286 = "The more Polar Power you have, the better your rewards from Beesmas Feast will be!";
    v278 = {
        Text = "Thanks for saving the day!", 
        EndCutscene = true
    };
    v279 = "And a special thanks for humoring my eccentric cousin Bee Bear. Merry Beesmas!";
    v6(v274, 17, v275, v276, v277, v286, v278, v279);
    v273.Say = v274;
    v272.Finish = v273;
    v264:AddOverrideEvent(v272);
end;
v7.InitBuckoBee = function(v315) --[[ Line: 1620 ]] --[[ Name: InitBuckoBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v315:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gifted Bucko BeeXmas2024B"
                }
            }
        }, 
        Start = {
            Say = {
                "Looks chilly out there!"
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
                            "Gifted Bucko BeeXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Bucko BeeXmas2024B", 
                Action = function(v316) --[[ Line: 1659 ]] --[[ Name: Action ]]
                    local v317 = require(game.ServerStorage.PlayerTools);
                    local v318 = v317.GetStats(v316);
                    if not v318 then
                        return;
                    else
                        v317.GivePresent(v316, "Gifted Bucko BeeXmas2024B");
                        v317.Alert(v316, "\240\159\142\129 Gifted Bucko Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v319 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 50
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "BlueExtract", 
                                Amount = 5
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
                        local v320 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v322 in ipairs(v319) do
                            v322.Alert = true;
                            v322.Logged = true;
                            if v320.CanGive(v322, v318, v316) then
                                v320.Give(v322, v318, v316);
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
                        "What's this? Oooh, it's a jigsaw puzzle!", 
                        "Looks like it's supposed to be a picture of the ocean against a blue sky.", 
                        "Man, that's a lot of blue... might be tricky. I'll try my best!", 
                        "Thanks! And now some gifts for you, including the [Snowman Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Blue Flower Field and Pine Tree Forest", 
                        "and +15% Pollen from Bubbles!", 
                        "Hope that helps! Merry blue Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v323 = {
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "BuckoBeeTranslated"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "BuckoXmas24B", 
            DisplayName = "Bucko Bee's Snow Machine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 1000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bubble Wand", 
                    Amount = 50000000, 
                    Desc = "Collect 50,000,000 Pollen with the Bubble Wand."
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Cactus Field", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Comforting", 
                    Amount = 10800
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Refreshing", 
                    Amount = 10800
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Micro-Converter", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "CloudVial", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SmoothDice", 
                    Amount = 5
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
                    Amount = 2500000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlueExtract", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "PurplePotion", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Silver", 
                    Amount = 1
                }, 
                {
                    Category = "Beequip", 
                    Type = "Snowglobe", 
                    Amount = 1, 
                    Quality = {
                        0.25, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 50
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v324 = {};
    local v325 = {};
    local v326 = "Beesmas in the summer has been a real blessing for us Blue Bees.";
    local v327 = "We can't stand the heat or humidity. So we're thrilled about this change of pace.";
    local v328 = {
        Text = "But things can always get cooler! That's why we're working on this."
    };
    local v329 = nil;
    local v330 = nil;
    local v331 = "Snow Machine";
    local v332 = nil;
    local v333 = nil;
    local l_v331_0 = v331 --[[ copy: 12 -> 15 ]];
    local l_v332_0 = v332 --[[ copy: 13 -> 16 ]];
    local v336;
    do
        local l_v329_0, l_v330_0 = v329, v330;
        v336 = function() --[[ Line: 10 ]]
            -- upvalues: l_v331_0 (copy), l_v330_0 (ref), l_v329_0 (ref), l_v332_0 (copy), v333 (copy)
            local v339 = require(game.ReplicatedStorage.CameraTools);
            local v340 = game.Workspace.Toys[l_v331_0];
            if not l_v330_0 then
                l_v330_0 = "CameraTarget";
            end;
            local l_v340_FirstChild_0 = v340:FindFirstChild(l_v330_0);
            local l_Position_13 = l_v340_FirstChild_0.Position;
            if not l_v329_0 then
                l_v329_0 = "CameraPos";
            end;
            local l_WorldPosition_13 = l_v340_FirstChild_0:FindFirstChild(l_v329_0).WorldPosition;
            local v344 = v339.GetActiveCFrame();
            local v345 = CFrame.new(l_WorldPosition_13, l_Position_13);
            return (v339.Cutscenes.ZoomDisplay(v344, v345, l_v332_0 or 1, v333 or 9999999999999));
        end;
    end;
    v328.Cutscene = v336;
    v328.DelayPresses = 1;
    v336 = "It's a Snow Machine that'll let us summon Snow Storms on command!";
    v329 = "Unfortunately, construction is still under way.";
    v330 = "If you and your swarm pitch in, we should have it operational in no time.";
    v331 = {
        Text = "Let's hustle blue team!", 
        EndCutscene = true
    };
    v6(v325, 1, v326, v327, v328, v336, v329, v330, v331);
    v324.Say = v325;
    v323.Start = v324;
    v323.Ongoing = nil;
    v324 = {};
    v325 = {};
    v326 = "That's everything we need to fix this Snow Machine right up!";
    v327 = {
        Text = "Just a few more adjustments and..."
    };
    v336 = nil;
    v329 = nil;
    v330 = "Snow Machine";
    v331 = nil;
    v332 = nil;
    local l_v330_1 = v330 --[[ copy: 11 -> 17 ]];
    local l_v331_1 = v331 --[[ copy: 12 -> 18 ]];
    do
        local l_v336_0, l_v329_1 = v336, v329;
        v328 = function() --[[ Line: 10 ]]
            -- upvalues: l_v330_1 (copy), l_v329_1 (ref), l_v336_0 (ref), l_v331_1 (copy), v332 (copy)
            local v350 = require(game.ReplicatedStorage.CameraTools);
            local v351 = game.Workspace.Toys[l_v330_1];
            if not l_v329_1 then
                l_v329_1 = "CameraTarget";
            end;
            local l_v351_FirstChild_0 = v351:FindFirstChild(l_v329_1);
            local l_Position_14 = l_v351_FirstChild_0.Position;
            if not l_v336_0 then
                l_v336_0 = "CameraPos";
            end;
            local l_WorldPosition_14 = l_v351_FirstChild_0:FindFirstChild(l_v336_0).WorldPosition;
            local v355 = v350.GetActiveCFrame();
            local v356 = CFrame.new(l_WorldPosition_14, l_Position_14);
            return (v350.Cutscenes.ZoomDisplay(v355, v356, l_v331_1 or 1, v332 or 9999999999999));
        end;
    end;
    v327.Cutscene = v328;
    v327.DelayPresses = 1;
    v327.Action = function() --[[ Line: 1954 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BuckoXmas24B");
    end;
    v328 = {
        Text = "It's online! Now that's cool.", 
        Action = function() --[[ Line: 1960 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BuckoXmas24B");
        end
    };
    v336 = "Using the Snow Machine, you'll be able to summon Snow Storms on command every 2 hours.";
    v329 = "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.";
    v330 = {
        Text = "We here at the Blue HQ can't thank you enough.", 
        EndCutscene = true
    };
    v331 = "Now it's time to enjoy our Blue Beesmas!";
    v6(v325, 1, v326, v327, v328, v336, v329, v330, v331);
    v324.Say = v325;
    v323.Finish = v324;
    v315:AddOverrideEvent(v323);
end;
v7.InitOnett = function(v357) --[[ Line: 2007 ]] --[[ Name: InitOnett ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local function _() --[[ Line: 2013 ]] --[[ Name: getOnettHoneydayDialogue ]]
        return {
            "Hello! It's me, the developer of Bee Swarm Simulator.", 
            "Here to wish you a very Happy Honeydays! (That's holidays in Bee Swarm speak)", 
            "This wraps up the game's 7th year of existing. Crazy, right?", 
            "The honeymaking just doesn't stop.\nThis community is insatiable.", 
            "People must REALLY love bees.\nOr maybe, this game is just TOO sticky...", 
            "Speaking of. Like my costume? Can you tell what I'm supposed to be?", 
            "I'm a festive fruitcake. A dense, sweet treat that nobody ever asks for, but that keeps showing up.", 
            "Anyways, thank you for playing my game during this special time of year!", 
            "As a show of gratitude, I'd like to give you a few gifts:", 
            "A [Present] you can exchange with an NPC of your choice for a helpful Ornament,", 
            "A [Star Jelly] which can transform a bee into a random powerful \"Gifted\" Bee,", 
            "Some other smaller, less important stuff...", 
            "And the [\240\159\142\129 Honeyday Event Buff]! Which grants x2 Pollen and Convert Rate for 48 hours.", 
            "Talk to Bee Bear to get the Beesmas festivities started. Lots of cool stuff to earn.", 
            "Thanks again for your support and continued appreciation for this game! Merry Beesmas!"
        };
    end;
    v357:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "OnettXmas2024B"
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
                            "OnettXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentOnettXmas2024B", 
                Action = function(v359) --[[ Line: 2207 ]] --[[ Name: Action ]]
                    local v360 = require(game.ServerStorage.PlayerTools);
                    local v361 = v360.GetStats(v359);
                    if not v361 then
                        return;
                    else
                        v360.GivePresent(v359, "OnettXmas2024B");
                        v360.Alert(v359, "\240\159\142\129 Onett has given you some gifts! \240\159\142\129", "Festive");
                        local v362 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "MagicBean", 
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
                        local v363 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v365 in ipairs(v362) do
                            v365.Alert = true;
                            v365.Logged = true;
                            if v363.CanGive(v365, v361, v359) then
                                v363.Give(v365, v361, v359);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A [Present] for me? I'll try to act surprised!", 
                        "Oh boy, here I go opening it...", 
                        "...(krumple krumple)...", 
                        "Nice! It's the bottle of sublingual melatonin tablets that I totally didn't order for myself!", 
                        "You know, in some parts of the world this stuff is difficult to get. RX, even.", 
                        "Crazy, right? Cause I can't sleep without it.", 
                        "Anyways, thanks! And here's my gift to you:", 
                        "Bringing Beesmas back this December when I said I wouldn't, and actually having the holiday-themed update overlap with Christmas.", 
                        "...", 
                        "Just kidding! It's the [Candy Cane Reindeer Ornament]!", 
                        "With this on the Beesmas tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity on the Mountain Top Field", 
                        "and +20% Pollen from Tools!", 
                        "Hope your Honeydays are full of fun and quality time with those you love. Merry Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v366 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 30
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "OnettXmas24B", 
            DisplayName = "Onett's Yard Art on The Lid", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Mountain Top Field", 
                    Amount = 250000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Hub Field", 
                    Amount = 25000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Porcelain Dipper", 
                    Amount = 50000000, 
                    Desc = "Collect 50,000,000 Pollen with the Porcelain Dipper."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Inspire BuffStacks", 
                    Amount = 100, 
                    Description = "Collect 100 Stacks of Inspire."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Baby Love", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Whirligig", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "StarJelly", 
                    Amount = 5
                }, 
                {
                    Type = "Catch Falling Beesmas Lights", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Mountain Top Field", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Giant Ant", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "King Beetle", 
                    Amount = 2
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "FestivePlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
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
                    Type = "RoboPass", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v367 = {};
    local v368 = {};
    local v369 = "Growing up, I used to love this time of year.";
    local v370 = "As an adult, I dunno. My feelings for it are, uh... complicated.";
    local v371 = "But I still find the Honeyday spirit inspiring.";
    local v372 = {
        Text = "At least inspiring enough to make stuff like this. It's a nativity scene!"
    };
    local v373 = nil;
    local v374 = nil;
    local v375 = "Onett's Lid Art";
    local v376 = nil;
    local v377 = nil;
    local l_v375_0 = v375 --[[ copy: 14 -> 20 ]];
    local l_v376_0 = v376 --[[ copy: 15 -> 21 ]];
    local l_v377_0 = v377 --[[ copy: 16 -> 22 ]];
    local v381;
    do
        local l_v373_0, l_v374_0 = v373, v374;
        v381 = function() --[[ Line: 10 ]]
            -- upvalues: l_v375_0 (copy), l_v374_0 (ref), l_v373_0 (ref), l_v376_0 (copy), l_v377_0 (copy)
            local v384 = require(game.ReplicatedStorage.CameraTools);
            local v385 = game.Workspace.Toys[l_v375_0];
            if not l_v374_0 then
                l_v374_0 = "CameraTarget";
            end;
            local l_v385_FirstChild_0 = v385:FindFirstChild(l_v374_0);
            local l_Position_15 = l_v385_FirstChild_0.Position;
            if not l_v373_0 then
                l_v373_0 = "CameraPos";
            end;
            local l_WorldPosition_15 = l_v385_FirstChild_0:FindFirstChild(l_v373_0).WorldPosition;
            local v389 = v384.GetActiveCFrame();
            local v390 = CFrame.new(l_WorldPosition_15, l_Position_15);
            return (v384.Cutscenes.ZoomDisplay(v389, v390, l_v376_0 or 1, l_v377_0 or 9999999999999));
        end;
    end;
    v372.Cutscene = v381;
    v372.DelayPresses = 1;
    v381 = "You know, the famous scene of a very special baby being born in a manger.";
    v373 = "The kind of thing you'd put up on your front yard to show your neighbors how festive you are.";
    v374 = "But, I'm having trouble finishing it... can't get myself to draw that baby...";
    v375 = "I'm just not feeling it...";
    v376 = {
        Text = "I'll need your help to get me over this productive block.", 
        EndCutscene = true
    };
    v377 = "This quest might seem a bit random, but trust me. There's a reason for it all.";
    local v391 = "All part of the artistic process. At least, I hope so.";
    v6(v368, 1, v369, v370, v371, v372, v381, v373, v374, v375, v376, v377, v391);
    v367.Say = v368;
    v366.Start = v367;
    v366.Ongoing = nil;
    v367 = {};
    v368 = {};
    v369 = "Hmm, you're absolutely right...";
    v370 = "Just because I'm an adult, doesn't mean Beesmas has to lose it's magic!";
    v371 = {
        Text = "The joy of Beesmas can be reborn again and again..."
    };
    v381 = "CameraPosBaby";
    v373 = "CameraTargetBaby";
    v374 = "Onett's Lid Art";
    v375 = nil;
    v376 = nil;
    local l_v374_1 = v374 --[[ copy: 13 -> 23 ]];
    local l_v375_1 = v375 --[[ copy: 14 -> 24 ]];
    local l_v376_1 = v376 --[[ copy: 15 -> 25 ]];
    do
        local l_v381_0, l_v373_1 = v381, v373;
        v372 = function() --[[ Line: 10 ]]
            -- upvalues: l_v374_1 (copy), l_v373_1 (ref), l_v381_0 (ref), l_v375_1 (copy), l_v376_1 (copy)
            local v397 = require(game.ReplicatedStorage.CameraTools);
            local v398 = game.Workspace.Toys[l_v374_1];
            if not l_v373_1 then
                l_v373_1 = "CameraTarget";
            end;
            local l_v398_FirstChild_0 = v398:FindFirstChild(l_v373_1);
            local l_Position_16 = l_v398_FirstChild_0.Position;
            if not l_v381_0 then
                l_v381_0 = "CameraPos";
            end;
            local l_WorldPosition_16 = l_v398_FirstChild_0:FindFirstChild(l_v381_0).WorldPosition;
            local v402 = v397.GetActiveCFrame();
            local v403 = CFrame.new(l_WorldPosition_16, l_Position_16);
            return (v397.Cutscenes.ZoomDisplay(v402, v403, l_v375_1 or 1, l_v376_1 or 9999999999999));
        end;
    end;
    v371.Cutscene = v372;
    v371.DelayPresses = 1;
    v371.Action = function() --[[ Line: 2453 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("OnettXmas24B");
    end;
    v372 = {
        Text = "Just like the sacred Baby Bee! It never truly leave us, or something like that.", 
        Action = function() --[[ Line: 2459 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("OnettXmas24B");
        end
    };
    v381 = "Anyways, now that this yard art is done, you can gander at it once every 8 hours.";
    v373 = "When you do, it'll summon 3 temporary bees to join your swarm for 30 minutes.";
    v374 = "It'll also give you a variety of random gifts. Hopefully to make up for all the time you spent on this quest.";
    v375 = "And best of all, it'll summon a \240\159\140\159 Guiding Star \240\159\140\159 in a random field for you and your friends to use!";
    v376 = "Guiding Stars boost pollen, convert rate, and capacity for all players in the field.";
    v377 = "They usually go to fields you've collected the least in, so they're a great way to catch up on your badges.";
    v391 = {
        Text = "Hope this helps you throughout this entire Beesmas!", 
        EndCutscene = true
    };
    local v404 = "Thanks for helping me get over my creative block. And for playing the game!";
    local v405 = "Happy Honeymaking!";
    v6(v368, 1, v369, v370, v371, v372, v381, v373, v374, v375, v376, v377, v391, v404, v405);
    v367.Say = v368;
    v366.Finish = v367;
    v357:AddOverrideEvent(v366);
end;
v7.InitRileyBee = function(v406) --[[ Line: 2489 ]] --[[ Name: InitRileyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v406:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gifted Riley BeeXmas2024B"
                }
            }
        }, 
        Start = {
            Say = {
                "I should have built a roof like Bucko Bee..."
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
                            "Gifted Riley BeeXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Riley BeeXmas2024B", 
                Action = function(v407) --[[ Line: 2530 ]] --[[ Name: Action ]]
                    local v408 = require(game.ServerStorage.PlayerTools);
                    local v409 = v408.GetStats(v407);
                    if not v409 then
                        return;
                    else
                        v408.GivePresent(v407, "Gifted Riley BeeXmas2024B");
                        v408.Alert(v407, "\240\159\142\129 Gifted Riley Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v410 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RedExtract", 
                                Amount = 5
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
                        local v411 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v413 in ipairs(v410) do
                            v413.Alert = true;
                            v413.Logged = true;
                            if v411.CanGive(v413, v409, v407) then
                                v411.Give(v413, v409, v407);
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
                        "Alright! Some rechargeable wing warmers!!!", 
                        "Between these and the candles, I MIGHT be able to make it through this stupid, cold, long winter.", 
                        "Just barely. Thank you!!", 
                        "Now here's your gift: the [Electric Candle Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Rose Field and Mushroom Field", 
                        "and +15% Pollen from Flames!", 
                        "Merry Beesmas! Now if you'll excuse me, I'm gonna go warm up my flappers."
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v414 = {
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "RileyBeeTranslated"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "RileyXmas24B", 
            DisplayName = "Riley Bee's Honeyday Candles", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 1000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Rose Field", 
                    Amount = 300000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Cactus Field", 
                    Amount = 200000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Scythe", 
                    Amount = 50000000, 
                    Desc = "Collect 50,000,000 Pollen with the Scythe."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Red Boost", 
                    Amount = 500
                }, 
                {
                    Type = "Spawn Flames", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SoftWax", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Items", 
                    Item = "HardWax", 
                    Amount = 10
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Fire Ant", 
                    Amount = 10
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Rose Field", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2500000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedExtract", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "CausticWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Electric Candle", 
                    Amount = 1, 
                    Quality = {
                        0.25, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v415 = {};
    local v416 = {};
    local v417 = "This is the worst Beesmas ever!";
    local v418 = "It's so cold the Fire Bees can't even ignite the flowers.";
    local v419 = "Demon Bee is threatening to return to the underworld.";
    local v420 = "And Spicy Bee's engine is freezing up!";
    local v421 = "The Blue Bees are trying to make it even WORSE with their Snow Machine!";
    local v422 = "But there's still hope... if we can ignite the Honeyday Candles.";
    local v423 = {
        Text = "They'll provide enough heat to get Red HQ operational again."
    };
    local v424 = nil;
    local v425 = nil;
    local v426 = "Honeyday Candles";
    local v427 = nil;
    local v428 = nil;
    local v429;
    do
        local l_v424_0, l_v425_0 = v424, v425;
        v429 = function() --[[ Line: 10 ]]
            -- upvalues: v426 (copy), l_v425_0 (ref), l_v424_0 (ref), v427 (copy), v428 (copy)
            local v432 = require(game.ReplicatedStorage.CameraTools);
            local v433 = game.Workspace.Toys[v426];
            if not l_v425_0 then
                l_v425_0 = "CameraTarget";
            end;
            local l_v433_FirstChild_0 = v433:FindFirstChild(l_v425_0);
            local l_Position_17 = l_v433_FirstChild_0.Position;
            if not l_v424_0 then
                l_v424_0 = "CameraPos";
            end;
            local l_WorldPosition_17 = l_v433_FirstChild_0:FindFirstChild(l_v424_0).WorldPosition;
            local v437 = v432.GetActiveCFrame();
            local v438 = CFrame.new(l_WorldPosition_17, l_Position_17);
            return (v432.Cutscenes.ZoomDisplay(v437, v438, v427 or 1, v428 or 9999999999999));
        end;
    end;
    v423.Cutscene = v429;
    v423.DelayPresses = 1;
    v429 = "But we'll need your help!";
    v424 = {
        Text = "Hurry up, before we all freeze to death!", 
        EndCutscene = true
    };
    v6(v416, 1, v417, v418, v419, v420, v421, v422, v423, v429, v424);
    v415.Say = v416;
    v414.Start = v415;
    v414.Ongoing = nil;
    v415 = {};
    v416 = {};
    v417 = "Go go go! Light em up!";
    v418 = {
        Text = "Everyone look! The beekeeper's lighting the candles!"
    };
    v420 = nil;
    v421 = nil;
    v422 = "Honeyday Candles";
    v423 = nil;
    v429 = nil;
    local l_v422_0 = v422 --[[ copy: 11 -> 19 ]];
    local l_v423_0 = v423 --[[ copy: 12 -> 20 ]];
    local l_v429_0 = v429 --[[ copy: 13 -> 21 ]];
    do
        local l_v420_0, l_v421_0 = v420, v421;
        v419 = function() --[[ Line: 10 ]]
            -- upvalues: l_v422_0 (copy), l_v421_0 (ref), l_v420_0 (ref), l_v423_0 (copy), l_v429_0 (copy)
            local v444 = require(game.ReplicatedStorage.CameraTools);
            local v445 = game.Workspace.Toys[l_v422_0];
            if not l_v421_0 then
                l_v421_0 = "CameraTarget";
            end;
            local l_v445_FirstChild_0 = v445:FindFirstChild(l_v421_0);
            local l_Position_18 = l_v445_FirstChild_0.Position;
            if not l_v420_0 then
                l_v420_0 = "CameraPos";
            end;
            local l_WorldPosition_18 = l_v445_FirstChild_0:FindFirstChild(l_v420_0).WorldPosition;
            local v449 = v444.GetActiveCFrame();
            local v450 = CFrame.new(l_WorldPosition_18, l_Position_18);
            return (v444.Cutscenes.ZoomDisplay(v449, v450, l_v423_0 or 1, l_v429_0 or 9999999999999));
        end;
    end;
    v418.Cutscene = v419;
    v418.DelayPresses = 1;
    v418.Action = function() --[[ Line: 2856 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RileyXmas24B");
    end;
    v419 = {
        Text = "Yaaaaaaaaaaay! We won't freeze to death!", 
        Action = function() --[[ Line: 2862 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RileyXmas24B");
        end
    };
    v420 = "With the Honeyday Candles lit, the Red Bees are back in action!";
    v421 = "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...";
    v422 = "And it'll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!";
    v423 = {
        Text = "Thank you so much! Now I can finally start enjoying Beesmas!", 
        EndCutscene = true
    };
    v429 = "And I hope you can as well! Have fun out there!";
    v424 = "Just don't you dare help Bucko Bee with that Snow Machine, got it?";
    v6(v416, 1, v417, v418, v419, v420, v421, v422, v423, v429, v424);
    v415.Say = v416;
    v414.Finish = v415;
    v406:AddOverrideEvent(v414);
end;
v7.InitDapperBear = function(v451) --[[ Line: 2916 ]] --[[ Name: InitDapperBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v451:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Dapper BearXmas2024B"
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
                            "Dapper BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentDapper BearXmas2024B", 
                Action = function(v452) --[[ Line: 2953 ]] --[[ Name: Action ]]
                    local v453 = require(game.ServerStorage.PlayerTools);
                    local v454 = v453.GetStats(v452);
                    if not v454 then
                        return;
                    else
                        v453.GivePresent(v452, "Dapper BearXmas2024B");
                        v453.Alert(v452, "\240\159\142\129 Dapper Bear has given you some gifts! \240\159\142\129", "Festive");
                        local l_Name_0 = require(game.ReplicatedStorage.NectarTypes).GetRandomType().Name;
                        local v456 = {
                            {
                                Category = "Eggs", 
                                Type = "TicketPlanter", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = l_Name_0 .. "Vial", 
                                Amount = 1, 
                                IgnoreCap = true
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
                        local v457 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v459 in ipairs(v456) do
                            v459.Alert = true;
                            v459.Logged = true;
                            if v457.CanGive(v459, v454, v452) then
                                v457.Give(v459, v454, v452);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Somehow I knew you'd get something for me this year.", 
                        "We're on the same page. I've been thinking about you too.", 
                        "I'll go ahead and open my gift now.", 
                        "...(krumple krumple)...", 
                        "Ah, cool! An incense stand. I've been wanting to spruce up the aromatics of my shop.", 
                        "The sweet, woody notes of incense might be a perfect fit. Thank you!", 
                        "Now, I just so happened to get you something fragrant as well:  the [Potpourri Ornament].", 
                        "It's filled with flowers and leaves I grew in my Planters. Smells like Beesmas!", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Dandelion Field", 
                        "And +5% Nectar.", 
                        "Hope you like it. Happy Honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v460 = {
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "MetDapper"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "DapperBearXmas24B", 
            DisplayName = "Dapper Bear's Samovar", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Nectar", 
                    Amount = 43200
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Refreshing", 
                    Amount = 14400
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Pineapple Patch", 
                    Amount = 25, 
                    DisplayAsFrom = "Planters in the Pineapple Patch"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Pine Tree Forest", 
                    Amount = 25, 
                    DisplayAsFrom = "Planters in the Pine Tree Forest"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Plastic Planter", 
                    Amount = 25, 
                    DisplayAsFrom = "Plastic Planters"
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Dapper Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Lyrate Leaf", 
                            "Elliptic Leaf", 
                            "Cunate Leaf", 
                            "Lanceolate Leaf", 
                            "Cordate Leaf", 
                            "Hastate Leaf", 
                            "Rhomboid Leaf", 
                            "Spatulate Leaf"
                        }, 
                        Amount = 5
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 200000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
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
                    Type = "SwirledWax", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v461 = {};
    local v462 = {};
    local v463 = "It sure is cold this time of year. Just look at you - face flushed, red cheeks.";
    local v464 = "Lucky for me, I've got this snazzy coat. As well insulated as it is stylish.";
    local v465 = "And I keep the temperature nice and cozy in my shop no matter what.";
    local v466 = "But your bees must be freezing out there in the fields.";
    local v467 = {
        Text = "Bet you'd like some nice warm Nectar, huh?"
    };
    local v468 = "CamDialoguePos";
    local v469 = nil;
    local v470 = "Samovar";
    local v471 = nil;
    local v472 = nil;
    local l_v470_0 = v470 --[[ copy: 14 -> 18 ]];
    local l_v471_0 = v471 --[[ copy: 15 -> 19 ]];
    local l_v472_0 = v472 --[[ copy: 16 -> 20 ]];
    local v476;
    do
        local l_v468_0, l_v469_0 = v468, v469;
        v476 = function() --[[ Line: 10 ]]
            -- upvalues: l_v470_0 (copy), l_v469_0 (ref), l_v468_0 (ref), l_v471_0 (copy), l_v472_0 (copy)
            local v479 = require(game.ReplicatedStorage.CameraTools);
            local v480 = game.Workspace.Toys[l_v470_0];
            if not l_v469_0 then
                l_v469_0 = "CameraTarget";
            end;
            local l_v480_FirstChild_0 = v480:FindFirstChild(l_v469_0);
            local l_Position_19 = l_v480_FirstChild_0.Position;
            if not l_v468_0 then
                l_v468_0 = "CameraPos";
            end;
            local l_WorldPosition_19 = l_v480_FirstChild_0:FindFirstChild(l_v468_0).WorldPosition;
            local v484 = v479.GetActiveCFrame();
            local v485 = CFrame.new(l_WorldPosition_19, l_Position_19);
            return (v479.Cutscenes.ZoomDisplay(v484, v485, l_v471_0 or 1, l_v472_0 or 9999999999999));
        end;
    end;
    v467.Cutscene = v476;
    v467.DelayPresses = 1;
    v476 = "Well, if you help me polish up my Samovar, there'll be plenty to go around.";
    v468 = "A Samovar is a traditional device originating from Russia usually used for tea.";
    v469 = "But I like to use it for warming Nectar, and to reconstitute dried [Honeysuckles].";
    v470 = {
        Text = "Help me complete this quest, and I'll let you use it free of charge.", 
        EndCutscene = true
    };
    v471 = "Well, apart from the leaf Stickers I'll need you to get. Those will be your fee, heh.";
    v6(v462, 1, v463, v464, v465, v466, v467, v476, v468, v469, v470, v471);
    v461.Say = v462;
    v460.Start = v461;
    v460.Ongoing = nil;
    v461 = {};
    v462 = {};
    v463 = "That was quicker than I expected! You must be thirsty.";
    v464 = {
        Text = "Well, let's go ahead and polish the Samovar right up."
    };
    v466 = "CamDialoguePos";
    v467 = nil;
    v476 = "Samovar";
    v468 = nil;
    v469 = nil;
    local l_v476_0 = v476 --[[ copy: 11 -> 21 ]];
    local l_v468_1 = v468 --[[ copy: 12 -> 22 ]];
    local l_v469_1 = v469 --[[ copy: 13 -> 23 ]];
    do
        local l_v466_0, l_v467_0 = v466, v467;
        v465 = function() --[[ Line: 10 ]]
            -- upvalues: l_v476_0 (copy), l_v467_0 (ref), l_v466_0 (ref), l_v468_1 (copy), l_v469_1 (copy)
            local v491 = require(game.ReplicatedStorage.CameraTools);
            local v492 = game.Workspace.Toys[l_v476_0];
            if not l_v467_0 then
                l_v467_0 = "CameraTarget";
            end;
            local l_v492_FirstChild_0 = v492:FindFirstChild(l_v467_0);
            local l_Position_20 = l_v492_FirstChild_0.Position;
            if not l_v466_0 then
                l_v466_0 = "CameraPos";
            end;
            local l_WorldPosition_20 = l_v492_FirstChild_0:FindFirstChild(l_v466_0).WorldPosition;
            local v496 = v491.GetActiveCFrame();
            local v497 = CFrame.new(l_WorldPosition_20, l_Position_20);
            return (v491.Cutscenes.ZoomDisplay(v496, v497, l_v468_1 or 1, l_v469_1 or 9999999999999));
        end;
    end;
    v464.Cutscene = v465;
    v464.DelayPresses = 1;
    v464.Action = function() --[[ Line: 3267 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("DapperBearXmas24B", "CamDialoguePos");
    end;
    v465 = "...(scrub scrub)...";
    v466 = {
        Text = "Mmhmm, shiny! A Diamond Bee in the rough.", 
        Action = function() --[[ Line: 3274 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("DapperBearXmas24B", "CamDialoguePos");
        end
    };
    v467 = "As pretty as the day I thrifted it.";
    v476 = "Now that it's ready, you can use the Samovar once every 6 hours for some Nectar, [Honeysuckles], and other rewards";
    v468 = "The Nectar you get will always be a random type, and starts at 1 hour.";
    v469 = "Each time you use it, the amount of Nectar goes up by 5 minutes (up to 4 hours).";
    v470 = "As the Samovar's brew gets stronger, you'll also get more [Honeysuckles].";
    v471 = {
        Text = "Use it enough and you might be surprised how much joy it can bring you.", 
        EndCutscene = true
    };
    v472 = "I hope it keeps you warm out there while you're grinding away in the snow.";
    local v498 = "Happy Honeydays! Check in with you soon.";
    v6(v462, 1, v463, v464, v465, v466, v467, v476, v468, v469, v470, v471, v472, v498);
    v461.Say = v462;
    v460.Finish = v461;
    v451:AddOverrideEvent(v460);
end;
v7.InitStickBug = function(v499) --[[ Line: 3344 ]] --[[ Name: InitStickBug ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v499:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Stick BugXmas2024B"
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
                            "Stick BugXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentStick BugXmas2024B", 
                Action = function(v500) --[[ Line: 3383 ]] --[[ Name: Action ]]
                    local v501 = require(game.ServerStorage.PlayerTools);
                    local v502 = v501.GetStats(v500);
                    if not v502 then
                        return;
                    else
                        v501.GivePresent(v500, "Stick BugXmas2024B");
                        v501.Alert(v500, "\240\159\142\129 Stick Bug has given you some gifts! \240\159\142\129", "Festive");
                        local v503 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "SwirledWax", 
                                Amount = 2
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Partridge In A Stick Bug"
                            }
                        };
                        local v504 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v506 in ipairs(v503) do
                            v506.Alert = true;
                            v506.Logged = true;
                            if v504.CanGive(v506, v502, v500) then
                                v504.Give(v506, v502, v500);
                            end;
                        end;
                        local v507 = require(game.ServerStorage.StickBugChallenge);
                        if v507.IsRunning() then
                            return;
                        else
                            local v508 = require(game.ServerStorage.PlayerTools);
                            local v509 = {
                                {
                                    Type = "Completed Quests", 
                                    Quests = {
                                        "StickBugXmas24B"
                                    }
                                }
                            };
                            local v510 = nil;
                            if v508.CheckStatReqs(v500, v509) then
                                v510 = {
                                    Festive = true
                                };
                            end;
                            v507.Run(v500, v510);
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "I won't judge though. We all move to our own beat.", 
                        "So, let's see what you've brought me.", 
                        "...(krumple krumple)...", 
                        "It's a pair of boutique double sided headphones!", 
                        "You know, the major players in the headphone space have been really slacking.", 
                        "Innovative new start-ups run by passionate audiophiles are on the up and up!", 
                        "These have been getting awesome reviews. I'll put them to good use.", 
                        "Now for your gift: it's the [Partridge In A Stick Bug Ornament].", 
                        "With that on the tree, you'll receive the following buffs:", 
                        "+25% Convert Rate...", 
                        "+25% Capacity on the Cactus Field and Pepper Patch...", 
                        "And +5% Gifted Bee Pollen.", 
                        "But that'll have to wait."
                    }
                }
            }, 
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v513 = {
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "StickBugTranslated"
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "StickBugXmas24B", 
            DisplayName = "Stick Bug's Nymph Hats", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 240000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 80000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 60000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 20000000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Bug", 
                    Amount = 1400, 
                    DisplayAsFrom = "Stick Bug"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Defense Totem", 
                    Amount = 1000, 
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, 
                {
                    Type = "Catch Falling Coconuts", 
                    Amount = 1000
                }, 
                {
                    Type = "Discard Beequips", 
                    Amount = 40
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Enzymes", 
                    Amount = 120
                }, 
                {
                    Type = "Collect Items", 
                    Item = "TropicalDrink", 
                    Amount = 60
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Stump Snail", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2500000000000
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
                    Category = "Beequip", 
                    Type = "Pinecone", 
                    Quality = {
                        0.5, 
                        1
                    }, 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "FestiveBean", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "LoadedDice", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v511) --[[ Line: 3645 ]] --[[ Name: OnComplete ]]
                spawn(function() --[[ Line: 3646 ]]
                    -- upvalues: v511 (copy)
                    wait(2);
                    if not require(game.ServerStorage.PlayerTools).IsActive(v511) then
                        return;
                    else
                        local v512 = require(game.ServerStorage.StickBugChallenge);
                        if v512.IsRunning() then
                            return;
                        else
                            v512.Run(v511, {
                                Festive = true
                            });
                            return;
                        end;
                    end;
                end);
            end, 
            Expiration = l_Value_0
        }
    };
    local v514 = {};
    local v515 = {};
    local v516 = "Hey there flesh-bug.";
    local v517 = "Think you could lend me a hand?";
    local v518 = {
        Text = "The Stick Nymphs really want to get dolled up for the season."
    };
    local v519 = nil;
    local v520 = nil;
    local v521 = "Festive Nymphs";
    local v522 = nil;
    local v523 = nil;
    local l_v521_0 = v521 --[[ copy: 12 -> 15 ]];
    local l_v522_0 = v522 --[[ copy: 13 -> 16 ]];
    local v526;
    do
        local l_v519_0, l_v520_0 = v519, v520;
        v526 = function() --[[ Line: 10 ]]
            -- upvalues: l_v521_0 (copy), l_v520_0 (ref), l_v519_0 (ref), l_v522_0 (copy), v523 (copy)
            local v529 = require(game.ReplicatedStorage.CameraTools);
            local v530 = game.Workspace.Toys[l_v521_0];
            if not l_v520_0 then
                l_v520_0 = "CameraTarget";
            end;
            local l_v530_FirstChild_0 = v530:FindFirstChild(l_v520_0);
            local l_Position_21 = l_v530_FirstChild_0.Position;
            if not l_v519_0 then
                l_v519_0 = "CameraPos";
            end;
            local l_WorldPosition_21 = l_v530_FirstChild_0:FindFirstChild(l_v519_0).WorldPosition;
            local v534 = v529.GetActiveCFrame();
            local v535 = CFrame.new(l_WorldPosition_21, l_Position_21);
            return (v529.Cutscenes.ZoomDisplay(v534, v535, l_v522_0 or 1, v523 or 9999999999999));
        end;
    end;
    v518.Cutscene = v526;
    v518.DelayPresses = 1;
    v526 = "But I don't have any festive hats, or the stuff I need to make them.";
    v519 = "I'm not really a festive sort of bug, and I don't keep a lot of stuff on hand.";
    v520 = "But just look at those nymphs, so barren and bummed.";
    v521 = {
        Text = "Could you collect what I need to cheer them up?", 
        EndCutscene = true
    };
    v6(v515, 1, v516, v517, v518, v526, v519, v520, v521);
    v514.Say = v515;
    v513.Start = v514;
    v513.Ongoing = nil;
    v514 = {};
    v515 = {};
    v516 = "Now let's take all that stuff you gathered and turn them into hats somehow.";
    v517 = {
        Text = "Here you go little twigs - the flesh bug's got your back."
    };
    v526 = nil;
    v519 = nil;
    v520 = "Festive Nymphs";
    v521 = nil;
    v522 = nil;
    local l_v520_1 = v520 --[[ copy: 11 -> 17 ]];
    local l_v521_1 = v521 --[[ copy: 12 -> 18 ]];
    local l_v522_1 = v522 --[[ copy: 13 -> 19 ]];
    do
        local l_v526_0, l_v519_1 = v526, v519;
        v518 = function() --[[ Line: 10 ]]
            -- upvalues: l_v520_1 (copy), l_v519_1 (ref), l_v526_0 (ref), l_v521_1 (copy), l_v522_1 (copy)
            local v541 = require(game.ReplicatedStorage.CameraTools);
            local v542 = game.Workspace.Toys[l_v520_1];
            if not l_v519_1 then
                l_v519_1 = "CameraTarget";
            end;
            local l_v542_FirstChild_0 = v542:FindFirstChild(l_v519_1);
            local l_Position_22 = l_v542_FirstChild_0.Position;
            if not l_v526_0 then
                l_v526_0 = "CameraPos";
            end;
            local l_WorldPosition_22 = l_v542_FirstChild_0:FindFirstChild(l_v526_0).WorldPosition;
            local v546 = v541.GetActiveCFrame();
            local v547 = CFrame.new(l_WorldPosition_22, l_Position_22);
            return (v541.Cutscenes.ZoomDisplay(v546, v547, l_v521_1 or 1, l_v522_1 or 9999999999999));
        end;
    end;
    v517.Cutscene = v518;
    v517.DelayPresses = 1;
    v517.Action = function() --[[ Line: 3709 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("StickBugXmas24B");
    end;
    v518 = {
        Text = "There. Happy?", 
        Action = function() --[[ Line: 3715 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("StickBugXmas24B");
        end
    };
    v526 = "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.";
    v519 = "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.";
    v520 = "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.";
    v521 = "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.";
    v522 = {
        Text = "Seems like the Nymphs are raring to go. How about we test their new hats out.", 
        EndCutscene = true
    };
    v6(v515, 1, v516, v517, v518, v526, v519, v520, v521, v522);
    v514.Say = v515;
    v513.Finish = v514;
    v499:AddOverrideEvent(v513);
end;
v7.InitRoboBearOptions = function(v548, v549) --[[ Line: 3768 ]] --[[ Name: InitRoboBearOptions ]]
    -- upvalues: l_Value_0 (copy)
    v548:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Claimed Hive"
            }, 
            {
                Type = "During Robo Bear Challenge", 
                Negate = true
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
                Deadline = l_Value_0
            }, 
            {
                Type = "Have Flags", 
                Flags = {
                    "Robo BearXmas2024B"
                }, 
                Negate = true
            }, 
            {
                Type = "Completed Quests", 
                Quests = {
                    "Robo1"
                }
            }
        }, 
        Start = {
            Say = {
                "(click click click click click)"
            }
        }, 
        Options = {
            {
                Text = "Give Present to Robo Bear.", 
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
                            "Robo BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentRobo BearXmas2024B", 
                Action = function(v550) --[[ Line: 3814 ]] --[[ Name: Action ]]
                    local v551 = require(game.ServerStorage.PlayerTools);
                    local v552 = v551.GetStats(v550);
                    if not v552 then
                        return;
                    else
                        v551.GivePresent(v550, "Robo BearXmas2024B");
                        v551.Alert(v550, "\240\159\142\129 Robo Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v553 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 3, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Digital Pet"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Cactus Field Boost", 
                                Amount = 3
                            }
                        };
                        local v554 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v556 in ipairs(v553) do
                            v556.Alert = true;
                            v556.Logged = true;
                            if v554.CanGive(v556, v552, v550) then
                                v554.Give(v556, v552, v550);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "CHARITABLE GIFT DETECTED", 
                        "I did not foresee this event occuring!", 
                        ">> Commencing Unwrapping Sequence", 
                        "...(krumple krumple)...", 
                        "I have received: USB C to USB C Cable, Type C 60W (3.1A) Fast Charging Cable (20FT, 2Pack) Compatible with beePhone 16+16 Pro / beePad Mini 6 / beeBook Pro / Beesung S24+S24 Ultra / + More (USB 2.0, Green).", 
                        "I will be able to utilize these. I have many compatible USB C ports. Thank You!", 
                        "In return, I will grant you this:", 
                        "The [Digital Pet Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+10% Capacity", 
                        "+25% Capacity in the Spider Field", 
                        "+10% Pollen from Event Bees", 
                        "And +5% Pollen from Duped Abilities!", 
                        ">> GIFT EXCHANGE SEQUENCE COMPLETE: OUTCOME SUCCESS"
                    }
                }
            }, 
            {
                Text = "Spend 1 Robo Pass to start Robo Bear's Challenge.", 
                ActionTag = "StartRoboBearChallenge2", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1
                            }
                        }
                    }
                }, 
                Action = function(v557) --[[ Line: 3916 ]] --[[ Name: Action ]]
                    if not require(game.ServerStorage.PlayerTools).GetStats(v557) then
                        return;
                    else
                        local v558 = {
                            {
                                Type = "During Robo Bear Challenge"
                            }
                        };
                        local v559 = require(game.ServerStorage.PlayerTools);
                        if v559.CheckStatReqs(v557, v558) then
                            return;
                        else
                            local _ = require(game.ReplicatedStorage.ItemPackages);
                            local v561 = {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1
                            };
                            if not v559.HasItem(v557, v561) then
                                return;
                            else
                                v559.TakeItem(v557, v561);
                                require(game.ServerStorage.RoboBearChallenge).RunForPlayer(v557);
                                return;
                            end;
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "> INITIATING Challenge-Type: ROBO BEAR", 
                        "> 3.. 2.. 1.. *BEEEEEEEEEEP*"
                    }
                }
            }, 
            {
                Text = "Explain the rules.", 
                Response = {
                    Say = v549
                }
            }
        }
    });
end;
v7.InitRoboBearQuest = function(v562, _) --[[ Line: 3980 ]] --[[ Name: InitRoboBearQuest ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v564 = {
        StartReqs = {
            {
                Type = "During Robo Bear Challenge Round", 
                Negate = true
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }, 
            {
                Type = "Quest Is In Progress", 
                Quest = "RoboBearXmas24B", 
                Negate = true
            }, 
            {
                Type = "Completed Quests", 
                Quests = {
                    "Robo1"
                }
            }
        }, 
        Quest = {
            Name = "RoboBearXmas24B", 
            DisplayName = "Robo Bear's Party Cake", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Amount = 268435456
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Cog", 
                    Amount = 512
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCBeeRerolls", 
                    Amount = 8, 
                    Description = "Reroll Bees in Robo Bear's Challenge 8 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCLegendaryUpgradesPurchased", 
                    Amount = 4, 
                    Description = "Purchase 4 Legendary Upgrades in Robo Bear's Challenge."
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Epic", 
                    Amount = 32
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Event", 
                    Amount = 16
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Cogmower", 
                    Amount = 64
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Golden Cogmower", 
                    Amount = 2
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Red Pollen", 
                    Amount = 4
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Blue Pollen", 
                    Amount = 4
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Make Honey", 
                    Amount = 2
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Convert Pollen", 
                    Amount = 2
                }, 
                {
                    Type = "Collect Items", 
                    Item = "RedDrive", 
                    Amount = 1
                }, 
                {
                    Type = "Collect Items", 
                    Item = "BlueDrive", 
                    Amount = 1
                }, 
                {
                    Type = "Collect Items", 
                    Item = "WhiteDrive", 
                    Amount = 1
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Duped Ability", 
                    Amount = 64
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 4294967296
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 128
                }, 
                {
                    Category = "Eggs", 
                    Type = "Bitterberry", 
                    Amount = 64
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 32
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 16
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 8, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SmoothDice", 
                    Amount = 4
                }, 
                {
                    Category = "Eggs", 
                    Type = "CausticWax", 
                    Amount = 2
                }, 
                {
                    Category = "Beequip", 
                    Type = "Sweatband", 
                    Amount = 1, 
                    Quality = {
                        0.6, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v565 = {};
    local v566 = {};
    local v567 = "*BEEP* *BOOP* *BEEP BEEP*";
    local v568 = ">> Commencing Anniversary Celebratory Sequence";
    local v569 = "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,";
    local v570 = "Is nearly over 7 years old!";
    local v571 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake."
    };
    local v572 = nil;
    local v573 = nil;
    local v574 = "Robo Party Cake";
    local v575 = nil;
    local v576 = nil;
    local l_v574_0 = v574 --[[ copy: 15 -> 23 ]];
    local l_v575_0 = v575 --[[ copy: 16 -> 24 ]];
    local l_v576_0 = v576 --[[ copy: 17 -> 25 ]];
    local v580;
    do
        local l_v572_0, l_v573_0 = v572, v573;
        v580 = function() --[[ Line: 10 ]]
            -- upvalues: l_v574_0 (copy), l_v573_0 (ref), l_v572_0 (ref), l_v575_0 (copy), l_v576_0 (copy)
            local v583 = require(game.ReplicatedStorage.CameraTools);
            local v584 = game.Workspace.Toys[l_v574_0];
            if not l_v573_0 then
                l_v573_0 = "CameraTarget";
            end;
            local l_v584_FirstChild_0 = v584:FindFirstChild(l_v573_0);
            local l_Position_23 = l_v584_FirstChild_0.Position;
            if not l_v572_0 then
                l_v572_0 = "CameraPos";
            end;
            local l_WorldPosition_23 = l_v584_FirstChild_0:FindFirstChild(l_v572_0).WorldPosition;
            local v588 = v583.GetActiveCFrame();
            local v589 = CFrame.new(l_WorldPosition_23, l_Position_23);
            return (v583.Cutscenes.ZoomDisplay(v588, v589, l_v575_0 or 1, l_v576_0 or 9999999999999));
        end;
    end;
    v571.Cutscene = v580;
    v571.DelayPresses = 1;
    v580 = "As you may be able to deduce, the cake has not finished loading.";
    v572 = "I require your assistance to assemble the remainder.";
    v573 = "If you complete the cake, you'll be able to host Robo Parties";
    v574 = "And surprise the entire server with a celebratory robot invasion!";
    v575 = {
        Text = "One moment please.", 
        EndCutscene = true
    };
    v576 = ">> UPLOADING QUEST TO USER'S QUEST MENU";
    local v590 = ">> UPLOAD COMPLETE";
    local v591 = "Good Luck!";
    v6(v566, 1, v567, v568, v569, v570, v571, v580, v572, v573, v574, v575, v576, v590, v591);
    v565.Say = v566;
    v564.Start = v565;
    v564.Ongoing = nil;
    v565 = {};
    v566 = {};
    v567 = "*BEEP* *BOOP* *BEEP BEEP*";
    v568 = "QUEST COMPLETION DETECTED";
    v569 = "Good work User!";
    v570 = "We're now able to assemble the remaining elements of the Robo Party Cake";
    v571 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING"
    };
    v572 = nil;
    v573 = nil;
    v574 = "Robo Party Cake";
    v575 = nil;
    v576 = nil;
    local l_v574_1 = v574 --[[ copy: 15 -> 26 ]];
    local l_v575_1 = v575 --[[ copy: 16 -> 27 ]];
    local l_v576_1 = v576 --[[ copy: 17 -> 28 ]];
    do
        local l_v572_1, l_v573_1 = v572, v573;
        v580 = function() --[[ Line: 10 ]]
            -- upvalues: l_v574_1 (copy), l_v573_1 (ref), l_v572_1 (ref), l_v575_1 (copy), l_v576_1 (copy)
            local v597 = require(game.ReplicatedStorage.CameraTools);
            local v598 = game.Workspace.Toys[l_v574_1];
            if not l_v573_1 then
                l_v573_1 = "CameraTarget";
            end;
            local l_v598_FirstChild_0 = v598:FindFirstChild(l_v573_1);
            local l_Position_24 = l_v598_FirstChild_0.Position;
            if not l_v572_1 then
                l_v572_1 = "CameraPos";
            end;
            local l_WorldPosition_24 = l_v598_FirstChild_0:FindFirstChild(l_v572_1).WorldPosition;
            local v602 = v597.GetActiveCFrame();
            local v603 = CFrame.new(l_WorldPosition_24, l_Position_24);
            return (v597.Cutscenes.ZoomDisplay(v602, v603, l_v575_1 or 1, l_v576_1 or 9999999999999));
        end;
    end;
    v571.Cutscene = v580;
    v571.DelayPresses = 1;
    v571.Action = function() --[[ Line: 4161 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RoboBearXmas24B");
    end;
    v580 = "...";
    v572 = {
        Text = ">> CAKE ASSEMBLED! READY TO PARTY", 
        Action = function() --[[ Line: 4168 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RoboBearXmas24B");
        end
    };
    v573 = "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.";
    v574 = "When you do, an assortment of Party Robots will spawn all over the map.";
    v575 = "You and the rest of the players in the server will have 3 minutes to defeat them.";
    v576 = "Defeating Party Robots can grant items and [Robo Party Blessing].";
    v590 = "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!";
    v591 = "But failing to defeat all the robots in 3 mins ranks your cake down : (";
    local v604 = "The higher the rank, the stronger the robots, and the better your rewards.";
    local v605 = {
        Text = "Work together with other players to complete your Robo Parties.", 
        EndCutscene = true
    };
    local v606 = "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v6(v566, 1, v567, v568, v569, v570, v571, v580, v572, v573, v574, v575, v576, v590, v591, v604, v605, v606);
    v567 = "Happy Anniversary! And Good Luck!";
    v6(v566, 17, v567);
    v565.Say = v566;
    v564.Finish = v565;
    v562:AddOverrideEvent(v564);
end;
v7.InitSpiritBear = function(v607) --[[ Line: 4192 ]] --[[ Name: InitSpiritBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v607:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Spirit BearXmas2024B"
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
                            "Spirit BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentSpirit BearXmas2024B", 
                Action = function(v608) --[[ Line: 4233 ]] --[[ Name: Action ]]
                    local v609 = require(game.ServerStorage.PlayerTools);
                    local v610 = v609.GetStats(v608);
                    if not v610 then
                        return;
                    else
                        v609.GivePresent(v608, "Spirit BearXmas2024B");
                        v609.Alert(v608, "\240\159\142\129 Spirit Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v611 = {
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
                        local v612 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v614 in ipairs(v611) do
                            v614.Alert = true;
                            v614.Logged = true;
                            if v612.CanGive(v614, v610, v608) then
                                v612.Give(v614, v610, v608);
                            end;
                        end;
                        require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                        require(game.ServerStorage.GameEffectsServer).Run({
                            Type = "WindySwarm", 
                            Field = "Dandelion Field", 
                            Count = 1, 
                            Level = 8
                        });
                        spawn(function() --[[ Line: 4275 ]]
                            wait(2);
                            local v615 = require(game.ServerStorage.WindShrine);
                            v615.PlaySound(1);
                            v615.BlowChimes();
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
                        "...31...", 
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
                        "It's a Windy Bee Wobble Head! So silly!", 
                        "Looks just like you, doesn't it?", 
                        "...", 
                        "...(shes staring off in the distance)...", 
                        "Yes it does.", 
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
    local v617 = {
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
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "SpiritBearXmas24B", 
            DisplayName = "Spirit Bear's Galentine's Shrine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 4000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "White Brick Field", 
                    Amount = 400000000, 
                    Challenge = true
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Rose Field", 
                    Amount = 40000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Brick Bloom", 
                    Amount = 1000, 
                    DisplayAsFrom = "Brick Blooms"
                }, 
                {
                    Type = "Match Pairs", 
                    Amount = 80
                }, 
                {
                    Type = "Share Jelly Beans", 
                    Amount = 80
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "Strawberry", 
                    Amount = 333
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
                    Amount = 3
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Spirit Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Pale Heart", 
                            "Window", 
                            "Simple Skyscraper", 
                            "Shrugging Heart", 
                            "Pink Chair", 
                            "Small Pink Tulip", 
                            "Small White Daisy", 
                            "Small Tickseed", 
                            "Small Dandelion"
                        }, 
                        Amount = {
                            1, 
                            1, 
                            1, 
                            1, 
                            1, 
                            2, 
                            2, 
                            2, 
                            2
                        }
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 12000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "FestivePlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glitter", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "PinkBalloon", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "NightBell", 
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
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 4675 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end, 
            Expiration = l_Value_0
        }
    };
    local v618 = {};
    local v619 = {};
    local v620 = "(Yawn)";
    local v621 = "Mmm. One lick of Winter and I can already hear hibernation calling.";
    local v622 = "I am in fact a bear, dear. An already quite tired one at that.";
    local v623 = "I ought to be asleep in a cozy den, snug as a Bean Bug.";
    local v624 = "Poor old Spirit Bear awake all winter, just so that I can help guide you beekeepers";
    local v625 = "Fighting against my nature. A losing battle. I could give out any second!";
    local v626 = "Pity pity pity me. Hah. (Yawn)";
    local v627 = "...";
    local v628 = "No, no. I would never hibernate through Beesmas.";
    local v629 = "Well, maybe through Beesmas. But never, never through Galentine's Day.";
    local v630 = "Not Valentine's Day, dear. We don't do that here. This is a ROBLOX game.";
    local v631 = "GALEntine's Day. Gale is another word for wind. There's another priceless piece of info from Spirit Bear.";
    local v632 = "...(Yawn)...";
    local v633 = "Oooh, anyhow. If you expect me to stay up any longer I'll need your help to get me blood going.";
    local v634 = "I need some Galentine's decorations to remind me why waking life is so worth it.";
    local v635 = {
        Text = "Staring at the Wind Shrine all day is certainly nice, mhmm. But not nicer than sleep."
    };
    local v636 = nil;
    local v637 = nil;
    local v638 = "Galentines Shrine";
    local v639 = nil;
    local v640 = nil;
    local l_v638_0 = v638 --[[ copy: 25 -> 28 ]];
    local l_v639_0 = v639 --[[ copy: 26 -> 29 ]];
    local v643;
    do
        local l_v636_0, l_v637_0 = v636, v637;
        v643 = function() --[[ Line: 10 ]]
            -- upvalues: l_v638_0 (copy), l_v637_0 (ref), l_v636_0 (ref), l_v639_0 (copy), v640 (copy)
            local v646 = require(game.ReplicatedStorage.CameraTools);
            local v647 = game.Workspace.Toys[l_v638_0];
            if not l_v637_0 then
                l_v637_0 = "CameraTarget";
            end;
            local l_v647_FirstChild_0 = v647:FindFirstChild(l_v637_0);
            local l_Position_25 = l_v647_FirstChild_0.Position;
            if not l_v636_0 then
                l_v636_0 = "CameraPos";
            end;
            local l_WorldPosition_25 = l_v647_FirstChild_0:FindFirstChild(l_v636_0).WorldPosition;
            local v651 = v646.GetActiveCFrame();
            local v652 = CFrame.new(l_WorldPosition_25, l_Position_25);
            return (v646.Cutscenes.ZoomDisplay(v651, v652, l_v639_0 or 1, v640 or 9999999999999));
        end;
    end;
    v635.Cutscene = v643;
    v635.DelayPresses = 1;
    v6(v619, 1, v620, v621, v622, v623, v624, v625, v626, v627, v628, v629, v630, v631, v632, v633, v634, v635);
    v620 = "Won't you help me spruce it up for Galentine's Day? Make it look all, mmm, lovey dovey.";
    v621 = "Yes.";
    v622 = "A little bit of pink, a little red...";
    v623 = "Some hearts... Ooooh yes! That ought to do it!";
    v624 = "Nothing says \"reverence for the wind\" like slapping a coat of paint over a sacred site.";
    v625 = {
        Text = "Mmhmm.", 
        EndCutscene = true
    };
    v626 = "No, but honestly. It's all in good fun. Windy Bee knows.";
    v627 = "Don't you know.";
    v628 = "...";
    v629 = "You better know. Because it's Galentine's Day.";
    v630 = "Anyways, if you help me celebrate wind and love - not just romantic love but, you know. Loooooove!";
    v631 = "Love for the wind and love for the bees, love for the sake of love...";
    v632 = "If you help me celebrate it by decorating the Wind Shrine then, well...";
    v633 = "Then, I just might skip hibernation this year completely.";
    v634 = "Think of all the many more months you'll have to spend with me";
    v635 = "All the ramblings and rantings...";
    v6(v619, 17, v620, v621, v622, v623, v624, v625, v626, v627, v628, v629, v630, v631, v632, v633, v634, v635);
    v620 = "Hah. Ok I'll stop before I scare you away.";
    v621 = "Mmhmm, just like the countless others I've scared off in my day.";
    v622 = "(Yawn)";
    v623 = "Well hurry along now. Doll up that shrine, feel free to get creative.";
    v624 = "(Yawn)";
    v625 = "Do hurry though, before I give into my natural winter tendencies...";
    v6(v619, 33, v620, v621, v622, v623, v624, v625);
    v618.Say = v619;
    v617.Start = v618;
    v617.Ongoing = nil;
    v618 = {};
    v619 = {};
    v620 = "(Yawn)";
    v621 = "All aboard the gravy trai-";
    v622 = "Oh! Oh. I'm up, I'm up.";
    v623 = "Still winter, huh?";
    v624 = "...(She closes her eyes again)...";
    v625 = "...";
    v626 = "Hmmm, just savoring that cool soothing air...";
    v627 = "...";
    v628 = "....";
    v629 = "I'm up. Don't worry.";
    v630 = "...";
    v631 = "(Yawn)";
    v632 = "(She jolts open her eyes and straightens up a bit)";
    v633 = "Ok! Lets see what you've done with the shrine.";
    v634 = {
        Text = "Looks like your bees are finishing it up just now..."
    };
    v643 = nil;
    v636 = nil;
    v637 = "Galentines Shrine";
    v638 = nil;
    v639 = nil;
    do
        local l_v643_0, l_v636_1 = v643, v636;
        v635 = function() --[[ Line: 10 ]]
            -- upvalues: v637 (copy), l_v636_1 (ref), l_v643_0 (ref), v638 (copy), v639 (copy)
            local v655 = require(game.ReplicatedStorage.CameraTools);
            local v656 = game.Workspace.Toys[v637];
            if not l_v636_1 then
                l_v636_1 = "CameraTarget";
            end;
            local l_v656_FirstChild_0 = v656:FindFirstChild(l_v636_1);
            local l_Position_26 = l_v656_FirstChild_0.Position;
            if not l_v643_0 then
                l_v643_0 = "CameraPos";
            end;
            local l_WorldPosition_26 = l_v656_FirstChild_0:FindFirstChild(l_v643_0).WorldPosition;
            local v660 = v655.GetActiveCFrame();
            local v661 = CFrame.new(l_WorldPosition_26, l_Position_26);
            return (v655.Cutscenes.ZoomDisplay(v660, v661, v638 or 1, v639 or 9999999999999));
        end;
    end;
    v634.Cutscene = v635;
    v634.DelayPresses = 1;
    v634.Action = function() --[[ Line: 4976 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("SpiritBearXmas24B");
    end;
    v635 = {
        Text = "Ooo how lovely! Certainly worth getting up for!", 
        Action = function() --[[ Line: 4982 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("SpiritBearXmas24B");
        end
    };
    v6(v619, 1, v620, v621, v622, v623, v624, v625, v626, v627, v628, v629, v630, v631, v632, v633, v634, v635);
    v620 = "It perfectly embodies the winds of love, which blow us around, leave us without a paddle.";
    v621 = "The winds in our sail that casts us away towards exotic shores";
    v622 = "Into embraces that are as warm as they are unfamiliar, might feel as right as they do wrong";
    v623 = "Those gales of chance we call romance - responsible for all love (and hate)";
    v624 = "That've carved us out of formless wax, through an endless series of gentle breezes and violent gusts";
    v625 = "Bent our desires like the branches of a young and unsturdy tree, to conform with a greater movement";
    v626 = "That of love, which is us, became us, brings us together - all without a care for our say!";
    v627 = "A river doesn't ask a bend if it wants to be a pond.";
    v628 = "The moon doesn't ask the sea if it's ready to rise or fall.";
    v629 = "Time doesn't stop when you break your clock";
    v630 = "And the winds don't ask the trees when they'd like to move their leaves!";
    v631 = "The Galentine's Shrine reminds us that we're all just a bunch of lost-in-love fools!";
    v632 = "Blown around by a greater force that both beyond us, and became us. True love!";
    v633 = {
        Text = "(Cough)", 
        EndCutscene = true
    };
    v634 = "Mmhm.";
    v635 = "That's nice.";
    v6(v619, 17, v620, v621, v622, v623, v624, v625, v626, v627, v628, v629, v630, v631, v632, v633, v634, v635);
    v620 = "...(She gazes at the Galentine's Shrine)...";
    v621 = "How can I ever repay you and your bees?";
    v622 = "I know. I knooow.";
    v623 = "...(She digs around in her Petal Belt)...";
    v624 = "...(She pulls out a rolled up piece of paper)...";
    v625 = "...(She leans over and whispers in your ear as she hands it over)...";
    v626 = "my winter memory match password. don't share it...";
    v627 = "with this, you can use the winter memory match. costs snowflakes. gives good stuff. shhhh, just take it.";
    v628 = "Ok! That's it!";
    v629 = "...";
    v630 = "No, no it's not.";
    v631 = "I forgot to mention: I've heard - I can't confirm, but I've heard...";
    v632 = "If you donate enough [Strawberries] to the Galentine's Shrine, you might just fall in love!";
    v633 = "With who or what? Who knows! That's the beauty of it.";
    v634 = "If you're feeling adventurous, you could give it a try.";
    v635 = "I'm not saying you should, I'm no Aphrodite.";
    v6(v619, 33, v620, v621, v622, v623, v624, v625, v626, v627, v628, v629, v630, v631, v632, v633, v634, v635);
    v620 = "But you can, if you like. It's Beesmas, you can do whatever you like during Beesmas.";
    v621 = "Thank you dear for all your hard work! I promise I won't hibernate this winter so that I can admire it.";
    v622 = "(Yawn)";
    v623 = "I won't hibernate, no. I'll just...";
    v624 = "I'll just nap here and there...";
    v625 = "...";
    v626 = "Cause it's so, soo cold in the winter...";
    v6(v619, 49, v620, v621, v622, v623, v624, v625, v626);
    v618.Say = v619;
    v617.Finish = v618;
    v607:AddOverrideEvent(v617);
end;
v7.InitGummyBear = function(v662) --[[ Line: 5239 ]] --[[ Name: InitGummyBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v663 = {
        {
            Type = "Completed Quests", 
            Quests = {
                "GummyBearXmas24B"
            }
        }
    };
    local function v667(v664) --[[ Line: 5252 ]] --[[ Name: tpPlayerBack ]]
        local l_Character_0 = v664.Character;
        if not l_Character_0 then
            return;
        else
            local v666 = v664:WaitForChild("SpawnPos", 1);
            if v666 and v666.Value.p.Y > -1000 then
                l_Character_0:MoveTo(v666.Value.Position);
                return;
            else
                l_Character_0:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0, 0));
                return;
            end;
        end;
    end;
    v662:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gummy BearXmas2024B"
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
                            "Gummy BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGummy BearXmas2024B", 
                Action = function(v668) --[[ Line: 5307 ]] --[[ Name: Action ]]
                    -- upvalues: v663 (copy)
                    local v669 = require(game.ServerStorage.PlayerTools);
                    if not v669.CheckStatReqs(v668, v663) then
                        return;
                    else
                        local v670 = v669.GetStats(v668);
                        if not v670 then
                            return;
                        else
                            v669.GivePresent(v668, "Gummy BearXmas2024B");
                            v669.Alert(v668, "\240\159\142\129 Gummy Bear has given you some gifts! \240\159\142\129", "Festive");
                            local v671 = {
                                {
                                    Category = "Eggs", 
                                    Type = "Snowflake", 
                                    Amount = 1, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "CausticWax", 
                                    Amount = 2, 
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
                            local v672 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v674 in ipairs(v671) do
                                v674.Alert = true;
                                v674.Logged = true;
                                if v672.CanGive(v674, v670, v668) then
                                    v672.Give(v674, v670, v668);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 5358 ]] --[[ Name: Say ]]
                        -- upvalues: v663 (copy)
                        if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v663) then
                            return {
                                "What is that in your two hands, Gummy Soldier?", 
                                "A customary delivery... A gesture of GOO-d will.", 
                                "Gummy Bee and I permit you to open it for us.", 
                                "...(krumple krumple)...", 
                                "AH! A bottle of cannon cleaner!", 
                                "Properly maintaining your Gummy cannon is essential to a successful invasion.", 
                                "We will be putting this to good use!", 
                                "In exchange, my gooey grunt, I give you this:", 
                                "The [Gummy Globe Ornament]! Let it serve as a constant reminder that better days WILL COME.", 
                                "And the unbearably bitter and salty states of all worlds will give way to a SWEET future.", 
                                "ALL worlds will be GOOnited when Gummy Bee and I are through.", 
                                "And with that ornament on your wooden plant, you'll receive the following boosts to aid in our GOO CRUCADE.", 
                                "+10% Capacity", 
                                "+25% Coconut Field Capacity", 
                                "+1% Super-Crit Chance", 
                                "And +10% GOO!", 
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
                Action = v667, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    v662:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gummy BearXmas2024B"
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
                    "GummyBearXmas24B"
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
                Action = v667, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    local v675 = {
        StartReqs = {
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Accessory", 
                        Type = "Gummy Mask"
                    }
                }, 
                Or = {
                    Type = "Have Items", 
                    Items = {
                        {
                            Category = "Accessory", 
                            Type = "Gummy Boots"
                        }
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "GummyBearXmas24B", 
            DisplayName = "Gummy Bear's Goo Years Beacon", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Color = "White", 
                    Amount = 800000000000
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Mountain Top Field", 
                    Amount = 80000000000
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Clover Field", 
                    Amount = 80000000000
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Pineapple Patch", 
                    Amount = 80000000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gummy Ability", 
                    Amount = 1000, 
                    DisplayAsFrom = "Gummy Bee"
                }, 
                {
                    Type = "Use Items", 
                    Item = "Gumdrops", 
                    Amount = 2500
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Slime", 
                    Amount = 1000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mechsquito", 
                    Amount = 1000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Cogturret", 
                    Amount = 200
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Goo", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Gumdrops", 
                    Amount = 5000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Neonberry", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "GlitchedDrive", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Mountain Top Field", 
                    Rarity = "Rare", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Epic", 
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
                    Amount = 8000000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 100, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Candy Ring", 
                    Amount = 1, 
                    Quality = {
                        0.5, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "GiftedDiamond", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "AtomicTreat", 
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
                    Category = "Eggs", 
                    Type = "Glue", 
                    Amount = 50, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 100, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 500
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v676 = {};
    local v677 = {};
    local v678 = "Gummy Bee and I have been watching your progress.";
    local v679 = "You've crafted our gear, and begun your march down the sweet and sticky path of a Gummy Soldier.";
    local v680 = "GOO-d decision, beekeeper. Now PROVE yourself to me!";
    local v681 = "The asinine Bee Bear insists on enacting Beesmas in July.";
    local v682 = "But there is no room for SNOW in this season - now is the time for GOO!";
    local v683 = "Let's bring a swift and sticky end to Beesmas, and usher in the New Year - the GOO YEAR!";
    local v684 = "GUNK UP their gaudy decorations with the might of your [Gumdrops]!";
    local v685 = "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!";
    local v686 = "And pave the way for a full on Goo Year's Invasion.";
    local v687 = {
        Text = "This beacon requires a lot of goo to activate..."
    };
    local v688 = nil;
    local v689 = nil;
    local v690 = "Gummy Beacon";
    local v691 = 0;
    local v692 = nil;
    local l_v690_0 = v690 --[[ copy: 21 -> 24 ]];
    local l_v691_0 = v691 --[[ copy: 22 -> 25 ]];
    local v695;
    do
        local l_v688_0, l_v689_0 = v688, v689;
        v695 = function() --[[ Line: 10 ]]
            -- upvalues: l_v690_0 (copy), l_v689_0 (ref), l_v688_0 (ref), l_v691_0 (copy), v692 (copy)
            local v698 = require(game.ReplicatedStorage.CameraTools);
            local v699 = game.Workspace.Toys[l_v690_0];
            if not l_v689_0 then
                l_v689_0 = "CameraTarget";
            end;
            local l_v699_FirstChild_0 = v699:FindFirstChild(l_v689_0);
            local l_Position_27 = l_v699_FirstChild_0.Position;
            if not l_v688_0 then
                l_v688_0 = "CameraPos";
            end;
            local l_WorldPosition_27 = l_v699_FirstChild_0:FindFirstChild(l_v688_0).WorldPosition;
            local v703 = v698.GetActiveCFrame();
            local v704 = CFrame.new(l_WorldPosition_27, l_Position_27);
            return (v698.Cutscenes.ZoomDisplay(v703, v704, l_v691_0 or 1, v692 or 9999999999999));
        end;
    end;
    v687.Cutscene = v695;
    v687.DelayPresses = 1;
    v695 = "You'll also need to destroy a variety of foes";
    v688 = "to collect the intel and parts required for its operation.";
    v689 = "But when the beacon is charged, Gummy Bee and I will be able to begin phase 2!";
    v690 = {
        Text = "YOU are the front line of the Gummy Empire!", 
        EndCutscene = true
    };
    v691 = "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v6(v677, 1, v678, v679, v680, v681, v682, v683, v684, v685, v686, v687, v695, v688, v689, v690, v691);
    v676.Say = v677;
    v675.Start = v676;
    v676 = {};
    v677 = {};
    v678 = "GOO-d work, soldier! The beacon is nearly charged!";
    v679 = {
        Text = "Gummy Bee, initiate confiGOOration sequence."
    };
    v681 = nil;
    v682 = nil;
    v683 = "Gummy Beacon";
    v684 = 0;
    v685 = nil;
    local l_v683_0 = v683 --[[ copy: 13 -> 26 ]];
    local l_v684_0 = v684 --[[ copy: 14 -> 27 ]];
    local l_v685_0 = v685 --[[ copy: 15 -> 28 ]];
    do
        local l_v681_0, l_v682_0 = v681, v682;
        v680 = function() --[[ Line: 10 ]]
            -- upvalues: l_v683_0 (copy), l_v682_0 (ref), l_v681_0 (ref), l_v684_0 (copy), l_v685_0 (copy)
            local v710 = require(game.ReplicatedStorage.CameraTools);
            local v711 = game.Workspace.Toys[l_v683_0];
            if not l_v682_0 then
                l_v682_0 = "CameraTarget";
            end;
            local l_v711_FirstChild_0 = v711:FindFirstChild(l_v682_0);
            local l_Position_28 = l_v711_FirstChild_0.Position;
            if not l_v681_0 then
                l_v681_0 = "CameraPos";
            end;
            local l_WorldPosition_28 = l_v711_FirstChild_0:FindFirstChild(l_v681_0).WorldPosition;
            local v715 = v710.GetActiveCFrame();
            local v716 = CFrame.new(l_WorldPosition_28, l_Position_28);
            return (v710.Cutscenes.ZoomDisplay(v715, v716, l_v684_0 or 1, l_v685_0 or 9999999999999));
        end;
    end;
    v679.Cutscene = v680;
    v679.DelayPresses = 1;
    v679.Action = function() --[[ Line: 5798 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("GummyBearXmas24B");
    end;
    v680 = "Aligning sugar signals... proceeding with pectin protocol...";
    v681 = {
        Text = "HAHAH! The Gummy Beacon is online!", 
        Action = function() --[[ Line: 5805 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("GummyBearXmas24B");
        end
    };
    v682 = "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.";
    v683 = "Using my Gummy Cannon, I'll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...";
    v684 = "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!";
    v685 = {
        Text = "Bee Bear was a FOOL to attempt Beesmas this late!", 
        EndCutscene = true
    };
    v686 = "It ends now! Let's usher in the GOO YEAR with a BANG!";
    v6(v677, 1, v678, v679, v680, v681, v682, v683, v684, v685, v686);
    v676.Say = v677;
    v675.Finish = v676;
    v662:AddOverrideEvent(v675);
end;
v7.InitHoneyBee = function(v717) --[[ Line: 5828 ]] --[[ Name: InitHoneyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local _ = {
        {
            Type = "Equip Accessory", 
            Accessory = "Honey Mask"
        }
    };
    v717:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Honey BeeXmas2024B"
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
                            "Honey BeeXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentHoney BeeXmas2024B", 
                Action = function(v719) --[[ Line: 5875 ]] --[[ Name: Action ]]
                    local v720 = require(game.ServerStorage.PlayerTools);
                    local v721 = v720.GetStats(v719);
                    if not v721 then
                        return;
                    else
                        v720.TakeItem(v719, {
                            Category = "Honey", 
                            Amount = math.min(4500, v721.Honey), 
                            Alert = true, 
                            Logged = true
                        });
                        v720.GivePresent(v719, "Honey BeeXmas2024B");
                        v720.Alert(v719, "\240\159\142\129 Honey Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v722 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "TropicalDrink", 
                                Amount = 5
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
                        local v723 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v725 in ipairs(v722) do
                            v725.Alert = true;
                            v725.Logged = true;
                            if v723.CanGive(v725, v721, v719) then
                                v723.Give(v725, v721, v719);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Bzzz buz ZZ! ZZZZZ BZZ BZZZZ!!!", 
                        "...(krumple krumple)...", 
                        "(You open up the [Present] for Honey Bee)", 
                        "(The box contains a singular Honey Token)", 
                        "BUZZZZZZZUH BZZZZZZZ! Bzz zz zz!", 
                        "(Honey Bee's eye open wide with joy)", 
                        "(You can tell it's very grateful)", 
                        "Bzzzz zzz buzz bz BUZ zz.", 
                        "(Honey Bee pulls out a platic bag full of honey)", 
                        "(Inside floats a crude plastic figurine of Honey Bee)", 
                        "Zzzz!", 
                        "(You can sense that with this on the Beesmas Tree, you'll receive these boosts:)", 
                        "(+25% Convert Rate)", 
                        "(+10% Epic Bee Pollen)", 
                        "(+10% Honey From Tokens)", 
                        "(And +1% Honey Per Goo)", 
                        "Bzz zuh Buzz buzz BuzzZuhz (Honey Bee smiles warmly)"
                    }
                }
            }, 
            {
                Text = "Talk to Honey Bee."
            }
        }
    });
    local v727 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "BlackBearXmas24B"
                }
            }, 
            {
                Type = "Have Bees", 
                Amount = 15
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "HoneyBeeXmas24B", 
            DisplayName = "Honey Bee's Honey Wreath?", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Make Honey", 
                    Amount = 999999999, 
                    Farmed = true
                }, 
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
                    Type = "Collect Tokens", 
                    Tag = "Honey Mark", 
                    Amount = 9999
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honeystorm", 
                    Amount = 9999, 
                    DisplayAsFrom = "Honeystorms"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey Gift", 
                    Amount = 999
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey Wreath", 
                    Amount = 99, 
                    DisplayAsFrom = "the Honey Wreath"
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Honeysuckle", 
                    Amount = 99
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 9999999999
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 99, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 999999, 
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
                    Type = "TropicalDrink", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "MarshmallowBee", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 9
                }, 
                {
                    Category = "Beequip", 
                    Type = "Pink Shades", 
                    Amount = 1, 
                    Quality = {
                        0.6, 
                        1
                    }, 
                    OpenMenu = true
                }, 
                {
                    Category = "Buff", 
                    Type = "Conversion Boost", 
                    Amount = 8
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 6154 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end, 
            Expiration = l_Value_0
        }
    };
    local v728 = {};
    local v729 = {};
    local v730 = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?";
    local v731 = "(Honey Bee sounds concerned)";
    local v732 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?"
    };
    local v733 = nil;
    local v734 = nil;
    local v735 = "Honey Bee Wreath";
    local v736 = 0.5;
    local v737 = nil;
    local l_v735_0 = v735 --[[ copy: 13 -> 18 ]];
    local l_v736_0 = v736 --[[ copy: 14 -> 19 ]];
    local l_v737_0 = v737 --[[ copy: 15 -> 20 ]];
    local v741;
    do
        local l_v733_0, l_v734_0 = v733, v734;
        v741 = function() --[[ Line: 10 ]]
            -- upvalues: l_v735_0 (copy), l_v734_0 (ref), l_v733_0 (ref), l_v736_0 (copy), l_v737_0 (copy)
            local v744 = require(game.ReplicatedStorage.CameraTools);
            local v745 = game.Workspace.Toys[l_v735_0];
            if not l_v734_0 then
                l_v734_0 = "CameraTarget";
            end;
            local l_v745_FirstChild_0 = v745:FindFirstChild(l_v734_0);
            local l_Position_29 = l_v745_FirstChild_0.Position;
            if not l_v733_0 then
                l_v733_0 = "CameraPos";
            end;
            local l_WorldPosition_29 = l_v745_FirstChild_0:FindFirstChild(l_v733_0).WorldPosition;
            local v749 = v744.GetActiveCFrame();
            local v750 = CFrame.new(l_WorldPosition_29, l_Position_29);
            return (v744.Cutscenes.ZoomDisplay(v749, v750, l_v736_0 or 1, l_v737_0 or 9999999999999));
        end;
    end;
    v732.Cutscene = v741;
    v732.DelayPresses = 1;
    v741 = "(It's staring longingly towards the Honey Wreath)";
    v733 = "(Its buzz sounds woefully disappointed)";
    v734 = {
        Text = "Buzz bzz zuh... zz...", 
        EndCutscene = true
    };
    v735 = "ZUHZZ BUZZUH!";
    v6(v729, 1, v730, v731, v732, v741, v733, v734, v735);
    v728.Say = v729;
    v727.Start = v728;
    v727.Ongoing = nil;
    v728 = {};
    v729 = {};
    v730 = "Bzz zzuh zuh!";
    v731 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)"
    };
    v741 = nil;
    v733 = nil;
    v734 = "Honey Bee Wreath";
    v735 = nil;
    v736 = nil;
    local l_v734_1 = v734 --[[ copy: 12 -> 21 ]];
    local l_v735_1 = v735 --[[ copy: 13 -> 22 ]];
    local l_v736_1 = v736 --[[ copy: 14 -> 23 ]];
    do
        local l_v741_0, l_v733_1 = v741, v733;
        v732 = function() --[[ Line: 10 ]]
            -- upvalues: l_v734_1 (copy), l_v733_1 (ref), l_v741_0 (ref), l_v735_1 (copy), l_v736_1 (copy)
            local v756 = require(game.ReplicatedStorage.CameraTools);
            local v757 = game.Workspace.Toys[l_v734_1];
            if not l_v733_1 then
                l_v733_1 = "CameraTarget";
            end;
            local l_v757_FirstChild_0 = v757:FindFirstChild(l_v733_1);
            local l_Position_30 = l_v757_FirstChild_0.Position;
            if not l_v741_0 then
                l_v741_0 = "CameraPos";
            end;
            local l_WorldPosition_30 = l_v757_FirstChild_0:FindFirstChild(l_v741_0).WorldPosition;
            local v761 = v756.GetActiveCFrame();
            local v762 = CFrame.new(l_WorldPosition_30, l_Position_30);
            return (v756.Cutscenes.ZoomDisplay(v761, v762, l_v735_1 or 1, l_v736_1 or 9999999999999));
        end;
    end;
    v731.Cutscene = v732;
    v731.DelayPresses = 1;
    v731.Action = function() --[[ Line: 6191 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("HoneyBeeXmas24B");
    end;
    v732 = "(Its smile grows more and more grotesquely wide)";
    v741 = {
        Text = "BUZZZUH!!", 
        Action = function() --[[ Line: 6198 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("HoneyBeeXmas24B");
        end
    };
    v733 = "(Pure satisfaction can be felt in the bee's gaze)";
    v734 = "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.";
    v735 = {
        Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.", 
        EndCutscene = true
    };
    v736 = "(You aren't sure what the bee is trying to say)";
    v737 = "(But somehow you can sense that the Honey Wreath will now grant x2 honey)";
    local v763 = "(And that it'll summon a Lvl 20 Honey Bee with each use... maybe)";
    local v764 = "Buzz buzz!";
    v6(v729, 1, v730, v731, v732, v741, v733, v734, v735, v736, v737, v763, v764);
    v728.Say = v729;
    v727.Finish = v728;
    v717:AddOverrideEvent(v727);
end;
v7.InitBubbleBeeMan = function(v765) --[[ Line: 6227 ]] --[[ Name: InitBubbleBeeMan ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v766 = {
        {
            Type = "Give Presents", 
            Amount = 16
        }
    };
    v765:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Bubble Bee ManXmas2024B"
                }
            }
        }, 
        Start = {
            Say = {
                "Bub bub bub"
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
                            "Bubble Bee ManXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBubble Bee ManXmas2024B", 
                Action = function(v767) --[[ Line: 6274 ]] --[[ Name: Action ]]
                    -- upvalues: v766 (copy)
                    local v768 = require(game.ServerStorage.PlayerTools);
                    if not v768.CheckStatReqs(v767, v766) then
                        return;
                    else
                        local v769 = v768.GetStats(v767);
                        if not v769 then
                            return;
                        else
                            v768.GivePresent(v767, "Bubble Bee ManXmas2024B");
                            v768.Alert(v767, "\240\159\142\129 Bubble Bee Man has given you some gifts! \240\159\142\129", "Festive");
                            local v770 = {
                                {
                                    Category = "Eggs", 
                                    Type = "Box-O-Frogs", 
                                    Amount = 9, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "RoboPass", 
                                    Amount = 4, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "Brick", 
                                    Amount = 2, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "BuoyantBeeJelly", 
                                    Amount = 1, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "GingerbreadBear", 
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
                                    Type = "Blue Boost", 
                                    Amount = 2
                                }
                            };
                            local v771 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v773 in ipairs(v770) do
                                v773.Alert = true;
                                v773.Logged = true;
                                if v771.CanGive(v773, v769, v767) then
                                    v771.Give(v773, v769, v767);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 6327 ]] --[[ Name: Say ]]
                        -- upvalues: v766 (copy)
                        if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v766) then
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
                                "Huhhhhh", 
                                "you did it. You actally did it", 
                                "You gave a [Present] to everyone else; And now you've got one left over", 
                                "Well ill be an offsale hat", 
                                "the madman. The legend. Good on ya good on y", 
                                "a", 
                                "Nd now its my turn.", 
                                "...(krumple krumple)...", 
                                "this box contains nothing but 6 mirrors glued to each side", 
                                "I gaze inside the box and see myself from multiple angles", 
                                "i hardly recognize myself,.,", 
                                "I wonder if this is really how peopple see me", 
                                "i Question if my left eyes pupil has always had white popping through like that", 
                                "I wonder why my nose consists of so few polygons", 
                                "(cough)", 
                                "I ask myself, why does my skin look like that", 
                                "I ask myself, if im an immortal honeyday god, why do i look so frail", 
                                "i feel it for the first time. The urgency of mortality", 
                                "The horror of corporeal embodiment --that i am only what i see,", 
                                "From a multitude of angles. that each mirror reflects just a small glimpse of that totality/", 
                                "A totality that I cant deny", 
                                "and I don't know if like that.", 
                                "..", 
                                "Thank you. This was the greatest gift of all'", 
                                "the gift of self-reflection.............", 
                                ",.....", 
                                "Sorry, having a moment here", 
                                "....", 
                                "So take my gift to you its,its the best thing I got", 
                                "it's. Well, just, juest go look at the tree..", 
                                "And leave myself, alone, with the reflection of me", 
                                "merry besmas"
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
    local l_l_Value_0_0 = l_Value_0;
    local v775 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "BeeBear24B_20"
                }
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Xmas2025Tracker", 
                        Amount = 15
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_l_Value_0_0
            }
        }, 
        Quest = {
            DisplayName = "B.B.M's Naughty List", 
            Name = "BBMXmas24B", 
            Theme = "Xmas", 
            Requirements = {
                {
                    Type = "Completed Quests", 
                    Quests = {
                        "BeeBear24B_20"
                    }
                }, 
                {
                    Type = "Have Items", 
                    Items = {
                        {
                            Category = "Eggs", 
                            Type = "Xmas2025Tracker", 
                            Amount = 15
                        }
                    }
                }, 
                {
                    Type = "Before Deadline", 
                    Deadline = l_l_Value_0_0
                }
            }, 
            Tasks = {
                {
                    Type = "Make Honey", 
                    Amount = 19999911999911, 
                    Farmed = true
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Mountain Top Field", 
                    Color = "Blue", 
                    Amount = 1800237627929
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Stump Field", 
                    Color = "White", 
                    Amount = 777931111111
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Gifted Bee", 
                    Amount = 3628448966423, 
                    Desc = "Collect 3,628,448,966,423 Pollen with Gifted Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Rare Bee", 
                    Amount = 777666555443, 
                    Desc = "Collect 777,666,555,443 Pollen with Rare Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bubble Bee", 
                    Amount = 222111000456, 
                    Desc = "Collect 222,111,000,456 Pollen with Bubble Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Brave Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Brave Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Rascal Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Rascal Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bumble Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Bumble Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Looker Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Looker Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Rad Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Rad Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Cool Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Cool Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Stubborn Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Stubborn Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bomber Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Bomber Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Hasty Bee", 
                    Amount = 17000000000, 
                    Desc = "Collect 17,000,000,000 Pollen with Hasty Bees."
                }, 
                {
                    Type = "Collect Goo", 
                    Amount = 1800737368669
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Red", 
                    Amount = 439282446968
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Blue Flower Field", 
                    Amount = 404404404
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Mixed Brick Field", 
                    Amount = 404404404
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Motivating", 
                    Amount = 2014687
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Beesmas Cheer", 
                    Amount = 239
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Duped Ability", 
                    Amount = 3210
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Epic Bee Ability", 
                    Amount = 4321
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Brick", 
                    Amount = 4568
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Snowbear", 
                    Amount = 3457, 
                    DisplayAsFrom = "Snowbears"
                }, 
                {
                    Type = "Pop Bubbles", 
                    Amount = 123457
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Happenings", 
                        "PoppedGoldBubbles"
                    }, 
                    Amount = 1989, 
                    Description = "Pop 1,989 Gold Bubbles."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "MarksInTriangulates", 
                    Amount = 1111, 
                    Description = "Capture 1,111 Marks in Triangulates."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "PreciseMarksSpawned", 
                    Amount = 333, 
                    Description = "Spawn 333 Precise Marks."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Coconut Combo BuffStacks", 
                    Amount = 10001, 
                    Description = "Collect 10,001 Stacks of Coconut Combo."
                }, 
                {
                    Type = "Have Total", 
                    Temporapy = true, 
                    Tag = "Mechsquito Toxin BuffStacks", 
                    Amount = 1001, 
                    Description = "Collect 1,001 Stacks of Mechsquito Toxin."
                }, 
                {
                    Type = "Use Items", 
                    Item = "GlitchedDrive", 
                    Amount = 14
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "WaxDestroys", 
                    Amount = 49, 
                    Description = "Destroy 49 Beequips with Caustic Waxes."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "NumBeeMutations", 
                    Amount = 48, 
                    Description = "Grant a Bee a Mutation 48 times."
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Legendary", 
                    Zone = "Pine Tree Forest", 
                    Amount = 4
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Level = 20, 
                    Amount = 20
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "DeathsBySource", 
                        "Ladybug"
                    }, 
                    Amount = 38, 
                    Description = "Die to a Ladybug 38 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "DeathsBySource", 
                        "Festive Nymph"
                    }, 
                    Amount = 9, 
                    Description = "Die to a Festive Nymph 9 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "DeathsBySource", 
                        "Cogturret Cog"
                    }, 
                    Amount = 4, 
                    Description = "Die to a Cogturret's Cog 4 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "DeathsBySource", 
                        "Party Cogmower"
                    }, 
                    Amount = 4, 
                    Description = "Die to a Party Cogmower 4 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "DeathsBySource", 
                        "Golden Cogmower"
                    }, 
                    Amount = 1, 
                    Description = "Die to a Golden Cogmower 1 time."
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Strawberry Field Stamp", 
                            "Rose Field Stamp", 
                            "Pumpkin Patch Stamp", 
                            "Cactus Field Stamp", 
                            "Mountain Top Field Stamp", 
                            "Hub Field Stamp", 
                            "Coconut Field Stamp", 
                            "Dandelion Field Stamp", 
                            "Mushroom Field Stamp", 
                            "Blue Flower Field Stamp", 
                            "Sunflower Field Stamp", 
                            "Clover Field Stamp", 
                            "Pineapple Patch Stamp", 
                            "Bamboo Field Stamp"
                        }, 
                        Amount = 2
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Right Gold Swirl Fleuron", 
                            "Right Shining Diamond Fleuron", 
                            "Right Mythic Gem Fleuron"
                        }, 
                        Amount = 2
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Left Gold Swirl Fleuron", 
                            "Left Shining Diamond Fleuron", 
                            "Left Mythic Gem Fleuron"
                        }, 
                        Amount = 2
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Flying Bee Bear", 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Ant Field Stamp", 
                            "Festive Pea"
                        }, 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Flying Festive Bee", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Tadpole", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Prismatic Mushroom", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 21
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 40023627477283
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "SunflowerSeed", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "JellyBeans", 
                    Amount = 644, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Box-O-Frogs", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "NectarShowerVial", 
                    Amount = 7, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "NectarTester", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "DebugWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "GiftedBubbleBee", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_l_Value_0_0
        }, 
        Unready = {
            Say = {
                "What", 
                "??? ? ?", 
                "What the what", 
                "The. What the?", 
                "I can see it all. All of it.", 
                "I'm the spirit of surveilence itself. THE all seeing consciousness", 
                "THE one who knows if you've been bad or good", 
                "but even I can't see the reason why we're doing beesmas again so soon", 
                "I aint ready for this. MOr importantly ---", 
                "You aint ready for me, honeypaws. If you want to jingle with Bubble Claus..s.", 
                "   You;ve got to set the stage just right", 
                "Complete EVERY other Beesmas quest (theyre in the game now)", 
                "And only then will things start get real.", 
                "now if you'll excuse me..", 
                "I have to come up with some, ridiculous stuff for your to do eventually"
            }
        }
    };
    local v776 = {};
    local v777 = {};
    local v778 = "Some of us.. some o fyou are good folk. Plain good folk.";
    local v779 = "But some of yall are BAD to the core.";
    local v780 = "It's up to me to sort the ripe from the rotten";
    local v781 = "(cough)";
    local v782 = "Whose been a festive fuji... whose been a naughty.. granny smith...";
    local v783 = "You oughta know.";
    local v784 = "Cause you finished just about everything this beamsmas. And found a server version 563+";
    local v785 = "Good Job  \240\159\145\141";
    local v786 = "Now you get to be judge, jury, and... maybe executioner too";
    local v787 = "But who are we going to exe -- who are we punishing this year?";
    local v788 = "EERrrrr";
    local v789 = {
        Text = "lets find out"
    };
    local v790 = nil;
    local v791 = nil;
    local v792 = "Naughty List";
    local v793 = 1;
    local v794 = nil;
    local l_v792_0 = v792 --[[ copy: 23 -> 26 ]];
    local v796;
    do
        local l_v790_0, l_v791_0 = v790, v791;
        v796 = function() --[[ Line: 10 ]]
            -- upvalues: l_v792_0 (copy), l_v791_0 (ref), l_v790_0 (ref), v793 (copy), v794 (copy)
            local v799 = require(game.ReplicatedStorage.CameraTools);
            local v800 = game.Workspace.Toys[l_v792_0];
            if not l_v791_0 then
                l_v791_0 = "CameraTarget";
            end;
            local l_v800_FirstChild_0 = v800:FindFirstChild(l_v791_0);
            local l_Position_31 = l_v800_FirstChild_0.Position;
            if not l_v790_0 then
                l_v790_0 = "CameraPos";
            end;
            local l_WorldPosition_31 = l_v800_FirstChild_0:FindFirstChild(l_v790_0).WorldPosition;
            local v804 = v799.GetActiveCFrame();
            local v805 = CFrame.new(l_WorldPosition_31, l_Position_31);
            return (v799.Cutscenes.ZoomDisplay(v804, v805, v793 or 1, v794 or 9999999999999));
        end;
    end;
    v789.Cutscene = v796;
    v789.DelayPresses = 1;
    v796 = "this is the nauty list. Everyone who sinned over the last 300 days goes on it";
    v790 = "And only WE can determine if they sinned";
    v791 = "i've been watching every1 all year and basically I forgot who did what";
    v792 = "what the heck idd you expect..";
    v6(v777, 1, v778, v779, v780, v781, v782, v783, v784, v785, v786, v787, v788, v789, v796, v790, v791, v792);
    v778 = "Theres like 8 billion roblox accounts and im watchi ng all of them at once";
    v779 = "Naiughty bots distracting me";
    v780 = "But if you complete this. If you do thjis";
    v781 = "If you do these things Onett facerolled onto his keyboard";
    v782 = "It just might retrigger my memory and he;olp me finish the Naughty List finally this april.";
    v783 = {
        Text = "Let's judge everyone from the moral high ground of the top of the bear gate", 
        EndCutscene = true
    };
    v784 = "You've earned that right, cause you saved beamsmas after all";
    v785 = "(*cough)";
    v786 = "Just get to it before you get the coal";
    v6(v777, 17, v778, v779, v780, v781, v782, v783, v784, v785, v786);
    v776.Say = v777;
    v775.Start = v776;
    v775.Ongoing = {
        Say = {
            "I'm spying on high profile politicians"
        }
    };
    v776 = {};
    v777 = {};
    v778 = "Watching literally everyone all year long makes me feel sick";
    v779 = "Why do we do the thins we do? Why were we put on this planet. Just to be naughty???";
    v780 = "And all the nice things too, like, why......";
    v781 = "Err";
    v782 = "Like, it's kind of cool I guess. But also.... who cares";
    v783 = "Anyways, list em off. Whose been naughty???";
    v784 = {
        Text = "Stick their names on the list for everyone to see"
    };
    v786 = nil;
    v787 = nil;
    v788 = "Naughty List";
    v789 = nil;
    v796 = nil;
    local l_v788_0 = v788 --[[ copy: 18 -> 27 ]];
    local l_v789_0 = v789 --[[ copy: 19 -> 28 ]];
    local l_v796_0 = v796 --[[ copy: 20 -> 29 ]];
    do
        local l_v786_0, l_v787_0 = v786, v787;
        v785 = function() --[[ Line: 10 ]]
            -- upvalues: l_v788_0 (copy), l_v787_0 (ref), l_v786_0 (ref), l_v789_0 (copy), l_v796_0 (copy)
            local v811 = require(game.ReplicatedStorage.CameraTools);
            local v812 = game.Workspace.Toys[l_v788_0];
            if not l_v787_0 then
                l_v787_0 = "CameraTarget";
            end;
            local l_v812_FirstChild_0 = v812:FindFirstChild(l_v787_0);
            local l_Position_32 = l_v812_FirstChild_0.Position;
            if not l_v786_0 then
                l_v786_0 = "CameraPos";
            end;
            local l_WorldPosition_32 = l_v812_FirstChild_0:FindFirstChild(l_v786_0).WorldPosition;
            local v816 = v811.GetActiveCFrame();
            local v817 = CFrame.new(l_WorldPosition_32, l_Position_32);
            return (v811.Cutscenes.ZoomDisplay(v816, v817, l_v789_0 or 1, l_v796_0 or 9999999999999));
        end;
    end;
    v784.Cutscene = v785;
    v784.DelayPresses = 1;
    v784.Action = function() --[[ Line: 7181 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BBMXmas24B");
    end;
    v785 = "Don't.. well, don't dox them though, maybe blank out some of the letters..";
    v786 = "Whatever...";
    v787 = "rr";
    v788 = "...(scribble scribble)...";
    v789 = "Dang thats a lot of names";
    v796 = {
        Text = "allllllrigh t", 
        Action = function() --[[ Line: 7192 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BBMXmas24B");
        end
    };
    v790 = "Looks like we've got a 84% naughty rate. Down from last years 100%. the world is healing";
    v791 = "Probably becaeus you and your bees. The joy of your bees.";
    v792 = "How much you believe in me or whatever";
    v6(v777, 1, v778, v779, v780, v781, v782, v783, v784, v785, v786, v787, v788, v789, v796, v790, v791, v792);
    v778 = "Blind faith in the power of doing whatever quest I make you do and what not";
    v779 = "Bless you. Bless your weird dedicated soul";
    v780 = "imma go punish everyone you just narcd on";
    v781 = "You can help too, just use that list";
    v782 = "merry beamsmas";
    v6(v777, 17, v778, v779, v780, v781, v782);
    v776.Say = v777;
    v775.Finish = v776;
    v765:AddEvent(v775);
end;
v7.InitSunBear = function(v818) --[[ Line: 7297 ]] --[[ Name: InitSunBear ]]
    -- upvalues: l_Value_0 (copy)
    v818:AddOverrideEvent({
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
                Deadline = l_Value_0
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Sun BearXmas2024B"
                }
            }
        }, 
        Start = {
            Say = {
                "I'm just chilling."
            }
        }, 
        Options = {
            {
                Text = "Give Present to Sun Bear.", 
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
                            "Sun BearXmas2024B"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentSun BearXmas2024B", 
                Action = function(v819) --[[ Line: 7334 ]] --[[ Name: Action ]]
                    local v820 = require(game.ServerStorage.PlayerTools);
                    local v821 = v820.GetStats(v819);
                    if not v821 then
                        return;
                    else
                        v820.GivePresent(v819, "Sun BearXmas2024B");
                        v820.Alert(v819, "\240\159\142\129 Sun Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v822 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "JellyBeans", 
                                Amount = 15, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Steering Wheel"
                            }, 
                            {
                                Category = "Buff", 
                                Type = "Clover Field Boost", 
                                Amount = 3
                            }
                        };
                        local v823 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v825 in ipairs(v822) do
                            v825.Alert = true;
                            v825.Logged = true;
                            if v823.CanGive(v825, v821, v819) then
                                v823.Give(v825, v821, v819);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Really cool of you to think of giving a [Present] to a tourist like me!", 
                        "Guess as long as I'm here, I should participate in the festivities.", 
                        "Well, what'd you get me?", 
                        "...(krumple krumple)...", 
                        "Haha! It's a Bee Swarm Simulator bumper sticker!", 
                        "This'll go great on the back of my RV.", 
                        "Another fine piece of my traveling memorabilia.", 
                        "And hey, I'm no jerk. Of course I got you something too:", 
                        "It's the [Steering Wheel Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+5% Pollen from Legendary Bees", 
                        "And +5% Ability Token Lifespan!", 
                        "That thing's one of a kind. Consider yourself lucky.", 
                        "I'm glad I stuck around! Merry Beesmas, as they say around here!"
                    }
                }
            }, 
            {
                Text = "Talk to Sun Bear."
            }
        }
    });
end;
return v7;