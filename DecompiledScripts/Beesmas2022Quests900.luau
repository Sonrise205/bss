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
local l_Value_0 = game.ReplicatedStorage.Xmas2022Deadline.Value;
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
                    "Mother BearXmas2022"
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
                            "Mother BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentMother BearXmas2022", 
                Action = function(v24) --[[ Line: 73 ]] --[[ Name: Action ]]
                    local v25 = require(game.ServerStorage.PlayerTools);
                    local v26 = v25.GetStats(v24);
                    if not v26 then
                        return;
                    else
                        v25.GivePresent(v24, "Mother BearXmas2022");
                        v25.Alert(v24, "\240\159\142\129 Mother Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v27 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Glitter", 
                                Amount = 2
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
                        "Oh! What's this?", 
                        "A present for me? You're the sweetest!", 
                        "...(krumple krumple)...", 
                        "Oooh! An adorable Puppy Bee Pillow!", 
                        "The Puppy Bee and I share a special connection: we're both about bond with bees.", 
                        "That was very thoughtful of you!", 
                        "No [Reindeer Antlers] on it though. Maybe next year? *wink wink*", 
                        "Hehe. Well, I've also got some gifts for you:", 
                        "A [Gingerbread Bear], a some [Glitter]...", 
                        "And the [Stuffed Heart Ornament]!", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Strawberry Field", 
                        "And +10% Pollen from Bees!", 
                        "Can't wait to test my new pillow out tonight. Merry Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Mother Bear."
            }
        }
    });
    local v31 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "MotherBearXmas22", 
            DisplayName = "Mother Bear's Gingerbread House", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Make Honey", 
                    Amount = 5000, 
                    Farmed = true
                }, 
                {
                    Type = "Collect Goo", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Treat", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Strawberry", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Gumdrops", 
                    Amount = 1
                }, 
                {
                    Type = "Share Jelly Beans", 
                    Amount = 1
                }
            }, 
            GiveOnStart = {
                {
                    Category = "Eggs", 
                    Type = "JellyBeans", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 5
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glitter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v32 = {};
    local v33 = {};
    local v34 = "Sweets are great for eating, but also for decorating and having some fun!";
    local v35 = "My favorite Beesmas activity has to be building Gingerbread Houses";
    local v36 = {
        Text = "But I'm struggling a little bit this year. I'm not the craftiest, but I try!"
    };
    local v37 = nil;
    local v38 = nil;
    local v39 = "Gingerbread House";
    local v40 = nil;
    local v41 = nil;
    local l_v39_0 = v39 --[[ copy: 12 -> 22 ]];
    local l_v40_0 = v40 --[[ copy: 13 -> 23 ]];
    local l_v41_0 = v41 --[[ copy: 14 -> 24 ]];
    local v45;
    do
        local l_v37_0, l_v38_0 = v37, v38;
        v45 = function() --[[ Line: 10 ]]
            -- upvalues: l_v39_0 (copy), l_v38_0 (ref), l_v37_0 (ref), l_v40_0 (copy), l_v41_0 (copy)
            local v48 = require(game.ReplicatedStorage.CameraTools);
            local v49 = game.Workspace.Toys[l_v39_0];
            if not l_v38_0 then
                l_v38_0 = "CameraTarget";
            end;
            local l_v49_FirstChild_0 = v49:FindFirstChild(l_v38_0);
            local l_Position_1 = l_v49_FirstChild_0.Position;
            if not l_v37_0 then
                l_v37_0 = "CameraPos";
            end;
            local l_WorldPosition_1 = l_v49_FirstChild_0:FindFirstChild(l_v37_0).WorldPosition;
            local v53 = v48.GetActiveCFrame();
            local v54 = CFrame.new(l_WorldPosition_1, l_Position_1);
            return (v48.Cutscenes.ZoomDisplay(v53, v54, l_v40_0 or 1, l_v41_0 or 9999999999999));
        end;
    end;
    v36.Cutscene = v45;
    v36.DelayPresses = 1;
    v45 = "Say, would you and your bees be willing to help me complete this year's house?";
    v37 = "If we work as a team, I think we can still salvage it!";
    v38 = "I'll need you to collect some pollen, and a few different ingredients.";
    v39 = "We'll also need a little bit of teamwork tie it all together!";
    v40 = "Take these [Jelly Beans] and share them with another player by using the beans in a flower field.";
    v41 = "When you use [Jelly Beans], you scatter helpful Jelly Bean buff tokens for others to collect!";
    local v55 = "When they collect your tokens, you BOTH benefit!";
    local v56 = "Tis the season for giving, after all! Now let's make that house!";
    local v57 = "Make 5,000 Honey...";
    local v58 = "Collect 100 Goo...";
    local v59 = "Collect 10 [Treats]...";
    local v60 = "Collect 5 [Strawberries]";
    local v61 = "Collect 1 [Gumdrops]...";
    v6(v33, 1, v34, v35, v36, v45, v37, v38, v39, v40, v41, v55, v56, v57, v58, v59, v60, v61);
    v34 = "And Share 1 Jelly Bean Token with another player!";
    v6(v33, 17, v34);
    v32.Say = v33;
    v31.Start = v32;
    v32 = {};
    v33 = {};
    v34 = "Perfect! This ought to do!";
    v35 = {
        Text = "Let's just stack it all together and..."
    };
    v45 = nil;
    v37 = nil;
    v38 = "Gingerbread House";
    v39 = nil;
    v40 = nil;
    local l_v38_1 = v38 --[[ copy: 11 -> 25 ]];
    local l_v39_1 = v39 --[[ copy: 12 -> 26 ]];
    local l_v40_1 = v40 --[[ copy: 13 -> 27 ]];
    do
        local l_v45_0, l_v37_1 = v45, v37;
        v36 = function() --[[ Line: 10 ]]
            -- upvalues: l_v38_1 (copy), l_v37_1 (ref), l_v45_0 (ref), l_v39_1 (copy), l_v40_1 (copy)
            local v67 = require(game.ReplicatedStorage.CameraTools);
            local v68 = game.Workspace.Toys[l_v38_1];
            if not l_v37_1 then
                l_v37_1 = "CameraTarget";
            end;
            local l_v68_FirstChild_0 = v68:FindFirstChild(l_v37_1);
            local l_Position_2 = l_v68_FirstChild_0.Position;
            if not l_v45_0 then
                l_v45_0 = "CameraPos";
            end;
            local l_WorldPosition_2 = l_v68_FirstChild_0:FindFirstChild(l_v45_0).WorldPosition;
            local v72 = v67.GetActiveCFrame();
            local v73 = CFrame.new(l_WorldPosition_2, l_Position_2);
            return (v67.Cutscenes.ZoomDisplay(v72, v73, l_v39_1 or 1, l_v40_1 or 9999999999999));
        end;
    end;
    v35.Cutscene = v36;
    v35.DelayPresses = 1;
    v35.Action = function() --[[ Line: 260 ]] --[[ Name: Action ]]
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas22");
    end;
    v36 = {
        Text = "There! Looks adorable! And a bit tasty.", 
        Action = function() --[[ Line: 268 ]] --[[ Name: Action ]]
            require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas22");
        end
    };
    v45 = "Now that it's complete, the Gingerbread House will generate [Gingerbread Bears] for you!";
    v37 = "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].";
    v38 = "The [Gingerbread Bears] generate even if you forget to check the house.";
    v39 = "Whenever you do check it, it'll give all the stored [Gingerbread Bears] to you!";
    v40 = "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!";
    v41 = "In addition, you can also use them to purchase special things in Bee Bear's Catalog.";
    v55 = "They're only here during this time of year, so be sure to stock up!";
    v6(v33, 1, v34, v35, v36, v45, v37, v38, v39, v40, v41, v55);
    v32.Say = v33;
    v31.Finish = v32;
    v23:AddOverrideEvent(v31);
end;
v7.InitBlackBear = function(v74) --[[ Line: 289 ]] --[[ Name: InitBlackBear ]]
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
                    "Black BearXmas2022"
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
                            "Black BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBlack BearXmas2022", 
                Action = function(v75) --[[ Line: 325 ]] --[[ Name: Action ]]
                    local v76 = require(game.ServerStorage.PlayerTools);
                    local v77 = v76.GetStats(v75);
                    if not v77 then
                        return;
                    else
                        v76.GivePresent(v75, "Black BearXmas2022");
                        v76.Alert(v75, "\240\159\142\129 Black Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v78 = {
                            {
                                Category = "Eggs", 
                                Type = "RoyalJelly", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "SmoothDice", 
                                Amount = 3, 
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
                        "What've you gotten me this year?", 
                        "I'll bet it's something special.", 
                        "...(krumple krumple)...", 
                        "Wow! 12 Honey-glazed donuts, with Beesmas sprinkles!!", 
                        "You know, they don't always use the best honey on these things.", 
                        "Companies are always trying to cut cost.", 
                        "But I'm not complaining. I'll savor these for sure!", 
                        "Thank you so much! Now here's your present: it's the [Honey Jar Ornament]!", 
                        "With this on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Sunflower Field", 
                        "and +5% Honey Per Pollen!", 
                        "Enjoy! And Happy Honeydays!"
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
            Name = "BlackBearXmas22", 
            DisplayName = "Black Bear's Honey Wreath", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 1000
                }, 
                {
                    Type = "Make Honey", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Sunflower Seed", 
                    Amount = 3
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Leaves", 
                    Amount = 1, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Snowflake", 
                    Amount = 3
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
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
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "PaperPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "FieldDice", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 20
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v83 = {};
    local v84 = {};
    local v85 = "You'd think all this snow would make it hard to make honey.";
    local v86 = "You'd be wrong! With winter comes the Honeydays! The best time of the year!";
    local v87 = "Every year, us bears celebrate Beesmas by decorating the map.";
    local v88 = "Those decorations aren't just for looks: they help you make more honey!";
    local v89 = "Every year, I put up a Wreath to motivate everyone,";
    local v90 = {
        Text = "But as you can see, it's looking a bit generic."
    };
    local v91 = nil;
    local v92 = nil;
    local v93 = "Honey Wreath";
    local v94 = nil;
    local v95 = nil;
    local l_v93_0 = v93 --[[ copy: 15 -> 22 ]];
    local l_v94_0 = v94 --[[ copy: 16 -> 23 ]];
    local l_v95_0 = v95 --[[ copy: 17 -> 24 ]];
    local v99;
    do
        local l_v91_0, l_v92_0 = v91, v92;
        v99 = function() --[[ Line: 10 ]]
            -- upvalues: l_v93_0 (copy), l_v92_0 (ref), l_v91_0 (ref), l_v94_0 (copy), l_v95_0 (copy)
            local v102 = require(game.ReplicatedStorage.CameraTools);
            local v103 = game.Workspace.Toys[l_v93_0];
            if not l_v92_0 then
                l_v92_0 = "CameraTarget";
            end;
            local l_v103_FirstChild_0 = v103:FindFirstChild(l_v92_0);
            local l_Position_3 = l_v103_FirstChild_0.Position;
            if not l_v91_0 then
                l_v91_0 = "CameraPos";
            end;
            local l_WorldPosition_3 = l_v103_FirstChild_0:FindFirstChild(l_v91_0).WorldPosition;
            local v107 = v102.GetActiveCFrame();
            local v108 = CFrame.new(l_WorldPosition_3, l_Position_3);
            return (v102.Cutscenes.ZoomDisplay(v107, v108, l_v94_0 or 1, l_v95_0 or 9999999999999));
        end;
    end;
    v90.Cutscene = v99;
    v90.DelayPresses = 1;
    v99 = "If you and your bees help me decorate it, we'll all be able to admire it.";
    v91 = {
        Text = "Once it's done, you'll see why it's so helpful!", 
        EndCutscene = true
    };
    v92 = "Collect 1,000 White pollen...";
    v93 = "Make 1,000 Honey...";
    v94 = "Collect 10 Honey Tokens...";
    v95 = "And collect 3 [Sunflower Seed] Tokens...";
    local v109 = "And collect 1 Token from Leaves...";
    local v110 = "(Keep an eye out for Leaves that pop out of flowers. Dig from those flowers for Tokens!)";
    local v111 = "And collect and use 3 [Snowflake] Tokens!";
    local v112 = "(You can find [Snowflakes] falling in the flower fields.)";
    v6(v84, 1, v85, v86, v87, v88, v89, v90, v99, v91, v92, v93, v94, v95, v109, v110, v111, v112);
    v83.Say = v84;
    v82.Start = v83;
    v82.Ongoing = nil;
    v83 = {};
    v84 = {};
    v85 = "You gathered the ingredients, now I'll do the hard work.";
    v86 = {
        Text = "...(cut cut)...(snip snip)..."
    };
    v88 = nil;
    v89 = nil;
    v90 = "Honey Wreath";
    v99 = nil;
    v91 = nil;
    local l_v90_0 = v90 --[[ copy: 11 -> 25 ]];
    local l_v99_0 = v99 --[[ copy: 12 -> 26 ]];
    local l_v91_1 = v91 --[[ copy: 13 -> 27 ]];
    do
        local l_v88_0, l_v89_0 = v88, v89;
        v87 = function() --[[ Line: 10 ]]
            -- upvalues: l_v90_0 (copy), l_v89_0 (ref), l_v88_0 (ref), l_v99_0 (copy), l_v91_1 (copy)
            local v118 = require(game.ReplicatedStorage.CameraTools);
            local v119 = game.Workspace.Toys[l_v90_0];
            if not l_v89_0 then
                l_v89_0 = "CameraTarget";
            end;
            local l_v119_FirstChild_0 = v119:FindFirstChild(l_v89_0);
            local l_Position_4 = l_v119_FirstChild_0.Position;
            if not l_v88_0 then
                l_v88_0 = "CameraPos";
            end;
            local l_WorldPosition_4 = l_v119_FirstChild_0:FindFirstChild(l_v88_0).WorldPosition;
            local v123 = v118.GetActiveCFrame();
            local v124 = CFrame.new(l_WorldPosition_4, l_Position_4);
            return (v118.Cutscenes.ZoomDisplay(v123, v124, l_v99_0 or 1, l_v91_1 or 9999999999999));
        end;
    end;
    v86.Cutscene = v87;
    v86.DelayPresses = 1;
    v86.Action = function() --[[ Line: 484 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BlackBearXmas22");
    end;
    v87 = {
        Text = "Ta-dah! The Honey Wreath!", 
        Action = function() --[[ Line: 491 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BlackBearXmas22");
        end
    };
    v88 = "It looks even better than I imagined.";
    v89 = "Now that it's done, you may admire it once every 30 minutes.";
    v90 = "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!";
    v99 = {
        Text = "That'll certainly speed up your honeymaking.", 
        EndCutscene = true
    };
    v91 = "Things are starting to look festive around here!";
    v92 = "If you talk to the other bears, I'm sure they'll have other Beesmas decorations to work on.";
    v93 = "Merry Beesmas!";
    v6(v84, 1, v85, v86, v87, v88, v89, v90, v99, v91, v92, v93);
    v83.Say = v84;
    v82.Finish = v83;
    v74:AddOverrideEvent(v82);
end;
v7.InitBrownBear = function(v125) --[[ Line: 515 ]] --[[ Name: InitBrownBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v125:AddOverrideEvent({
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
                    "Brown BearXmas2022"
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
                            "Brown BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBrown BearXmas2022", 
                Action = function(v126) --[[ Line: 553 ]] --[[ Name: Action ]]
                    local v127 = require(game.ServerStorage.PlayerTools);
                    local v128 = v127.GetStats(v126);
                    if not v128 then
                        return;
                    else
                        v127.GivePresent(v126, "Brown BearXmas2022");
                        v127.Alert(v126, "\240\159\142\129 Brown Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v129 = {
                            {
                                Category = "Eggs", 
                                Type = "RoyalJelly", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Glue", 
                                Amount = 2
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
                        local v130 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v132 in ipairs(v129) do
                            v132.Alert = true;
                            v132.Logged = true;
                            if v130.CanGive(v132, v128, v126) then
                                v130.Give(v132, v128, v126);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Maybe your present will help warm me up! Can't wait to find out.", 
                        "...(krumple krumple)...", 
                        "Whoa! A $25 Ubear Eats gift card!", 
                        "I'm ordering some warm soup and hot cocoa right away. I hope they deliver to ROBLOX games...", 
                        "Thanks bud. Now check out what I got you, some [Royal Jelly], a [Glue]...", 
                        "And the [Royal Jelly Ornament]!", 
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
    local v133 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "BrownBearXmas22", 
            DisplayName = "Brown Bear's Stockings", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Mushroom Field", 
                    Amount = 8000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Flower Field", 
                    Amount = 8000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Ladybug", 
                    Amount = 25, 
                    DisplayAsFrom = "Ladybugs"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Rhino Beetle", 
                    Amount = 25, 
                    DisplayAsFrom = "Rhino Beetles"
                }, 
                {
                    Type = "Use Items", 
                    Amount = 1, 
                    Item = "FieldDice"
                }, 
                {
                    Type = "Use Items", 
                    Amount = 1, 
                    Item = "Micro-Converter"
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 30000
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "AtomicTreat", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Whirligig", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v134 = {};
    local v135 = {};
    local v136 = "Hey there bud! Merry Beesmas!";
    local v137 = "I've been working overtime to try to put together something special for you beekeepers...";
    local v138 = {
        Text = "But I'm falling a bit behind, heh."
    };
    local v139 = nil;
    local v140 = nil;
    local v141 = "Stockings";
    local v142 = nil;
    local v143 = nil;
    local l_v141_0 = v141 --[[ copy: 12 -> 18 ]];
    local l_v142_0 = v142 --[[ copy: 13 -> 19 ]];
    local l_v143_0 = v143 --[[ copy: 14 -> 20 ]];
    local v147;
    do
        local l_v139_0, l_v140_0 = v139, v140;
        v147 = function() --[[ Line: 10 ]]
            -- upvalues: l_v141_0 (copy), l_v140_0 (ref), l_v139_0 (ref), l_v142_0 (copy), l_v143_0 (copy)
            local v150 = require(game.ReplicatedStorage.CameraTools);
            local v151 = game.Workspace.Toys[l_v141_0];
            if not l_v140_0 then
                l_v140_0 = "CameraTarget";
            end;
            local l_v151_FirstChild_0 = v151:FindFirstChild(l_v140_0);
            local l_Position_5 = l_v151_FirstChild_0.Position;
            if not l_v139_0 then
                l_v139_0 = "CameraPos";
            end;
            local l_WorldPosition_5 = l_v151_FirstChild_0:FindFirstChild(l_v139_0).WorldPosition;
            local v155 = v150.GetActiveCFrame();
            local v156 = CFrame.new(l_WorldPosition_5, l_Position_5);
            return (v150.Cutscenes.ZoomDisplay(v155, v156, l_v142_0 or 1, l_v143_0 or 9999999999999));
        end;
    end;
    v138.Cutscene = v147;
    v138.DelayPresses = 1;
    v147 = "See, those hooks are made for Stockings, and that's just what we'll do.";
    v139 = "Help me stuff those Stockings, and some [Royal Jelly] I'll give to you.";
    v140 = "Here's what we'll need:";
    v141 = {
        Text = "Collect 8,000 pollen from the Mushroom Field...", 
        EndCutscene = true
    };
    v142 = "Collect 8,000 pollen from the Blue Flower Field...";
    v143 = "Collect 25 Tokens from Ladybugs...";
    local v157 = "Collect 25 Tokens from Rhino Beetles...";
    local v158 = "Use 1 [Field Dice]...";
    local v159 = "And use 1 [Micro-Converter]!";
    v6(v135, 1, v136, v137, v138, v147, v139, v140, v141, v142, v143, v157, v158, v159);
    v134.Say = v135;
    v133.Start = v134;
    v133.Ongoing = nil;
    v134 = {};
    v135 = {};
    v136 = "That's all we need. Lets just stuff em right up!";
    v137 = {
        Text = "We're putting a little bit of everything in these..."
    };
    v147 = nil;
    v139 = nil;
    v140 = "Stockings";
    v141 = nil;
    v142 = nil;
    local l_v140_1 = v140 --[[ copy: 11 -> 21 ]];
    local l_v141_1 = v141 --[[ copy: 12 -> 22 ]];
    local l_v142_1 = v142 --[[ copy: 13 -> 23 ]];
    do
        local l_v147_0, l_v139_1 = v147, v139;
        v138 = function() --[[ Line: 10 ]]
            -- upvalues: l_v140_1 (copy), l_v139_1 (ref), l_v147_0 (ref), l_v141_1 (copy), l_v142_1 (copy)
            local v165 = require(game.ReplicatedStorage.CameraTools);
            local v166 = game.Workspace.Toys[l_v140_1];
            if not l_v139_1 then
                l_v139_1 = "CameraTarget";
            end;
            local l_v166_FirstChild_0 = v166:FindFirstChild(l_v139_1);
            local l_Position_6 = l_v166_FirstChild_0.Position;
            if not l_v147_0 then
                l_v147_0 = "CameraPos";
            end;
            local l_WorldPosition_6 = l_v166_FirstChild_0:FindFirstChild(l_v147_0).WorldPosition;
            local v170 = v165.GetActiveCFrame();
            local v171 = CFrame.new(l_WorldPosition_6, l_Position_6);
            return (v165.Cutscenes.ZoomDisplay(v170, v171, l_v141_1 or 1, l_v142_1 or 9999999999999));
        end;
    end;
    v137.Cutscene = v138;
    v137.DelayPresses = 1;
    v137.Action = function() --[[ Line: 721 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BrownBearXmas22");
    end;
    v138 = {
        Text = "Alright!", 
        Action = function() --[[ Line: 728 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BrownBearXmas22");
        end
    };
    v147 = "Those are some well-stuffed Stockings! Double-stuffed with Beesmas fluff!";
    v139 = "Now that there up there, you can use the Stockings once every hour.";
    v140 = "You'll get 3 suprises each time, and you never know what they'll be!";
    v141 = "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.";
    v142 = {
        Text = "Thanks for the help bud! Happy Honeydays!", 
        EndCutscene = true
    };
    v6(v135, 1, v136, v137, v138, v147, v139, v140, v141, v142);
    v134.Say = v135;
    v133.Finish = v134;
    v125:AddOverrideEvent(v133);
end;
v7.InitPandaBear = function(v172) --[[ Line: 749 ]] --[[ Name: InitPandaBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v172:AddOverrideEvent({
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
                    "Panda BearXmas2022"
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
                            "Panda BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPanda BearXmas2022", 
                Action = function(v173) --[[ Line: 788 ]] --[[ Name: Action ]]
                    local v174 = require(game.ServerStorage.PlayerTools);
                    local v175 = v174.GetStats(v173);
                    if not v175 then
                        return;
                    else
                        v174.GivePresent(v173, "Panda BearXmas2022");
                        v174.Alert(v173, "\240\159\142\129 Panda Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v176 = {
                            {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Stinger", 
                                Amount = 10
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
                        local v177 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v179 in ipairs(v176) do
                            v179.Alert = true;
                            v179.Logged = true;
                            if v177.CanGive(v179, v175, v173) then
                                v177.Give(v179, v175, v173);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "I can't help but feel like there's something wrong this Beesmas.", 
                        "Something... robotic and menacing.", 
                        "Let's exchange presents quickly. We might not have much time.", 
                        "...(krumple krumple)...", 
                        "Nice! A bamboo baseball bat! This could help if things get sketchy.", 
                        "If that robot over there gets up to no good, I'll give it a few good WHACKS.", 
                        "Now you take this: the [Boxing Glove Ornament].", 
                        "I got you a few gifts, including the [Boxing Glove Ornament].", 
                        "With that on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Bamboo Field", 
                        "And +5% Bee Attack Power!", 
                        "Stay alert! I don't trust that Robo Bear..."
                    }
                }
            }, 
            {
                Text = "Talk to Panda Bear."
            }
        }
    });
    local v180 = {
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
            Name = "PandaBearXmas22", 
            DisplayName = "Panda Bear's Snowbear", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 3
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
                    Type = "Collect Tokens", 
                    Tag = "Battle", 
                    Amount = 25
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
                    Type = "Stinger", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "JellyBeans", 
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
                    Type = "Snowflake", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v181 = {};
    local v182 = {};
    local v183 = "Things aren't as cheery as they seem this Beesmas...";
    local v184 = "We are NOT prepared for what's shown up without invitation.";
    local v185 = "That strange, inanimate robot near the Rose Field. I don't trust it.";
    local v186 = "Before it wakes up, your bees will need to TOUGHEN UP.";
    local v187 = {
        Text = "That's why I'm building a Snowbear that'll push them to their limits."
    };
    local v188 = nil;
    local v189 = nil;
    local v190 = "Snowbear";
    local v191 = nil;
    local v192 = nil;
    local l_v190_0 = v190 --[[ copy: 14 -> 19 ]];
    local l_v191_0 = v191 --[[ copy: 15 -> 20 ]];
    local l_v192_0 = v192 --[[ copy: 16 -> 21 ]];
    local v196;
    do
        local l_v188_0, l_v189_0 = v188, v189;
        v196 = function() --[[ Line: 10 ]]
            -- upvalues: l_v190_0 (copy), l_v189_0 (ref), l_v188_0 (ref), l_v191_0 (copy), l_v192_0 (copy)
            local v199 = require(game.ReplicatedStorage.CameraTools);
            local v200 = game.Workspace.Toys[l_v190_0];
            if not l_v189_0 then
                l_v189_0 = "CameraTarget";
            end;
            local l_v200_FirstChild_0 = v200:FindFirstChild(l_v189_0);
            local l_Position_7 = l_v200_FirstChild_0.Position;
            if not l_v188_0 then
                l_v188_0 = "CameraPos";
            end;
            local l_WorldPosition_7 = l_v200_FirstChild_0:FindFirstChild(l_v188_0).WorldPosition;
            local v204 = v199.GetActiveCFrame();
            local v205 = CFrame.new(l_WorldPosition_7, l_Position_7);
            return (v199.Cutscenes.ZoomDisplay(v204, v205, l_v191_0 or 1, l_v192_0 or 9999999999999));
        end;
    end;
    v187.Cutscene = v196;
    v187.DelayPresses = 1;
    v196 = "I'm having a bit of trouble finishing it up...";
    v188 = "But with your help, we can bring it to life. So we can KNOCK IT BACK OUT again!";
    v189 = {
        Text = "No time to waste, here's what we'll need:", 
        EndCutscene = true
    };
    v190 = "Defeat 3 Spiders...";
    v191 = "Defeat 3 Vicious Bees...";
    v192 = "Collect 25 Battle Ability Tokens...";
    local v206 = "(Haste, Focus, and Rage all count as Battle Abilities)";
    local v207 = "And collect 25 [Snowflake] Tokens!";
    v6(v182, 1, v183, v184, v185, v186, v187, v196, v188, v189, v190, v191, v192, v206, v207);
    v181.Say = v182;
    v180.Start = v181;
    v180.Ongoing = nil;
    v181 = {};
    v182 = {};
    v183 = "Good work out there.";
    v184 = {
        Text = "Now let's bring this bad boy to life."
    };
    v186 = nil;
    v187 = nil;
    v196 = "Snowbear";
    v188 = nil;
    v189 = nil;
    local l_v196_0 = v196 --[[ copy: 11 -> 22 ]];
    local l_v188_1 = v188 --[[ copy: 12 -> 23 ]];
    local l_v189_1 = v189 --[[ copy: 13 -> 24 ]];
    do
        local l_v186_0, l_v187_0 = v186, v187;
        v185 = function() --[[ Line: 10 ]]
            -- upvalues: l_v196_0 (copy), l_v187_0 (ref), l_v186_0 (ref), l_v188_1 (copy), l_v189_1 (copy)
            local v213 = require(game.ReplicatedStorage.CameraTools);
            local v214 = game.Workspace.Toys[l_v196_0];
            if not l_v187_0 then
                l_v187_0 = "CameraTarget";
            end;
            local l_v214_FirstChild_0 = v214:FindFirstChild(l_v187_0);
            local l_Position_8 = l_v214_FirstChild_0.Position;
            if not l_v186_0 then
                l_v186_0 = "CameraPos";
            end;
            local l_WorldPosition_8 = l_v214_FirstChild_0:FindFirstChild(l_v186_0).WorldPosition;
            local v218 = v213.GetActiveCFrame();
            local v219 = CFrame.new(l_WorldPosition_8, l_Position_8);
            return (v213.Cutscenes.ZoomDisplay(v218, v219, l_v188_1 or 1, l_v189_1 or 9999999999999));
        end;
    end;
    v184.Cutscene = v185;
    v184.DelayPresses = 1;
    v184.Action = function() --[[ Line: 946 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PandaBearXmas22");
    end;
    v185 = "A few buttons here... a few sticks there... annnnd";
    v186 = {
        Text = "BAM! The Snowbear's ready for action.", 
        Action = function() --[[ Line: 954 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PandaBearXmas22");
        end
    };
    v187 = "Now you'll be able to summon a Snowbear in the Spider Field once every 90 minutes.";
    v196 = "You'll have 60 seconds to defeat it before it melts, so be prepared.";
    v188 = "They're as TOUGH as they are cold. You may even need some friends to back you up.";
    v189 = "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.";
    v190 = "They'll just keep growing, leveling up, and getting stronger.";
    v191 = "That makes them the perfect punching bags for putting your bees to the test.";
    v192 = "Oh, and they're also a great source of [Snowflakes]";
    v206 = "The higher level your Snowbear, the more [Snowflakes] you'll get by defeating it.";
    v207 = {
        Text = "Now train. We need to be prepared for whatever that robot has in store for us.", 
        EndCutscene = true
    };
    v6(v182, 1, v183, v184, v185, v186, v187, v196, v188, v189, v190, v191, v192, v206, v207);
    v181.Say = v182;
    v180.Finish = v181;
    v172:AddOverrideEvent(v180);
end;
v7.InitScienceBear = function(v220) --[[ Line: 980 ]] --[[ Name: InitScienceBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v220:AddOverrideEvent({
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
                    "Science BearXmas2022"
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
                            "Science BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentScience BearXmas2022", 
                Action = function(v221) --[[ Line: 1020 ]] --[[ Name: Action ]]
                    local v222 = require(game.ServerStorage.PlayerTools);
                    local v223 = v222.GetStats(v221);
                    if not v223 then
                        return;
                    else
                        v222.GivePresent(v221, "Science BearXmas2022");
                        v222.Alert(v221, "\240\159\142\129 Science Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v224 = {
                            {
                                Category = "Eggs", 
                                Type = "WhiteBalloon", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "AtomicTreat", 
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
                        local v225 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v227 in ipairs(v224) do
                            v227.Alert = true;
                            v227.Logged = true;
                            if v225.CanGive(v227, v223, v221) then
                                v225.Give(v227, v223, v221);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "This is a good time to go ahead and exchange our gifts, though.", 
                        "Let's see what you've brought me...", 
                        "...(krumple krumple)...", 
                        "Fascinating! A very peculiar sort of green [Cog].", 
                        "You found it the flowers you say? Hmm...", 
                        "Could this be related to the Robo Bear who recently appeared on the mountain?", 
                        "I'll have to investigate more.", 
                        "For now, take these gifts: A [White Balloon], an [Atomic Treat]...", 
                        "And the [Conical Flask] ornament!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Pineapple Patch", 
                        "And +25% Convert Rate at the Hive!", 
                        "That ought to help make your Beesmas productive.", 
                        "Now if you'll excuse me, I'm going to go run some tests."
                    }
                }
            }, 
            {
                Text = "Talk to Science Bear."
            }
        }
    });
    local v229 = {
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
            Name = "ScienceBearXmas22", 
            DisplayName = "Science Bear's Beesmas Lights", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 697774
                }, 
                {
                    Type = "Use Items", 
                    Item = "RedExtract", 
                    Amount = 1
                }, 
                {
                    Type = "Use Items", 
                    Item = "BlueExtract", 
                    Amount = 1
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Fireflies", 
                    Amount = 11, 
                    DisplayAsFrom = "Fireflies"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Windy Bee", 
                    Amount = 11, 
                    DisplayAsFrom = "Wild Windy Bee"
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
                    Amount = 1414213
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedDrive", 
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
                    Type = "Micro-Converter", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v228) --[[ Line: 1157 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerAbilitiesManager).Add(v228, "Beesmas Lights");
            end, 
            Expiration = l_Value_0
        }
    };
    local v230 = {};
    local v231 = {};
    local v232 = "I've been investigating the peculiar robot that's been installed near the Rose Field.";
    local v233 = "It seems to require 4 different types of [Drives] to operate.";
    local v234 = "I've been working on constructing a [Red Drive] with the hopes of getting that robot working.";
    local v235 = "But I've got a responsibility to Beesmas that will have to come first.";
    local v236 = {
        Text = "It's my job each year to get the Beesmas Lights functional."
    };
    local v237 = nil;
    local v238 = nil;
    local v239 = "Beesmas Lights Switch";
    local v240 = nil;
    local v241 = nil;
    local l_v239_0 = v239 --[[ copy: 14 -> 22 ]];
    local l_v240_0 = v240 --[[ copy: 15 -> 23 ]];
    local l_v241_0 = v241 --[[ copy: 16 -> 24 ]];
    local v245;
    do
        local l_v237_0, l_v238_0 = v237, v238;
        v245 = function() --[[ Line: 10 ]]
            -- upvalues: l_v239_0 (copy), l_v238_0 (ref), l_v237_0 (ref), l_v240_0 (copy), l_v241_0 (copy)
            local v248 = require(game.ReplicatedStorage.CameraTools);
            local v249 = game.Workspace.Toys[l_v239_0];
            if not l_v238_0 then
                l_v238_0 = "CameraTarget";
            end;
            local l_v249_FirstChild_0 = v249:FindFirstChild(l_v238_0);
            local l_Position_9 = l_v249_FirstChild_0.Position;
            if not l_v237_0 then
                l_v237_0 = "CameraPos";
            end;
            local l_WorldPosition_9 = l_v249_FirstChild_0:FindFirstChild(l_v237_0).WorldPosition;
            local v253 = v248.GetActiveCFrame();
            local v254 = CFrame.new(l_WorldPosition_9, l_Position_9);
            return (v248.Cutscenes.ZoomDisplay(v253, v254, l_v240_0 or 1, l_v241_0 or 9999999999999));
        end;
    end;
    v236.Cutscene = v245;
    v236.DelayPresses = 1;
    v245 = "But they keep going out! I think I've identified the problem.";
    v237 = "The Windy Bee has been knocking them around with it's gusts!";
    v238 = {
        Text = "We'll need to scare it off and repair the damage.", 
        EndCutscene = true
    };
    v239 = "If you work on the lights, I'll work on the [Red Drive].";
    v240 = "Together, we can make efficient progress on both endeavors at once.";
    v241 = "Convert 697,774 Pollen into Honey at the hive...";
    local v255 = "Use 1 [Red Extract]...";
    local v256 = "Use 1 [Blue Extract]...";
    local v257 = "Collect 11 Tokens from Fireflies...";
    local v258 = "And collect 11 Tokens from Wild Windy Bees.";
    local v259 = "To find Windy Bee, keep an eye out for clouds hovering over fields.";
    v6(v231, 1, v232, v233, v234, v235, v236, v245, v237, v238, v239, v240, v241, v255, v256, v257, v258, v259);
    v232 = "Windy Bee always hides within a cloud, and will attack if you jump into it!";
    v233 = "It will usually spawn at least once per hour.";
    v6(v231, 17, v232, v233);
    v230.Say = v231;
    v229.Start = v230;
    v229.Ongoing = nil;
    v230 = {};
    v231 = {};
    v232 = "Fantastic! Thanks to your effort, I believe I'll be able to get the lights working.";
    v233 = {
        Text = "Just a moment ...(twist twist)...(click clack)..."
    };
    v235 = nil;
    v236 = nil;
    v245 = "Beesmas Lights Switch";
    v237 = nil;
    v238 = nil;
    local l_v245_0 = v245 --[[ copy: 11 -> 25 ]];
    local l_v237_1 = v237 --[[ copy: 12 -> 26 ]];
    local l_v238_1 = v238 --[[ copy: 13 -> 27 ]];
    do
        local l_v235_0, l_v236_0 = v235, v236;
        v234 = function() --[[ Line: 10 ]]
            -- upvalues: l_v245_0 (copy), l_v236_0 (ref), l_v235_0 (ref), l_v237_1 (copy), l_v238_1 (copy)
            local v265 = require(game.ReplicatedStorage.CameraTools);
            local v266 = game.Workspace.Toys[l_v245_0];
            if not l_v236_0 then
                l_v236_0 = "CameraTarget";
            end;
            local l_v266_FirstChild_0 = v266:FindFirstChild(l_v236_0);
            local l_Position_10 = l_v266_FirstChild_0.Position;
            if not l_v235_0 then
                l_v235_0 = "CameraPos";
            end;
            local l_WorldPosition_10 = l_v266_FirstChild_0:FindFirstChild(l_v235_0).WorldPosition;
            local v270 = v265.GetActiveCFrame();
            local v271 = CFrame.new(l_WorldPosition_10, l_Position_10);
            return (v265.Cutscenes.ZoomDisplay(v270, v271, l_v237_1 or 1, l_v238_1 or 9999999999999));
        end;
    end;
    v233.Cutscene = v234;
    v233.DelayPresses = 1;
    v233.Action = function() --[[ Line: 1207 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("ScienceBearXmas22");
    end;
    v234 = {
        Text = "There they go!", 
        Action = function() --[[ Line: 1214 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("ScienceBearXmas22");
        end
    };
    v235 = "With the Beesmas Lights working, they can occasionally spawn \240\159\140\159 Falling Beesmas Lights \240\159\140\159 as you gather!";
    v236 = "You can see where they're going to fall marked as glowing green disks.";
    v245 = "If you catch them, they'll convert pollen in your bag to honey, and give you a short x2 pollen boost!";
    v237 = {
        Text = "See, decorations aren't just for looks - they're great for productivity as well.", 
        EndCutscene = true
    };
    v238 = "Now for the other task at hand.";
    v239 = "I've managed to repair the [Red Drive], and I want you to take it.";
    v240 = "If you can find the other 3 [Drives], you'll be able to activate the Robo Bear.";
    v241 = "I've done some research and have learned that a [White Drive] is for sale in Bee Bear's Catalogue.";
    v255 = "I've also spoken to Dapper Bear, whose told me he's collected a [Blue Drive] during his travels.";
    v256 = "As far as the [Glitched Drive] goes... I suspect the Bee Bear might have a lead.";
    v257 = "I'm very curious to find out what that robot's function is.";
    v258 = "Anyways, thank you for the help with the lights. Happy Honeydays!";
    v6(v231, 1, v232, v233, v234, v235, v236, v245, v237, v238, v239, v240, v241, v255, v256, v257, v258);
    v230.Say = v231;
    v229.Finish = v230;
    v220:AddOverrideEvent(v229);
end;
v7.InitPolarBear = function(v272) --[[ Line: 1248 ]] --[[ Name: InitPolarBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v272:AddOverrideEvent({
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
                    "Polar BearXmas2022"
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
                            "Polar BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPolar BearXmas2022", 
                Action = function(v273) --[[ Line: 1288 ]] --[[ Name: Action ]]
                    local v274 = require(game.ServerStorage.PlayerTools);
                    local v275 = v274.GetStats(v273);
                    if not v275 then
                        return;
                    else
                        v274.GivePresent(v273, "Polar BearXmas2022");
                        v274.Alert(v273, "\240\159\142\129 Polar Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v276 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 2
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Oil", 
                                Amount = 2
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
                        local v277 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v279 in ipairs(v276) do
                            v279.Alert = true;
                            v279.Logged = true;
                            if v277.CanGive(v279, v275, v273) then
                                v277.Give(v279, v275, v273);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "My cousin Bee Bear's been all about Beesmas for as long as I can remember.", 
                        "I used to worry about his obsession. But I've grown to accept it.", 
                        "At the end of the day, he brings joy to tons of beekeepers.", 
                        "I aim to do the same thing through my cooking. We aren't so different.", 
                        "Anyways, let's see what you brought me!", 
                        "...(krumple krumple)...", 
                        "Oooh yeah! A cog-operated Blender!", 
                        "Finally, a blender that's not taller than I am.", 
                        "The one in the Badge Bearer's Guild is ridiculous.", 
                        "Do you know how hard it's been to make soups and smoothies in that thing?", 
                        "How many hours I've spent wiping that thing down?", 
                        "Well no more! This gift will change my life.", 
                        "Now for your present! Some [Oil], [Gingerbread Bears]...", 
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
    local v280 = {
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
            Name = "PolarBearXmas22", 
            DisplayName = "Polar Bear's Beesmas Feast", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pumpkin Patch", 
                    Amount = 500000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Pineapple", 
                    Amount = 75
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SunflowerSeed", 
                    Amount = 75
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Bitterberry", 
                    Amount = 10
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Amount = 10
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "SatisfyingVial", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 50
                }, 
                {
                    Category = "Eggs", 
                    Type = "Neonberry", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v281 = {};
    local v282 = {};
    local v283 = "I'm running behind on Beesmas big time.";
    local v284 = "And everyone's depending on me for the most important part of all: the feast!";
    local v285 = {
        Text = "As you can see, I haven't even started. I don't have all the ingredients."
    };
    local v286 = nil;
    local v287 = nil;
    local v288 = "Beesmas Feast";
    local v289 = nil;
    local v290 = nil;
    local l_v288_0 = v288 --[[ copy: 12 -> 22 ]];
    local l_v289_0 = v289 --[[ copy: 13 -> 23 ]];
    local l_v290_0 = v290 --[[ copy: 14 -> 24 ]];
    local v294;
    do
        local l_v286_0, l_v287_0 = v286, v287;
        v294 = function() --[[ Line: 10 ]]
            -- upvalues: l_v288_0 (copy), l_v287_0 (ref), l_v286_0 (ref), l_v289_0 (copy), l_v290_0 (copy)
            local v297 = require(game.ReplicatedStorage.CameraTools);
            local v298 = game.Workspace.Toys[l_v288_0];
            if not l_v287_0 then
                l_v287_0 = "CameraTarget";
            end;
            local l_v298_FirstChild_0 = v298:FindFirstChild(l_v287_0);
            local l_Position_11 = l_v298_FirstChild_0.Position;
            if not l_v286_0 then
                l_v286_0 = "CameraPos";
            end;
            local l_WorldPosition_11 = l_v298_FirstChild_0:FindFirstChild(l_v286_0).WorldPosition;
            local v302 = v297.GetActiveCFrame();
            local v303 = CFrame.new(l_WorldPosition_11, l_Position_11);
            return (v297.Cutscenes.ZoomDisplay(v302, v303, l_v289_0 or 1, l_v290_0 or 9999999999999));
        end;
    end;
    v285.Cutscene = v294;
    v285.DelayPresses = 1;
    v294 = "It's supposed to be the most special meal of the year!";
    v286 = "If I don't whip up something delicious, I'll never be able to live it down.";
    v287 = "With your help, I think we'll still be down for a delicious dinner.";
    v288 = {
        Text = "While I prepare the hors d'oeuvres, you collect ingredients for the main course:", 
        EndCutscene = true
    };
    v289 = "Collect 500,000 pollen from the Pumpkin Patch...";
    v290 = "Collect 75 Pineapples...";
    local v304 = "Collect 75 Sunflower Seeds...";
    local v305 = "Collect 10 Bitterberries...";
    local v306 = "And defeat 10 Puffshrooms!";
    local v307 = "Puffshrooms spawn around the map every 15 and 45 minutes past the hour.";
    local v308 = "They can also spawn when you collect a Planter. Not always though.";
    local v309 = "They're hard to find but trust me, their earthy umami flavor will be worth it.";
    v6(v282, 1, v283, v284, v285, v294, v286, v287, v288, v289, v290, v304, v305, v306, v307, v308, v309);
    v281.Say = v282;
    v280.Start = v281;
    v280.Ongoing = nil;
    v281 = {};
    v282 = {};
    v283 = "Oh, finally! My hors d'oeuvres have been done for ages. Now, for the main event...";
    v284 = {
        Text = "...(chop)...(chop)..."
    };
    v294 = nil;
    v286 = nil;
    v287 = "Beesmas Feast";
    v288 = nil;
    v289 = nil;
    local l_v287_1 = v287 --[[ copy: 11 -> 25 ]];
    local l_v288_1 = v288 --[[ copy: 12 -> 26 ]];
    local l_v289_1 = v289 --[[ copy: 13 -> 27 ]];
    do
        local l_v294_0, l_v286_1 = v294, v286;
        v285 = function() --[[ Line: 10 ]]
            -- upvalues: l_v287_1 (copy), l_v286_1 (ref), l_v294_0 (ref), l_v288_1 (copy), l_v289_1 (copy)
            local v315 = require(game.ReplicatedStorage.CameraTools);
            local v316 = game.Workspace.Toys[l_v287_1];
            if not l_v286_1 then
                l_v286_1 = "CameraTarget";
            end;
            local l_v316_FirstChild_0 = v316:FindFirstChild(l_v286_1);
            local l_Position_12 = l_v316_FirstChild_0.Position;
            if not l_v294_0 then
                l_v294_0 = "CameraPos";
            end;
            local l_WorldPosition_12 = l_v316_FirstChild_0:FindFirstChild(l_v294_0).WorldPosition;
            local v320 = v315.GetActiveCFrame();
            local v321 = CFrame.new(l_WorldPosition_12, l_Position_12);
            return (v315.Cutscenes.ZoomDisplay(v320, v321, l_v288_1 or 1, l_v289_1 or 9999999999999));
        end;
    end;
    v284.Cutscene = v285;
    v284.DelayPresses = 1;
    v284.Action = function() --[[ Line: 1476 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PolarBearXmas22");
    end;
    v285 = "...(sizzle)...";
    v294 = "Hmm, needs a little honey...";
    v286 = "...(dash dash)...";
    v287 = "...(stir)...";
    v288 = "No! Too much honey!";
    v289 = "...(splash splash)...";
    v290 = "...(chop)...";
    v304 = "You can't rush culinary perfection.";
    v305 = "...(stir)...";
    v306 = "...(stir stir)...";
    v307 = "...(chop)...(stir)...";
    v308 = {
        Text = "(ding!) All done!", 
        Action = function() --[[ Line: 1493 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PolarBearXmas22");
        end
    };
    v309 = "A big ol' turkey and treat dinner made special for the Honeydays.";
    local v322 = "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v6(v282, 1, v283, v284, v285, v294, v286, v287, v288, v289, v290, v304, v305, v306, v307, v308, v309, v322);
    v283 = "It will grant Bond to ALL your bees, and make them very happy!";
    v284 = "In addition, it'll give you a variety of treats, including [Bitterberries]!";
    v285 = "If you want larger servings, you'll need more Polar Power from completing my quests.";
    v294 = "The more Polar Power you have, the better your rewards from Beesmas Feast will be!";
    v286 = {
        Text = "Thanks for saving the day!", 
        EndCutscene = true
    };
    v287 = "And a special thanks for humoring my eccentric cousin. Merry Beesmas!";
    v6(v282, 17, v283, v284, v285, v294, v286, v287);
    v281.Say = v282;
    v280.Finish = v281;
    v272:AddOverrideEvent(v280);
end;
v7.InitBuckoBee = function(v323) --[[ Line: 1517 ]] --[[ Name: InitBuckoBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v323:AddOverrideEvent({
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
                    "Gifted Bucko BeeXmas2022"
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
                            "Gifted Bucko BeeXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Bucko BeeXmas2022", 
                Action = function(v324) --[[ Line: 1555 ]] --[[ Name: Action ]]
                    local v325 = require(game.ServerStorage.PlayerTools);
                    local v326 = v325.GetStats(v324);
                    if not v326 then
                        return;
                    else
                        v325.GivePresent(v324, "Gifted Bucko BeeXmas2022");
                        v325.Alert(v324, "\240\159\142\129 Gifted Bucko Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v327 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "ComfortingVial", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Micro-Converter", 
                                Amount = 5, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "BlueExtract", 
                                Amount = 1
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
                        local v328 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v330 in ipairs(v327) do
                            v330.Alert = true;
                            v330.Logged = true;
                            if v328.CanGive(v330, v326, v324) then
                                v328.Give(v330, v326, v324);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Well, if it isn't the coolest beekeeper around!", 
                        "You bringing me a [Present] makes you even cooler.", 
                        "Let's see what it is...", 
                        "...(krumple krumple)...", 
                        "Well I'll be! An entire gallon of Comforting Nectar!", 
                        "No wonder that thing was so heavy.", 
                        "Soo... I happened to get you some Comforting Nectar as well..", 
                        "That's just part of my gift though, so this isn't too awkward.", 
                        "The most important part is the [Snowman Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Blue Flower Field and Pine Tree Forest", 
                        "and +10% Blue Field Capacity!", 
                        "Thanks for the Nectar. Have a merry blue Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v331 = {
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
            Name = "BuckoXmas22", 
            DisplayName = "Bucko Bee's Snow Machine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Comforting", 
                    Amount = 28800
                }, 
                {
                    Type = "Pop Bubbles", 
                    Amount = 2000
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 250
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mechsquito", 
                    Amount = 25
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 100000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoboPass", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "ComfortingVial", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlueExtract", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 50
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v332 = {};
    local v333 = {};
    local v334 = "Winter is when Blue Bees truly excel.";
    local v335 = "We crave the crisp, cool air. We thrive in the soothing snow.";
    local v336 = "But sometimes winters are just a bit too mild for our liking.";
    local v337 = {
        Text = "That's why this year, we're giving nature a helping hand."
    };
    local v338 = nil;
    local v339 = nil;
    local v340 = "Snow Machine";
    local v341 = nil;
    local v342 = nil;
    local l_v340_0 = v340 --[[ copy: 13 -> 19 ]];
    local l_v341_0 = v341 --[[ copy: 14 -> 20 ]];
    local l_v342_0 = v342 --[[ copy: 15 -> 21 ]];
    local v346;
    do
        local l_v338_0, l_v339_0 = v338, v339;
        v346 = function() --[[ Line: 10 ]]
            -- upvalues: l_v340_0 (copy), l_v339_0 (ref), l_v338_0 (ref), l_v341_0 (copy), l_v342_0 (copy)
            local v349 = require(game.ReplicatedStorage.CameraTools);
            local v350 = game.Workspace.Toys[l_v340_0];
            if not l_v339_0 then
                l_v339_0 = "CameraTarget";
            end;
            local l_v350_FirstChild_0 = v350:FindFirstChild(l_v339_0);
            local l_Position_13 = l_v350_FirstChild_0.Position;
            if not l_v338_0 then
                l_v338_0 = "CameraPos";
            end;
            local l_WorldPosition_13 = l_v350_FirstChild_0:FindFirstChild(l_v338_0).WorldPosition;
            local v354 = v349.GetActiveCFrame();
            local v355 = CFrame.new(l_WorldPosition_13, l_Position_13);
            return (v349.Cutscenes.ZoomDisplay(v354, v355, l_v341_0 or 1, l_v342_0 or 9999999999999));
        end;
    end;
    v337.Cutscene = v346;
    v337.DelayPresses = 1;
    v346 = "With this Snow Machine, we'll be able to summon Snow Storms on command!";
    v338 = "Unfortunately, construction is still under way.";
    v339 = "If you and your swarm pitch in, we should have it operational in no time.";
    v340 = {
        Text = "Time to paint this Beesmas white and blue:", 
        EndCutscene = true
    };
    v341 = "Collect 50,000,000 Blue Pollen...";
    v342 = "Collect 8 hours of Comforting Nectar...";
    local v356 = "Pop 2,000 Bubbles...";
    local v357 = "Use 250 [Snowflakes]...";
    local v358 = "And defeat 25 Mechsquitos!";
    v6(v333, 1, v334, v335, v336, v337, v346, v338, v339, v340, v341, v342, v356, v357, v358);
    v332.Say = v333;
    v331.Start = v332;
    v331.Ongoing = nil;
    v332 = {};
    v333 = {};
    v334 = "Beautiful! The Snow Machine is just about ready to go.";
    v335 = {
        Text = "Just a few more adjustments and..."
    };
    v337 = nil;
    v346 = nil;
    v338 = "Snow Machine";
    v339 = nil;
    v340 = nil;
    local l_v338_1 = v338 --[[ copy: 11 -> 22 ]];
    local l_v339_1 = v339 --[[ copy: 12 -> 23 ]];
    do
        local l_v337_0, l_v346_0 = v337, v346;
        v336 = function() --[[ Line: 10 ]]
            -- upvalues: l_v338_1 (copy), l_v346_0 (ref), l_v337_0 (ref), l_v339_1 (copy), v340 (copy)
            local v363 = require(game.ReplicatedStorage.CameraTools);
            local v364 = game.Workspace.Toys[l_v338_1];
            if not l_v346_0 then
                l_v346_0 = "CameraTarget";
            end;
            local l_v364_FirstChild_0 = v364:FindFirstChild(l_v346_0);
            local l_Position_14 = l_v364_FirstChild_0.Position;
            if not l_v337_0 then
                l_v337_0 = "CameraPos";
            end;
            local l_WorldPosition_14 = l_v364_FirstChild_0:FindFirstChild(l_v337_0).WorldPosition;
            local v368 = v363.GetActiveCFrame();
            local v369 = CFrame.new(l_WorldPosition_14, l_Position_14);
            return (v363.Cutscenes.ZoomDisplay(v368, v369, l_v339_1 or 1, v340 or 9999999999999));
        end;
    end;
    v335.Cutscene = v336;
    v335.DelayPresses = 1;
    v335.Action = function() --[[ Line: 1745 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BuckoXmas22");
    end;
    v336 = {
        Text = "It's online! Now that's cool.", 
        Action = function() --[[ Line: 1751 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BuckoXmas22");
        end
    };
    v337 = "Using the Snow Machine, you'll be able to summon Snow Storms on command every 2 hours.";
    v346 = "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.";
    v338 = {
        Text = "We here at the Blue HQ can't thank you enough.", 
        EndCutscene = true
    };
    v339 = "Now it's time to enjoy our Blue Beesmas!";
    v6(v333, 1, v334, v335, v336, v337, v346, v338, v339);
    v332.Say = v333;
    v331.Finish = v332;
    v323:AddOverrideEvent(v331);
end;
v7.InitOnett = function(v370) --[[ Line: 1773 ]] --[[ Name: InitOnett ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v370:AddOverrideEvent({
        ForceSkipMain = true, 
        Type = "Dialogue", 
        StartReqs = {
            {
                Negate = true, 
                Type = "Have Flags", 
                Flags = {
                    "Xmas2022Boost"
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
                    "Xmas2022Boost"
                }
            }
        }, 
        Start = {
            Say = {
                "Hello! It's me, the developer of Bee Swarm Simulator.", 
                "A new year is upon us! Let's celebrate!!", 
                "Celebrate while we can that is... cause the robots are taking over.", 
                "Yeah. Humanity's reign is coming to a close. Machines are gonna replace us all!", 
                "Even the bears aren't safe. The new Robo Bear can come up with endless quests lines.", 
                "How can they compete? Soon AIs will probably make ROBLOX games too. We're all done for.", 
                "That's why I'm dressed like a robot. When they take over I'll try to blend in.", 
                "I'll keep the memory of humanity's accomplishments alive for as long as I can.", 
                "Anyways, thank you so much for playing Bee Swarm Simulator over this past year!", 
                "The players are still sticking around almost 5 years in. That's incredible.", 
                "So as a token of my appreciation, I'd like to give you a few gifts:", 
                "A [Present] you can exchange with an NPC of your choice for an Ornament,", 
                "A [Star Jelly] which can transform a bee into a random Gifted Bee,", 
                "A [Robo Pass], so you can attempt the new Robo Bear's Challenge whenever you're ready,", 
                "And the [\240\159\142\129 Honeyday Event buff]! Which grants x2 Pollen and Convert Amount for 48 hours.", 
                "There's some other helpful stuff to be earned through the Beesmas quests too.", 
                "Thanks again for playing, and have a very Happy New Year!"
            }, 
            Requirements = {
                {
                    Type = "Before Deadline", 
                    Deadline = l_Value_0
                }, 
                {
                    Type = "Have Flags", 
                    Flags = {
                        "Xmas2022Boost"
                    }, 
                    Negate = true
                }
            }, 
            ActionTag = "ReceiveXmas2022Boost", 
            Action = function(v371) --[[ Line: 1841 ]] --[[ Name: Action ]]
                local v372 = require(game.ServerStorage.PlayerTools);
                local v373 = v372.GetStats(v371);
                if not v373 then
                    return;
                else
                    local v374 = require(game.ReplicatedStorage.StatTools);
                    if v374.HasFlag(v373, "Xmas2022Boost") then
                        return;
                    else
                        v374.SetFlag(v373, "Xmas2022Boost");
                        v372.Alert(v371, "\240\159\142\129 Happy Honeydays from Bee Swarm Simulator! \240\159\142\129", "Festive");
                        local v375 = {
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
                                Type = "SmoothDice", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "SatisfyingVial", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1, 
                                IgnoreCap = true
                            }
                        };
                        local v376 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v378 in ipairs(v375) do
                            v378.Alert = true;
                            v378.Logged = true;
                            if v376.CanGive(v378, v373, v371) then
                                v376.Give(v378, v373, v371);
                            end;
                        end;
                        return;
                    end;
                end;
            end
        }
    });
    v370:AddOverrideEvent({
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
                    "OnettXmas2022"
                }
            }
        }, 
        Start = {
            Say = {
                "3 months of Beesmas! Yipee."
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
                            "OnettXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentOnettXmas2022", 
                Action = function(v379) --[[ Line: 1924 ]] --[[ Name: Action ]]
                    local v380 = require(game.ServerStorage.PlayerTools);
                    local v381 = v380.GetStats(v379);
                    if not v381 then
                        return;
                    else
                        v380.GivePresent(v379, "OnettXmas2022");
                        v380.Alert(v379, "\240\159\142\129 Onett has given you some gifts! \240\159\142\129", "Festive");
                        local v382 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "MagicBean", 
                                Amount = 1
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
                        local v383 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v385 in ipairs(v382) do
                            v385.Alert = true;
                            v385.Logged = true;
                            if v383.CanGive(v385, v381, v379) then
                                v383.Give(v385, v381, v379);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A [Present]! What a surprise!", 
                        "I bet you're giving this to me because you've heard I give the best gifts back.", 
                        "That doesn't mean I don't appreciate it! Of course I do. Come on.", 
                        "Uhh... let's just continue.", 
                        "...(krumple krumple)...", 
                        "Wow!! A finger painting of Basic Bee! And there's Rascal Bee!", 
                        "They look like they're fighting a... is that an Armored Aphid?", 
                        "OH! A Cogmower! Of course.", 
                        "This is going straight on my refridgerator.", 
                        "My gift's handmade too, but not quite as impressive.", 
                        "It's the [Candy Cane Reindeer Ornament]!", 
                        "+25% Convert Rate", 
                        "+25% Capacity on the Mountain Top Field", 
                        "and +20% Pollen from Tools!", 
                        "I also got you an assortment of beans. No [Festive Bean] though...", 
                        "Anyways, good luck with Robo Bear.", 
                        "Thanks for the painting. Merry Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v386 = {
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
            Name = "OnettXmas22", 
            DisplayName = "Onett's Yard Art on The Lid", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Inspire", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Cog", 
                    Amount = 250
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCBeeRerolls", 
                    Amount = 3, 
                    Description = "Reroll Bees in Robo Bear's Challenge 3 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCUpgradeRerolls", 
                    Amount = 3, 
                    Description = "Reroll Upgrades in Robo Bear's Challenge 3 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCQuestRerolls", 
                    Amount = 1, 
                    Description = "Reroll Quests in Robo Bear's Challenge 1 time."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCEpicUpgradesPurchased", 
                    Amount = 1, 
                    Description = "Purchase 1 Epic Upgrade in Robo Bear's Challenge."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Golden Cogmower", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 100000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoboPass", 
                    Amount = 3, 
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
                    Type = "FestivePlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RefreshingVial", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SuperSmoothie", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v387 = {};
    local v388 = {};
    local v389 = "Cogs. Machines. AI generated art.";
    local v390 = "Where does it stop? Huh? What are the limits of creativity? The limits of soul?";
    local v391 = "In my distress over these questions and.. many more...";
    local v392 = "I've returned to the classical visual arts. Searching for authentic human meaning, beyond mechanical replication.";
    local v393 = {
        Text = "I present to you: Bee Nativity - by Onett (Marker on Cardboard, 2020/2022 Revisited)"
    };
    local v394 = nil;
    local v395 = nil;
    local v396 = "Onett's Lid Art";
    local v397 = nil;
    local v398 = nil;
    local l_v396_0 = v396 --[[ copy: 14 -> 22 ]];
    local l_v397_0 = v397 --[[ copy: 15 -> 23 ]];
    local l_v398_0 = v398 --[[ copy: 16 -> 24 ]];
    local v402;
    do
        local l_v394_0, l_v395_0 = v394, v395;
        v402 = function() --[[ Line: 10 ]]
            -- upvalues: l_v396_0 (copy), l_v395_0 (ref), l_v394_0 (ref), l_v397_0 (copy), l_v398_0 (copy)
            local v405 = require(game.ReplicatedStorage.CameraTools);
            local v406 = game.Workspace.Toys[l_v396_0];
            if not l_v395_0 then
                l_v395_0 = "CameraTarget";
            end;
            local l_v406_FirstChild_0 = v406:FindFirstChild(l_v395_0);
            local l_Position_15 = l_v406_FirstChild_0.Position;
            if not l_v394_0 then
                l_v394_0 = "CameraPos";
            end;
            local l_WorldPosition_15 = l_v406_FirstChild_0:FindFirstChild(l_v394_0).WorldPosition;
            local v410 = v405.GetActiveCFrame();
            local v411 = CFrame.new(l_WorldPosition_15, l_Position_15);
            return (v405.Cutscenes.ZoomDisplay(v410, v411, l_v397_0 or 1, l_v398_0 or 9999999999999));
        end;
    end;
    v393.Cutscene = v402;
    v393.DelayPresses = 1;
    v402 = "Technology has ripped us from our human connotations...";
    v394 = "Robots, taking our jobs. Neural networks, drawing our logos and.. pictures of things...";
    v395 = "Robo Bear, invading our mountain with Mechsquitos and Cogmowers.";
    v396 = "In the center: an empty cradle. The innocent days of humanity's reign, lost.";
    v397 = "But is this really the end for us humans? And us bees, and bears or whoever else?";
    v398 = {
        Text = "Let's take a stand and fight back.", 
        EndCutscene = true
    };
    local v412 = "Basically, what I'm trying to say is: You'll have to do Robo Bear's Challenge for my quest.";
    local v413 = "If you do, I'll make this work of art a little less depressing. And a little more functional.";
    v6(v388, 1, v389, v390, v391, v392, v393, v402, v394, v395, v396, v397, v398, v412, v413);
    v387.Say = v388;
    v386.Start = v387;
    v386.Ongoing = nil;
    v387 = {};
    v388 = {};
    v389 = "Procedurally generated challenges. What's next? AI game developers?";
    v390 = {
        Text = "I think not. Could an AI create..."
    };
    v392 = "CameraPosBaby";
    v393 = "CameraTargetBaby";
    v402 = "Onett's Lid Art";
    v394 = nil;
    v395 = nil;
    local l_v402_0 = v402 --[[ copy: 11 -> 25 ]];
    local l_v394_1 = v394 --[[ copy: 12 -> 26 ]];
    local l_v395_1 = v395 --[[ copy: 13 -> 27 ]];
    do
        local l_v392_0, l_v393_0 = v392, v393;
        v391 = function() --[[ Line: 10 ]]
            -- upvalues: l_v402_0 (copy), l_v393_0 (ref), l_v392_0 (ref), l_v394_1 (copy), l_v395_1 (copy)
            local v419 = require(game.ReplicatedStorage.CameraTools);
            local v420 = game.Workspace.Toys[l_v402_0];
            if not l_v393_0 then
                l_v393_0 = "CameraTarget";
            end;
            local l_v420_FirstChild_0 = v420:FindFirstChild(l_v393_0);
            local l_Position_16 = l_v420_FirstChild_0.Position;
            if not l_v392_0 then
                l_v392_0 = "CameraPos";
            end;
            local l_WorldPosition_16 = l_v420_FirstChild_0:FindFirstChild(l_v392_0).WorldPosition;
            local v424 = v419.GetActiveCFrame();
            local v425 = CFrame.new(l_WorldPosition_16, l_Position_16);
            return (v419.Cutscenes.ZoomDisplay(v424, v425, l_v394_1 or 1, l_v395_1 or 9999999999999));
        end;
    end;
    v390.Cutscene = v391;
    v390.DelayPresses = 1;
    v390.Action = function() --[[ Line: 2134 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("OnettXmas22");
    end;
    v391 = {
        Text = "This? Something so symbolic? And multifaceted in meaning?", 
        Action = function() --[[ Line: 2140 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("OnettXmas22");
        end
    };
    v392 = "Could a neural network draw a face so sloppy?";
    v393 = "Would a neural network have the audacity to put up something so incoherent and poorly executed";
    v402 = "For thousands of players to see? I really really hope not.";
    v394 = "Anyways, now that it's done, you can gander at this \"yard art\" once every 8 hours.";
    v395 = "When you do, it'll summon 3 temporary bees to join your swarm for 30 minutes.";
    v396 = "It'll also give you a variety of random gifts.";
    v397 = "And best of all, it'll summon a \240\159\140\159 Guiding Star \240\159\140\159 in a random field for you and your friends to use!";
    v398 = "Guiding Stars boost pollen and capacity for all players in the field.";
    v412 = "They usually go to fields you've collected the least in, so they're a great way to catch up on your badges.";
    v413 = {
        Text = "Hope this helps you throughout this entire season!", 
        EndCutscene = true
    };
    local v426 = "Oh, but keep in mind:";
    local v427 = "When you're doing Robo Bear's Challenge, stuff like Decorations and Ornaments are disabled.";
    local v428 = "The bees they summon won't help you in the challenge. That's to keep it consistent throughout the year.";
    v6(v388, 1, v389, v390, v391, v392, v393, v402, v394, v395, v396, v397, v398, v412, v413, v426, v427, v428);
    v389 = "With that said, Merry Beesmas! Hope you have fun and thanks for playing!";
    v6(v388, 17, v389);
    v387.Say = v388;
    v386.Finish = v387;
    v370:AddOverrideEvent(v386);
end;
v7.InitRileyBee = function(v429) --[[ Line: 2173 ]] --[[ Name: InitRileyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v429:AddOverrideEvent({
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
                    "Gifted Riley BeeXmas2022"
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
                            "Gifted Riley BeeXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Riley BeeXmas2022", 
                Action = function(v430) --[[ Line: 2214 ]] --[[ Name: Action ]]
                    local v431 = require(game.ServerStorage.PlayerTools);
                    local v432 = v431.GetStats(v430);
                    if not v432 then
                        return;
                    else
                        v431.GivePresent(v430, "Gifted Riley BeeXmas2022");
                        v431.Alert(v430, "\240\159\142\129 Gifted Riley Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v433 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "InvigoratingVial", 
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
                                Type = "RedExtract", 
                                Amount = 1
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
                        local v434 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v436 in ipairs(v433) do
                            v436.Alert = true;
                            v436.Logged = true;
                            if v434.CanGive(v436, v432, v430) then
                                v434.Give(v436, v432, v430);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "WHAT! A GIFT? No way! Youuuuuuuu", 
                        "Well hand it over! Come on!", 
                        "...(krumple krumple)...", 
                        "Oh... my... gumdrops...", 
                        "A permanent Precise Mark! How did you get this??", 
                        "Did it just, like, fail to despawn?", 
                        "Man, I know some beekeepers who would DIE for one of these.", 
                        "This is going to raise the Red HQ straight to the top!", 
                        "I got you something too. Not quite as OP though.", 
                        "It's the [Electric Candle Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Rose Field and Mushroom Field", 
                        "and +10% Pollen from Flames!", 
                        "Now let's get out there and heat up the Honeydays! RED ROCKS!"
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v437 = {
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
            Name = "RileyXmas22", 
            DisplayName = "Riley Bee's Honeyday Candles", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Invigorating", 
                    Amount = 28800
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SoftWax", 
                    Amount = 100
                }, 
                {
                    Type = "Spawn Flames", 
                    Amount = 1000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Fire Ant", 
                    Amount = 10
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 100000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoboPass", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "InvigoratingVial", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedExtract", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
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
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v438 = {};
    local v439 = {};
    local v440 = "This is the worst Beesmas ever!";
    local v441 = "It's so cold the Fire Bees can't even ignite the flowers.";
    local v442 = "Demon Bee is threatening to return to the underworld.";
    local v443 = "And Spicy Bee's engine is freezing up!";
    local v444 = "The Blue Bees are trying to make it even WORSE with their Snow Machine!";
    local v445 = "But there's still hope... if we can ignite the Honeyday Candles.";
    local v446 = {
        Text = "They'll provide enough heat to get Red HQ operational again."
    };
    local v447 = nil;
    local v448 = nil;
    local v449 = "Honeyday Candles";
    local v450 = nil;
    local v451 = nil;
    local l_v449_0 = v449 --[[ copy: 16 -> 20 ]];
    local l_v450_0 = v450 --[[ copy: 17 -> 21 ]];
    local l_v451_0 = v451 --[[ copy: 18 -> 22 ]];
    local v455;
    do
        local l_v447_0, l_v448_0 = v447, v448;
        v455 = function() --[[ Line: 10 ]]
            -- upvalues: l_v449_0 (copy), l_v448_0 (ref), l_v447_0 (ref), l_v450_0 (copy), l_v451_0 (copy)
            local v458 = require(game.ReplicatedStorage.CameraTools);
            local v459 = game.Workspace.Toys[l_v449_0];
            if not l_v448_0 then
                l_v448_0 = "CameraTarget";
            end;
            local l_v459_FirstChild_0 = v459:FindFirstChild(l_v448_0);
            local l_Position_17 = l_v459_FirstChild_0.Position;
            if not l_v447_0 then
                l_v447_0 = "CameraPos";
            end;
            local l_WorldPosition_17 = l_v459_FirstChild_0:FindFirstChild(l_v447_0).WorldPosition;
            local v463 = v458.GetActiveCFrame();
            local v464 = CFrame.new(l_WorldPosition_17, l_Position_17);
            return (v458.Cutscenes.ZoomDisplay(v463, v464, l_v450_0 or 1, l_v451_0 or 9999999999999));
        end;
    end;
    v446.Cutscene = v455;
    v446.DelayPresses = 1;
    v455 = "But we'll need your help!";
    v447 = {
        Text = "Hurry up, before we all freeze to death:", 
        EndCutscene = true
    };
    v448 = "Collect 50,000,000 Red Pollen...";
    v449 = "Collect 8 hours of Invigorating Nectar...";
    v450 = "Collect 100 Soft Waxes...";
    v451 = "Spawn 1,000 Flames...";
    local v465 = "And defeat 10 Fire Ants!";
    v6(v439, 1, v440, v441, v442, v443, v444, v445, v446, v455, v447, v448, v449, v450, v451, v465);
    v438.Say = v439;
    v437.Start = v438;
    v437.Ongoing = nil;
    v438 = {};
    v439 = {};
    v440 = "Hurry hurry hurry, light them up!";
    v441 = {
        Text = "Everyone look! The beekeeper's lighting the candles!"
    };
    v443 = nil;
    v444 = nil;
    v445 = "Honeyday Candles";
    v446 = nil;
    v455 = nil;
    local l_v445_0 = v445 --[[ copy: 11 -> 23 ]];
    local l_v446_0 = v446 --[[ copy: 12 -> 24 ]];
    local l_v455_0 = v455 --[[ copy: 13 -> 25 ]];
    do
        local l_v443_0, l_v444_0 = v443, v444;
        v442 = function() --[[ Line: 10 ]]
            -- upvalues: l_v445_0 (copy), l_v444_0 (ref), l_v443_0 (ref), l_v446_0 (copy), l_v455_0 (copy)
            local v471 = require(game.ReplicatedStorage.CameraTools);
            local v472 = game.Workspace.Toys[l_v445_0];
            if not l_v444_0 then
                l_v444_0 = "CameraTarget";
            end;
            local l_v472_FirstChild_0 = v472:FindFirstChild(l_v444_0);
            local l_Position_18 = l_v472_FirstChild_0.Position;
            if not l_v443_0 then
                l_v443_0 = "CameraPos";
            end;
            local l_WorldPosition_18 = l_v472_FirstChild_0:FindFirstChild(l_v443_0).WorldPosition;
            local v476 = v471.GetActiveCFrame();
            local v477 = CFrame.new(l_WorldPosition_18, l_Position_18);
            return (v471.Cutscenes.ZoomDisplay(v476, v477, l_v446_0 or 1, l_v455_0 or 9999999999999));
        end;
    end;
    v441.Cutscene = v442;
    v441.DelayPresses = 1;
    v441.Action = function() --[[ Line: 2394 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RileyXmas22");
    end;
    v442 = {
        Text = "Yaaaaaaaaaaay! We're saved!", 
        Action = function() --[[ Line: 2400 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RileyXmas22");
        end
    };
    v443 = "With the Honeyday Candles lit, the Red Bees are back in action!";
    v444 = "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...";
    v445 = "And it'll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!";
    v446 = "Waxes can be used to upgrade a bee's Beequip.";
    v455 = "Beequips with higher potential are more likely to roll better stats.";
    v447 = "If you have a beequip with high potential and want to test your luck, test them out!";
    v448 = "To use a Wax, just drag it to the hive slot of the bee holding the Beequip you want to alter.";
    v449 = {
        Text = "It's pretty rad! Well, thanks for bringing warmth back to Beesmas.", 
        EndCutscene = true
    };
    v450 = "Tell Bucko Bee the Snow Machine is powerless now! Happy Honeydays!";
    v6(v439, 1, v440, v441, v442, v443, v444, v445, v446, v455, v447, v448, v449, v450);
    v438.Say = v439;
    v437.Finish = v438;
    v429:AddOverrideEvent(v437);
end;
v7.InitDapperBear = function(v478) --[[ Line: 2426 ]] --[[ Name: InitDapperBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v478:AddOverrideEvent({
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
                    "Dapper BearXmas2022"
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
                            "Dapper BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentDapper BearXmas2022", 
                Action = function(v479) --[[ Line: 2463 ]] --[[ Name: Action ]]
                    local v480 = require(game.ServerStorage.PlayerTools);
                    local v481 = v480.GetStats(v479);
                    if not v481 then
                        return;
                    else
                        v480.GivePresent(v479, "Dapper BearXmas2022");
                        v480.Alert(v479, "\240\159\142\129 Dapper Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v482 = {
                            {
                                Category = "Eggs", 
                                Type = "TicketPlanter", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Beequip", 
                                Type = "MotivatingNectar", 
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
                        local v483 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v485 in ipairs(v482) do
                            v485.Alert = true;
                            v485.Logged = true;
                            if v483.CanGive(v485, v481, v479) then
                                v483.Give(v485, v481, v479);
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
                        "Ah hah, a funky little Bumble Bee pin for my lapel!", 
                        "I don't usually like accessories as gifts - I prefer to pick my own", 
                        "But this one hits the right spot. Thank you!", 
                        "Now why don't you open mine? There's a few things in there:", 
                        "A [Ticket Planter], a vial of [Motivating Nectar]...", 
                        "And the [Potpourri Ornament].", 
                        "It's filled with flowers and leaves I grew in my Planters.", 
                        "The fragrance is pretty strong... but hey, smells like Beesmas.", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Dandelion Field", 
                        "And +5% Nectar.", 
                        "Hope you like it. I know I'll be flaunting this pin around for weeks.", 
                        "Thanks again, and Happy Honeydays."
                    }
                }
            }, 
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v486 = {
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
            Name = "DapperBearXmas22", 
            DisplayName = "Dapper Bear's Samovar", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 1000000
                }, 
                {
                    Type = "Collect Nectar", 
                    Amount = 7200
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter", 
                    Amount = 25, 
                    DisplayAsFrom = "Planters"
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlueDrive", 
                    Amount = 1, 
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
                    Type = "MotivatingVial", 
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
                    Type = "Snowflake", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v487 = {};
    local v488 = {};
    local v489 = "Beesmas again already? Boy, does time fly.";
    local v490 = "Guess it's time to bring out my favorite winter treat...";
    local v491 = {
        Text = "That dull looking thing out there is actually a Samovar."
    };
    local v492 = "CamDialoguePos";
    local v493 = nil;
    local v494 = "Samovar";
    local v495 = nil;
    local v496 = nil;
    local l_v494_0 = v494 --[[ copy: 12 -> 22 ]];
    local l_v495_0 = v495 --[[ copy: 13 -> 23 ]];
    local l_v496_0 = v496 --[[ copy: 14 -> 24 ]];
    local v500;
    do
        local l_v492_0, l_v493_0 = v492, v493;
        v500 = function() --[[ Line: 10 ]]
            -- upvalues: l_v494_0 (copy), l_v493_0 (ref), l_v492_0 (ref), l_v495_0 (copy), l_v496_0 (copy)
            local v503 = require(game.ReplicatedStorage.CameraTools);
            local v504 = game.Workspace.Toys[l_v494_0];
            if not l_v493_0 then
                l_v493_0 = "CameraTarget";
            end;
            local l_v504_FirstChild_0 = v504:FindFirstChild(l_v493_0);
            local l_Position_19 = l_v504_FirstChild_0.Position;
            if not l_v492_0 then
                l_v492_0 = "CameraPos";
            end;
            local l_WorldPosition_19 = l_v504_FirstChild_0:FindFirstChild(l_v492_0).WorldPosition;
            local v508 = v503.GetActiveCFrame();
            local v509 = CFrame.new(l_WorldPosition_19, l_Position_19);
            return (v503.Cutscenes.ZoomDisplay(v508, v509, l_v495_0 or 1, l_v496_0 or 9999999999999));
        end;
    end;
    v491.Cutscene = v500;
    v491.DelayPresses = 1;
    v500 = "With a bit of polishing up, it'll dish out potent spiced Nectar. Perfect for winter.";
    v492 = "And I know you beekeepers love Nectar. Nectar provides hefty boosts to the pollen collection of your swarm.";
    v493 = {
        Text = "I'm a little busy at the moment though, gotta man the shop.", 
        EndCutscene = true
    };
    v494 = "Think you and your bees could clean it up for me?";
    v495 = "If so, I'll make it worth your while.";
    v496 = "You see, I've heard through the grapevine that a strange robot has appeared near the Rose Field.";
    local v510 = "Don't get over there much myself.";
    local v511 = "Well, I have something I think you could use to get that robot working.";
    local v512 = "It's a [Blue Drive] I picked up at an electronics shop in Akihabara years back.";
    local v513 = "If you get the Samovar working, the [Drive] is all yours.";
    local v514 = "Collect 1,000,000 Blue Pollen...";
    local v515 = "Collect 2 hours of Nectar...";
    local v516 = "Collect 25 Tokens from Planters...";
    v6(v488, 1, v489, v490, v491, v500, v492, v493, v494, v495, v496, v510, v511, v512, v513, v514, v515, v516);
    v489 = "And pop 1 Rare Puffshroom.";
    v6(v488, 17, v489);
    v487.Say = v488;
    v486.Start = v487;
    v486.Ongoing = nil;
    v487 = {};
    v488 = {};
    v489 = "That was fast! Guess you really want that [Drive].";
    v490 = {
        Text = "Let me tell you though, that [Drives] got nothing on this Samovar."
    };
    v500 = "CamDialoguePos";
    v492 = nil;
    v493 = "Samovar";
    v494 = nil;
    v495 = nil;
    local l_v493_1 = v493 --[[ copy: 11 -> 25 ]];
    local l_v494_1 = v494 --[[ copy: 12 -> 26 ]];
    local l_v495_1 = v495 --[[ copy: 13 -> 27 ]];
    do
        local l_v500_0, l_v492_1 = v500, v492;
        v491 = function() --[[ Line: 10 ]]
            -- upvalues: l_v493_1 (copy), l_v492_1 (ref), l_v500_0 (ref), l_v494_1 (copy), l_v495_1 (copy)
            local v522 = require(game.ReplicatedStorage.CameraTools);
            local v523 = game.Workspace.Toys[l_v493_1];
            if not l_v492_1 then
                l_v492_1 = "CameraTarget";
            end;
            local l_v523_FirstChild_0 = v523:FindFirstChild(l_v492_1);
            local l_Position_20 = l_v523_FirstChild_0.Position;
            if not l_v500_0 then
                l_v500_0 = "CameraPos";
            end;
            local l_WorldPosition_20 = l_v523_FirstChild_0:FindFirstChild(l_v500_0).WorldPosition;
            local v527 = v522.GetActiveCFrame();
            local v528 = CFrame.new(l_WorldPosition_20, l_Position_20);
            return (v522.Cutscenes.ZoomDisplay(v527, v528, l_v494_1 or 1, l_v495_1 or 9999999999999));
        end;
    end;
    v490.Cutscene = v491;
    v490.DelayPresses = 1;
    v490.Action = function() --[[ Line: 2659 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("DapperBearXmas22", "CamDialoguePos");
    end;
    v491 = "...(scrub scrub)...";
    v500 = {
        Text = "Mmhmm. See, a Diamond Bee in the rough.", 
        Action = function() --[[ Line: 2666 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("DapperBearXmas22", "CamDialoguePos");
        end
    };
    v492 = "As pretty as the day I thrifted it.";
    v493 = "Now that it's ready, you can use the Samovar once every 6 hours for some Nectar, Honeysuckles, and other rewards";
    v494 = "The Nectar you get will always be a random type, and starts at 1 hour.";
    v495 = "Each time you use it over the Winter event, the amount of Nectar goes up by 5 minutes (up to 4 hours).";
    v496 = "As the Samovar's brew gets stronger, you'll also get more Honeysuckles.";
    v510 = {
        Text = "Use it enough and you might be surprised how much joy it can bring you.", 
        EndCutscene = true
    };
    v511 = "And as I promised, here's your [Blue Drive].";
    v512 = "As for the other 3 drives, well, your guess is as good as mine.";
    v513 = "But if I had to guess, I'd say Science Bear might know more.";
    v514 = "Maybe that's just me profiling. Well, whatever.";
    v515 = "I hope you enjoy the Samovar, and savor this time of year.";
    v516 = "Happy Honeydays! Stay warm out there.";
    v6(v488, 1, v489, v490, v491, v500, v492, v493, v494, v495, v496, v510, v511, v512, v513, v514, v515, v516);
    v487.Say = v488;
    v486.Finish = v487;
    v478:AddOverrideEvent(v486);
end;
v7.InitStickBug = function(v529) --[[ Line: 2705 ]] --[[ Name: InitStickBug ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v529:AddOverrideEvent({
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
                    "Stick BugXmas2022"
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
                            "Stick BugXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentStick BugXmas2022", 
                Action = function(v530) --[[ Line: 2744 ]] --[[ Name: Action ]]
                    local v531 = require(game.ServerStorage.PlayerTools);
                    local v532 = v531.GetStats(v530);
                    if not v532 then
                        return;
                    else
                        v531.GivePresent(v530, "Stick BugXmas2022");
                        v531.Alert(v530, "\240\159\142\129 Stick Bug has given you some gifts! \240\159\142\129", "Festive");
                        local v533 = {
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
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Partridge In A Stick Bug"
                            }
                        };
                        local v534 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v536 in ipairs(v533) do
                            v536.Alert = true;
                            v536.Logged = true;
                            if v534.CanGive(v536, v532, v530) then
                                v534.Give(v536, v532, v530);
                            end;
                        end;
                        local v537 = require(game.ServerStorage.StickBugChallenge);
                        if v537.IsRunning() then
                            return;
                        else
                            local v538 = require(game.ServerStorage.PlayerTools);
                            local v539 = {
                                {
                                    Type = "Completed Quests", 
                                    Quests = {
                                        "StickBugXmas22"
                                    }
                                }
                            };
                            local v540 = nil;
                            if v538.CheckStatReqs(v530, v539) then
                                v540 = {
                                    Festive = true
                                };
                            end;
                            v537.Run(v530, v540);
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "Fun to watch though. The nymphs get a kick out of it as well.", 
                        "Ok, let's see what you've brought me.", 
                        "...(krumple krumple)...", 
                        "Ah hah, clever! A [Robo Pass]!", 
                        "I guess it would be pretty cool to see how my nymphs and I fair against those wacky robots.", 
                        "But I unfortunately can't accept. The Robo Bear and I have an arrangement.", 
                        "Can't attack each other. Only you lucky beekeepers.", 
                        "It's the thought that counts, though. Thanks flesh bug.", 
                        "You keep that [Robo Pass], and take this as well:", 
                        "The [Partridge In A Stick Bug Ornament].", 
                        "With that on the tree, you'll receive the following buffs:", 
                        "+25% Convert Rate...", 
                        "+25% Capacity on the Cactus Field and Pepper Patch...", 
                        "And +5% Pollen.", 
                        "Put that up on the tree quick so we can have some fun."
                    }
                }
            }, 
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v543 = {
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
            Name = "StickBugXmas22", 
            DisplayName = "Stick Bug's Nymph Hats", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Bug", 
                    Amount = 250, 
                    DisplayAsFrom = "Stick Bug"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Defense Totem", 
                    Amount = 200, 
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Cogmower", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Cogturret", 
                    Amount = 75
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mega Mechsquito", 
                    Amount = 50
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Turpentine", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoboPass", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "InvigoratingVial", 
                    Amount = 2, 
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
                    Type = "CausticWax", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 3, 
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
                    Type = "GingerbreadBear", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v541) --[[ Line: 2905 ]] --[[ Name: OnComplete ]]
                spawn(function() --[[ Line: 2906 ]]
                    -- upvalues: v541 (copy)
                    wait(2);
                    if not require(game.ServerStorage.PlayerTools).IsActive(v541) then
                        return;
                    else
                        local v542 = require(game.ServerStorage.StickBugChallenge);
                        if v542.IsRunning() then
                            return;
                        else
                            v542.Run(v541, {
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
    local v544 = {};
    local v545 = {};
    local v546 = "Hey there flesh-bug.";
    local v547 = "I've got a favor to ask of you.";
    local v548 = {
        Text = "The Stick Nymphs have got a bit of a bullying problem."
    };
    local v549 = nil;
    local v550 = nil;
    local v551 = "Festive Nymphs";
    local v552 = nil;
    local v553 = nil;
    local l_v551_0 = v551 --[[ copy: 12 -> 15 ]];
    local l_v552_0 = v552 --[[ copy: 13 -> 16 ]];
    local v556;
    do
        local l_v549_0, l_v550_0 = v549, v550;
        v556 = function() --[[ Line: 10 ]]
            -- upvalues: l_v551_0 (copy), l_v550_0 (ref), l_v549_0 (ref), l_v552_0 (copy), v553 (copy)
            local v559 = require(game.ReplicatedStorage.CameraTools);
            local v560 = game.Workspace.Toys[l_v551_0];
            if not l_v550_0 then
                l_v550_0 = "CameraTarget";
            end;
            local l_v560_FirstChild_0 = v560:FindFirstChild(l_v550_0);
            local l_Position_21 = l_v560_FirstChild_0.Position;
            if not l_v549_0 then
                l_v549_0 = "CameraPos";
            end;
            local l_WorldPosition_21 = l_v560_FirstChild_0:FindFirstChild(l_v549_0).WorldPosition;
            local v564 = v559.GetActiveCFrame();
            local v565 = CFrame.new(l_WorldPosition_21, l_Position_21);
            return (v559.Cutscenes.ZoomDisplay(v564, v565, l_v552_0 or 1, v553 or 9999999999999));
        end;
    end;
    v548.Cutscene = v556;
    v548.DelayPresses = 1;
    v556 = "Robo Bear's lackeys took their festive hats. Really killed their vibe.";
    v549 = {
        Text = "Robo Bear and I have an arrangement. I can't teach them a lesson myself.", 
        EndCutscene = true
    };
    v550 = "But you can. Gotta love loopholes.";
    v6(v545, 1, v546, v547, v548, v556, v549, v550);
    v544.Say = v545;
    v543.Start = v544;
    v543.Ongoing = nil;
    v544 = {};
    v545 = {};
    v546 = "Heh. That was brutal.";
    v547 = {
        Text = "Here you go little twigs - the flesh bug got your hats back."
    };
    v556 = nil;
    v549 = nil;
    v550 = "Festive Nymphs";
    v551 = nil;
    v552 = nil;
    local l_v550_1 = v550 --[[ copy: 11 -> 17 ]];
    local l_v551_1 = v551 --[[ copy: 12 -> 18 ]];
    local l_v552_1 = v552 --[[ copy: 13 -> 19 ]];
    do
        local l_v556_0, l_v549_1 = v556, v549;
        v548 = function() --[[ Line: 10 ]]
            -- upvalues: l_v550_1 (copy), l_v549_1 (ref), l_v556_0 (ref), l_v551_1 (copy), l_v552_1 (copy)
            local v571 = require(game.ReplicatedStorage.CameraTools);
            local v572 = game.Workspace.Toys[l_v550_1];
            if not l_v549_1 then
                l_v549_1 = "CameraTarget";
            end;
            local l_v572_FirstChild_0 = v572:FindFirstChild(l_v549_1);
            local l_Position_22 = l_v572_FirstChild_0.Position;
            if not l_v556_0 then
                l_v556_0 = "CameraPos";
            end;
            local l_WorldPosition_22 = l_v572_FirstChild_0:FindFirstChild(l_v556_0).WorldPosition;
            local v576 = v571.GetActiveCFrame();
            local v577 = CFrame.new(l_WorldPosition_22, l_Position_22);
            return (v571.Cutscenes.ZoomDisplay(v576, v577, l_v551_1 or 1, l_v552_1 or 9999999999999));
        end;
    end;
    v547.Cutscene = v548;
    v547.DelayPresses = 1;
    v547.Action = function() --[[ Line: 2952 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("StickBugXmas22");
    end;
    v548 = {
        Text = "There. Happy?", 
        Action = function() --[[ Line: 2959 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("StickBugXmas22");
        end
    };
    v556 = "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.";
    v549 = "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.";
    v550 = "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.";
    v551 = "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.";
    v552 = {
        Text = "Seems like the Nymphs are raring to go. How about we test their new hats out.", 
        EndCutscene = true
    };
    v6(v545, 1, v546, v547, v548, v556, v549, v550, v551, v552);
    v544.Say = v545;
    v543.Finish = v544;
    v529:AddOverrideEvent(v543);
end;
v7.InitRoboBearOptions = function(v578, v579) --[[ Line: 2984 ]] --[[ Name: InitRoboBearOptions ]]
    -- upvalues: l_Value_0 (copy)
    v578:AddOverrideEvent({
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
                    "Robo BearXmas2022"
                }, 
                Negate = true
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
                            "Robo BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentRobo BearXmas2022", 
                Action = function(v580) --[[ Line: 3028 ]] --[[ Name: Action ]]
                    local v581 = require(game.ServerStorage.PlayerTools);
                    local v582 = v581.GetStats(v580);
                    if not v582 then
                        return;
                    else
                        v581.GivePresent(v580, "Robo BearXmas2022");
                        v581.Alert(v580, "\240\159\142\129 Robo Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v583 = {
                            {
                                Category = "Eggs", 
                                Type = "HardWax", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "AntPass", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1, 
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
                        local v584 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v586 in ipairs(v583) do
                            v586.Alert = true;
                            v586.Logged = true;
                            if v584.CanGive(v586, v582, v580) then
                                v584.Give(v586, v582, v580);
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
                        "It appears I've been gifted a [Yellow Drive]!", 
                        "These are unfortunately incompatible with my motherboard.", 
                        "But I acknowledge and appreciate this gesture of camaraderie.", 
                        "In return, I will grant you this:", 
                        "The [Digital Pet Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+10% Capacity", 
                        "+25% Capacity in the Spider Field", 
                        "+10% Pollen from Event Bee Abilities", 
                        "And +5% Pollen from Duped Abilities!", 
                        "Thank you generous beekeeper. Enjoy your April!"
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
                Action = function(v587) --[[ Line: 3095 ]] --[[ Name: Action ]]
                    if not require(game.ServerStorage.PlayerTools).GetStats(v587) then
                        return;
                    else
                        local v588 = {
                            {
                                Type = "During Robo Bear Challenge"
                            }
                        };
                        local v589 = require(game.ServerStorage.PlayerTools);
                        if v589.CheckStatReqs(v587, v588) then
                            return;
                        else
                            local _ = require(game.ReplicatedStorage.ItemPackages);
                            local v591 = {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1
                            };
                            if not v589.HasItem(v587, v591) then
                                return;
                            else
                                v589.TakeItem(v587, v591);
                                require(game.ServerStorage.RoboBearChallenge).RunForPlayer(v587);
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
                    Say = v579
                }
            }
        }
    });
end;
v7.InitRoboBearQuest = function(v592, _) --[[ Line: 3159 ]] --[[ Name: InitRoboBearQuest ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v594 = {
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
                Quest = "RoboBearXmas22", 
                Negate = true
            }
        }, 
        Quest = {
            Name = "RoboBearXmas22", 
            DisplayName = "Robo Bear's Party Cake", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Amount = 524288
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Rose Field", 
                    Amount = 131072
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Sunflower Field", 
                    Amount = 65536
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Puffshroom", 
                    Amount = 128, 
                    DisplayAsFrom = "Puffshrooms"
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ant", 
                    Amount = 64
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Leaves", 
                    Amount = 32, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCUpgradesPurchased", 
                    Amount = 16, 
                    Description = "Purchase 16 Upgrades in Robo Bear's Challenge."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Cogmower", 
                    Amount = 8
                }, 
                {
                    Type = "Collect Items", 
                    Item = "FieldDice", 
                    Amount = 8
                }, 
                {
                    Type = "Collect Items", 
                    Item = "JellyBeans", 
                    Amount = 2
                }, 
                {
                    Type = "Collect Items", 
                    Item = "HardWax", 
                    Amount = 4
                }, 
                {
                    Type = "Collect Items", 
                    Item = "GingerbreadBear", 
                    Amount = 4
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Glitter", 
                    Amount = 2
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2097152
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 32
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 8
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 4
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 4, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SmoothDice", 
                    Amount = 2, 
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
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v595 = {};
    local v596 = {};
    local v597 = "*BEEP* *BOOP* *BEEP BEEP*";
    local v598 = ">> Commencing Anniversary Celebratory Sequence";
    local v599 = "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,";
    local v600 = "Is now over 5 years old!";
    local v601 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake."
    };
    local v602 = nil;
    local v603 = nil;
    local v604 = "Robo Party Cake";
    local v605 = nil;
    local v606 = nil;
    local l_v604_0 = v604 --[[ copy: 15 -> 23 ]];
    local l_v605_0 = v605 --[[ copy: 16 -> 24 ]];
    local l_v606_0 = v606 --[[ copy: 17 -> 25 ]];
    local v610;
    do
        local l_v602_0, l_v603_0 = v602, v603;
        v610 = function() --[[ Line: 10 ]]
            -- upvalues: l_v604_0 (copy), l_v603_0 (ref), l_v602_0 (ref), l_v605_0 (copy), l_v606_0 (copy)
            local v613 = require(game.ReplicatedStorage.CameraTools);
            local v614 = game.Workspace.Toys[l_v604_0];
            if not l_v603_0 then
                l_v603_0 = "CameraTarget";
            end;
            local l_v614_FirstChild_0 = v614:FindFirstChild(l_v603_0);
            local l_Position_23 = l_v614_FirstChild_0.Position;
            if not l_v602_0 then
                l_v602_0 = "CameraPos";
            end;
            local l_WorldPosition_23 = l_v614_FirstChild_0:FindFirstChild(l_v602_0).WorldPosition;
            local v618 = v613.GetActiveCFrame();
            local v619 = CFrame.new(l_WorldPosition_23, l_Position_23);
            return (v613.Cutscenes.ZoomDisplay(v618, v619, l_v605_0 or 1, l_v606_0 or 9999999999999));
        end;
    end;
    v601.Cutscene = v610;
    v601.DelayPresses = 1;
    v610 = "As you may be able to deduce, the cake has not finished loading.";
    v602 = "I require your assistance to assemble the remainder.";
    v603 = "If you complete the cake, you'll be able to host Robo Parties";
    v604 = "And surprise the entire server with a celebratory robot invasion!";
    v605 = {
        Text = "One moment please.", 
        EndCutscene = true
    };
    v606 = ">> UPLOADING QUEST TO USER'S QUEST MENU";
    local v620 = ">> UPLOAD COMPLETE";
    local v621 = "Good Luck!";
    v6(v596, 1, v597, v598, v599, v600, v601, v610, v602, v603, v604, v605, v606, v620, v621);
    v595.Say = v596;
    v594.Start = v595;
    v594.Ongoing = nil;
    v595 = {};
    v596 = {};
    v597 = "*BEEP* *BOOP* *BEEP BEEP*";
    v598 = "QUEST COMPLETION DETECTED";
    v599 = "Good work User!";
    v600 = "We're now able to assemble the remaining elements of the Robo Party Cake";
    v601 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING"
    };
    v602 = nil;
    v603 = nil;
    v604 = "Robo Party Cake";
    v605 = nil;
    v606 = nil;
    local l_v604_1 = v604 --[[ copy: 15 -> 26 ]];
    local l_v605_1 = v605 --[[ copy: 16 -> 27 ]];
    local l_v606_1 = v606 --[[ copy: 17 -> 28 ]];
    do
        local l_v602_1, l_v603_1 = v602, v603;
        v610 = function() --[[ Line: 10 ]]
            -- upvalues: l_v604_1 (copy), l_v603_1 (ref), l_v602_1 (ref), l_v605_1 (copy), l_v606_1 (copy)
            local v627 = require(game.ReplicatedStorage.CameraTools);
            local v628 = game.Workspace.Toys[l_v604_1];
            if not l_v603_1 then
                l_v603_1 = "CameraTarget";
            end;
            local l_v628_FirstChild_0 = v628:FindFirstChild(l_v603_1);
            local l_Position_24 = l_v628_FirstChild_0.Position;
            if not l_v602_1 then
                l_v602_1 = "CameraPos";
            end;
            local l_WorldPosition_24 = l_v628_FirstChild_0:FindFirstChild(l_v602_1).WorldPosition;
            local v632 = v627.GetActiveCFrame();
            local v633 = CFrame.new(l_WorldPosition_24, l_Position_24);
            return (v627.Cutscenes.ZoomDisplay(v632, v633, l_v605_1 or 1, l_v606_1 or 9999999999999));
        end;
    end;
    v601.Cutscene = v610;
    v601.DelayPresses = 1;
    v601.Action = function() --[[ Line: 3254 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RoboBearXmas22");
    end;
    v610 = "...";
    v602 = {
        Text = ">> CAKE ASSEMBLED! READY TO PARTY", 
        Action = function() --[[ Line: 3261 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RoboBearXmas22");
        end
    };
    v603 = "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.";
    v604 = "When you do, an assortment of Party Robots will spawn all over the map.";
    v605 = "You and the rest of the players in the server will have 3 minutes to defeat them.";
    v606 = "Defeating Party Robots can grant items and [Robo Party Blessing].";
    v620 = "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!";
    v621 = "But failing to defeat all the robots in 3 mins ranks your cake down : (";
    local v634 = "The higher the rank, the stronger the robots, and the better your rewards.";
    local v635 = {
        Text = "Work together with other players to complete your Robo Parties.", 
        EndCutscene = true
    };
    local v636 = "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v6(v596, 1, v597, v598, v599, v600, v601, v610, v602, v603, v604, v605, v606, v620, v621, v634, v635, v636);
    v597 = "Happy Anniversary! And Good Luck!";
    v6(v596, 17, v597);
    v595.Say = v596;
    v594.Finish = v595;
    v592:AddOverrideEvent(v594);
end;
v7.InitSpiritBear = function(v637) --[[ Line: 3285 ]] --[[ Name: InitSpiritBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v637:AddOverrideEvent({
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
                    "Spirit BearXmas2022"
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
                            "Spirit BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentSpirit BearXmas2022", 
                Action = function(v638) --[[ Line: 3326 ]] --[[ Name: Action ]]
                    local v639 = require(game.ServerStorage.PlayerTools);
                    local v640 = v639.GetStats(v638);
                    if not v640 then
                        return;
                    else
                        v639.GivePresent(v638, "Spirit BearXmas2022");
                        v639.Alert(v638, "\240\159\142\129 Spirit Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v641 = {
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
                        local v642 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v644 in ipairs(v641) do
                            v644.Alert = true;
                            v644.Logged = true;
                            if v642.CanGive(v644, v640, v638) then
                                v642.Give(v644, v640, v638);
                            end;
                        end;
                        require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                        require(game.ServerStorage.GameEffectsServer).Run({
                            Type = "WindySwarm", 
                            Field = "Dandelion Field", 
                            Count = 1, 
                            Level = 8
                        });
                        spawn(function() --[[ Line: 3370 ]]
                            wait(2);
                            local v645 = require(game.ServerStorage.WindShrine);
                            v645.PlaySound(1);
                            v645.BlowChimes();
                        end);
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Mmmmmhm...", 
                        "Lots of robots around all of a sudden.", 
                        "Making a lot of noise.", 
                        "...", 
                        "Whenever they walk around, I swear", 
                        "Sounds like an elephant falling down escalator.", 
                        "Not a very considerate sound, hm?", 
                        "...", 
                        "And my ears aren't even that good.", 
                        "Mmmhm.... No good.", 
                        "I've never been a huge fan of machines.", 
                        "I don't like how they move so sharply,", 
                        "So abruptly, yet so precisely.", 
                        "There's no flow to it.", 
                        "It's a type of cold, calculated movement that could break your bones", 
                        "without even realizing it!", 
                        "Imagine getting your fingers pinched in one of those cogs.", 
                        "Oooh, sends a shiver down my spine.", 
                        "And the noises! Achk. Just as sharp! Just as sudden!", 
                        "The types of noises that, sure, may be found in nature", 
                        "But only on rare occasions. Usually dangerous ones.", 
                        "Earthquakes. Thunderstorms.", 
                        "The culminated cries of accumulated forces.", 
                        "Not birdsong! Not background noise!", 
                        "...", 
                        "I'm whining. I'll stop.", 
                        "Anyways, what brings you up here?", 
                        "What's that behind your back? Is it what I think it is?", 
                        "A [Present] for me!", 
                        "I was beginning to think you forgot.", 
                        "Silly me!", 
                        "Will you open it for Spirit Bear?", 
                        "...(krumple krumple)...", 
                        "Ooooo! What I it?", 
                        "...A bracelet?", 
                        "No, no. Oooh I see!", 
                        "A sleeping eye mask, shaped like a cloud!", 
                        "How precious! Oh, and so soft!", 
                        "As if I didn't sleep enough already, heheh.", 
                        "Thank you, dear. Very thoughtful of you.", 
                        "I'll test it out as soon as you take off.", 
                        "...", 
                        "Oh, but you can't leave empty handed.", 
                        "I prepared a small basket of gifts for you", 
                        "Including the [Memory Match Ornament]!", 
                        "The one I won myself in a Memory Match tournament back in...", 
                        "Some time a long time ago, don't remember exactly. It says on the ornament.", 
                        "With that on the tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Stump Field", 
                        "And +500% Pollen!", 
                        "...", 
                        "No, that can't be right. Sorry.", 
                        "Let me check.", 
                        "...", 
                        "Ah.", 
                        "It's +5% Pollen from Bee Abilities. Still useful.", 
                        "(Yawn)", 
                        "Enjoy! Now, if you'll excuse me...", 
                        "I'd like to try this mask out."
                    }
                }
            }, 
            {
                Text = "Talk to Spirit Bear."
            }
        }
    });
    local v647 = {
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
            Name = "SpiritBearXmas22", 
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
                    Amount = 80000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "White", 
                    Amount = 4400000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Satisfying", 
                    Amount = 21600
                }, 
                {
                    Type = "Collect Items", 
                    Item = "MoonCharm", 
                    Amount = 220
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect White Pollen", 
                    Amount = 10
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Rare", 
                    Amount = 10
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Epic", 
                    Amount = 10
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Legendary", 
                    Amount = 10
                }, 
                {
                    Type = "Use Items", 
                    Item = "RedDrive", 
                    Amount = 4
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Leaves", 
                    Amount = 80, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Match Pairs", 
                    Amount = 50
                }, 
                {
                    Type = "Share Jelly Beans", 
                    Amount = 80
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "SoftWax", 
                    Amount = 40
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "RedExtract", 
                    Amount = 10
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "HardWax", 
                    Amount = 4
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
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Strawberry", 
                    Amount = 1000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glitter", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoboPass", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "NightBell", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "FestivePlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 3542 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end, 
            Expiration = l_Value_0
        }
    };
    local v648 = {};
    local v649 = {
        "Hmm... Is it really still Beesmas?", 
        "It seems to last longer each year.", 
        "What? Don't get me wrong! I adore Beesmas, truly!", 
        "It's the \240\159\142\181 muh-most wonderful time... of the year \240\159\142\181, after all!", 
        "But it's still just one of the times of the year, mhm.", 
        "And that's what makes it special. The fact that it comes and goes.", 
        "Honeydays of all sorts speckle our years with distinctive moments of delight.", 
        "These traditions create a magical and familiar rhythm, which accents the natural song of the seasons.", 
        "They bring us joy and give us respite. They anchor us to the past, while keeping us looking foward to the future.", 
        "You can't fight the rhythm, dear! Don't swim against a current. Never spit into the wind.", 
        "What I mean to say is, well, Beesmas is just one act, and the show must go on!", 
        "(She reaches into her belt bag)", 
        "...", 
        "(She tosses heart shaped confetti into the air)", 
        "\240\159\142\181 Love is in the air! \240\159\142\181", 
        "Heheh! Do you feel it?"
    };
    local v650 = "(Cough)";
    local v651 = "\240\159\142\181 It's the tiiime of the seeeason for loviiing!\240\159\142\181 ";
    local v652 = "Ok ok, enough singing. You're frightening the bees again, Spirit Bear.";
    local v653 = "And don't worry, dear. I'm not asking you out on a date.";
    local v654 = "But I do need your help.";
    local v655 = "You see, one of my most cherished Honeydays is nearly here...";
    local v656 = "Galentine's Day! A special day which commemorates love, and how it moves us all like a swift breeze!";
    local v657 = "No, not Valentine's Day, dear. GALEntines. Gale is another word for wind.";
    local v658 = {
        Text = "Each Galentine's Day, I decorate the Wind Shrine with lovely hearts and bows."
    };
    local v659 = nil;
    local v660 = nil;
    local v661 = "Galentines Shrine";
    local v662 = nil;
    local v663 = nil;
    local l_v661_0 = v661 --[[ copy: 18 -> 22 ]];
    local l_v662_0 = v662 --[[ copy: 19 -> 23 ]];
    local l_v663_0 = v663 --[[ copy: 20 -> 24 ]];
    local v667;
    do
        local l_v659_0, l_v660_0 = v659, v660;
        v667 = function() --[[ Line: 10 ]]
            -- upvalues: l_v661_0 (copy), l_v660_0 (ref), l_v659_0 (ref), l_v662_0 (copy), l_v663_0 (copy)
            local v670 = require(game.ReplicatedStorage.CameraTools);
            local v671 = game.Workspace.Toys[l_v661_0];
            if not l_v660_0 then
                l_v660_0 = "CameraTarget";
            end;
            local l_v671_FirstChild_0 = v671:FindFirstChild(l_v660_0);
            local l_Position_25 = l_v671_FirstChild_0.Position;
            if not l_v659_0 then
                l_v659_0 = "CameraPos";
            end;
            local l_WorldPosition_25 = l_v671_FirstChild_0:FindFirstChild(l_v659_0).WorldPosition;
            local v675 = v670.GetActiveCFrame();
            local v676 = CFrame.new(l_WorldPosition_25, l_Position_25);
            return (v670.Cutscenes.ZoomDisplay(v675, v676, l_v662_0 or 1, l_v663_0 or 9999999999999));
        end;
    end;
    v658.Cutscene = v667;
    v658.DelayPresses = 1;
    v667 = "But old Spirit Bear is just not feeling up to it this year. Booo!";
    v659 = "Without the Galentine's Day decorations, theres nothing to balance out all this";
    v660 = "(She waves her Petal Wand around)";
    v661 = "All this Beesmas. We need those hearts on the Shrine, dear. It's imperative.";
    v662 = "...";
    v663 = "What's wrong? Your bees don't want Beesmas to end?";
    local v677 = "Oh, I know, sweethearts, I know. We all wish the magic could last forever!";
    v6(v649, 17, v650, v651, v652, v653, v654, v655, v656, v657, v658, v667, v659, v660, v661, v662, v663, v677);
    v650 = "But Galentine's Day is a whole other type of magic - and just as fun!";
    v651 = "The magic of loooove!";
    v652 = "Yes yes I know. Love isn't as much fun as toys and gifts.";
    v653 = "But Spirit Bear likes what she likes, and every year she likes seeing a dolled up Wind Shrine on Galentine's Day.";
    v654 = "Frankly, I don't care about the winds of love. Took down my sails ages ago (although I got good use out of them).";
    v655 = "But I do very much care about keeping things pretty around here.";
    v656 = "...";
    v657 = {
        Text = "Tell you what, if you decorate the Wind Shrine, I'll give you something special.", 
        EndCutscene = true
    };
    v658 = "My Winter Memory Match membership info! Heheh.";
    v667 = "You can't play Winter Memory Match without a membership, and you can't get new ones! I'm grandfathered in.";
    v659 = "Winter Memory Match is a true delight. The prizes are outstanding, from my experience.";
    v660 = "If you want to play Winter Memory Match, all you need to do is liven up that Shrine.";
    v661 = "Hearts and bows, and a fresh coat of paint. It'll be just lovely!";
    v662 = "(Cough)";
    v663 = "Excuse me, dear. I'm not feeling so well.";
    v677 = "I'm not sick. When you get to my age some days are just coughing days.";
    v6(v649, 33, v650, v651, v652, v653, v654, v655, v656, v657, v658, v667, v659, v660, v661, v662, v663, v677);
    v650 = "...";
    v651 = "You wouldn't subject an old coughing bear to the fumes of Galentine's Day paint, though, would you?";
    v652 = "I didn't think so. Oooh, you're a real sweetheart.";
    v653 = "So go on now! Go make the Shrine pretty for Spirit Bear!";
    v654 = "And who knows, maybe the Galentine's Shrine will help you find a little sweetheart of your own!";
    v655 = "Heheh. Oh, I'm just teasing you.";
    v656 = "No room for romance in the busy life of a honeymaker. Isn't that right?";
    v657 = "(Cough)";
    v658 = "Ach.";
    v6(v649, 49, v650, v651, v652, v653, v654, v655, v656, v657, v658);
    v648.Say = v649;
    v647.Start = v648;
    v647.Ongoing = nil;
    v648 = {};
    v649 = {
        "(Yawn)", 
        "Well noone told me about her-", 
        "(Grunt)", 
        "Oh, it's you! I'm feeling much better.", 
        "The coughing, I mean. Just had to drink more water.", 
        "The cool winter air is just a bit too dry. Mmhmm.", 
        "Ahhh, but Beesmas makes it all worth it.", 
        "I do imagine that back in the day, we must have begun celebrating just for that reason", 
        "The winter is so miserable! Short, dark days. Dry air, chilling us to our bones.", 
        "We needed those festivals to get us through!", 
        "...", 
        "Yes, Beesmas is a true delight. I hope it never ends.", 
        "...", 
        "What's that? Galentine's Day?", 
        "No, dear. It's Beesmas now. Galentine's Day isn't until February.", 
        "What? Really? April???"
    };
    v650 = "Oh! Where did the time go?";
    v651 = "Oh, but does Beesmas really have to end?";
    v652 = "Who says the festive magic can't last all year long?";
    v653 = "Huh? I said that?";
    v654 = "Don't put words in my mouth, dear.";
    v655 = "Although, now that I hear you say them, they do make some sense.";
    v656 = "Well then, if it's nearly Galentine's Day, we'll need to decorate the Wind Shrine.";
    v657 = "Oh! You've done it already? Taking initiative yourself, how refreshing!";
    v658 = {
        Text = "Let's take a look then."
    };
    v659 = nil;
    v660 = nil;
    v661 = "Galentines Shrine";
    v662 = nil;
    v663 = nil;
    local l_v661_1 = v661 --[[ copy: 18 -> 25 ]];
    local l_v662_1 = v662 --[[ copy: 19 -> 26 ]];
    local l_v663_1 = v663 --[[ copy: 20 -> 27 ]];
    do
        local l_v659_1, l_v660_1 = v659, v660;
        v667 = function() --[[ Line: 10 ]]
            -- upvalues: l_v661_1 (copy), l_v660_1 (ref), l_v659_1 (ref), l_v662_1 (copy), l_v663_1 (copy)
            local v683 = require(game.ReplicatedStorage.CameraTools);
            local v684 = game.Workspace.Toys[l_v661_1];
            if not l_v660_1 then
                l_v660_1 = "CameraTarget";
            end;
            local l_v684_FirstChild_0 = v684:FindFirstChild(l_v660_1);
            local l_Position_26 = l_v684_FirstChild_0.Position;
            if not l_v659_1 then
                l_v659_1 = "CameraPos";
            end;
            local l_WorldPosition_26 = l_v684_FirstChild_0:FindFirstChild(l_v659_1).WorldPosition;
            local v688 = v683.GetActiveCFrame();
            local v689 = CFrame.new(l_WorldPosition_26, l_Position_26);
            return (v683.Cutscenes.ZoomDisplay(v688, v689, l_v662_1 or 1, l_v663_1 or 9999999999999));
        end;
    end;
    v658.Cutscene = v667;
    v658.DelayPresses = 1;
    v658.Action = function() --[[ Line: 3713 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("SpiritBearXmas22");
    end;
    v667 = {
        Text = "How lovely! Much nicer than when I do it myself.", 
        Action = function() --[[ Line: 3719 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("SpiritBearXmas22");
        end
    };
    v659 = "You perfectly captured the essense of being lovestuck by Cupid's gale.";
    v660 = "Are you really sure you haven't been bitten by a love bug yourself? Heheh.";
    v661 = "(Yawn)";
    v662 = "Well, thank you for dolling up the Shrine!";
    v663 = "I'll be admiring it all Galentine's Day. So long, dear!";
    v677 = "...";
    v6(v649, 17, v650, v651, v652, v653, v654, v655, v656, v657, v658, v667, v659, v660, v661, v662, v663, v677);
    v650 = "What's that? You want to know what the decorations do?";
    v651 = "They inspire lovey dovey feelings when you look at them, that's all.";
    v652 = {
        Text = "What did you expect? They're just decorations.", 
        EndCutscene = true
    };
    v653 = "Although, there is an old wive's tale about donating [Strawberries] to the Galentine's Shrine.";
    v654 = "Apparently it can bring true love. Just a silly superstition, unless...";
    v655 = "...";
    v656 = "Well, goodbye now!";
    v657 = "...";
    v658 = "Huh? My Winter Memory Match password?";
    v667 = "Like I would ever tell you.";
    v659 = "Oh?";
    v660 = "Oh, did I tell you I would tell you my password if you decorated the Shrine?";
    v661 = "That does sound a bit like something I would say...";
    v662 = "Eh... Why not. But keep it a secret!";
    v663 = "(She leans over and whispers the login credential in your ear)";
    v677 = "Wait... wait no. That's my online banking info.";
    v6(v649, 33, v650, v651, v652, v653, v654, v655, v656, v657, v658, v667, v659, v660, v661, v662, v663, v677);
    v650 = "Or was it? No, that wasn't it.";
    v651 = "Hold on a moment, dear.";
    v652 = "(She searches through her Petal Belt)";
    v653 = "(She pulls out a folded piece of paper)";
    v654 = "This must be it.";
    v655 = "Hmm... yes, yes. This is my Winter Memory Match info.";
    v656 = "(She leans over and whispers the login credential in your ear)";
    v657 = "Got it? Good!";
    v658 = "You can find the Winter Memory Match near Honey Bee.";
    v667 = "Go collect [Snowflakes] to play and give it a try!";
    v6(v649, 49, v650, v651, v652, v653, v654, v655, v656, v657, v658, v667);
    v648.Say = v649;
    v647.Finish = v648;
    v637:AddOverrideEvent(v647);
end;
v7.InitGummyBear = function(v690) --[[ Line: 3840 ]] --[[ Name: InitGummyBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v691 = {
        {
            Type = "Completed Quests", 
            Quests = {
                "GummyBearXmas22"
            }
        }
    };
    local function v695(v692) --[[ Line: 3853 ]] --[[ Name: tpPlayerBack ]]
        local l_Character_0 = v692.Character;
        if not l_Character_0 then
            return;
        else
            local v694 = v692:WaitForChild("SpawnPos", 1);
            if v694 and v694.Value.p.Y > -1000 then
                l_Character_0:MoveTo(v694.Value.Position);
                return;
            else
                l_Character_0:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0, 0));
                return;
            end;
        end;
    end;
    v690:AddOverrideEvent({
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
                    "Gummy BearXmas2022"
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
                            "Gummy BearXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGummy BearXmas2022", 
                Action = function(v696) --[[ Line: 3908 ]] --[[ Name: Action ]]
                    -- upvalues: v691 (copy)
                    local v697 = require(game.ServerStorage.PlayerTools);
                    if not v697.CheckStatReqs(v696, v691) then
                        return;
                    else
                        local v698 = v697.GetStats(v696);
                        if not v698 then
                            return;
                        else
                            v697.GivePresent(v696, "Gummy BearXmas2022");
                            v697.Alert(v696, "\240\159\142\129 Gummy Bear has given you some gifts! \240\159\142\129", "Festive");
                            local v699 = {
                                {
                                    Category = "Eggs", 
                                    Type = "Gumdrops", 
                                    Amount = 1000, 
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
                                    Type = "CausticWax", 
                                    Amount = 1, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "RoboPass", 
                                    Amount = 1, 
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
                            local v700 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v702 in ipairs(v699) do
                                v702.Alert = true;
                                v702.Logged = true;
                                if v700.CanGive(v702, v698, v696) then
                                    v700.Give(v702, v698, v696);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 3948 ]] --[[ Name: Say ]]
                        -- upvalues: v691 (copy)
                        if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v691) then
                            return {
                                "All seasonal customs of you beekeepers will soon be replaced.", 
                                "A sweet, gooey-culture will envelope ALL seasons in time!", 
                                "Beesmas? NOPE! Halloween? DENIED! President's day? President's NO WAY! HAH!", 
                                "Every day will be Gummy Day. And all will know eternal sweetness.", 
                                "But I will accept your [Present], Gummy Soldier. For now...", 
                                "...(krumple krumple)...", 
                                "Yes... YES! A 3lb Gummy Worm. This is satisfactory.", 
                                "Gummy Bee and I shall absorb it with haste to enhance our powers.", 
                                "Or perhaps I'll launch it out my Gummy Cannon!", 
                                "RAIN A WRATH OF WORMS UPON MY FOES! Yes, many delicious options.", 
                                "Now take this: The [Gummy Globe Ornament]!", 
                                "With that ornament on the pathetic tree of Beesmas, you'll receive the following boosts:", 
                                "+10% Capacity", 
                                "+25% Coconut Field Capacity", 
                                "+1% Super-Crit Chance", 
                                "And +10% GOO!", 
                                "USE IT WELL!"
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
                Action = v695, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    v690:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gummy BearXmas2022"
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
                    "GummyBearXmas22"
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
                Action = v695, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    local v703 = {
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
            Name = "GummyBearXmas22", 
            DisplayName = "Gummy Bear's Goo Years Beacon", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Color = "White", 
                    Amount = 25000000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Red", 
                    Amount = 25000000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Blue", 
                    Amount = 25000000000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Gumdrops", 
                    Amount = 2500
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gummy Ability", 
                    Amount = 1000, 
                    DisplayAsFrom = "Gummy Bee"
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mechsquito", 
                    Amount = 2000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Flying Ant", 
                    Amount = 200
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Cogturret", 
                    Amount = 200
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Goo", 
                    Amount = 75
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCLegendaryUpgradesPurchased", 
                    Amount = 25, 
                    Description = "Purchase 25 Legendary Upgrades in Robo Bear's Challenge."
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
                    Type = "Snowflake", 
                    Amount = 500
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 2500
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 100, 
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
                    Type = "Neonberry", 
                    Amount = 100, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glue", 
                    Amount = 10, 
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
                    Category = "Beequip", 
                    Type = "Camo Bandana", 
                    Amount = 1, 
                    Quality = 0.75
                }, 
                {
                    Category = "Beequip", 
                    Type = "Whistle", 
                    Amount = 1, 
                    Quality = 0.5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v704 = {};
    local v705 = {};
    local v706 = "Gummy Bee and I have been watching your progress.";
    local v707 = "You've crafted our gear, and begun your march down the sweet and sticky path of a Gummy Soldier.";
    local v708 = "GOO-d decision, beekeeper. Now PROVE yourself to me!";
    local v709 = "The asinine Bee Bear has overstayed his welcome on your mountain.";
    local v710 = "Let's bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!";
    local v711 = "GUNK UP their gaudy decorations with the might of your [Gumdrops]!";
    local v712 = "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!";
    local v713 = "And pave the way for a full on Goo Year's Invasion.";
    local v714 = {
        Text = "This beacon requires a lot of goo to activate..."
    };
    local v715 = nil;
    local v716 = nil;
    local v717 = "Gummy Beacon";
    local v718 = 0;
    local v719 = nil;
    local l_v717_0 = v717 --[[ copy: 20 -> 23 ]];
    local l_v718_0 = v718 --[[ copy: 21 -> 24 ]];
    local v722;
    do
        local l_v715_0, l_v716_0 = v715, v716;
        v722 = function() --[[ Line: 10 ]]
            -- upvalues: l_v717_0 (copy), l_v716_0 (ref), l_v715_0 (ref), l_v718_0 (copy), v719 (copy)
            local v725 = require(game.ReplicatedStorage.CameraTools);
            local v726 = game.Workspace.Toys[l_v717_0];
            if not l_v716_0 then
                l_v716_0 = "CameraTarget";
            end;
            local l_v726_FirstChild_0 = v726:FindFirstChild(l_v716_0);
            local l_Position_27 = l_v726_FirstChild_0.Position;
            if not l_v715_0 then
                l_v715_0 = "CameraPos";
            end;
            local l_WorldPosition_27 = l_v726_FirstChild_0:FindFirstChild(l_v715_0).WorldPosition;
            local v730 = v725.GetActiveCFrame();
            local v731 = CFrame.new(l_WorldPosition_27, l_Position_27);
            return (v725.Cutscenes.ZoomDisplay(v730, v731, l_v718_0 or 1, v719 or 9999999999999));
        end;
    end;
    v714.Cutscene = v722;
    v714.DelayPresses = 1;
    v722 = "You'll also need to destroy a variety of robotic foes";
    v715 = "to collect the intel and parts required for its operation.";
    v716 = "But when the beacon is charged, Gummy Bee and I will be able to begin phase 2!";
    v717 = {
        Text = "YOU are the front line of the Gummy Empire!", 
        EndCutscene = true
    };
    v718 = "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v6(v705, 1, v706, v707, v708, v709, v710, v711, v712, v713, v714, v722, v715, v716, v717, v718);
    v704.Say = v705;
    v703.Start = v704;
    v704 = {};
    v705 = {};
    v706 = "GOO-d work, soldier! The beacon is nearly charged!";
    v707 = {
        Text = "Gummy Bee, initiate confiGOOration sequence."
    };
    v709 = nil;
    v710 = nil;
    v711 = "Gummy Beacon";
    v712 = 0;
    v713 = nil;
    local l_v711_0 = v711 --[[ copy: 13 -> 25 ]];
    local l_v712_0 = v712 --[[ copy: 14 -> 26 ]];
    local l_v713_0 = v713 --[[ copy: 15 -> 27 ]];
    do
        local l_v709_0, l_v710_0 = v709, v710;
        v708 = function() --[[ Line: 10 ]]
            -- upvalues: l_v711_0 (copy), l_v710_0 (ref), l_v709_0 (ref), l_v712_0 (copy), l_v713_0 (copy)
            local v737 = require(game.ReplicatedStorage.CameraTools);
            local v738 = game.Workspace.Toys[l_v711_0];
            if not l_v710_0 then
                l_v710_0 = "CameraTarget";
            end;
            local l_v738_FirstChild_0 = v738:FindFirstChild(l_v710_0);
            local l_Position_28 = l_v738_FirstChild_0.Position;
            if not l_v709_0 then
                l_v709_0 = "CameraPos";
            end;
            local l_WorldPosition_28 = l_v738_FirstChild_0:FindFirstChild(l_v709_0).WorldPosition;
            local v742 = v737.GetActiveCFrame();
            local v743 = CFrame.new(l_WorldPosition_28, l_Position_28);
            return (v737.Cutscenes.ZoomDisplay(v742, v743, l_v712_0 or 1, l_v713_0 or 9999999999999));
        end;
    end;
    v707.Cutscene = v708;
    v707.DelayPresses = 1;
    v707.Action = function() --[[ Line: 4210 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("GummyBearXmas22");
    end;
    v708 = "Aligning sugar signals... proceeding with pectin protocol...";
    v709 = {
        Text = "HAHAH! The Gummy Beacon is online!", 
        Action = function() --[[ Line: 4217 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("GummyBearXmas22");
        end
    };
    v710 = "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.";
    v711 = "Using my Gummy Cannon, I'll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...";
    v712 = "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!";
    v713 = {
        Text = "Bee Bear was a FOOL to drag Beesmas on this long.", 
        EndCutscene = true
    };
    v714 = "It ends now! Let's usher in the GOO YEAR with a BANG!";
    v6(v705, 1, v706, v707, v708, v709, v710, v711, v712, v713, v714);
    v704.Say = v705;
    v703.Finish = v704;
    v690:AddOverrideEvent(v703);
end;
v7.InitHoneyBee = function(v744) --[[ Line: 4240 ]] --[[ Name: InitHoneyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local _ = {
        {
            Type = "Equip Accessory", 
            Accessory = "Honey Mask"
        }
    };
    v744:AddOverrideEvent({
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
                    "Honey BeeXmas2022"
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
                            "Honey BeeXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentHoney BeeXmas2022", 
                Action = function(v746) --[[ Line: 4287 ]] --[[ Name: Action ]]
                    local v747 = require(game.ServerStorage.PlayerTools);
                    local v748 = v747.GetStats(v746);
                    if not v748 then
                        return;
                    else
                        v747.GivePresent(v746, "Honey BeeXmas2022");
                        v747.Alert(v746, "\240\159\142\129 Honey Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v749 = {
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
                        local v750 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v752 in ipairs(v749) do
                            v752.Alert = true;
                            v752.Logged = true;
                            if v750.CanGive(v752, v748, v746) then
                                v750.Give(v752, v748, v746);
                            end;
                        end;
                        v747.SetFlag(v746, "Honey BeeXmas2020");
                        v747.SetFlag(v746, "HoneyXmas22Fix", true);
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
    local v754 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "BlackBearXmas22"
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
            Name = "HoneyBeeXmas22", 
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
                    Amount = 4999, 
                    DisplayAsFrom = "Honeystorms"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey Gift", 
                    Amount = 999
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Make Honey", 
                    Amount = 9
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Convert Pollen", 
                    Amount = 9
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey Wreath", 
                    Amount = 99, 
                    DisplayAsFrom = "the Honey Wreath"
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "HoneysuckleUses", 
                    Amount = 99, 
                    Description = "Use 99 Honeysuckles"
                }, 
                {
                    Type = "Use Items", 
                    Item = "HardWax", 
                    Amount = 9
                }, 
                {
                    Type = "Use Items", 
                    Item = "Oil", 
                    Amount = 9
                }, 
                {
                    Type = "Use Items", 
                    Item = "Enzymes", 
                    Amount = 9
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Golden Cogmower", 
                    Amount = 9
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 999999999
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 999999, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "MagicBean", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "TropicalDrink", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "PurplePotion", 
                    Amount = 9
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Pink Shades", 
                    Amount = 1, 
                    Quality = 0.5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 4463 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end, 
            Expiration = l_Value_0
        }
    };
    local v755 = {};
    local v756 = {};
    local v757 = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?";
    local v758 = "(Honey Bee sounds concerned)";
    local v759 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?"
    };
    local v760 = nil;
    local v761 = nil;
    local v762 = "Honey Bee Wreath";
    local v763 = 0.5;
    local v764 = nil;
    local l_v762_0 = v762 --[[ copy: 13 -> 18 ]];
    local l_v763_0 = v763 --[[ copy: 14 -> 19 ]];
    local l_v764_0 = v764 --[[ copy: 15 -> 20 ]];
    local v768;
    do
        local l_v760_0, l_v761_0 = v760, v761;
        v768 = function() --[[ Line: 10 ]]
            -- upvalues: l_v762_0 (copy), l_v761_0 (ref), l_v760_0 (ref), l_v763_0 (copy), l_v764_0 (copy)
            local v771 = require(game.ReplicatedStorage.CameraTools);
            local v772 = game.Workspace.Toys[l_v762_0];
            if not l_v761_0 then
                l_v761_0 = "CameraTarget";
            end;
            local l_v772_FirstChild_0 = v772:FindFirstChild(l_v761_0);
            local l_Position_29 = l_v772_FirstChild_0.Position;
            if not l_v760_0 then
                l_v760_0 = "CameraPos";
            end;
            local l_WorldPosition_29 = l_v772_FirstChild_0:FindFirstChild(l_v760_0).WorldPosition;
            local v776 = v771.GetActiveCFrame();
            local v777 = CFrame.new(l_WorldPosition_29, l_Position_29);
            return (v771.Cutscenes.ZoomDisplay(v776, v777, l_v763_0 or 1, l_v764_0 or 9999999999999));
        end;
    end;
    v759.Cutscene = v768;
    v759.DelayPresses = 1;
    v768 = "(It's staring longingly towards the Honey Wreath)";
    v760 = "(Its buzz sounds woefully disappointed)";
    v761 = {
        Text = "Buzz bzz zuh... zz...", 
        EndCutscene = true
    };
    v762 = "ZUHZZ BUZZUH!";
    v6(v756, 1, v757, v758, v759, v768, v760, v761, v762);
    v755.Say = v756;
    v754.Start = v755;
    v754.Ongoing = nil;
    v755 = {};
    v756 = {};
    v757 = "Bzz zzuh zuh!";
    v758 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)"
    };
    v768 = nil;
    v760 = nil;
    v761 = "Honey Bee Wreath";
    v762 = nil;
    v763 = nil;
    local l_v761_1 = v761 --[[ copy: 12 -> 21 ]];
    local l_v762_1 = v762 --[[ copy: 13 -> 22 ]];
    local l_v763_1 = v763 --[[ copy: 14 -> 23 ]];
    do
        local l_v768_0, l_v760_1 = v768, v760;
        v759 = function() --[[ Line: 10 ]]
            -- upvalues: l_v761_1 (copy), l_v760_1 (ref), l_v768_0 (ref), l_v762_1 (copy), l_v763_1 (copy)
            local v783 = require(game.ReplicatedStorage.CameraTools);
            local v784 = game.Workspace.Toys[l_v761_1];
            if not l_v760_1 then
                l_v760_1 = "CameraTarget";
            end;
            local l_v784_FirstChild_0 = v784:FindFirstChild(l_v760_1);
            local l_Position_30 = l_v784_FirstChild_0.Position;
            if not l_v768_0 then
                l_v768_0 = "CameraPos";
            end;
            local l_WorldPosition_30 = l_v784_FirstChild_0:FindFirstChild(l_v768_0).WorldPosition;
            local v788 = v783.GetActiveCFrame();
            local v789 = CFrame.new(l_WorldPosition_30, l_Position_30);
            return (v783.Cutscenes.ZoomDisplay(v788, v789, l_v762_1 or 1, l_v763_1 or 9999999999999));
        end;
    end;
    v758.Cutscene = v759;
    v758.DelayPresses = 1;
    v758.Action = function() --[[ Line: 4500 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("HoneyBeeXmas22");
    end;
    v759 = "(Its smile grows more and more grotesquely wide)";
    v768 = {
        Text = "BUZZZUH!!", 
        Action = function() --[[ Line: 4507 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("HoneyBeeXmas22");
        end
    };
    v760 = "(Pure satisfaction can be felt in the bee's gaze)";
    v761 = "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.";
    v762 = {
        Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.", 
        EndCutscene = true
    };
    v763 = "(You aren't sure what the bee is trying to say)";
    v764 = "(But somehow you can sense that the Honey Wreath will now grant 50% more honey)";
    local v790 = "(And that it'll summon a Lvl 20 Honey Bee with each use... maybe)";
    local v791 = "Buzz buzz!";
    v6(v756, 1, v757, v758, v759, v768, v760, v761, v762, v763, v764, v790, v791);
    v755.Say = v756;
    v754.Finish = v755;
    v744:AddOverrideEvent(v754);
end;
v7.InitBubbleBeeMan = function(v792) --[[ Line: 4536 ]] --[[ Name: InitBubbleBeeMan ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v793 = {
        {
            Type = "Give Presents", 
            Amount = 15
        }
    };
    v792:AddOverrideEvent({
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
                    "Bubble Bee ManXmas2022"
                }
            }
        }, 
        Start = {
            Say = {
                "Bees arent real"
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
                            "Bubble Bee ManXmas2022"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBubble Bee ManXmas2022", 
                Action = function(v794) --[[ Line: 4581 ]] --[[ Name: Action ]]
                    -- upvalues: v793 (copy)
                    local v795 = require(game.ServerStorage.PlayerTools);
                    if not v795.CheckStatReqs(v794, v793) then
                        return;
                    else
                        local v796 = v795.GetStats(v794);
                        if not v796 then
                            return;
                        else
                            v795.GivePresent(v794, "Bubble Bee ManXmas2022");
                            v795.Alert(v794, "\240\159\142\129 Bubble Bee Man has given you some gifts! \240\159\142\129", "Festive");
                            local v797 = {
                                {
                                    Category = "Eggs", 
                                    Type = "Box-O-Frogs", 
                                    Amount = 5, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "AntPass", 
                                    Amount = 17, 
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
                                    Type = "Blue Boost", 
                                    Amount = 2
                                }
                            };
                            local v798 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v800 in ipairs(v797) do
                                v800.Alert = true;
                                v800.Logged = true;
                                if v798.CanGive(v800, v796, v794) then
                                    v798.Give(v800, v796, v794);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 4624 ]] --[[ Name: Say ]]
                        -- upvalues: v793 (copy)
                        if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v793) then
                            return {
                                "..,.", 
                                "Let me get this straight", 
                                "You want to give a [Present], to me?", 
                                "Errrr.. do you know who I am?", 
                                "are you even aware of TO WHOM YOU ARE CURRENTLY SPEAKING?>?", 
                                ".. sorry", 
                                "So, like, Bee Bear didn't explain it very well this year", 
                                "but I'm basically the god of Beesmas", 
                                "OK, maybe \"god\" is puttin it too much, but", 
                                "I'm like, I'm the reason for beesmas. Oth4er than the bees", 
                                "It's complicated but.....", 
                                "Basically it's a waste to give this to me.", 
                                "Right? Give it to someone real. who actually has a body. and can use it.", 
                                "If you end up with an extra after all that, er, maybe I'll take the extra one.", 
                                "but you wprobably wont", 
                                "until you beat rank 25 of the robot cake"
                            };
                        else
                            return {
                                "You did it huh? You really did it?", 
                                "You gave a [Present] to every other eligible NPC in this game??", 
                                "Man. Yowwza.", 
                                "Your,a. Your one of the good ones", 
                                "I guess we dont wanta this one to go to waste", 
                                "er", 
                                "Guess I'm the only one ;left so, hand it over", 
                                "...(krumple krumple)...", 
                                "Wheres the gift? Theres nothing in here but bubble wrap", 
                                "that's the gift? Bubble wrap?", 
                                "Huh. Ok.", 
                                "I was right about you", 
                                "I... I really love bubble wrap", 
                                "That's how I got my name", 
                                "...........", 
                                "not really...", 
                                "That was a lie", 
                                "Actually I've been lying a lot/", 
                                "I don't really care about bubble wrap.", 
                                "But I kind of need some anyways.", 
                                "That's why I told Bee Bear to put blbble wrap in this [Present].", 
                                "yup. Thats right I already knew what was in the [Present]", 
                                "And all the other ones. Like I said I'm like a Beesmas god", 
                                "I can see it all", 
                                "... and that's that", 
                                "Pulled a fast one on you.", 
                                "Bet you believe in my now huh", 
                                "You better. Merry beesmas", 
                                "Stay out of trouble kids"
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
    local v802 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "BeeBear22_20"
                }
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Xmas2022Tracker", 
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
            Name = "BBMXmas22", 
            Theme = "Xmas", 
            Requirements = {
                {
                    Type = "Completed Quests", 
                    Quests = {
                        "BeeBear22_20"
                    }
                }, 
                {
                    Type = "Have Items", 
                    Items = {
                        {
                            Category = "Eggs", 
                            Type = "Xmas2022Tracker", 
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
                    Amount = 10404808675309, 
                    Farmed = true
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Zone = "Dandelion Field", 
                    Amount = 40404404404
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Zone = "Stump Field", 
                    Amount = 40404404404
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Zone = "Mushroom Field", 
                    Amount = 4404
                }, 
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 808948675309
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Motivating", 
                    Amount = 1148731
                }, 
                {
                    Type = "Pop Bubbles", 
                    Amount = 55505
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "WaxDestroys", 
                    Amount = 31, 
                    Description = "Destroy 31 Beequips with Caustic Waxes."
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Common", 
                    Amount = 55
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Pumpkin Patch", 
                    Amount = 349
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Robo Party Blessing BuffStacks", 
                    Amount = 2331, 
                    Description = "Collect 2331 Stacks of Robo Party Blessing."
                }, 
                {
                    Type = "Complete Robo Party Rank", 
                    Amount = 29
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Royal Jelly Dispenser", 
                    Amount = 101
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "CocoClawHits", 
                    Amount = 31, 
                    Description = "Get hit by Coconut Crab's Claws 31 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "ChickGrenadeHits", 
                    Amount = 44, 
                    Description = "Get hit by Commando Chick's Grenades 44 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "SpinnerTrapHits", 
                    Amount = 51, 
                    Description = "Get hit by Stick Bug's Spinner Trap 51 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "CogSawHits", 
                    Amount = 64, 
                    Description = "Get hit by Cogturret Projectiles 64 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "SnowballsCaught", 
                    Amount = 117, 
                    Description = "Get hit by Snowbear's Snowballs 117 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "WindyBlowHits", 
                    Amount = 128, 
                    Description = "Get blown away by Windy Bee 128 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "ViciousSpikeHits", 
                    Amount = 301, 
                    Description = "Get hit by Vicious Bee's Spikes 301 times."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "MechsquitoShotHits", 
                    Amount = 4321, 
                    Description = "Get hit by Mechsquito Projectiles 4321 times."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mega Mechsquito", 
                    Amount = 92
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Mega Mechsquito", 
                    Amount = 61
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Aphid", 
                    Amount = 8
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
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 19
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 14404808675309
                }, 
                {
                    Category = "Eggs", 
                    Type = "Blueberry", 
                    Amount = 13337, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 606
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 5011
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 519
                }, 
                {
                    Category = "Eggs", 
                    Type = "Coconut", 
                    Amount = 5555, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 55, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "PurplePotion", 
                    Amount = 55
                }, 
                {
                    Category = "Eggs", 
                    Type = "ComfortingVial", 
                    Amount = 8, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Box-O-Frogs", 
                    Amount = 12, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "FuzzyBeeJelly", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BubbleBeeJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2022Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_l_Value_0_0
        }, 
        Unready = {
            Say = {
                "Brrzmen. Brrrr man.. bzzz buzz buzz", 
                "Brrr... It's cold man..", 
                "So buzzin cold. I'm brring like a bee man", 
                "I'm", 
                " , I'm brring like a bee man", 
                "Not like the Bear Bee man it's.", 
                "I'm brring, i'm buzzing: I'm the Bubble Bee Man", 
                "And Beesmas, it's here, and", 
                "Bee Bear, no fear", 
                "Holiday Cheer ;./ I mean i mean \"Honeyda\"y cheer", 
                "Get with it for a while. Spread the dear.", 
                "Dish it out to daughters like king lear", 
                "Decorate the map with ever bier", 
                "And maybe then you'll be ready to believe in me."
            }
        }
    };
    local v803 = {};
    local v804 = {};
    local v805 = "You better watch out";
    local v806 = "You better not cry";
    local v807 = "You better not pout";
    local v808 = "You better not complain";
    local v809 = "You better no^t sob";
    local v810 = "You better not do that";
    local v811 = "You better think twice about giving in to those urges";
    local v812 = "You better be on your best behaviopr";
    local v813 = "You better not no w i'm telling you why";
    local v814 = ".. I'm telling you...";
    local v815 = "(cough)";
    local v816 = "Look, all I'm saying is this:";
    local v817 = "I'm writing the list. What list? THE list";
    local v818 = {
        Text = "This list the Naughty List. I'm writing it right now"
    };
    local v819 = nil;
    local v820 = nil;
    local v821 = "Naughty List";
    local v822 = 1;
    local v823 = nil;
    local v824;
    do
        local l_v819_0, l_v820_0 = v819, v820;
        v824 = function() --[[ Line: 10 ]]
            -- upvalues: v821 (copy), l_v820_0 (ref), l_v819_0 (ref), v822 (copy), v823 (copy)
            local v827 = require(game.ReplicatedStorage.CameraTools);
            local v828 = game.Workspace.Toys[v821];
            if not l_v820_0 then
                l_v820_0 = "CameraTarget";
            end;
            local l_v828_FirstChild_0 = v828:FindFirstChild(l_v820_0);
            local l_Position_31 = l_v828_FirstChild_0.Position;
            if not l_v819_0 then
                l_v819_0 = "CameraPos";
            end;
            local l_WorldPosition_31 = l_v828_FirstChild_0:FindFirstChild(l_v819_0).WorldPosition;
            local v832 = v827.GetActiveCFrame();
            local v833 = CFrame.new(l_WorldPosition_31, l_Position_31);
            return (v827.Cutscenes.ZoomDisplay(v832, v833, v822 or 1, v823 or 9999999999999));
        end;
    end;
    v818.Cutscene = v824;
    v818.DelayPresses = 1;
    v824 = "There's alotta shameless fools on this list";
    v819 = "You don't want to be on this list.";
    v6(v804, 1, v805, v806, v807, v808, v809, v810, v811, v812, v813, v814, v815, v816, v817, v818, v824, v819);
    v805 = "In fact, you want to help me write this list.";
    v806 = "That's the only way you can be sure you won't be on the list.";
    v807 = "Yoor going to help me on this final quest, right?";
    v808 = "You aint naughty right? You're a real beesmas believer right?";
    v809 = "You better be. You better cause guess what I'm telling you why b-bet";
    v810 = "bl;etter watch out I'm telling YOU WHY";
    v811 = {
        Text = "Cause I don't have time for troublemakers.", 
        EndCutscene = true
    };
    v812 = "So you go complete this insane quest right now you hear?";
    v813 = "That's the only way I'll be aBLE to know whose naughty and whose nice";
    v814 = "once and for all";
    v815 = "And to all a good night";
    v6(v804, 17, v805, v806, v807, v808, v809, v810, v811, v812, v813, v814, v815);
    v803.Say = v804;
    v802.Start = v803;
    v802.Ongoing = {
        Say = {
            "Make ChatGPT write the list"
        }
    };
    v803 = {};
    v804 = {};
    v805 = "Huh. You ain't naughty after all huh?";
    v806 = "Shouldn'ta been so stern with you earlier I guess";
    v807 = "You, you,. you.. you";
    v808 = "You did it and now we know whose naughty and whose nice! Cool!";
    v809 = {
        Text = "Soooo... i'll just finish writing this stuff down"
    };
    v811 = nil;
    v812 = nil;
    v813 = "Naughty List";
    v814 = nil;
    v815 = nil;
    local l_v813_0 = v813 --[[ copy: 16 -> 28 ]];
    local l_v814_0 = v814 --[[ copy: 17 -> 29 ]];
    local l_v815_0 = v815 --[[ copy: 18 -> 30 ]];
    do
        local l_v811_0, l_v812_0 = v811, v812;
        v810 = function() --[[ Line: 10 ]]
            -- upvalues: l_v813_0 (copy), l_v812_0 (ref), l_v811_0 (ref), l_v814_0 (copy), l_v815_0 (copy)
            local v839 = require(game.ReplicatedStorage.CameraTools);
            local v840 = game.Workspace.Toys[l_v813_0];
            if not l_v812_0 then
                l_v812_0 = "CameraTarget";
            end;
            local l_v840_FirstChild_0 = v840:FindFirstChild(l_v812_0);
            local l_Position_32 = l_v840_FirstChild_0.Position;
            if not l_v811_0 then
                l_v811_0 = "CameraPos";
            end;
            local l_WorldPosition_32 = l_v840_FirstChild_0:FindFirstChild(l_v811_0).WorldPosition;
            local v844 = v839.GetActiveCFrame();
            local v845 = CFrame.new(l_WorldPosition_32, l_Position_32);
            return (v839.Cutscenes.ZoomDisplay(v844, v845, l_v814_0 or 1, l_v815_0 or 9999999999999));
        end;
    end;
    v809.Cutscene = v810;
    v809.DelayPresses = 1;
    v809.Action = function() --[[ Line: 5107 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Naughty List");
    end;
    v810 = "I'm gonna.. gonna magically write right now.";
    v811 = "don't look";
    v812 = "...(scribble scribble)...";
    v813 = {
        Text = "Ok look", 
        Action = function() --[[ Line: 5116 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Naughty List");
        end
    };
    v814 = "Now that we've got their names, you can punish people using the Naughty List every 8 hours.";
    v815 = "I don't . I'm not sure what that even means.";
    v816 = "It involves coal. That's all im sayin.";
    v817 = {
        Text = "Sooo yeah that's it. Beesmas is done.", 
        EndCutscene = true
    };
    v818 = "Proud of you son.";
    v824 = "..";
    v819 = "....im sorry. Don't know why I said that.";
    v6(v804, 1, v805, v806, v807, v808, v809, v810, v811, v812, v813, v814, v815, v816, v817, v818, v824, v819);
    v805 = "Don't even know if you're a boy or not";
    v806 = "Don't really care. We're through here";
    v807 = "Until next time, keep beelievin";
    v808 = " jMerry Beesmas";
    v6(v804, 17, v805, v806, v807, v808);
    v803.Say = v804;
    v802.Finish = v803;
    v792:AddEvent(v802);
end;
return v7;