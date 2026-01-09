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
local l_Value_0 = game.ReplicatedStorage.Xmas2025Deadline.Value;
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
                    "Mother BearXmas2025"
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
                            "Mother BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentMother BearXmas2025", 
                Action = function(v24) --[[ Line: 73 ]] --[[ Name: Action ]]
                    local v25 = require(game.ServerStorage.PlayerTools);
                    local v26 = v25.GetStats(v24);
                    if not v26 then
                        return;
                    else
                        v25.GivePresent(v24, "Mother BearXmas2025");
                        v25.Alert(v24, "\240\159\142\129 Mother Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v27 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "JellyBeans", 
                                Amount = 15, 
                                IgnoreCap = true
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
                        "Oh! Is this for me?", 
                        "How very sweet of you! I'll open it right now!", 
                        "...(krumple krumple)...", 
                        "Aww! It's an evil little Snow Cub plushie!", 
                        "That Snow Cub is always getting up to no good, isn't it.", 
                        "If he were MY cub. Well, he'd probably be just as bad.", 
                        "I'm such a push over.", 
                        "Now go ahead and open up what I got for you!", 
                        "It's the [Stuffed Heart Ornament]!", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Strawberry Field", 
                        "And +10% Pollen from Bee Gathering!", 
                        "Merry Beesmas! I hope your hive enjoys that!"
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
            Name = "MotherBearXmas25", 
            DisplayName = "Mother Bear's Gingerbread House", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Tokens", 
                    Tag = "Treat", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Strawberry", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gumdrops", 
                    Amount = 50
                }, 
                {
                    Type = "Use Items", 
                    Item = "Blueberry", 
                    Amount = 50
                }, 
                {
                    Type = "Use Items", 
                    Item = "MoonCharm", 
                    Amount = 5
                }, 
                {
                    Type = "Use Items", 
                    Item = "RoyalJelly", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 100000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glue", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "JellyBeans", 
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
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v31) --[[ Line: 217 ]] --[[ Name: OnComplete ]]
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
    local v38 = "Beesmas is about much more than free honey and gifts.";
    local v39 = "The true meaning of Beesmas is spending quality time with the ones you love!";
    local v40 = "My cubs and I simply adore building a Gingerbread House together each year.";
    local v41 = {
        Text = "But with my cubs away at camp, I'm having a having a hard finishing it..."
    };
    local v42 = nil;
    local v43 = nil;
    local v44 = "Gingerbread House";
    local v45 = nil;
    local v46 = nil;
    local l_v44_0 = v44 --[[ copy: 13 -> 18 ]];
    local l_v45_0 = v45 --[[ copy: 14 -> 19 ]];
    local l_v46_0 = v46 --[[ copy: 15 -> 20 ]];
    local v50;
    do
        local l_v42_0, l_v43_0 = v42, v43;
        v50 = function() --[[ Line: 10 ]]
            -- upvalues: l_v44_0 (copy), l_v43_0 (ref), l_v42_0 (ref), l_v45_0 (copy), l_v46_0 (copy)
            local v53 = require(game.ReplicatedStorage.CameraTools);
            local v54 = game.Workspace.Toys[l_v44_0];
            if not l_v43_0 then
                l_v43_0 = "CameraTarget";
            end;
            local l_v54_FirstChild_0 = v54:FindFirstChild(l_v43_0);
            local l_Position_1 = l_v54_FirstChild_0.Position;
            if not l_v42_0 then
                l_v42_0 = "CameraPos";
            end;
            local l_WorldPosition_1 = l_v54_FirstChild_0:FindFirstChild(l_v42_0).WorldPosition;
            local v58 = v53.GetActiveCFrame();
            local v59 = CFrame.new(l_WorldPosition_1, l_Position_1);
            return (v53.Cutscenes.ZoomDisplay(v58, v59, l_v45_0 or 1, l_v46_0 or 9999999999999));
        end;
    end;
    v41.Cutscene = v50;
    v41.DelayPresses = 1;
    v50 = "Say, would you and your bees be willing to help me complete it?";
    v42 = "Together, we'll build the sweetest Gingerbread House this mountain has ever seen!";
    v43 = "We'll need to collect a bunch of tasty Tokens. And maybe sample some along the way, hehe.";
    v44 = "Collect 100 [Treat] tokens...";
    v45 = "Collect 100 [Strawberry] tokens...";
    v46 = "Collect 50 [Gumdrops] tokens...";
    local v60 = "Feed 50 [Blueberries] and 5 [Moon Charms] to your bees...";
    local v61 = "And use one [Royal Jelly]!";
    v6(v37, 1, v38, v39, v40, v41, v50, v42, v43, v44, v45, v46, v60, v61);
    v36.Say = v37;
    v35.Start = v36;
    v36 = {};
    v37 = {};
    v38 = "This is everything we need to finish the Gingerbread House!";
    v39 = {
        Text = "Let's just stack it all together and..."
    };
    v41 = nil;
    v50 = nil;
    v42 = "Gingerbread House";
    v43 = nil;
    v44 = nil;
    local l_v42_1 = v42 --[[ copy: 11 -> 21 ]];
    local l_v43_1 = v43 --[[ copy: 12 -> 22 ]];
    local l_v44_1 = v44 --[[ copy: 13 -> 23 ]];
    do
        local l_v41_0, l_v50_0 = v41, v50;
        v40 = function() --[[ Line: 10 ]]
            -- upvalues: l_v42_1 (copy), l_v50_0 (ref), l_v41_0 (ref), l_v43_1 (copy), l_v44_1 (copy)
            local v67 = require(game.ReplicatedStorage.CameraTools);
            local v68 = game.Workspace.Toys[l_v42_1];
            if not l_v50_0 then
                l_v50_0 = "CameraTarget";
            end;
            local l_v68_FirstChild_0 = v68:FindFirstChild(l_v50_0);
            local l_Position_2 = l_v68_FirstChild_0.Position;
            if not l_v41_0 then
                l_v41_0 = "CameraPos";
            end;
            local l_WorldPosition_2 = l_v68_FirstChild_0:FindFirstChild(l_v41_0).WorldPosition;
            local v72 = v67.GetActiveCFrame();
            local v73 = CFrame.new(l_WorldPosition_2, l_Position_2);
            return (v67.Cutscenes.ZoomDisplay(v72, v73, l_v43_1 or 1, l_v44_1 or 9999999999999));
        end;
    end;
    v39.Cutscene = v40;
    v39.DelayPresses = 1;
    v39.Action = function() --[[ Line: 268 ]] --[[ Name: Action ]]
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas25");
    end;
    v40 = {
        Text = "There! How adorable is that!", 
        Action = function() --[[ Line: 276 ]] --[[ Name: Action ]]
            require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas25");
        end
    };
    v41 = "Now that it's complete, the Gingerbread House will generate [Gingerbread Bears] for you!";
    v50 = "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].";
    v42 = "Or, if you've redeemed the recently added Offline Voucher...";
    v43 = "GINGERBREADS OFFLINE! As the cubs would say.";
    v44 = "The [Gingerbread Bears] generate even if you forget to check the house.";
    v45 = "Whenever you do check it, it'll give all the stored [Gingerbread Bears] to you!";
    v46 = "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!";
    v60 = "In addition, you can also use them to purchase special things in Bee Bear's Catalog.";
    v61 = "They're only here during this time of year, so be sure to stock up!";
    v6(v37, 1, v38, v39, v40, v41, v50, v42, v43, v44, v45, v46, v60, v61);
    v36.Say = v37;
    v35.Finish = v36;
    v23:AddOverrideEvent(v35);
end;
v7.InitBlackBear = function(v74) --[[ Line: 328 ]] --[[ Name: InitBlackBear ]]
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
                    "Black BearXmas2025"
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
                            "Black BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBlack BearXmas2025", 
                Action = function(v75) --[[ Line: 364 ]] --[[ Name: Action ]]
                    local v76 = require(game.ServerStorage.PlayerTools);
                    local v77 = v76.GetStats(v75);
                    if not v77 then
                        return;
                    else
                        v76.GivePresent(v75, "Black BearXmas2025");
                        v76.Alert(v75, "\240\159\142\129 Black Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v78 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoyalJelly", 
                                Amount = 3, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "BlackBalloon", 
                                Amount = 1, 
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
                        "Wow! A honey-straw! A straw made specifically for drinking honey.", 
                        "I've heard so much about these.", 
                        "Somehow they get a lot more honey up in a lot less time.", 
                        "Thank you so much! Now here's your present: the [Honey Jar Ornament]!", 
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
            Name = "BlackBearXmas25", 
            DisplayName = "Black Bear's Honey Wreath", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 5000
                }, 
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 5000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "HoneyFromPetals", 
                    Amount = 500, 
                    Description = "Collect 500 Honey from Bloom Petals."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Leaves In Dandelion Field", 
                    Amount = 5, 
                    DisplayAsFrom = "Leaves In the Dandelion Field"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Leaves In Blue Flower Field", 
                    Amount = 5, 
                    DisplayAsFrom = "Leaves In the Blue Flower Field"
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 25000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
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
    local v85 = "There's no better time than winter to join Bee Swarm Simulator!";
    local v86 = "All season long, we celebrate Beesmas. A festival of bees and joy.";
    local v87 = "And we do that by putting up decorations that help you make honey faster!";
    local v88 = "For example, I just put up a Wreath to try to motivate everyone,";
    local v89 = {
        Text = "But as you can see, it's pretty bland..."
    };
    local v90 = nil;
    local v91 = nil;
    local v92 = "Honey Wreath";
    local v93 = nil;
    local v94 = nil;
    local l_v92_0 = v92 --[[ copy: 14 -> 20 ]];
    local l_v93_0 = v93 --[[ copy: 15 -> 21 ]];
    local l_v94_0 = v94 --[[ copy: 16 -> 22 ]];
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
    v98 = "But I think we can salvage it. If you're willing to collect some stuff!";
    v90 = {
        Text = "Once it's done, we'll all be feeling really motivated I bet.", 
        EndCutscene = true
    };
    v91 = "Here's what we need:";
    v92 = "Collect 5,000 Pollen...";
    v93 = "Convert 5,000 Pollen into Honey at your hive...";
    v94 = "Collect 500 Pollen from Bloom Petals. You'll get these by swinging at the tall flowers that sometimes pop up.";
    local v108 = "Collect 50 Honey Tokens... These drop from everything!";
    local v109 = "And collect 5 tokens from Leaves in the the Dandelion Field and the Blue Flower Field.";
    local v110 = "When you see Leaves jumping up from specific flowers, be sure to scoop around them for a surprise.";
    v6(v84, 1, v85, v86, v87, v88, v89, v98, v90, v91, v92, v93, v94, v108, v109, v110);
    v83.Say = v84;
    v82.Start = v83;
    v82.Ongoing = nil;
    v83 = {};
    v84 = {};
    v85 = "You gathered the supplies, now I'll do the hard work.";
    v86 = {
        Text = "...(cut cut)...(snip snip)..."
    };
    v88 = nil;
    v89 = nil;
    v98 = "Honey Wreath";
    v90 = nil;
    v91 = nil;
    local l_v98_0 = v98 --[[ copy: 11 -> 23 ]];
    local l_v90_1 = v90 --[[ copy: 12 -> 24 ]];
    local l_v91_1 = v91 --[[ copy: 13 -> 25 ]];
    do
        local l_v88_0, l_v89_0 = v88, v89;
        v87 = function() --[[ Line: 10 ]]
            -- upvalues: l_v98_0 (copy), l_v89_0 (ref), l_v88_0 (ref), l_v90_1 (copy), l_v91_1 (copy)
            local v116 = require(game.ReplicatedStorage.CameraTools);
            local v117 = game.Workspace.Toys[l_v98_0];
            if not l_v89_0 then
                l_v89_0 = "CameraTarget";
            end;
            local l_v117_FirstChild_0 = v117:FindFirstChild(l_v89_0);
            local l_Position_4 = l_v117_FirstChild_0.Position;
            if not l_v88_0 then
                l_v88_0 = "CameraPos";
            end;
            local l_WorldPosition_4 = l_v117_FirstChild_0:FindFirstChild(l_v88_0).WorldPosition;
            local v121 = v116.GetActiveCFrame();
            local v122 = CFrame.new(l_WorldPosition_4, l_Position_4);
            return (v116.Cutscenes.ZoomDisplay(v121, v122, l_v90_1 or 1, l_v91_1 or 9999999999999));
        end;
    end;
    v86.Cutscene = v87;
    v86.DelayPresses = 1;
    v86.Action = function() --[[ Line: 586 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BlackBearXmas25");
    end;
    v87 = {
        Text = "Ta-dah! It's the Honey Wreath!", 
        Action = function() --[[ Line: 593 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BlackBearXmas25");
        end
    };
    v88 = "It's even more motivating than I imagined.";
    v89 = "Now that it's done, you may admire it once every 30 minutes.";
    v98 = "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!";
    v90 = {
        Text = "That'll certainly speed up your honeymaking.", 
        EndCutscene = true
    };
    v91 = "Things are starting to look festive around here!";
    v92 = "If you talk to the other bears, I'm sure they'll have other Beesmas decorations to work on.";
    v93 = "Merry Beesmas!";
    v6(v84, 1, v85, v86, v87, v88, v89, v98, v90, v91, v92, v93);
    v83.Say = v84;
    v82.Finish = v83;
    v74:AddOverrideEvent(v82);
end;
v7.InitBrownBear = function(v123) --[[ Line: 648 ]] --[[ Name: InitBrownBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v123:AddOverrideEvent({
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
                    "Brown BearXmas2025"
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
                            "Brown BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBrown BearXmas2025", 
                Action = function(v124) --[[ Line: 686 ]] --[[ Name: Action ]]
                    local v125 = require(game.ServerStorage.PlayerTools);
                    local v126 = v125.GetStats(v124);
                    if not v126 then
                        return;
                    else
                        v125.GivePresent(v124, "Brown BearXmas2025");
                        v125.Alert(v124, "\240\159\142\129 Brown Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v127 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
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
                        local v128 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v130 in ipairs(v127) do
                            v130.Alert = true;
                            v130.Logged = true;
                            if v128.CanGive(v130, v126, v124) then
                                v128.Give(v130, v126, v124);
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
                        "Whoa! It's a Bwhoop health-tracking wrist band!", 
                        "It lets you know when your Royal Jelly levels are too low.", 
                        "And when your quest-stressing levels are too high!", 
                        "Thanks bud, this should be good for my health.", 
                        "Now look at what I got you! The [Royal Jelly Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Clover Field", 
                        "And +20% Pollen from \"Bomb\" abilities!", 
                        "I'm gonna go calibrate this thing. Happy Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Brown Bear."
            }
        }
    });
    local v131 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "BrownBearXmas25", 
            DisplayName = "Brown Bear's Stockings", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 2500000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Blooms", 
                        "DefeatedIn", 
                        "Clover Field"
                    }, 
                    Amount = 10, 
                    Description = "Pop 10 Blooms in the Clover Field."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "ClassicEvent", 
                        "RoundsCompleted"
                    }, 
                    Amount = 10, 
                    Description = "Complete 10 Rounds in the Retro Swarm Challenge."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Brick", 
                    Amount = 250
                }, 
                {
                    Type = "Collect Items", 
                    Item = "FieldDice", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ladybug", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 25
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 5000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "SmoothDice", 
                    Amount = 5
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
    local v132 = {};
    local v133 = {};
    local v134 = "Hey there bud! Merry Beesmas!";
    local v135 = "You know, [Presents] are great and all, but there's something even better.";
    local v136 = {
        Text = "Usually, they'd be hanging right on those hooks!"
    };
    local v137 = nil;
    local v138 = nil;
    local v139 = "Stockings";
    local v140 = nil;
    local v141 = nil;
    local l_v139_0 = v139 --[[ copy: 12 -> 22 ]];
    local l_v140_0 = v140 --[[ copy: 13 -> 23 ]];
    local l_v141_0 = v141 --[[ copy: 14 -> 24 ]];
    local v145;
    do
        local l_v137_0, l_v138_0 = v137, v138;
        v145 = function() --[[ Line: 10 ]]
            -- upvalues: l_v139_0 (copy), l_v138_0 (ref), l_v137_0 (ref), l_v140_0 (copy), l_v141_0 (copy)
            local v148 = require(game.ReplicatedStorage.CameraTools);
            local v149 = game.Workspace.Toys[l_v139_0];
            if not l_v138_0 then
                l_v138_0 = "CameraTarget";
            end;
            local l_v149_FirstChild_0 = v149:FindFirstChild(l_v138_0);
            local l_Position_5 = l_v149_FirstChild_0.Position;
            if not l_v137_0 then
                l_v137_0 = "CameraPos";
            end;
            local l_WorldPosition_5 = l_v149_FirstChild_0:FindFirstChild(l_v137_0).WorldPosition;
            local v153 = v148.GetActiveCFrame();
            local v154 = CFrame.new(l_WorldPosition_5, l_Position_5);
            return (v148.Cutscenes.ZoomDisplay(v153, v154, l_v140_0 or 1, l_v141_0 or 9999999999999));
        end;
    end;
    v136.Cutscene = v145;
    v136.DelayPresses = 1;
    v145 = "That's right. I'm talking about stockings, stuffed full of goodies!";
    v137 = "But I've ran out of stuff to stuff them with.";
    v138 = "Hey... Could you help me gather more stuff?";
    v139 = "Just as a heads up, it won't be easy...";
    v140 = {
        Text = "To do this quest, you'll need to participate in the Retro Swarm Challenge.", 
        EndCutscene = true
    };
    v141 = "A minigame where you and your bees defend your hive from Zombies and Slimes!";
    local v155 = "That means you'll need at least 10 bees!";
    local v156 = "You can find the portal to the Retro Swarm Challenge beyond the 10 Bee Gate.";
    local v157 = "Here's everything we'll need:";
    local v158 = "Collect 2,500,000 Pollen from the Clover Field...";
    local v159 = "Pop 10 Blooms in the Clover Field...";
    local v160 = "Complete 10 Rounds in the Retro Swarm Challenge...";
    local v161 = "Collect 250 [Brick] Tokens...";
    v6(v133, 1, v134, v135, v136, v145, v137, v138, v139, v140, v141, v155, v156, v157, v158, v159, v160, v161);
    v134 = "Collect 5 [Field Dice]...";
    v135 = "And defeat 25 Ladybugs and Rhino Beetles!";
    v6(v133, 17, v134, v135);
    v132.Say = v133;
    v131.Start = v132;
    v131.Ongoing = nil;
    v132 = {};
    v133 = {};
    v134 = "That's all we need. Lets stuff these stockings right up!";
    v135 = {
        Text = "We're putting a little bit of everything in here..."
    };
    v145 = nil;
    v137 = nil;
    v138 = "Stockings";
    v139 = nil;
    v140 = nil;
    local l_v138_1 = v138 --[[ copy: 11 -> 25 ]];
    local l_v139_1 = v139 --[[ copy: 12 -> 26 ]];
    local l_v140_1 = v140 --[[ copy: 13 -> 27 ]];
    do
        local l_v145_0, l_v137_1 = v145, v137;
        v136 = function() --[[ Line: 10 ]]
            -- upvalues: l_v138_1 (copy), l_v137_1 (ref), l_v145_0 (ref), l_v139_1 (copy), l_v140_1 (copy)
            local v167 = require(game.ReplicatedStorage.CameraTools);
            local v168 = game.Workspace.Toys[l_v138_1];
            if not l_v137_1 then
                l_v137_1 = "CameraTarget";
            end;
            local l_v168_FirstChild_0 = v168:FindFirstChild(l_v137_1);
            local l_Position_6 = l_v168_FirstChild_0.Position;
            if not l_v145_0 then
                l_v145_0 = "CameraPos";
            end;
            local l_WorldPosition_6 = l_v168_FirstChild_0:FindFirstChild(l_v145_0).WorldPosition;
            local v172 = v167.GetActiveCFrame();
            local v173 = CFrame.new(l_WorldPosition_6, l_Position_6);
            return (v167.Cutscenes.ZoomDisplay(v172, v173, l_v139_1 or 1, l_v140_1 or 9999999999999));
        end;
    end;
    v135.Cutscene = v136;
    v135.DelayPresses = 1;
    v135.Action = function() --[[ Line: 920 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BrownBearXmas25");
    end;
    v136 = {
        Text = "Alright!", 
        Action = function() --[[ Line: 927 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BrownBearXmas25");
        end
    };
    v145 = "Those are some well-stuffed Stockings! Double-stuffed with Beesmas fluff!";
    v137 = "Now that there up there, you can use the Stockings once every hour.";
    v138 = "You'll get 3 suprises each time, and you never know what they'll be!";
    v139 = "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.";
    v140 = "Once you obtain a [Beequip Case], that is.";
    v141 = {
        Text = "Thanks for the help bud! Happy Honeydays!", 
        EndCutscene = true
    };
    v6(v133, 1, v134, v135, v136, v145, v137, v138, v139, v140, v141);
    v132.Say = v133;
    v131.Finish = v132;
    v123:AddOverrideEvent(v131);
end;
v7.InitPandaBear = function(v174) --[[ Line: 949 ]] --[[ Name: InitPandaBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v174:AddOverrideEvent({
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
                    "Panda BearXmas2025"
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
                            "Panda BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPanda BearXmas2025", 
                Action = function(v175) --[[ Line: 988 ]] --[[ Name: Action ]]
                    local v176 = require(game.ServerStorage.PlayerTools);
                    local v177 = v176.GetStats(v175);
                    if not v177 then
                        return;
                    else
                        v176.GivePresent(v175, "Panda BearXmas2025");
                        v176.Alert(v175, "\240\159\142\129 Panda Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v178 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "AntPass", 
                                Amount = 10, 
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
                        local v179 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v181 in ipairs(v178) do
                            v181.Alert = true;
                            v181.Logged = true;
                            if v179.CanGive(v181, v177, v175) then
                                v179.Give(v181, v177, v175);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Even though I'm on guard, I'm still open to gifts.", 
                        "...(krumple krumple)...", 
                        "WHOA! It's a Monster-Slay Offline Voucher!", 
                        "Onett told me he would NEVER add one of these things.", 
                        "Said we'd probably never see any of you again!", 
                        "Guess it slipped through the cracks. Thanks.", 
                        "Now you take this: the [Boxing Glove Ornament].", 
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
    local v182 = {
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
            Name = "PandaBearXmas25", 
            DisplayName = "Panda Bear's Snowbear", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterTypes = {
                        "Vicious Bee", 
                        "Gifted Vicious Bee"
                    }, 
                    Amount = 5, 
                    MonsterType = "Vicious Bee"
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Black"
                    }, 
                    Amount = 25, 
                    Description = "Catch 25 Black Bloom Petals."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Panda Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "Blueberry", 
                        Amount = 6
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
                    Type = "AntPass", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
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
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v183 = {};
    local v184 = {};
    local v185 = "The Honeydays are a time of love and joy...";
    local v186 = "A time where we all let our guards down...";
    local v187 = "The perfect time for bugs and monsters to strike!";
    local v188 = "Well, not on my watch.";
    local v189 = {
        Text = "While others are decorating and singing, I've been working on this Snowbear."
    };
    local v190 = nil;
    local v191 = nil;
    local v192 = "Snowbear";
    local v193 = nil;
    local v194 = nil;
    local l_v192_0 = v192 --[[ copy: 14 -> 21 ]];
    local l_v193_0 = v193 --[[ copy: 15 -> 22 ]];
    local l_v194_0 = v194 --[[ copy: 16 -> 23 ]];
    local v198;
    do
        local l_v190_0, l_v191_0 = v190, v191;
        v198 = function() --[[ Line: 10 ]]
            -- upvalues: l_v192_0 (copy), l_v191_0 (ref), l_v190_0 (ref), l_v193_0 (copy), l_v194_0 (copy)
            local v201 = require(game.ReplicatedStorage.CameraTools);
            local v202 = game.Workspace.Toys[l_v192_0];
            if not l_v191_0 then
                l_v191_0 = "CameraTarget";
            end;
            local l_v202_FirstChild_0 = v202:FindFirstChild(l_v191_0);
            local l_Position_7 = l_v202_FirstChild_0.Position;
            if not l_v190_0 then
                l_v190_0 = "CameraPos";
            end;
            local l_WorldPosition_7 = l_v202_FirstChild_0:FindFirstChild(l_v190_0).WorldPosition;
            local v206 = v201.GetActiveCFrame();
            local v207 = CFrame.new(l_WorldPosition_7, l_Position_7);
            return (v201.Cutscenes.ZoomDisplay(v206, v207, l_v193_0 or 1, l_v194_0 or 9999999999999));
        end;
    end;
    v189.Cutscene = v198;
    v189.DelayPresses = 1;
    v198 = "Once it's done, we'll be able to fight it to sharpen our combat skills!";
    v190 = "But it's, uh, not quite there yet.";
    v191 = "If you help me finish it, we can start some REAL training.";
    v192 = {
        Text = "Here's what we'll need:", 
        EndCutscene = true
    };
    v193 = "Defeat 5 Spiders...";
    v194 = "Defeat 5 Vicious Bees...";
    local v208 = "Catch 25 [Black Bloom] Petals...";
    local v209 = "Collect 100 [Snowflake] Tokens...";
    local v210 = "And obtain 6 [Blueberries]... for the eyes...";
    local v211 = "And the buttons.";
    v6(v184, 1, v185, v186, v187, v188, v189, v198, v190, v191, v192, v193, v194, v208, v209, v210, v211);
    v183.Say = v184;
    v182.Start = v183;
    v182.Ongoing = nil;
    v183 = {};
    v184 = {};
    v185 = "Good work out there.";
    v186 = {
        Text = "Now let's bring this bad boy to life."
    };
    v188 = nil;
    v189 = nil;
    v198 = "Snowbear";
    v190 = nil;
    v191 = nil;
    local l_v198_0 = v198 --[[ copy: 11 -> 24 ]];
    local l_v190_1 = v190 --[[ copy: 12 -> 25 ]];
    local l_v191_1 = v191 --[[ copy: 13 -> 26 ]];
    do
        local l_v188_0, l_v189_0 = v188, v189;
        v187 = function() --[[ Line: 10 ]]
            -- upvalues: l_v198_0 (copy), l_v189_0 (ref), l_v188_0 (ref), l_v190_1 (copy), l_v191_1 (copy)
            local v217 = require(game.ReplicatedStorage.CameraTools);
            local v218 = game.Workspace.Toys[l_v198_0];
            if not l_v189_0 then
                l_v189_0 = "CameraTarget";
            end;
            local l_v218_FirstChild_0 = v218:FindFirstChild(l_v189_0);
            local l_Position_8 = l_v218_FirstChild_0.Position;
            if not l_v188_0 then
                l_v188_0 = "CameraPos";
            end;
            local l_WorldPosition_8 = l_v218_FirstChild_0:FindFirstChild(l_v188_0).WorldPosition;
            local v222 = v217.GetActiveCFrame();
            local v223 = CFrame.new(l_WorldPosition_8, l_Position_8);
            return (v217.Cutscenes.ZoomDisplay(v222, v223, l_v190_1 or 1, l_v191_1 or 9999999999999));
        end;
    end;
    v186.Cutscene = v187;
    v186.DelayPresses = 1;
    v186.Action = function() --[[ Line: 1198 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PandaBearXmas25");
    end;
    v187 = "A few buttons here... a few sticks there... annnnd";
    v188 = {
        Text = "BAM! The Snowbear's ready for action.", 
        Action = function() --[[ Line: 1206 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PandaBearXmas25");
        end
    };
    v189 = "Now you'll be able to summon a Snowbear in the Spider Field once every 90 minutes.";
    v198 = "You'll have 60 seconds to defeat it before it melts, so be prepared.";
    v190 = "They're as TOUGH as they are cold. You may even need some friends to back you up.";
    v191 = "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.";
    v192 = "They'll just keep growing, leveling up, and getting stronger.";
    v193 = "That makes them the perfect punching bags for putting your bees to the test.";
    v194 = "Oh, and they're also a great source of [Snowflakes]";
    v208 = "The higher level your Snowbear, the more [Snowflakes] you'll get by defeating it.";
    v209 = {
        Text = "Now train. We need to be prepared for whatever that robot has in store for us.", 
        EndCutscene = true
    };
    v6(v184, 1, v185, v186, v187, v188, v189, v198, v190, v191, v192, v193, v194, v208, v209);
    v183.Say = v184;
    v182.Finish = v183;
    v174:AddOverrideEvent(v182);
end;
v7.InitScienceBear = function(v224) --[[ Line: 1235 ]] --[[ Name: InitScienceBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v224:AddOverrideEvent({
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
                    "Science BearXmas2025"
                }
            }
        }, 
        Start = {
            Say = {
                "Keeping busy on Beesmas, just like me, I presume."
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
                            "Science BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentScience BearXmas2025", 
                Action = function(v225) --[[ Line: 1278 ]] --[[ Name: Action ]]
                    local v226 = require(game.ServerStorage.PlayerTools);
                    local v227 = v226.GetStats(v225);
                    if not v227 then
                        return;
                    else
                        v226.GivePresent(v225, "Science BearXmas2025");
                        v226.Alert(v225, "\240\159\142\129 Science Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v228 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "AtomicTreat", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "LoadedDice", 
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
                        local v229 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v231 in ipairs(v228) do
                            v231.Alert = true;
                            v231.Logged = true;
                            if v229.CanGive(v231, v227, v225) then
                                v229.Give(v231, v227, v225);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Ah, busy getting me a gift I see!", 
                        "Let's get to the inspection.", 
                        "...(krumple krumple)...", 
                        "Fascinating! This is a Beebini Honeycincincinappannini!", 
                        "A creature designed by an artifical intelligence no bear can comprehend.", 
                        "It appears to be half bee, and half panini. A miracle of science, to be sure.", 
                        "I'm not counting this as a bee discovery, though.", 
                        "Now it's your turn! I got you the [Conical Flask] ornament!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Pineapple Patch", 
                        "And +25% Convert Rate at the Hive!", 
                        "That ought to help make this Beesmas productive.", 
                        "Thanks again for all your help. Happy Honeydays!", 
                        "Now if you'll excuse me, I'm going to take a DNA sample of this thing."
                    }
                }
            }, 
            {
                Text = "Talk to Science Bear."
            }
        }
    });
    local v233 = {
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
            Name = "ScienceBearXmas25", 
            DisplayName = "Science Bear's Beesmas Lights", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 2120120
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Pulsar", 
                    Amount = 400000, 
                    Desc = "Collect 400,000 Pollen with the Pulsar."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Electro-Magnet", 
                    Amount = 150000, 
                    Desc = "Collect 150,000 Pollen with the Electro-Magnet."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Magnet", 
                    Amount = 60000, 
                    Desc = "Collect 60,000 Pollen with the Magnet."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Grey"
                    }, 
                    Amount = 11, 
                    Description = "Catch 11 Grey Bloom Petals."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Happenings", 
                        "ChasedFireflies"
                    }, 
                    Amount = 211, 
                    Description = "Chase 211 Fireflies."
                }, 
                {
                    Type = "Use Items", 
                    Item = "Micro-Converter", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Neonberry", 
                    Amount = 4
                }, 
                {
                    Type = "Earn Badges", 
                    Set = "Sticker Stack", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 5759599
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "LoadedDice", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 5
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
            OnComplete = function(v232) --[[ Line: 1470 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerAbilitiesManager).Add(v232, "Beesmas Lights");
            end, 
            Expiration = l_Value_0
        }
    };
    local v234 = {};
    local v235 = {};
    local v236 = "If you're not too busy, I really could use a hand.";
    local v237 = "It's my job every year to wire up and hang the Beesmas Lights on the mountain!";
    local v238 = {
        Text = "But I just can't seem to debug this... Nothing will make them turn on!"
    };
    local v239 = nil;
    local v240 = nil;
    local v241 = "Beesmas Lights Switch";
    local v242 = nil;
    local v243 = nil;
    local l_v241_0 = v241 --[[ copy: 12 -> 21 ]];
    local l_v242_0 = v242 --[[ copy: 13 -> 22 ]];
    local l_v243_0 = v243 --[[ copy: 14 -> 23 ]];
    local v247;
    do
        local l_v239_0, l_v240_0 = v239, v240;
        v247 = function() --[[ Line: 10 ]]
            -- upvalues: l_v241_0 (copy), l_v240_0 (ref), l_v239_0 (ref), l_v242_0 (copy), l_v243_0 (copy)
            local v250 = require(game.ReplicatedStorage.CameraTools);
            local v251 = game.Workspace.Toys[l_v241_0];
            if not l_v240_0 then
                l_v240_0 = "CameraTarget";
            end;
            local l_v251_FirstChild_0 = v251:FindFirstChild(l_v240_0);
            local l_Position_9 = l_v251_FirstChild_0.Position;
            if not l_v239_0 then
                l_v239_0 = "CameraPos";
            end;
            local l_WorldPosition_9 = l_v251_FirstChild_0:FindFirstChild(l_v239_0).WorldPosition;
            local v255 = v250.GetActiveCFrame();
            local v256 = CFrame.new(l_WorldPosition_9, l_Position_9);
            return (v250.Cutscenes.ZoomDisplay(v255, v256, l_v242_0 or 1, l_v243_0 or 9999999999999));
        end;
    end;
    v238.Cutscene = v247;
    v238.DelayPresses = 1;
    v247 = "However, I've got a hypothesis, and with your help, I think we can figure this out.";
    v239 = "Let's experiment, and see if we can't light up the night sky!";
    v240 = {
        Text = "Here's what I'll need from you and your bees:", 
        EndCutscene = true
    };
    v241 = "Collect 2,120,120 pollen from the Pineapple Patch...";
    v242 = "Collect 400,000 Pollen with the Pulsar tool...";
    v243 = "Collect 150,000 Pollen with the Electro-Magnet tool...";
    local v257 = "Collect 60,000 Pollen with the regular Magnet tool (the one in the starter shop)...";
    local v258 = "Catch 11 Grey Bloom Petals...";
    local v259 = "Use 25 [Micro-Converters]...";
    local v260 = "Collect 4 [Neonberries]...";
    local v261 = "And obtain the first Sticker Stack Badge!";
    local v262 = "To do that, you'll need to stack 25 different Stickers to the machine in the 15 Bee Zone.";
    v6(v235, 1, v236, v237, v238, v247, v239, v240, v241, v242, v243, v257, v258, v259, v260, v261, v262);
    v234.Say = v235;
    v233.Start = v234;
    v233.Ongoing = nil;
    v234 = {};
    v235 = {};
    v236 = "Fantastic! With these, I believe I should be able to get the lights working.";
    v237 = {
        Text = "Just a moment ...(twist twist)...(click clack)..."
    };
    v247 = nil;
    v239 = nil;
    v240 = "Beesmas Lights Switch";
    v241 = nil;
    v242 = nil;
    local l_v240_1 = v240 --[[ copy: 11 -> 24 ]];
    local l_v241_1 = v241 --[[ copy: 12 -> 25 ]];
    local l_v242_1 = v242 --[[ copy: 13 -> 26 ]];
    do
        local l_v247_0, l_v239_1 = v247, v239;
        v238 = function() --[[ Line: 10 ]]
            -- upvalues: l_v240_1 (copy), l_v239_1 (ref), l_v247_0 (ref), l_v241_1 (copy), l_v242_1 (copy)
            local v268 = require(game.ReplicatedStorage.CameraTools);
            local v269 = game.Workspace.Toys[l_v240_1];
            if not l_v239_1 then
                l_v239_1 = "CameraTarget";
            end;
            local l_v269_FirstChild_0 = v269:FindFirstChild(l_v239_1);
            local l_Position_10 = l_v269_FirstChild_0.Position;
            if not l_v247_0 then
                l_v247_0 = "CameraPos";
            end;
            local l_WorldPosition_10 = l_v269_FirstChild_0:FindFirstChild(l_v247_0).WorldPosition;
            local v273 = v268.GetActiveCFrame();
            local v274 = CFrame.new(l_WorldPosition_10, l_Position_10);
            return (v268.Cutscenes.ZoomDisplay(v273, v274, l_v241_1 or 1, l_v242_1 or 9999999999999));
        end;
    end;
    v237.Cutscene = v238;
    v237.DelayPresses = 1;
    v237.Action = function() --[[ Line: 1521 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("ScienceBearXmas25");
    end;
    v238 = {
        Text = "There they go!", 
        Action = function() --[[ Line: 1528 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("ScienceBearXmas25");
        end
    };
    v247 = "With the Beesmas Lights working, they can occasionally spawn \240\159\140\159 Falling Beesmas Lights \240\159\140\159 as you gather!";
    v239 = "You can see where they're going to fall marked as glowing green disks.";
    v240 = "If you catch them, they'll convert pollen in your bag to honey, and give you a short x2 pollen boost!";
    v241 = {
        Text = "See, decorations aren't just for looks - they're great for productivity as well.", 
        EndCutscene = true
    };
    v242 = "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!";
    v243 = "Anyways, thank you for the help. Happy Honeydays!";
    v6(v235, 1, v236, v237, v238, v247, v239, v240, v241, v242, v243);
    v234.Say = v235;
    v233.Finish = v234;
    v224:AddOverrideEvent(v233);
end;
v7.InitPolarBear = function(v275) --[[ Line: 1554 ]] --[[ Name: InitPolarBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v275:AddOverrideEvent({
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
                    "Polar BearXmas2025"
                }
            }
        }, 
        Start = {
            Say = {
                "It's good time of year to be a polar bear!"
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
                            "Polar BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPolar BearXmas2025", 
                Action = function(v276) --[[ Line: 1596 ]] --[[ Name: Action ]]
                    local v277 = require(game.ServerStorage.PlayerTools);
                    local v278 = v277.GetStats(v276);
                    if not v278 then
                        return;
                    else
                        v277.GivePresent(v276, "Polar BearXmas2025");
                        v277.Alert(v276, "\240\159\142\129 Polar Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v279 = {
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
                                Category = "Eggs", 
                                Type = "BloomShaker", 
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
                        local v280 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v282 in ipairs(v279) do
                            v282.Alert = true;
                            v282.Logged = true;
                            if v280.CanGive(v282, v278, v276) then
                                v280.Give(v282, v278, v276);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Especially for my cousin, Bee Bear.", 
                        "His entire identity is centered around Beesmas.", 
                        "At first our family thought it was weird, but we've become supportive over the years.", 
                        "Beesmas brings Bee Bear joy and gives him a sense of purpose.", 
                        "Who are we to judge? We all have our quirks.", 
                        "Me, I'm obsessed with cooking. So I hope you brought a cooking related gift!", 
                        "Come on, let me see what you brought.", 
                        "...(krumple krumple)...", 
                        "Oh wow! A $50 gift card to Bearawhon!", 
                        "Don't know how far that'll go at such an expensive grocery store...", 
                        "Might get me a half pint of [Blueberries], or a single [Super Smoothie].", 
                        "But I appreciate it! Now, go ahead and open yours.", 
                        "It's [Cast Iron Skillet] Ornament!", 
                        "With this on the tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Pumpkin Patch", 
                        "And +10% White Field Capacity!", 
                        "Hope that helps you complete my cousins crazy quests!", 
                        "Happy Honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Polar Bear."
            }
        }
    });
    local v283 = {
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
            Name = "PolarBearXmas25", 
            DisplayName = "Polar Bear's Beesmas Feast", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pumpkin Patch", 
                    Amount = 10000000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "In", 
                        "Pumpkin Patch"
                    }, 
                    Amount = 50, 
                    Description = "Catch 50 Bloom Petals in the Pumpkin Patch."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ant", 
                    Amount = 50
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Amount = 10
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Amount = 1
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SunflowerSeed", 
                    Amount = 500
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Bitterberry", 
                    Amount = 50
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 25000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "WhiteBalloon", 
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
    local v284 = {};
    local v285 = {};
    local v286 = "The big day is almost here. And everyone's looking forward to a great big feast!";
    local v287 = "I know I am. But none of us will be eating anything...";
    local v288 = {
        Text = "Because I forgot to get the ingredients."
    };
    local v289 = nil;
    local v290 = nil;
    local v291 = "Beesmas Feast";
    local v292 = nil;
    local v293 = nil;
    local l_v291_0 = v291 --[[ copy: 12 -> 22 ]];
    local l_v292_0 = v292 --[[ copy: 13 -> 23 ]];
    local l_v293_0 = v293 --[[ copy: 14 -> 24 ]];
    local v297;
    do
        local l_v289_0, l_v290_0 = v289, v290;
        v297 = function() --[[ Line: 10 ]]
            -- upvalues: l_v291_0 (copy), l_v290_0 (ref), l_v289_0 (ref), l_v292_0 (copy), l_v293_0 (copy)
            local v300 = require(game.ReplicatedStorage.CameraTools);
            local v301 = game.Workspace.Toys[l_v291_0];
            if not l_v290_0 then
                l_v290_0 = "CameraTarget";
            end;
            local l_v301_FirstChild_0 = v301:FindFirstChild(l_v290_0);
            local l_Position_11 = l_v301_FirstChild_0.Position;
            if not l_v289_0 then
                l_v289_0 = "CameraPos";
            end;
            local l_WorldPosition_11 = l_v301_FirstChild_0:FindFirstChild(l_v289_0).WorldPosition;
            local v305 = v300.GetActiveCFrame();
            local v306 = CFrame.new(l_WorldPosition_11, l_Position_11);
            return (v300.Cutscenes.ZoomDisplay(v305, v306, l_v292_0 or 1, l_v293_0 or 9999999999999));
        end;
    end;
    v288.Cutscene = v297;
    v288.DelayPresses = 1;
    v297 = "Do you know how crazy the supermarkets get around this time of year?";
    v289 = "That's why I need you and your bees to gather stuff from the land for us.";
    v290 = "The old fashioned, all organic way.";
    v291 = {
        Text = "While you do that, I'll start prepping my knives and heating up the oven.", 
        EndCutscene = true
    };
    v292 = "Here's everything we'll need for this recipe:";
    v293 = "Collect 10,000,000 pollen from the Pumpkin Patch...";
    local v307 = "Catch 50 Bloom Petals in the Pumpkin Patch...";
    local v308 = "Defeat 50 Ants (to stop them from getting into our pantry)...";
    local v309 = "Pop 10 Puffshrooms (for the umami notes)...";
    local v310 = "Pop 1 Rare Puffshroom (for the EXTRA bit of umami)...";
    local v311 = "Collect 500 [Sunflower Seeds]...";
    local v312 = "And collect 50 [Bitterberries].";
    local v313 = "The bitterness will cut through the fat.";
    v6(v285, 1, v286, v287, v288, v297, v289, v290, v291, v292, v293, v307, v308, v309, v310, v311, v312, v313);
    v284.Say = v285;
    v283.Start = v284;
    v283.Ongoing = nil;
    v284 = {};
    v285 = {};
    v286 = "Oh, there you are! The ovens been waiting.";
    v287 = {
        Text = "...(chop)...(chop)..."
    };
    v297 = nil;
    v289 = nil;
    v290 = "Beesmas Feast";
    v291 = nil;
    v292 = nil;
    local l_v290_1 = v290 --[[ copy: 11 -> 25 ]];
    local l_v291_1 = v291 --[[ copy: 12 -> 26 ]];
    local l_v292_1 = v292 --[[ copy: 13 -> 27 ]];
    do
        local l_v297_0, l_v289_1 = v297, v289;
        v288 = function() --[[ Line: 10 ]]
            -- upvalues: l_v290_1 (copy), l_v289_1 (ref), l_v297_0 (ref), l_v291_1 (copy), l_v292_1 (copy)
            local v319 = require(game.ReplicatedStorage.CameraTools);
            local v320 = game.Workspace.Toys[l_v290_1];
            if not l_v289_1 then
                l_v289_1 = "CameraTarget";
            end;
            local l_v320_FirstChild_0 = v320:FindFirstChild(l_v289_1);
            local l_Position_12 = l_v320_FirstChild_0.Position;
            if not l_v297_0 then
                l_v297_0 = "CameraPos";
            end;
            local l_WorldPosition_12 = l_v320_FirstChild_0:FindFirstChild(l_v297_0).WorldPosition;
            local v324 = v319.GetActiveCFrame();
            local v325 = CFrame.new(l_WorldPosition_12, l_Position_12);
            return (v319.Cutscenes.ZoomDisplay(v324, v325, l_v291_1 or 1, l_v292_1 or 9999999999999));
        end;
    end;
    v287.Cutscene = v288;
    v287.DelayPresses = 1;
    v287.Action = function() --[[ Line: 1850 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PolarBearXmas25");
    end;
    v288 = "...(sizzle)...";
    v297 = "Hmm, needs a little honey...";
    v289 = "...(dash dash)...";
    v290 = "...(stir)...";
    v291 = "No! Too much honey!";
    v292 = "...(splash splash)...";
    v293 = "...(chop)...";
    v307 = "You can't rush culinary perfection.";
    v308 = "...(stir)...";
    v309 = "...(stir stir)...";
    v310 = "...(chop)...(stir)...";
    v311 = {
        Text = "(ding!) Here we have it!", 
        Action = function() --[[ Line: 1867 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PolarBearXmas25");
        end
    };
    v312 = "A big ol' turkey and treat dinner made special for the Honeydays.";
    v313 = "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v6(v285, 1, v286, v287, v288, v297, v289, v290, v291, v292, v293, v307, v308, v309, v310, v311, v312, v313);
    v286 = "It will grant Bond to ALL your bees, and make them very happy!";
    v287 = "In addition, it'll give you a variety of treats, including [Bitterberries]!";
    v288 = "If you want larger servings, you'll need more Polar Power from completing my quests.";
    v297 = "The more Polar Power you have, the better your rewards from Beesmas Feast will be!";
    v289 = {
        Text = "Thanks for saving the day!", 
        EndCutscene = true
    };
    v290 = "And a special thanks for humoring my eccentric cousin Bee Bear. Merry Beesmas!";
    v6(v285, 17, v286, v287, v288, v297, v289, v290);
    v284.Say = v285;
    v283.Finish = v284;
    v275:AddOverrideEvent(v283);
end;
v7.InitBuckoBee = function(v326) --[[ Line: 1893 ]] --[[ Name: InitBuckoBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v326:AddOverrideEvent({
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
                    "Gifted Bucko BeeXmas2025"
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
                            "Gifted Bucko BeeXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Bucko BeeXmas2025", 
                Action = function(v327) --[[ Line: 1932 ]] --[[ Name: Action ]]
                    local v328 = require(game.ServerStorage.PlayerTools);
                    local v329 = v328.GetStats(v327);
                    if not v329 then
                        return;
                    else
                        v328.GivePresent(v327, "Gifted Bucko BeeXmas2025");
                        v328.Alert(v327, "\240\159\142\129 Gifted Bucko Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v330 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 50
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "BlueExtract", 
                                Amount = 10
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "ComfortingVial", 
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
                        local v331 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v333 in ipairs(v330) do
                            v333.Alert = true;
                            v333.Logged = true;
                            if v331.CanGive(v333, v329, v327) then
                                v331.Give(v333, v329, v327);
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
                        "Well I'll be! A whole jar of marbles!", 
                        "Man... that's a lot of marbles. Some pretty cool ones in there.", 
                        "I see one that kind of looks like a [Swirled Wax]. That's neat.", 
                        "Can't wait to crack this open and roll those bad boys around.", 
                        "Thanks. You're truly cool. Take this, why don't you:", 
                        "The [Snowman Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Blue Flower Field and Pine Tree Forest", 
                        "and +10% Blue Field Capacity!", 
                        "Hope that helps your Blue Beesmas dreams come true!"
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v334 = {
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
            Name = "BuckoXmas25", 
            DisplayName = "Bucko Bee's Snow Machine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Stump Field", 
                    Amount = 250000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Epic Bee", 
                    Amount = 100000000, 
                    Desc = "Collect 100,000,000 Pollen with Epic Bees."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Cyan"
                    }, 
                    Amount = 200, 
                    Description = "Catch 200 Cyan Bloom Petals."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Violet"
                    }, 
                    Amount = 100, 
                    Description = "Catch 100 Violet Bloom Petals."
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 250
                }, 
                {
                    Type = "Use Items", 
                    Item = "CloudVial", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Bamboo Field", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Zone = "Blue Flower Field", 
                    Amount = 5
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 25, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlueExtract", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "ComfortingVial", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "TropicalDrink", 
                    Amount = 10
                }, 
                {
                    Category = "Beequip", 
                    Type = "Beret", 
                    Amount = 1, 
                    OpenMenu = true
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
    local v335 = {};
    local v336 = {};
    local v337 = "Winter is when Blue Bees truly excel.";
    local v338 = "We crave the crisp, cool air. We thrive in the soothing snow.";
    local v339 = "But sometimes winters are just a bit too mild for our liking.";
    local v340 = {
        Text = "That's why this year, we're giving nature a helping hand."
    };
    local v341 = nil;
    local v342 = nil;
    local v343 = "Snow Machine";
    local v344 = nil;
    local v345 = nil;
    local l_v343_0 = v343 --[[ copy: 13 -> 16 ]];
    local v347;
    do
        local l_v341_0, l_v342_0 = v341, v342;
        v347 = function() --[[ Line: 10 ]]
            -- upvalues: l_v343_0 (copy), l_v342_0 (ref), l_v341_0 (ref), v344 (copy), v345 (copy)
            local v350 = require(game.ReplicatedStorage.CameraTools);
            local v351 = game.Workspace.Toys[l_v343_0];
            if not l_v342_0 then
                l_v342_0 = "CameraTarget";
            end;
            local l_v351_FirstChild_0 = v351:FindFirstChild(l_v342_0);
            local l_Position_13 = l_v351_FirstChild_0.Position;
            if not l_v341_0 then
                l_v341_0 = "CameraPos";
            end;
            local l_WorldPosition_13 = l_v351_FirstChild_0:FindFirstChild(l_v341_0).WorldPosition;
            local v355 = v350.GetActiveCFrame();
            local v356 = CFrame.new(l_WorldPosition_13, l_Position_13);
            return (v350.Cutscenes.ZoomDisplay(v355, v356, v344 or 1, v345 or 9999999999999));
        end;
    end;
    v340.Cutscene = v347;
    v340.DelayPresses = 1;
    v347 = "With this Snow Machine, we'll be able to summon Snow Storms on command!";
    v341 = "Unfortunately, construction is still under way.";
    v342 = "If you and your swarm pitch in, we should have it operational in no time.";
    v343 = {
        Text = "Time to paint this Beesmas white and blue.", 
        EndCutscene = true
    };
    v6(v336, 1, v337, v338, v339, v340, v347, v341, v342, v343);
    v335.Say = v336;
    v334.Start = v335;
    v334.Ongoing = nil;
    v335 = {};
    v336 = {};
    v337 = "Beautiful! The Snow Machine is just about ready to go.";
    v338 = {
        Text = "Just a few more adjustments and..."
    };
    v340 = nil;
    v347 = nil;
    v341 = "Snow Machine";
    v342 = nil;
    v343 = nil;
    local l_v341_1 = v341 --[[ copy: 11 -> 17 ]];
    local l_v342_1 = v342 --[[ copy: 12 -> 18 ]];
    do
        local l_v340_0, l_v347_0 = v340, v347;
        v339 = function() --[[ Line: 10 ]]
            -- upvalues: l_v341_1 (copy), l_v347_0 (ref), l_v340_0 (ref), l_v342_1 (copy), v343 (copy)
            local v361 = require(game.ReplicatedStorage.CameraTools);
            local v362 = game.Workspace.Toys[l_v341_1];
            if not l_v347_0 then
                l_v347_0 = "CameraTarget";
            end;
            local l_v362_FirstChild_0 = v362:FindFirstChild(l_v347_0);
            local l_Position_14 = l_v362_FirstChild_0.Position;
            if not l_v340_0 then
                l_v340_0 = "CameraPos";
            end;
            local l_WorldPosition_14 = l_v362_FirstChild_0:FindFirstChild(l_v340_0).WorldPosition;
            local v366 = v361.GetActiveCFrame();
            local v367 = CFrame.new(l_WorldPosition_14, l_Position_14);
            return (v361.Cutscenes.ZoomDisplay(v366, v367, l_v342_1 or 1, v343 or 9999999999999));
        end;
    end;
    v338.Cutscene = v339;
    v338.DelayPresses = 1;
    v338.Action = function() --[[ Line: 2291 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BuckoXmas25");
    end;
    v339 = {
        Text = "It's online! Now that's cool.", 
        Action = function() --[[ Line: 2297 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BuckoXmas25");
        end
    };
    v340 = "Using the Snow Machine, you'll be able to summon Snow Storms on command every 2 hours.";
    v347 = "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.";
    v341 = {
        Text = "We here at the Blue HQ can't thank you enough.", 
        EndCutscene = true
    };
    v342 = "Now it's time to enjoy our Blue Beesmas!";
    v6(v336, 1, v337, v338, v339, v340, v347, v341, v342);
    v335.Say = v336;
    v334.Finish = v335;
    v326:AddOverrideEvent(v334);
end;
v7.InitOnett = function(v368) --[[ Line: 2369 ]] --[[ Name: InitOnett ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v368:AddOverrideEvent({
        ForceSkipMain = true, 
        Type = "Dialogue", 
        StartReqs = {
            {
                Negate = true, 
                Type = "Have Flags", 
                Flags = {
                    "Xmas2025Boost"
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
                    "Xmas2025Boost"
                }
            }
        }, 
        Start = {
            Say = function() --[[ Line: 2375 ]] --[[ Name: getOnettHoneydayDialogue ]]
                return {
                    "Hello! It's me, the developer of Bee Swarm Simulator.", 
                    "Here to wish you a Merry Beesmas! If you've been good this year, that is. Hehehe \240\159\152\136", 
                    "I'm dressed as Krampus - the scarier Santa who carries naughty kids down to the underworld.", 
                    "But don't worry. The only place I'll trap anyone is in this never ending bee game!", 
                    "Thank you all so much for such a remarkable year of honeymaking.", 
                    "This has been an crazy, record breaking year for the platform as a whole!", 
                    "Many of my friends have made huge hits, which have reached more players than we ever thought possible.", 
                    "I'm incredibly proud of them, and of you the players, for manifesting such cool, living little worlds!", 
                    "We have something special going on here!", 
                    "To thank you for playing during this time of year, I'd like to give a few gifts:", 
                    "A [Present] you can exchange with an NPC of your choice for a helpful Ornament,", 
                    "A [Star Jelly] which can transform a bee into a random powerful \"Gifted\" Bee,", 
                    "Some other smaller doodads...", 
                    "And the [\240\159\142\129 Honeyday Event Buff]! Which grants x2 Pollen and Convert Rate for 48 hours.", 
                    "Talk to Bee Bear to get the Beesmas festivities started.", 
                    "This is the perfect time of year to make progress on your hive!", 
                    "Thanks again to this community for your incredible, unwavering dedication.", 
                    "Happy Honeydays!"
                };
            end, 
            Requirements = {
                {
                    Type = "Before Deadline", 
                    Deadline = l_Value_0
                }, 
                {
                    Type = "Have Flags", 
                    Flags = {
                        "Xmas2025Boost"
                    }, 
                    Negate = true
                }
            }, 
            ActionTag = "ReceiveXmas2025Boost", 
            Action = function(v369) --[[ Line: 2489 ]] --[[ Name: Action ]]
                local v370 = require(game.ServerStorage.PlayerTools);
                local v371 = v370.GetStats(v369);
                if not v371 then
                    return;
                else
                    local v372 = require(game.ReplicatedStorage.StatTools);
                    if v372.HasFlag(v371, "Xmas2025Boost") then
                        return;
                    else
                        v372.SetFlag(v371, "Xmas2025Boost");
                        v370.Alert(v369, "\240\159\142\129 Happy Honeydays from Bee Swarm Simulator! \240\159\142\129", "Festive");
                        local v373 = {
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
                                Type = "Micro-Converter", 
                                Amount = 3, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Stinger", 
                                Amount = 3, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RedBalloon", 
                                Amount = 1, 
                                IgnoreCap = true
                            }
                        };
                        local v374 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v376 in ipairs(v373) do
                            v376.Alert = true;
                            v376.Logged = true;
                            if v374.CanGive(v376, v371, v369) then
                                v374.Give(v376, v371, v369);
                            end;
                        end;
                        v370.CacheReset(v369);
                        return;
                    end;
                end;
            end
        }
    });
    v368:AddOverrideEvent({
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
                    "OnettXmas2025"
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
                            "OnettXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentOnettXmas2025", 
                Action = function(v377) --[[ Line: 2602 ]] --[[ Name: Action ]]
                    local v378 = require(game.ServerStorage.PlayerTools);
                    local v379 = v378.GetStats(v377);
                    if not v379 then
                        return;
                    else
                        v378.GivePresent(v377, "OnettXmas2025");
                        v378.Alert(v377, "\240\159\142\129 Onett has given you some gifts! \240\159\142\129", "Festive");
                        local v380 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "BloomShaker", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "LoadedDice", 
                                Amount = 1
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
                        local v381 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v383 in ipairs(v380) do
                            v383.Alert = true;
                            v383.Logged = true;
                            if v381.CanGive(v383, v379, v377) then
                                v381.Give(v383, v379, v377);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A [Present] for me? Wow, thanks!", 
                        "Ok, let's see what it is.", 
                        "...(krumple krumple)...", 
                        "Wow!! Some cough drops! Just what I needed.", 
                        "If this is because you've heard my voice crack...", 
                        "Well, I can explain. It does that when I'm tired and I've been talking a lot.", 
                        "A little embarassing. But these will help!", 
                        "Ok, now look at what I made just for you... and everyone else who gives me a [Present].", 
                        "It's the [Candy Cane Reindeer Ornament]!", 
                        "With this on the Beesmas tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity on the Mountain Top Field", 
                        "and +20% Pollen from Tools!", 
                        "Oh, and some other things. Like the boosts you probably actually wanted.", 
                        "Merry Beesmas and Happy Happy Honeymaking!"
                    }
                }
            }, 
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v384 = {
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
            Name = "OnettXmas25", 
            DisplayName = "Onett's Yard Art on The Lid", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Blooms", 
                        "DefeatedByLvl", 
                        "5"
                    }, 
                    Amount = 1000, 
                    Description = "Pop 1,000 Level 5+ Blooms."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "In", 
                        "Mountain Top Field"
                    }, 
                    Amount = 1000, 
                    Description = "Catch 1,000 Petals in the Mountain Top Field."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bumble Bee", 
                    Amount = 10000000, 
                    Desc = "Collect 10,000,000 Pollen with Bumble Bees."
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Motivating", 
                    Amount = 43200
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Inspire BuffStacks", 
                    Amount = 250, 
                    Description = "Collect 250 Stacks of Inspire."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Baby Love", 
                    Amount = 250
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Tabby Love", 
                    Amount = 25
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Mountain Top Field Boost BuffStacks", 
                    Amount = 10, 
                    Description = "Boost the Mountain Top Field 10 times."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Giant Ant", 
                    Amount = 3
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "King Beetle", 
                    Amount = 2
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Stump Snail", 
                    Amount = 1
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Onett", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Shining Star", 
                            "Black Star", 
                            "Cyan Star"
                        }, 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 500000000
                }, 
                {
                    Category = "Sticker", 
                    Type = "Ticket Voucher", 
                    Amount = 1, 
                    OpenMenu = true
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
                    Type = "SuperSmoothie", 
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
            Expiration = l_Value_0
        }
    };
    local v385 = {};
    local v386 = {};
    local v387 = "I wonder, how many peoples Beesmases this is the first one of.";
    local v388 = "Or... you know what I mean.";
    local v389 = "A lot of people have shown up on the mountain recently, and they might not even know what Beesmas is all about!";
    local v390 = "That's why I want to put some art up that'll really \"wow\" them.";
    local v391 = "I'm thinking... something that makes a statement. You could call it commentary.";
    local v392 = {
        Text = "But I'd call it - it's just about the magic of bees. Uh huh."
    };
    local v393 = nil;
    local v394 = nil;
    local v395 = "Onett's Lid Art";
    local v396 = nil;
    local v397 = nil;
    local l_v395_0 = v395 --[[ copy: 16 -> 23 ]];
    local l_v396_0 = v396 --[[ copy: 17 -> 24 ]];
    local l_v397_0 = v397 --[[ copy: 18 -> 25 ]];
    local v401;
    do
        local l_v393_0, l_v394_0 = v393, v394;
        v401 = function() --[[ Line: 10 ]]
            -- upvalues: l_v395_0 (copy), l_v394_0 (ref), l_v393_0 (ref), l_v396_0 (copy), l_v397_0 (copy)
            local v404 = require(game.ReplicatedStorage.CameraTools);
            local v405 = game.Workspace.Toys[l_v395_0];
            if not l_v394_0 then
                l_v394_0 = "CameraTarget";
            end;
            local l_v405_FirstChild_0 = v405:FindFirstChild(l_v394_0);
            local l_Position_15 = l_v405_FirstChild_0.Position;
            if not l_v393_0 then
                l_v393_0 = "CameraPos";
            end;
            local l_WorldPosition_15 = l_v405_FirstChild_0:FindFirstChild(l_v393_0).WorldPosition;
            local v409 = v404.GetActiveCFrame();
            local v410 = CFrame.new(l_WorldPosition_15, l_Position_15);
            return (v404.Cutscenes.ZoomDisplay(v409, v410, l_v396_0 or 1, l_v397_0 or 9999999999999));
        end;
    end;
    v392.Cutscene = v401;
    v392.DelayPresses = 1;
    v401 = "Here we see a moonlit manger, which I drew. Sat upon the lid, which I've struggled to open for almost 8 years now.";
    v393 = "Surrounding a cradle, a whole Bee Swarm crew...";
    v394 = "But somethings missing. And I just can't figure it out.";
    v395 = "If I don't come up with that final element, that final \"WOW\" factor...";
    v396 = "Then all these new players will probably just go right back to their deers and gardens and brainrots.";
    v397 = "Think, Onett, think.";
    local v411 = "...";
    local v412 = {
        Text = "This is going to be difficult.", 
        EndCutscene = true
    };
    v6(v386, 1, v387, v388, v389, v390, v391, v392, v401, v393, v394, v395, v396, v397, v411, v412);
    v385.Say = v386;
    v384.Start = v385;
    v384.Ongoing = nil;
    v385 = {};
    v386 = {};
    v387 = "Hmm, yeaaahh... Ok, I think it's coming to me now...";
    v388 = "What this work of art needs...";
    v389 = {
        Text = "Is the pure joy, innocence, and charm..."
    };
    v391 = "CameraPosBaby";
    v392 = "CameraTargetBaby";
    v401 = "Onett's Lid Art";
    v393 = nil;
    v394 = nil;
    local l_v401_0 = v401 --[[ copy: 13 -> 26 ]];
    local l_v393_1 = v393 --[[ copy: 14 -> 27 ]];
    local l_v394_1 = v394 --[[ copy: 15 -> 28 ]];
    do
        local l_v391_0, l_v392_0 = v391, v392;
        v390 = function() --[[ Line: 10 ]]
            -- upvalues: l_v401_0 (copy), l_v392_0 (ref), l_v391_0 (ref), l_v393_1 (copy), l_v394_1 (copy)
            local v418 = require(game.ReplicatedStorage.CameraTools);
            local v419 = game.Workspace.Toys[l_v401_0];
            if not l_v392_0 then
                l_v392_0 = "CameraTarget";
            end;
            local l_v419_FirstChild_0 = v419:FindFirstChild(l_v392_0);
            local l_Position_16 = l_v419_FirstChild_0.Position;
            if not l_v391_0 then
                l_v391_0 = "CameraPos";
            end;
            local l_WorldPosition_16 = l_v419_FirstChild_0:FindFirstChild(l_v391_0).WorldPosition;
            local v423 = v418.GetActiveCFrame();
            local v424 = CFrame.new(l_WorldPosition_16, l_Position_16);
            return (v418.Cutscenes.ZoomDisplay(v423, v424, l_v393_1 or 1, l_v394_1 or 9999999999999));
        end;
    end;
    v389.Cutscene = v390;
    v389.DelayPresses = 1;
    v389.Action = function() --[[ Line: 2901 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("OnettXmas25");
    end;
    v390 = "And pure helplessness maybe...?";
    v391 = {
        Text = "Of a Baby Bee!!!", 
        Action = function() --[[ Line: 2908 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("OnettXmas25");
        end
    };
    v392 = "What does this all mean? Who knows, not me.";
    v401 = "Art is for the world to interpret not the artist.";
    v393 = "I live in the moment and I just channel stuff and let it speak through me.";
    v394 = "(cough) Ok.";
    v395 = "And I'm tired and I've been awake a long time and it just felt \"right\", you know?";
    v396 = "Just a little baby in a manger, like us all, just trying to get by. I don't know.";
    v397 = "All I know is, the Yard Art is done, and you are free to gander at it once every 8 hours.";
    v411 = "When you do, it'll summon 3 temporary bees to join your swarm for 30 minutes.";
    v412 = "It'll also give you a variety of random gifts. Hopefully to make up for all the time you spent on this quest.";
    local v425 = "And best of all, it'll summon a \240\159\140\159 Guiding Star \240\159\140\159 in a random field for you and your friends to use!";
    local v426 = "Guiding Stars boost pollen, convert rate, and capacity for all players in the field.";
    v6(v386, 1, v387, v388, v389, v390, v391, v392, v401, v393, v394, v395, v396, v397, v411, v412, v425, v426);
    v387 = "They usually go to fields you've collected the least in, so they're a great way to catch up on your badges.";
    v388 = {
        Text = "Anyways, I hope you're enjoying the Honeydays!", 
        EndCutscene = true
    };
    v389 = "And if you're new here, I hope you haven't found the quests too hard!";
    v390 = "Thanks to new and old players alike, for coming to celebrate winter right here.";
    v391 = "Happy Honeymaking!";
    v6(v386, 17, v387, v388, v389, v390, v391);
    v385.Say = v386;
    v384.Finish = v385;
    v368:AddOverrideEvent(v384);
end;
v7.InitRileyBee = function(v427) --[[ Line: 2945 ]] --[[ Name: InitRileyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v427:AddOverrideEvent({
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
                    "Gifted Riley BeeXmas2025"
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
                            "Gifted Riley BeeXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Riley BeeXmas2025", 
                Action = function(v428) --[[ Line: 2986 ]] --[[ Name: Action ]]
                    local v429 = require(game.ServerStorage.PlayerTools);
                    local v430 = v429.GetStats(v428);
                    if not v430 then
                        return;
                    else
                        v429.GivePresent(v428, "Gifted Riley BeeXmas2025");
                        v429.Alert(v428, "\240\159\142\129 Gifted Riley Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v431 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RedExtract", 
                                Amount = 10
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "InvigoratingVial", 
                                Amount = 1, 
                                IgnoreCap = true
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
                        local v432 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v434 in ipairs(v431) do
                            v434.Alert = true;
                            v434.Logged = true;
                            if v432.CanGive(v434, v430, v428) then
                                v432.Give(v434, v430, v428);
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
                        "WHAT IS THIS?????", 
                        "I DIDN'T EVEN KNOW THEY EXISTED!!", 
                        "A 20% Red Pollen Hive Bonus Poinsettia!!!", 
                        "This is going to skyrocket the Red HQ into astronomical levels of wealth!", 
                        "Thank you thank you thank you!", 
                        "Now, mine's not quite that fancy, but here it is:", 
                        "It's the [Electric Candle Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Rose Field and Mushroom Field", 
                        "and +10% Pollen from Flames!", 
                        "Now to go look up what I could get for this thing", 
                        "I mean... to equip it and use it to it's fullest potential."
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v435 = {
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
            Name = "RileyXmas25", 
            DisplayName = "Riley Bee's Honeyday Candles", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Rose Field", 
                    Amount = 500000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Red Brick Field", 
                    Amount = 50000000, 
                    Challenge = true
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Red"
                    }, 
                    Amount = 1000, 
                    Description = "Catch 1,000 Red Bloom Petals."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Scarlet"
                    }, 
                    Amount = 100, 
                    Description = "Catch 100 Scarlet Bloom Petals."
                }, 
                {
                    Type = "Use Items", 
                    Item = "SoftWax", 
                    Amount = 25
                }, 
                {
                    Type = "Use Items", 
                    Item = "HardWax", 
                    Amount = 25
                }, 
                {
                    Type = "Spawn Flames", 
                    Amount = 5000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Fire Ant", 
                    Amount = 5
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedExtract", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 5
                }, 
                {
                    Category = "Beequip", 
                    Type = "Electric Candle", 
                    Amount = 1, 
                    Quality = {
                        0.5, 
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
    local v436 = {};
    local v437 = {};
    local v438 = "This is the worst Beesmas ever!";
    local v439 = "It's so cold the Fire Bees can't even ignite the flowers.";
    local v440 = "Demon Bee is threatening to return to the underworld.";
    local v441 = "And Spicy Bee's engine is freezing up!";
    local v442 = "The Blue Bees are trying to make it even WORSE with their Snow Machine!";
    local v443 = "But there's still hope... if we can ignite the Honeyday Candles.";
    local v444 = {
        Text = "They'll provide enough heat to get Red HQ operational again."
    };
    local v445 = nil;
    local v446 = nil;
    local v447 = "Honeyday Candles";
    local v448 = nil;
    local v449 = nil;
    local v450;
    do
        local l_v445_0, l_v446_0 = v445, v446;
        v450 = function() --[[ Line: 10 ]]
            -- upvalues: v447 (copy), l_v446_0 (ref), l_v445_0 (ref), v448 (copy), v449 (copy)
            local v453 = require(game.ReplicatedStorage.CameraTools);
            local v454 = game.Workspace.Toys[v447];
            if not l_v446_0 then
                l_v446_0 = "CameraTarget";
            end;
            local l_v454_FirstChild_0 = v454:FindFirstChild(l_v446_0);
            local l_Position_17 = l_v454_FirstChild_0.Position;
            if not l_v445_0 then
                l_v445_0 = "CameraPos";
            end;
            local l_WorldPosition_17 = l_v454_FirstChild_0:FindFirstChild(l_v445_0).WorldPosition;
            local v458 = v453.GetActiveCFrame();
            local v459 = CFrame.new(l_WorldPosition_17, l_Position_17);
            return (v453.Cutscenes.ZoomDisplay(v458, v459, v448 or 1, v449 or 9999999999999));
        end;
    end;
    v444.Cutscene = v450;
    v444.DelayPresses = 1;
    v450 = "But we'll need your help!";
    v445 = {
        Text = "Hurry up, before we all freeze to death!", 
        EndCutscene = true
    };
    v6(v437, 1, v438, v439, v440, v441, v442, v443, v444, v450, v445);
    v436.Say = v437;
    v435.Start = v436;
    v435.Ongoing = nil;
    v436 = {};
    v437 = {};
    v438 = "Hurry hurry hurry, light them up!";
    v439 = {
        Text = "Everyone look! The beekeeper's lighting the candles!"
    };
    v441 = nil;
    v442 = nil;
    v443 = "Honeyday Candles";
    v444 = nil;
    v450 = nil;
    local l_v443_0 = v443 --[[ copy: 11 -> 19 ]];
    local l_v444_0 = v444 --[[ copy: 12 -> 20 ]];
    local l_v450_0 = v450 --[[ copy: 13 -> 21 ]];
    do
        local l_v441_0, l_v442_0 = v441, v442;
        v440 = function() --[[ Line: 10 ]]
            -- upvalues: l_v443_0 (copy), l_v442_0 (ref), l_v441_0 (ref), l_v444_0 (copy), l_v450_0 (copy)
            local v465 = require(game.ReplicatedStorage.CameraTools);
            local v466 = game.Workspace.Toys[l_v443_0];
            if not l_v442_0 then
                l_v442_0 = "CameraTarget";
            end;
            local l_v466_FirstChild_0 = v466:FindFirstChild(l_v442_0);
            local l_Position_18 = l_v466_FirstChild_0.Position;
            if not l_v441_0 then
                l_v441_0 = "CameraPos";
            end;
            local l_WorldPosition_18 = l_v466_FirstChild_0:FindFirstChild(l_v441_0).WorldPosition;
            local v470 = v465.GetActiveCFrame();
            local v471 = CFrame.new(l_WorldPosition_18, l_Position_18);
            return (v465.Cutscenes.ZoomDisplay(v470, v471, l_v444_0 or 1, l_v450_0 or 9999999999999));
        end;
    end;
    v439.Cutscene = v440;
    v439.DelayPresses = 1;
    v439.Action = function() --[[ Line: 3383 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RileyXmas25");
    end;
    v440 = {
        Text = "Yaaaaaaaaaaay! We're saved!", 
        Action = function() --[[ Line: 3389 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RileyXmas25");
        end
    };
    v441 = "With the Honeyday Candles lit, the Red Bees are back in action!";
    v442 = "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...";
    v443 = "And it'll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!";
    v444 = {
        Text = "It's pretty rad! Well, thanks for bringing warmth back to Beesmas.", 
        EndCutscene = true
    };
    v450 = "Tell Bucko Bee the Snow Machine is powerless now! Happy Honeydays!";
    v6(v437, 1, v438, v439, v440, v441, v442, v443, v444, v450);
    v436.Say = v437;
    v435.Finish = v436;
    v427:AddOverrideEvent(v435);
end;
v7.InitDapperBear = function(v472) --[[ Line: 3471 ]] --[[ Name: InitDapperBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v472:AddOverrideEvent({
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
                    "Dapper BearXmas2025"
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
                            "Dapper BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentDapper BearXmas2025", 
                Action = function(v473) --[[ Line: 3508 ]] --[[ Name: Action ]]
                    local v474 = require(game.ServerStorage.PlayerTools);
                    local v475 = v474.GetStats(v473);
                    if not v475 then
                        return;
                    else
                        v474.GivePresent(v473, "Dapper BearXmas2025");
                        v474.Alert(v473, "\240\159\142\129 Dapper Bear has given you some gifts! \240\159\142\129", "Festive");
                        local _ = require(game.ReplicatedStorage.NectarTypes).GetRandomType().Name;
                        local v477 = {
                            {
                                Category = "Eggs", 
                                Type = "TicketPlanter", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Beequip", 
                                Type = "Beret", 
                                Quality = {
                                    0.25, 
                                    1
                                }, 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "TicketPlanter", 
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
                        local v478 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v480 in ipairs(v477) do
                            v480.Alert = true;
                            v480.Logged = true;
                            if v478.CanGive(v480, v475, v473) then
                                v478.Give(v480, v475, v473);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A [Present] for me? What, do you like me or something?", 
                        "Well I hope so, cause I think quite highly of you.", 
                        "Let's see what you think I'd like.", 
                        "...(krumple krumple)...", 
                        "Ah! A Sticker Book with all 400 slots unlocked!", 
                        "That must have cost a ton of [Tickets].", 
                        "And for what? A little convenience?", 
                        "Heh, well, a little convenience goes a long way with me.", 
                        "Thank you. Now for you:", 
                        "It's the [Potpourri Ornament].", 
                        "It's filled with flowers and leaves I grew in my Planters.", 
                        "The fragrance is pretty strong... but hey, smells like Beesmas.", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Dandelion Field", 
                        "And +5% Nectar.", 
                        "I hope you'll get some use out of that. Because I've already got enough stickers to get use out of mine!"
                    }
                }
            }, 
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v481 = {
        "Spatulate Leaf", 
        "Lanceolate Leaf", 
        "Lyrate Leaf", 
        "Reniform Leaf", 
        "Rhomboid Leaf", 
        "Elliptic Leaf", 
        "Cordate Leaf", 
        "Oblique Leaf", 
        "Cunate Leaf", 
        "Hastate Leaf"
    };
    local v482 = {
        {
            "Simple Sun", 
            3
        }, 
        {
            "Green SELL", 
            3
        }, 
        {
            "Yellow Hi", 
            3
        }, 
        {
            "Rubber Duck", 
            3
        }, 
        {
            "Yellow Right Arrow", 
            3
        }, 
        {
            "Yellow Left Arrow", 
            3
        }, 
        {
            "Baseball Swing", 
            3
        }, 
        {
            "Wishbone", 
            2
        }, 
        {
            "Standing Caterpillar", 
            2
        }, 
        {
            "Coiled Snake", 
            2
        }, 
        {
            "Happy Fish", 
            2
        }, 
        {
            "Launching Rocket", 
            2
        }, 
        {
            "Small Tickseed", 
            2
        }, 
        {
            "Small White Daisy", 
            2
        }, 
        {
            "Small Tickseed", 
            2
        }, 
        {
            "Sprout", 
            2
        }, 
        {
            "Waxing Crescent Moon", 
            2
        }, 
        {
            "Small Pink Tulip", 
            2
        }, 
        {
            "Small Dandelion", 
            2
        }, 
        {
            "Green Circle", 
            2
        }, 
        {
            "Blowing Leaf", 
            2
        }, 
        {
            "Red Palm Hand", 
            2
        }, 
        {
            "Giraffe", 
            2
        }, 
        {
            "Silly Tongue", 
            2
        }, 
        {
            "Simple Mountain", 
            2
        }, 
        {
            "Simple Skyscraper", 
            2
        }, 
        {
            "Spore Covered Puffshroom", 
            2
        }, 
        {
            "Window", 
            2
        }, 
        {
            "Small Blue Chick", 
            1
        }, 
        {
            "Colorful Buttons", 
            1
        }, 
        {
            "AFK", 
            1
        }, 
        {
            "Doodle S", 
            1
        }, 
        {
            "Fork And Knife", 
            1
        }, 
        {
            "Eighth Note", 
            1
        }, 
        {
            "Atom Symbol", 
            1
        }, 
        {
            "Tiny House", 
            1
        }, 
        {
            "Blue Square", 
            1
        }, 
        {
            "Grey Diamond Logo", 
            1
        }, 
        {
            "Scooper", 
            1
        }, 
        {
            "Rake", 
            1
        }, 
        {
            "Clippers", 
            1
        }, 
        {
            "Magnet", 
            1
        }, 
        {
            "Vacuum", 
            1
        }, 
        {
            "Super-Scooper", 
            1
        }, 
        {
            "Pulsar", 
            1
        }, 
        {
            "Electro-Magnet", 
            1
        }, 
        {
            "Small Flame", 
            1
        }, 
        {
            "Scissors", 
            1
        }, 
        {
            "Honey Dipper", 
            1
        }, 
        {
            "Simple Cloud", 
            1
        }
    };
    local v483 = {};
    local v484 = {};
    for v485, v486 in pairs(v482) do
        v483[v485] = v486[1];
        v484[v485] = v486[2];
    end;
    local v487 = {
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
            Name = "DapperBearXmas25", 
            DisplayName = "Dapper Bear's Samovar", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 25000000
                }, 
                {
                    Type = "Collect Nectar", 
                    Amount = 86400
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Dapper Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = v481, 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Dapper Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = v483, 
                        Amount = v484
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Dapper Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Yellow Coffee Mug", 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 100000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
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
    local v488 = {};
    local v489 = {};
    local v490 = "The Honeydays are a time where even the most subdued people get decorative.";
    local v491 = "I appreciate when people try to spruce things up.";
    local v492 = "And given how drab and cold winters can be otherwise...";
    local v493 = "We need that extra bit of spice to warm us up, right?";
    local v494 = "Well. I've got some thing that'll melt away your winter woes.";
    local v495 = {
        Text = "One sip from my Samovar, and you'll be feeling toasty."
    };
    local v496 = "CamDialoguePos";
    local v497 = nil;
    local v498 = "Samovar";
    local v499 = nil;
    local v500 = nil;
    local l_v498_0 = v498 --[[ copy: 19 -> 23 ]];
    local l_v499_0 = v499 --[[ copy: 20 -> 24 ]];
    local l_v500_0 = v500 --[[ copy: 21 -> 25 ]];
    local v504;
    do
        local l_v496_0, l_v497_0 = v496, v497;
        v504 = function() --[[ Line: 10 ]]
            -- upvalues: l_v498_0 (copy), l_v497_0 (ref), l_v496_0 (ref), l_v499_0 (copy), l_v500_0 (copy)
            local v507 = require(game.ReplicatedStorage.CameraTools);
            local v508 = game.Workspace.Toys[l_v498_0];
            if not l_v497_0 then
                l_v497_0 = "CameraTarget";
            end;
            local l_v508_FirstChild_0 = v508:FindFirstChild(l_v497_0);
            local l_Position_19 = l_v508_FirstChild_0.Position;
            if not l_v496_0 then
                l_v496_0 = "CameraPos";
            end;
            local l_WorldPosition_19 = l_v508_FirstChild_0:FindFirstChild(l_v496_0).WorldPosition;
            local v512 = v507.GetActiveCFrame();
            local v513 = CFrame.new(l_WorldPosition_19, l_Position_19);
            return (v507.Cutscenes.ZoomDisplay(v512, v513, l_v499_0 or 1, l_v500_0 or 9999999999999));
        end;
    end;
    v495.Cutscene = v504;
    v495.DelayPresses = 1;
    v504 = "A Samovar is a traditional device originating from Russia, usually used for tea.";
    v496 = "I lugged this back on a trip from Tula. And I use it to warm Nectar, and reconstitute [Honeysuckles].";
    v497 = "But it's become a bit tarnished and dull. Want to help me polish it up?";
    v498 = {
        Text = "If you do, I'll let you use it too, free of charge.", 
        EndCutscene = true
    };
    v499 = "Well, apart from a few stickers Stickers, that is.";
    v500 = "You might want to hit the Hive Hub and barter for the Stickers in this quest.";
    local v514 = "I'm asking everyone for different things. Maybe you have something they want.";
    v6(v489, 1, v490, v491, v492, v493, v494, v495, v504, v496, v497, v498, v499, v500, v514);
    v488.Say = v489;
    v487.Start = v488;
    v487.Ongoing = nil;
    v488 = {};
    v489 = {};
    v490 = "Looks like you've finished your scavenger hunt.";
    v491 = {
        Text = "That everything I'll need to polish this up."
    };
    v493 = "CamDialoguePos";
    v494 = nil;
    v495 = "Samovar";
    v504 = nil;
    v496 = nil;
    local l_v495_0 = v495 --[[ copy: 15 -> 26 ]];
    local l_v504_0 = v504 --[[ copy: 16 -> 27 ]];
    local l_v496_1 = v496 --[[ copy: 17 -> 28 ]];
    do
        local l_v493_0, l_v494_0 = v493, v494;
        v492 = function() --[[ Line: 10 ]]
            -- upvalues: l_v495_0 (copy), l_v494_0 (ref), l_v493_0 (ref), l_v504_0 (copy), l_v496_1 (copy)
            local v520 = require(game.ReplicatedStorage.CameraTools);
            local v521 = game.Workspace.Toys[l_v495_0];
            if not l_v494_0 then
                l_v494_0 = "CameraTarget";
            end;
            local l_v521_FirstChild_0 = v521:FindFirstChild(l_v494_0);
            local l_Position_20 = l_v521_FirstChild_0.Position;
            if not l_v493_0 then
                l_v493_0 = "CameraPos";
            end;
            local l_WorldPosition_20 = l_v521_FirstChild_0:FindFirstChild(l_v493_0).WorldPosition;
            local v525 = v520.GetActiveCFrame();
            local v526 = CFrame.new(l_WorldPosition_20, l_Position_20);
            return (v520.Cutscenes.ZoomDisplay(v525, v526, l_v504_0 or 1, l_v496_1 or 9999999999999));
        end;
    end;
    v491.Cutscene = v492;
    v491.DelayPresses = 1;
    v491.Action = function() --[[ Line: 3877 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("DapperBearXmas25", "CamDialoguePos");
    end;
    v492 = "...(scrub scrub)...";
    v493 = {
        Text = "Mmhmm. See, like a Diamond Bee in the rough.", 
        Action = function() --[[ Line: 3884 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("DapperBearXmas25", "CamDialoguePos");
        end
    };
    v494 = "Having this Samovar around will certainly make Beesmas more beautiful.";
    v495 = "You are free to use it once every 6 hours for some Nectar and Honeysuckles.";
    v504 = "The Nectar you get will always be a random type, and starts at 1 hour.";
    v496 = "Each time you use it over the Winter event, the amount of Nectar goes up by 5 minutes (up to 4 hours).";
    v497 = "As the Samovar's brew gets stronger, you'll also get more Honeysuckles.";
    v498 = {
        Text = "Use it enough and you might be surprised how much joy it can bring you.", 
        EndCutscene = true
    };
    v499 = "Just don't drink it too fast - pace yourself. Samovar is something you're supposed to savor, I've heard.";
    v500 = "Happy Honeydays! Check in with you later.";
    v6(v489, 1, v490, v491, v492, v493, v494, v495, v504, v496, v497, v498, v499, v500);
    v488.Say = v489;
    v487.Finish = v488;
    v472:AddOverrideEvent(v487);
end;
v7.InitStickBug = function(v527) --[[ Line: 3984 ]] --[[ Name: InitStickBug ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v527:AddOverrideEvent({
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
                    "Stick BugXmas2025"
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
                            "Stick BugXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentStick BugXmas2025", 
                Action = function(v528) --[[ Line: 4023 ]] --[[ Name: Action ]]
                    local v529 = require(game.ServerStorage.PlayerTools);
                    local v530 = v529.GetStats(v528);
                    if not v530 then
                        return;
                    else
                        v529.GivePresent(v528, "Stick BugXmas2025");
                        v529.Alert(v528, "\240\159\142\129 Stick Bug has given you some gifts! \240\159\142\129", "Festive");
                        local v531 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "BlackBalloon", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "TropicalDrink", 
                                Amount = 5
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Partridge In A Stick Bug"
                            }
                        };
                        local v532 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v534 in ipairs(v531) do
                            v534.Alert = true;
                            v534.Logged = true;
                            if v532.CanGive(v534, v530, v528) then
                                v532.Give(v534, v530, v528);
                            end;
                        end;
                        local v535 = require(game.ServerStorage.StickBugChallenge);
                        if v535.IsRunning() then
                            return;
                        else
                            local v536 = require(game.ServerStorage.PlayerTools);
                            local v537 = {
                                {
                                    Type = "Completed Quests", 
                                    Quests = {
                                        "StickBugXmas25"
                                    }
                                }
                            };
                            local v538 = nil;
                            if v536.CheckStatReqs(v528, v537) then
                                v538 = {
                                    Festive = true
                                };
                            end;
                            v535.Run(v528, v538);
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "They keep me entertained for sure.", 
                        "Now, let's see what you've lugged up onto this mushroom.", 
                        "...(krumple krumple)...", 
                        "Oh wow, a xylophone!", 
                        "Those signature playful percussive notes hit you right in the funny bone.", 
                        "I'll make some really funky music with this. Thank you flesh-bug!", 
                        "Now take this: it's a [Partridge In A Stick Bug Ornament].", 
                        "With that on the tree, you'll receive the following buffs:", 
                        "+25% Convert Rate...", 
                        "+25% Capacity on the Cactus Field and Pepper Patch...", 
                        "And +5% Gifted Bee Pollen.", 
                        "Hope you find it useful. But first, let's dance."
                    }
                }
            }, 
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v541 = {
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
            Name = "StickBugXmas25", 
            DisplayName = "Stick Bug's Nymph Hats", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 9000000000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "In", 
                        "Sunflower Field"
                    }, 
                    Amount = 1000, 
                    Description = "Catch 1,000 Petals in the Sunflower Field."
                }, 
                {
                    Type = "Collect Pollen", 
                    Amount = 4000000000, 
                    Tag = "Rare Bee", 
                    Description = "Collect 4,000,000,000 Pollen with Rare Bees."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Bug", 
                    Amount = 6000, 
                    DisplayAsFrom = "Stick Bug"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Defense Totem", 
                    Amount = 5000, 
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, 
                {
                    Type = "Discard Beequips", 
                    Amount = 20
                }, 
                {
                    Type = "Use Items", 
                    Item = "RedExtract", 
                    Amount = 20
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mechsquito", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Werewolf", 
                    Amount = 10
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterTypes = {
                        "Aphid", 
                        "Rage Aphid", 
                        "Armored Aphid", 
                        "Diamond Aphid"
                    }, 
                    MonsterType = "Aphid", 
                    Amount = 4
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Coconut Crab", 
                    Amount = 4
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Stick Bug", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Walking Stick Nymph", 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 250000000000
                }, 
                {
                    Category = "Sticker", 
                    Type = "Ticket Voucher", 
                    Amount = 1, 
                    OpenMenu = true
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
                    Type = "BlackBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 5, 
                    IgnoreCap = true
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
            OnComplete = function(v539) --[[ Line: 4331 ]] --[[ Name: OnComplete ]]
                task.spawn(function() --[[ Line: 4332 ]]
                    -- upvalues: v539 (copy)
                    task.wait(2);
                    if not require(game.ServerStorage.PlayerTools).IsActive(v539) then
                        return;
                    else
                        local v540 = require(game.ServerStorage.StickBugChallenge);
                        if v540.IsRunning() then
                            return;
                        else
                            v540.Run(v539, {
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
    local v542 = {};
    local v543 = {};
    local v544 = "Hey there flesh-bug.";
    local v545 = "Seems like your bees are really enjoying themselves this Beesmas.";
    local v546 = {
        Text = "The Stick Nymphs, though. They're jealous..."
    };
    local v547 = nil;
    local v548 = nil;
    local v549 = "Festive Nymphs";
    local v550 = nil;
    local v551 = nil;
    local l_v549_0 = v549 --[[ copy: 12 -> 15 ]];
    local l_v550_0 = v550 --[[ copy: 13 -> 16 ]];
    local l_v551_0 = v551 --[[ copy: 14 -> 17 ]];
    local v555;
    do
        local l_v547_0, l_v548_0 = v547, v548;
        v555 = function() --[[ Line: 10 ]]
            -- upvalues: l_v549_0 (copy), l_v548_0 (ref), l_v547_0 (ref), l_v550_0 (copy), l_v551_0 (copy)
            local v558 = require(game.ReplicatedStorage.CameraTools);
            local v559 = game.Workspace.Toys[l_v549_0];
            if not l_v548_0 then
                l_v548_0 = "CameraTarget";
            end;
            local l_v559_FirstChild_0 = v559:FindFirstChild(l_v548_0);
            local l_Position_21 = l_v559_FirstChild_0.Position;
            if not l_v547_0 then
                l_v547_0 = "CameraPos";
            end;
            local l_WorldPosition_21 = l_v559_FirstChild_0:FindFirstChild(l_v547_0).WorldPosition;
            local v563 = v558.GetActiveCFrame();
            local v564 = CFrame.new(l_WorldPosition_21, l_Position_21);
            return (v558.Cutscenes.ZoomDisplay(v563, v564, l_v550_0 or 1, l_v551_0 or 9999999999999));
        end;
    end;
    v546.Cutscene = v555;
    v546.DelayPresses = 1;
    v555 = "They've got no Beequips. No Stickers. No nothing.";
    v547 = "The least we could do is give them some hats.";
    v548 = {
        Text = "Yeah. Hats make people happy. Heh heh.", 
        EndCutscene = true
    };
    v549 = "Let's get some hats for these guys so they'll get back to dancing.";
    v6(v543, 1, v544, v545, v546, v555, v547, v548, v549);
    v542.Say = v543;
    v541.Start = v542;
    v541.Ongoing = nil;
    v542 = {};
    v543 = {};
    v544 = "That kind of hurt. I'm not complaining. We go the hats.";
    v545 = "Now let's take all that stuff you gathered and turn them into hats somehow.";
    v546 = {
        Text = "Here you go little twigs - looking good."
    };
    v547 = nil;
    v548 = nil;
    v549 = "Festive Nymphs";
    v550 = nil;
    v551 = nil;
    local l_v549_1 = v549 --[[ copy: 12 -> 18 ]];
    local l_v550_1 = v550 --[[ copy: 13 -> 19 ]];
    do
        local l_v547_1, l_v548_1 = v547, v548;
        v555 = function() --[[ Line: 10 ]]
            -- upvalues: l_v549_1 (copy), l_v548_1 (ref), l_v547_1 (ref), l_v550_1 (copy), v551 (copy)
            local v569 = require(game.ReplicatedStorage.CameraTools);
            local v570 = game.Workspace.Toys[l_v549_1];
            if not l_v548_1 then
                l_v548_1 = "CameraTarget";
            end;
            local l_v570_FirstChild_0 = v570:FindFirstChild(l_v548_1);
            local l_Position_22 = l_v570_FirstChild_0.Position;
            if not l_v547_1 then
                l_v547_1 = "CameraPos";
            end;
            local l_WorldPosition_22 = l_v570_FirstChild_0:FindFirstChild(l_v547_1).WorldPosition;
            local v574 = v569.GetActiveCFrame();
            local v575 = CFrame.new(l_WorldPosition_22, l_Position_22);
            return (v569.Cutscenes.ZoomDisplay(v574, v575, l_v550_1 or 1, v551 or 9999999999999));
        end;
    end;
    v546.Cutscene = v555;
    v546.DelayPresses = 1;
    v546.Action = function() --[[ Line: 4416 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("StickBugXmas25");
    end;
    v555 = "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.";
    v547 = "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.";
    v548 = "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.";
    v549 = "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.";
    v550 = {
        Text = "Seems like the Nymphs are ready to dance.", 
        EndCutscene = true
    };
    v6(v543, 1, v544, v545, v546, v555, v547, v548, v549, v550);
    v542.Say = v543;
    v541.Finish = v542;
    v527:AddOverrideEvent(v541);
end;
v7.InitRoboBearOptions = function(v576, v577) --[[ Line: 4498 ]] --[[ Name: InitRoboBearOptions ]]
    -- upvalues: l_Value_0 (copy)
    v576:AddOverrideEvent({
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
                    "Robo BearXmas2025"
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
                            "Robo BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentRobo BearXmas2025", 
                Action = function(v578) --[[ Line: 4544 ]] --[[ Name: Action ]]
                    local v579 = require(game.ServerStorage.PlayerTools);
                    local v580 = v579.GetStats(v578);
                    if not v580 then
                        return;
                    else
                        v579.GivePresent(v578, "Robo BearXmas2025");
                        v579.Alert(v578, "\240\159\142\129 Robo Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v581 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 5, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Oil", 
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
                        local v582 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v584 in ipairs(v581) do
                            v584.Alert = true;
                            v584.Logged = true;
                            if v582.CanGive(v584, v580, v578) then
                                v582.Give(v584, v580, v578);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "CHARITABLE GIFT DETECTED", 
                        "I am shocked and I am thankful and I will open this package now.", 
                        ">> Commencing Unwrapping Sequence", 
                        "...(krumple krumple)...", 
                        "I've been gifted 32GB OF DDR5 RAM!", 
                        "With this, I'll be able to generate challenge rounds approximately 0.389% faster!", 
                        "I will gladly accept this and offer you this in return: the [Digital Pet Ornament]!", 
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
                Action = function(v585) --[[ Line: 4662 ]] --[[ Name: Action ]]
                    if not require(game.ServerStorage.PlayerTools).GetStats(v585) then
                        return;
                    else
                        local v586 = {
                            {
                                Type = "During Robo Bear Challenge"
                            }
                        };
                        local v587 = require(game.ServerStorage.PlayerTools);
                        if v587.CheckStatReqs(v585, v586) then
                            return;
                        else
                            local _ = require(game.ReplicatedStorage.ItemPackages);
                            local v589 = {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1
                            };
                            if not v587.HasItem(v585, v589) then
                                return;
                            else
                                v587.TakeItem(v585, v589);
                                require(game.ServerStorage.RoboBearChallenge).RunForPlayer(v585);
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
                    Say = v577
                }
            }
        }
    });
end;
v7.InitRoboBearQuest = function(v590, _) --[[ Line: 4726 ]] --[[ Name: InitRoboBearQuest ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v592 = {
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
                Quest = "RoboBearXmas25", 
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
            Name = "RoboBearXmas25", 
            DisplayName = "Robo Bear's Party Cake", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Amount = 134217728
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Cog", 
                    Amount = 512
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCRound5+Completions", 
                    Amount = 64, 
                    Description = "Complete 64 Rounds 5 or higher in Robo Bear's Challenge."
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Common", 
                    Amount = 8
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Golden Cogmower", 
                    Amount = 8
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Mountain Top Field Pollen", 
                    Amount = 2
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Strawberry Field Pollen", 
                    Amount = 2
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Spider Field Pollen", 
                    Amount = 2
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Bamboo Field Pollen", 
                    Amount = 2
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCWhite NoisePurchased", 
                    Amount = 1, 
                    Description = "Purchase the White Noise Upgrade in Robo Bear's Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCFissionPurchased", 
                    Amount = 1, 
                    Description = "Purchase the Fission Upgrade in Robo Bear's Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCbeeBayPurchased", 
                    Amount = 1, 
                    Description = "Purchase the beeBay Upgrade in Robo Bear's Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCRGBPurchased", 
                    Amount = 1, 
                    Description = "Purchase the RGB Upgrade in Robo Bear's Challenge."
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2147483648
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 128
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 64
                }, 
                {
                    Category = "Eggs", 
                    Type = "Whirligig", 
                    Amount = 32, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "HardWax", 
                    Amount = 16
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 16, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "MagicBean", 
                    Amount = 8
                }, 
                {
                    Category = "Eggs", 
                    Type = "CausticWax", 
                    Amount = 4
                }, 
                {
                    Category = "Eggs", 
                    Type = "BloomShaker", 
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
    local v593 = {};
    local v594 = {};
    local v595 = "*BEEP* *BOOP* *BEEP BEEP*";
    local v596 = ">> Commencing Anniversary Celebratory Sequence";
    local v597 = "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,";
    local v598 = "Is nearly 8 years old!";
    local v599 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake."
    };
    local v600 = nil;
    local v601 = nil;
    local v602 = "Robo Party Cake";
    local v603 = nil;
    local v604 = nil;
    local l_v602_0 = v602 --[[ copy: 15 -> 23 ]];
    local l_v603_0 = v603 --[[ copy: 16 -> 24 ]];
    local l_v604_0 = v604 --[[ copy: 17 -> 25 ]];
    local v608;
    do
        local l_v600_0, l_v601_0 = v600, v601;
        v608 = function() --[[ Line: 10 ]]
            -- upvalues: l_v602_0 (copy), l_v601_0 (ref), l_v600_0 (ref), l_v603_0 (copy), l_v604_0 (copy)
            local v611 = require(game.ReplicatedStorage.CameraTools);
            local v612 = game.Workspace.Toys[l_v602_0];
            if not l_v601_0 then
                l_v601_0 = "CameraTarget";
            end;
            local l_v612_FirstChild_0 = v612:FindFirstChild(l_v601_0);
            local l_Position_23 = l_v612_FirstChild_0.Position;
            if not l_v600_0 then
                l_v600_0 = "CameraPos";
            end;
            local l_WorldPosition_23 = l_v612_FirstChild_0:FindFirstChild(l_v600_0).WorldPosition;
            local v616 = v611.GetActiveCFrame();
            local v617 = CFrame.new(l_WorldPosition_23, l_Position_23);
            return (v611.Cutscenes.ZoomDisplay(v616, v617, l_v603_0 or 1, l_v604_0 or 9999999999999));
        end;
    end;
    v599.Cutscene = v608;
    v599.DelayPresses = 1;
    v608 = "As you may be able to deduce, the cake has not finished loading.";
    v600 = "I require your assistance to assemble the remainder.";
    v601 = "If you complete the cake, you'll be able to host Robo Parties";
    v602 = "And surprise the entire server with a celebratory robot invasion!";
    v603 = {
        Text = "One moment please.", 
        EndCutscene = true
    };
    v604 = ">> UPLOADING QUEST TO USER'S QUEST MENU";
    local v618 = ">> UPLOAD COMPLETE";
    local v619 = "Good Luck!";
    v6(v594, 1, v595, v596, v597, v598, v599, v608, v600, v601, v602, v603, v604, v618, v619);
    v593.Say = v594;
    v592.Start = v593;
    v592.Ongoing = nil;
    v593 = {};
    v594 = {};
    v595 = "*BEEP* *BOOP* *BEEP BEEP*";
    v596 = "QUEST COMPLETION DETECTED";
    v597 = "Good work User!";
    v598 = "We're now able to assemble the remaining elements of the Robo Party Cake";
    v599 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING"
    };
    v600 = nil;
    v601 = nil;
    v602 = "Robo Party Cake";
    v603 = nil;
    v604 = nil;
    local l_v602_1 = v602 --[[ copy: 15 -> 26 ]];
    local l_v603_1 = v603 --[[ copy: 16 -> 27 ]];
    local l_v604_1 = v604 --[[ copy: 17 -> 28 ]];
    do
        local l_v600_1, l_v601_1 = v600, v601;
        v608 = function() --[[ Line: 10 ]]
            -- upvalues: l_v602_1 (copy), l_v601_1 (ref), l_v600_1 (ref), l_v603_1 (copy), l_v604_1 (copy)
            local v625 = require(game.ReplicatedStorage.CameraTools);
            local v626 = game.Workspace.Toys[l_v602_1];
            if not l_v601_1 then
                l_v601_1 = "CameraTarget";
            end;
            local l_v626_FirstChild_0 = v626:FindFirstChild(l_v601_1);
            local l_Position_24 = l_v626_FirstChild_0.Position;
            if not l_v600_1 then
                l_v600_1 = "CameraPos";
            end;
            local l_WorldPosition_24 = l_v626_FirstChild_0:FindFirstChild(l_v600_1).WorldPosition;
            local v630 = v625.GetActiveCFrame();
            local v631 = CFrame.new(l_WorldPosition_24, l_Position_24);
            return (v625.Cutscenes.ZoomDisplay(v630, v631, l_v603_1 or 1, l_v604_1 or 9999999999999));
        end;
    end;
    v599.Cutscene = v608;
    v599.DelayPresses = 1;
    v599.Action = function() --[[ Line: 4990 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RoboBearXmas25");
    end;
    v608 = "...";
    v600 = {
        Text = ">> CAKE ASSEMBLED! READY TO PARTY", 
        Action = function() --[[ Line: 4997 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RoboBearXmas25");
        end
    };
    v601 = "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.";
    v602 = "When you do, an assortment of Party Robots will spawn all over the map.";
    v603 = "You and the rest of the players in the server will have 3 minutes to defeat them.";
    v604 = "Defeating Party Robots can grant items and [Robo Party Blessing].";
    v618 = "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!";
    v619 = "But failing to defeat all the robots in 3 mins ranks your cake down : (";
    local v632 = "The higher the rank, the stronger the robots, and the better your rewards.";
    local v633 = {
        Text = "Work together with other players to complete your Robo Parties.", 
        EndCutscene = true
    };
    local v634 = "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v6(v594, 1, v595, v596, v597, v598, v599, v608, v600, v601, v602, v603, v604, v618, v619, v632, v633, v634);
    v595 = "Happy Anniversary! And Good Luck!";
    v6(v594, 17, v595);
    v593.Say = v594;
    v592.Finish = v593;
    v590:AddOverrideEvent(v592);
end;
v7.InitSpiritBear = function(v635) --[[ Line: 5022 ]] --[[ Name: InitSpiritBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v635:AddOverrideEvent({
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
                    "Spirit BearXmas2025"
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
                            "Spirit BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentSpirit BearXmas2025", 
                Action = function(v636) --[[ Line: 5063 ]] --[[ Name: Action ]]
                    local v637 = require(game.ServerStorage.PlayerTools);
                    local v638 = v637.GetStats(v636);
                    if not v638 then
                        return;
                    else
                        v637.GivePresent(v636, "Spirit BearXmas2025");
                        v637.Alert(v636, "\240\159\142\129 Spirit Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v639 = {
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
                                Category = "Eggs", 
                                Type = "WhiteBalloon", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Memory Match"
                            }
                        };
                        local v640 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v642 in ipairs(v639) do
                            v642.Alert = true;
                            v642.Logged = true;
                            if v640.CanGive(v642, v638, v636) then
                                v640.Give(v642, v638, v636);
                            end;
                        end;
                        require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                        require(game.ServerStorage.GameEffectsServer).Run({
                            Type = "WindySwarm", 
                            Field = "Dandelion Field", 
                            Count = 1, 
                            Level = 8
                        });
                        spawn(function() --[[ Line: 5106 ]]
                            wait(2);
                            local v643 = require(game.ServerStorage.WindShrine);
                            v643.PlaySound(1);
                            v643.BlowChimes();
                        end);
                        return;
                    end;
                end, 
                Response = {
                    Say = {}
                }
            }, 
            {
                Text = "Talk to Spirit Bear."
            }
        }
    });
    local v645 = {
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
            Name = "SpiritBearXmas25", 
            DisplayName = "Spirit Bear's Galentine's Shrine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 4000000000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "White"
                    }, 
                    Amount = 1100, 
                    Description = "Catch 1,100 White Bloom Petals."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Pink"
                    }, 
                    Amount = 440, 
                    Description = "Catch 440 Pink Bloom Petals."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Windy Bee", 
                    Amount = 1100, 
                    DisplayAsFrom = "Wild Windy Bee"
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Satisfying", 
                    Amount = 43200
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Festive Gift", 
                    Amount = 400, 
                    DisplayAsFrom = "Festive Gifts"
                }, 
                {
                    Type = "Share Jelly Beans", 
                    Amount = 400
                }, 
                {
                    Type = "Match Pairs", 
                    Amount = 80
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    UnitName = "Stickers", 
                    Tag = {
                        "Stickers", 
                        "HiddenFound", 
                        "All"
                    }, 
                    Amount = 20, 
                    Description = "Find 20 Hidden Stickers on Surfaces around the map."
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "RedExtract", 
                    Amount = 10
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "PurplePotion", 
                    Amount = 1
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
                    Type = "NectarShowerVial", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "HardWax", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 5555 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end, 
            Expiration = l_Value_0
        }
    };
    local v646 = {};
    local v647 = {};
    local v648 = "(Yawn)";
    local v649 = "Mmm. One lick of Winter and I can already hear hibernation calling.";
    local v650 = "I am in fact a bear, dear. An already quite tired one at that.";
    local v651 = "I ought to be asleep in a cozy den, snug as a Bean Bug.";
    local v652 = "Poor old Spirit Bear awake all winter, just so that I can help guide you beekeepers";
    local v653 = "Fighting against my nature. A losing battle. I could give out any second!";
    local v654 = "Pity pity pity me. Hah. (Yawn)";
    local v655 = "...";
    local v656 = "No, no. I would never hibernate through Beesmas.";
    local v657 = "Well, maybe through Beesmas. But never, never through Galentine's Day.";
    local v658 = "Not Valentine's Day, dear. We don't do that here. This is a ROBLOX game.";
    local v659 = "GALEntine's Day. Gale is another word for wind. There's another priceless piece of info from Spirit Bear.";
    local v660 = "...(Yawn)...";
    local v661 = "Oooh, anyhow. If you expect me to stay up any longer I'll need your help to get me blood going.";
    local v662 = "I need some Galentine's decorations to remind me why waking life is so worth it.";
    local v663 = {
        Text = "Staring at the Wind Shrine all day is certainly nice, mhmm. But not nicer than sleep."
    };
    local v664 = nil;
    local v665 = nil;
    local v666 = "Galentines Shrine";
    local v667 = nil;
    local v668 = nil;
    local v669;
    do
        local l_v664_0, l_v665_0 = v664, v665;
        v669 = function() --[[ Line: 10 ]]
            -- upvalues: v666 (copy), l_v665_0 (ref), l_v664_0 (ref), v667 (copy), v668 (copy)
            local v672 = require(game.ReplicatedStorage.CameraTools);
            local v673 = game.Workspace.Toys[v666];
            if not l_v665_0 then
                l_v665_0 = "CameraTarget";
            end;
            local l_v673_FirstChild_0 = v673:FindFirstChild(l_v665_0);
            local l_Position_25 = l_v673_FirstChild_0.Position;
            if not l_v664_0 then
                l_v664_0 = "CameraPos";
            end;
            local l_WorldPosition_25 = l_v673_FirstChild_0:FindFirstChild(l_v664_0).WorldPosition;
            local v677 = v672.GetActiveCFrame();
            local v678 = CFrame.new(l_WorldPosition_25, l_Position_25);
            return (v672.Cutscenes.ZoomDisplay(v677, v678, v667 or 1, v668 or 9999999999999));
        end;
    end;
    v663.Cutscene = v669;
    v663.DelayPresses = 1;
    v6(v647, 1, v648, v649, v650, v651, v652, v653, v654, v655, v656, v657, v658, v659, v660, v661, v662, v663);
    v648 = "Won't you help me spruce it up for Galentine's Day? Make it look all, mmm, lovey dovey.";
    v649 = "Yes.";
    v650 = "A little bit of pink, a little red...";
    v651 = "Some hearts... Ooooh yes! That ought to do it!";
    v652 = "Nothing says \"reverence for the wind\" like slapping a coat of paint over a sacred site.";
    v653 = {
        Text = "Mmhmm.", 
        EndCutscene = true
    };
    v654 = "No, but honestly. It's all in good fun. Windy Bee knows.";
    v655 = "Don't you know.";
    v656 = "...";
    v657 = "You better know. Because it's Galentine's Day.";
    v658 = "Anyways, if you help me celebrate wind and love - not just romantic love but, you know. Loooooove!";
    v659 = "Love for the wind and love for the bees, love for the sake of love...";
    v660 = "If you help me celebrate it by decorating the Wind Shrine then, well...";
    v661 = "Then, I just might skip hibernation this year completely.";
    v662 = "Think of all the many more months you'll have to spend with me";
    v663 = "All the ramblings and rantings...";
    v6(v647, 17, v648, v649, v650, v651, v652, v653, v654, v655, v656, v657, v658, v659, v660, v661, v662, v663);
    v648 = "Hah. Ok I'll stop before I scare you away.";
    v649 = "Mmhmm, just like the countless others I've scared off in my day.";
    v650 = "Ok, well wake me up when it starts coming along...";
    v651 = "Doll up that shrine, feel free to get creative.";
    v652 = "(Yawn)";
    v653 = "Do hurry though, before I give into my natural winter tendencies...";
    v654 = "If you do a fine enough job... I'll give you my Winter Memory Match account credentials...";
    v655 = "Mmhmm. I really will.";
    v6(v647, 33, v648, v649, v650, v651, v652, v653, v654, v655);
    v646.Say = v647;
    v645.Start = v646;
    v645.Ongoing = nil;
    v646 = {};
    v647 = {
        "Placeholder", 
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
        "No, dear. It's Beesmas now. Galentine's Day isn't until February."
    };
    v648 = "What? Really? April???";
    v649 = "Oh! Where did the time go?";
    v650 = "Oh, but does Beesmas really have to end?";
    v651 = "Who says the festive magic can't last all year long?";
    v652 = "Huh? I said that?";
    v653 = "Don't put words in my mouth, dear.";
    v654 = "Although, now that I hear you say them, they do make some sense.";
    v655 = "Well then, if it's nearly Galentine's Day, we'll need to decorate the Wind Shrine.";
    v656 = "Oh! You've done it already? Taking initiative yourself, how refreshing!";
    v657 = {
        Text = "Let's take a look then."
    };
    v659 = nil;
    v660 = nil;
    v661 = "Galentines Shrine";
    v662 = nil;
    v663 = nil;
    local l_v661_0 = v661 --[[ copy: 19 -> 28 ]];
    local l_v662_0 = v662 --[[ copy: 20 -> 29 ]];
    local l_v663_0 = v663 --[[ copy: 21 -> 30 ]];
    do
        local l_v659_0, l_v660_0 = v659, v660;
        v658 = function() --[[ Line: 10 ]]
            -- upvalues: l_v661_0 (copy), l_v660_0 (ref), l_v659_0 (ref), l_v662_0 (copy), l_v663_0 (copy)
            local v684 = require(game.ReplicatedStorage.CameraTools);
            local v685 = game.Workspace.Toys[l_v661_0];
            if not l_v660_0 then
                l_v660_0 = "CameraTarget";
            end;
            local l_v685_FirstChild_0 = v685:FindFirstChild(l_v660_0);
            local l_Position_26 = l_v685_FirstChild_0.Position;
            if not l_v659_0 then
                l_v659_0 = "CameraPos";
            end;
            local l_WorldPosition_26 = l_v685_FirstChild_0:FindFirstChild(l_v659_0).WorldPosition;
            local v689 = v684.GetActiveCFrame();
            local v690 = CFrame.new(l_WorldPosition_26, l_Position_26);
            return (v684.Cutscenes.ZoomDisplay(v689, v690, l_v662_0 or 1, l_v663_0 or 9999999999999));
        end;
    end;
    v657.Cutscene = v658;
    v657.DelayPresses = 1;
    v657.Action = function() --[[ Line: 6009 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("SpiritBearXmas25");
    end;
    v658 = {
        Text = "How lovely! Much nicer than when I do it myself.", 
        Action = function() --[[ Line: 6015 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("SpiritBearXmas25");
        end
    };
    v659 = "You perfectly captured the essense of being lovestuck by Cupid's gale.";
    v660 = "Are you really sure you haven't been bitten by a love bug yourself? Heheh.";
    v661 = "(Yawn)";
    v662 = "Well, thank you for dolling up the Shrine!";
    v663 = "I'll be admiring it all Galentine's Day. So long, dear!";
    v6(v647, 17, v648, v649, v650, v651, v652, v653, v654, v655, v656, v657, v658, v659, v660, v661, v662, v663);
    v648 = "...";
    v649 = "What's that? You want to know what the decorations do?";
    v650 = "They inspire lovey dovey feelings when you look at them, that's all.";
    v651 = {
        Text = "What did you expect? They're just decorations.", 
        EndCutscene = true
    };
    v652 = "Although, there is an old wive's tale about donating [Strawberries] to the Galentine's Shrine.";
    v653 = "Apparently it can bring true love. Just a silly superstition, unless...";
    v654 = "...";
    v655 = "Well, goodbye now!";
    v656 = "...";
    v657 = "Huh? My Winter Memory Match password?";
    v658 = "Like I would ever tell you.";
    v659 = "Oh?";
    v660 = "Oh, did I tell you I would tell you my password if you decorated the Shrine?";
    v661 = "That does sound a bit like something I would say...";
    v662 = "Eh... Why not. But keep it a secret!";
    v663 = "(She leans over and whispers the login credential in your ear)";
    v6(v647, 33, v648, v649, v650, v651, v652, v653, v654, v655, v656, v657, v658, v659, v660, v661, v662, v663);
    v648 = "Wait... wait no. That's my online banking info.";
    v649 = "Or was it? No, that wasn't it.";
    v650 = "Hold on a moment, dear.";
    v651 = "(She searches through her Petal Belt)";
    v652 = "(She pulls out a folded piece of paper)";
    v653 = "This must be it.";
    v654 = "Hmm... yes, yes. This is my Winter Memory Match info.";
    v655 = "(She leans over and whispers the login credential in your ear)";
    v656 = "Got it? Good!";
    v657 = "You can find the Winter Memory Match near Honey Bee.";
    v658 = "Go collect [Snowflakes] to play and give it a try!";
    v6(v647, 49, v648, v649, v650, v651, v652, v653, v654, v655, v656, v657, v658);
    v646.Say = v647;
    v645.Finish = v646;
    v635:AddOverrideEvent(v645);
end;
v7.InitGummyBear = function(v691) --[[ Line: 6063 ]] --[[ Name: InitGummyBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v692 = {
        {
            Type = "Completed Quests", 
            Quests = {
                "GummyBearXmas25"
            }
        }
    };
    local function v696(v693) --[[ Line: 6076 ]] --[[ Name: tpPlayerBack ]]
        local l_Character_0 = v693.Character;
        if not l_Character_0 then
            return;
        else
            local v695 = v693:WaitForChild("SpawnPos", 1);
            if v695 and v695.Value.p.Y > -1000 then
                l_Character_0:MoveTo(v695.Value.Position);
                return;
            else
                l_Character_0:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0, 0));
                return;
            end;
        end;
    end;
    v691:AddOverrideEvent({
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
                    "Gummy BearXmas2025"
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
                            "Gummy BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGummy BearXmas2025", 
                Action = function(v697) --[[ Line: 6131 ]] --[[ Name: Action ]]
                    -- upvalues: v692 (copy)
                    local v698 = require(game.ServerStorage.PlayerTools);
                    if not v698.CheckStatReqs(v697, v692) then
                        return;
                    else
                        local v699 = v698.GetStats(v697);
                        if not v699 then
                            return;
                        else
                            v698.GivePresent(v697, "Gummy BearXmas2025");
                            v698.Alert(v697, "\240\159\142\129 Gummy Bear has given you some gifts! \240\159\142\129", "Festive");
                            local v700 = {
                                {
                                    Category = "Eggs", 
                                    Type = "RoboPass", 
                                    Amount = 5, 
                                    IgnoreCap = true
                                }, 
                                {
                                    Category = "Eggs", 
                                    Type = "BloomShaker", 
                                    Amount = 5, 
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
                            local v701 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v703 in ipairs(v700) do
                                v703.Alert = true;
                                v703.Logged = true;
                                if v701.CanGive(v703, v699, v697) then
                                    v701.Give(v703, v699, v697);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 6183 ]] --[[ Name: Say ]]
                        -- upvalues: v692 (copy)
                        if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v692) then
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
                Action = v696, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    v691:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gummy BearXmas2025"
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
                    "GummyBearXmas25"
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
                Action = v696, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    local v704 = {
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
            Name = "GummyBearXmas25", 
            DisplayName = "Gummy Bear's Goo Years Beacon", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Color = "White", 
                    Amount = 1000000000000
                }, 
                {
                    Type = "Use Items", 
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
                    Type = "Collect Tokens", 
                    Tag = "Battle", 
                    Amount = 10000
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Goo", 
                    Amount = 10
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCFluid SimulationPurchased", 
                    Amount = 1, 
                    Description = "Purchase the Fluid Simulation Upgrade in Robo Bear's Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "DamageDealtBySource", 
                        "ClassicRocketLauncher"
                    }, 
                    Amount = 2500000, 
                    Description = "Deal 2,500,000 Damage with the Rocket Launcher."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Slime", 
                    Amount = 2000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Cogmower", 
                    Amount = 500
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 16
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Legendary", 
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
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Small Shield", 
                            "Purple 4-Point Flower", 
                            "Black Diamond", 
                            "Precise Eye", 
                            "Fuzz Bomb", 
                            "Dark Flame"
                        }, 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Yellow Sticky Hand", 
                            "TNT"
                        }, 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 7500000000000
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
                    Category = "Beequip", 
                    Type = "Bang Snap", 
                    Amount = 1, 
                    Quality = {
                        0.5, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "Mythic", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "FestiveBean", 
                    Amount = 1, 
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
                    Type = "BloomShaker", 
                    Amount = 10, 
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
    local v705 = {};
    local v706 = {};
    local v707 = "Gummy Bee and I have been watching your progress.";
    local v708 = "You've crafted our gear, and begun your march down the sweet and sticky path of a Gummy Soldier.";
    local v709 = "GOO-d decision, beekeeper. Now PROVE yourself to me!";
    local v710 = "The asinine Bee Bear has overstayed his welcome on your mountain.";
    local v711 = "Let's bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!";
    local v712 = "GUNK UP their gaudy decorations with the might of your [Gumdrops]!";
    local v713 = "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!";
    local v714 = "And pave the way for a full on Goo Year's Invasion.";
    local v715 = {
        Text = "This beacon requires a lot of goo to activate..."
    };
    local v716 = nil;
    local v717 = nil;
    local v718 = "Gummy Beacon";
    local v719 = 0;
    local v720 = nil;
    local l_v718_0 = v718 --[[ copy: 20 -> 23 ]];
    local l_v719_0 = v719 --[[ copy: 21 -> 24 ]];
    local v723;
    do
        local l_v716_0, l_v717_0 = v716, v717;
        v723 = function() --[[ Line: 10 ]]
            -- upvalues: l_v718_0 (copy), l_v717_0 (ref), l_v716_0 (ref), l_v719_0 (copy), v720 (copy)
            local v726 = require(game.ReplicatedStorage.CameraTools);
            local v727 = game.Workspace.Toys[l_v718_0];
            if not l_v717_0 then
                l_v717_0 = "CameraTarget";
            end;
            local l_v727_FirstChild_0 = v727:FindFirstChild(l_v717_0);
            local l_Position_27 = l_v727_FirstChild_0.Position;
            if not l_v716_0 then
                l_v716_0 = "CameraPos";
            end;
            local l_WorldPosition_27 = l_v727_FirstChild_0:FindFirstChild(l_v716_0).WorldPosition;
            local v731 = v726.GetActiveCFrame();
            local v732 = CFrame.new(l_WorldPosition_27, l_Position_27);
            return (v726.Cutscenes.ZoomDisplay(v731, v732, l_v719_0 or 1, v720 or 9999999999999));
        end;
    end;
    v715.Cutscene = v723;
    v715.DelayPresses = 1;
    v723 = "You'll also need to blow a variety of foes into UTTER SMITHEREENS";
    v716 = "If we're to collect the parts and intel required for its operation.";
    v717 = "But when the beacon is charged, Gummy Bee and I will be able to begin phase 2!";
    v718 = {
        Text = "YOU are the front line of the Gummy Empire!", 
        EndCutscene = true
    };
    v719 = "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v6(v706, 1, v707, v708, v709, v710, v711, v712, v713, v714, v715, v723, v716, v717, v718, v719);
    v705.Say = v706;
    v704.Start = v705;
    v705 = {};
    v706 = {};
    v707 = "GOO-d work, soldier! The beacon is nearly charged!";
    v708 = {
        Text = "Gummy Bee, initiate confiGOOration sequence."
    };
    v710 = nil;
    v711 = nil;
    v712 = "Gummy Beacon";
    v713 = 0;
    v714 = nil;
    local l_v712_0 = v712 --[[ copy: 13 -> 25 ]];
    local l_v713_0 = v713 --[[ copy: 14 -> 26 ]];
    local l_v714_0 = v714 --[[ copy: 15 -> 27 ]];
    do
        local l_v710_0, l_v711_0 = v710, v711;
        v709 = function() --[[ Line: 10 ]]
            -- upvalues: l_v712_0 (copy), l_v711_0 (ref), l_v710_0 (ref), l_v713_0 (copy), l_v714_0 (copy)
            local v738 = require(game.ReplicatedStorage.CameraTools);
            local v739 = game.Workspace.Toys[l_v712_0];
            if not l_v711_0 then
                l_v711_0 = "CameraTarget";
            end;
            local l_v739_FirstChild_0 = v739:FindFirstChild(l_v711_0);
            local l_Position_28 = l_v739_FirstChild_0.Position;
            if not l_v710_0 then
                l_v710_0 = "CameraPos";
            end;
            local l_WorldPosition_28 = l_v739_FirstChild_0:FindFirstChild(l_v710_0).WorldPosition;
            local v743 = v738.GetActiveCFrame();
            local v744 = CFrame.new(l_WorldPosition_28, l_Position_28);
            return (v738.Cutscenes.ZoomDisplay(v743, v744, l_v713_0 or 1, l_v714_0 or 9999999999999));
        end;
    end;
    v708.Cutscene = v709;
    v708.DelayPresses = 1;
    v708.Action = function() --[[ Line: 6700 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("GummyBearXmas25");
    end;
    v709 = "Aligning sugar signals... proceeding with pectin protocol...";
    v710 = {
        Text = "HAHAH! The Gummy Beacon is online!", 
        Action = function() --[[ Line: 6707 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("GummyBearXmas25");
        end
    };
    v711 = "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.";
    v712 = "Using my Gummy Cannon, I'll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...";
    v713 = "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!";
    v714 = {
        Text = "Bee Bear was a FOOL to attempt Beesmas this late!", 
        EndCutscene = true
    };
    v715 = "It ends now! Let's usher in the GOO YEAR with a BANG!";
    v6(v706, 1, v707, v708, v709, v710, v711, v712, v713, v714, v715);
    v705.Say = v706;
    v704.Finish = v705;
    v691:AddOverrideEvent(v704);
end;
v7.InitHoneyBee = function(v745) --[[ Line: 6730 ]] --[[ Name: InitHoneyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local _ = {
        {
            Type = "Equip Accessory", 
            Accessory = "Honey Mask"
        }
    };
    v745:AddOverrideEvent({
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
                    "Honey BeeXmas2025"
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
                            "Honey BeeXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentHoney BeeXmas2025", 
                Action = function(v747) --[[ Line: 6777 ]] --[[ Name: Action ]]
                    local v748 = require(game.ServerStorage.PlayerTools);
                    local v749 = v748.GetStats(v747);
                    if not v749 then
                        return;
                    else
                        v748.TakeItem(v747, {
                            Category = "Honey", 
                            Amount = math.min(4500, v749.Honey), 
                            Alert = true, 
                            Logged = true
                        });
                        v748.GivePresent(v747, "Honey BeeXmas2025");
                        v748.Alert(v747, "\240\159\142\129 Honey Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v750 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "SwirledWax", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Honeysuckle", 
                                Amount = 33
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
                        local v751 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v753 in ipairs(v750) do
                            v753.Alert = true;
                            v753.Logged = true;
                            if v751.CanGive(v753, v749, v747) then
                                v751.Give(v753, v749, v747);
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
                        "(The box is filled to the brim with honey)", 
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
                        "Bzz zuh Buzz buzz BuzzZuhz (Honey Bee eyes your honey meter madly)", 
                        "(You can sense it wants to cash in the IOU immediately)"
                    }
                }
            }, 
            {
                Text = "Talk to Honey Bee."
            }
        }
    });
    local v755 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "BlackBearXmas25"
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
            Name = "HoneyBeeXmas25", 
            DisplayName = "Honey Bee's Honey Wreath?", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "HoneyFromPetals", 
                    Amount = 99999999, 
                    Description = "Collect 99,999,999 Honey from Bloom Petals."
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
                    Tag = "Honeystorm", 
                    Amount = 9999, 
                    DisplayAsFrom = "Honeystorms"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey In Hub Field", 
                    Amount = 999, 
                    Description = "Collect 999 Honey Tokens in the Hub Field."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey In Sunflower Field", 
                    Amount = 999, 
                    Description = "Collect 999 Honey Tokens in the Sunflower Field."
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
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Merigold"
                    }, 
                    Amount = 99, 
                    Description = "Catch 99 Merigold Bloom Petals."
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
                    Type = "BloomShaker", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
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
            OnComplete = function(_) --[[ Line: 7105 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end, 
            Expiration = l_Value_0
        }
    };
    local v756 = {};
    local v757 = {};
    local v758 = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?";
    local v759 = "(Honey Bee sounds concerned)";
    local v760 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?"
    };
    local v761 = nil;
    local v762 = nil;
    local v763 = "Honey Bee Wreath";
    local v764 = 0.5;
    local v765 = nil;
    local l_v763_0 = v763 --[[ copy: 13 -> 18 ]];
    local l_v764_0 = v764 --[[ copy: 14 -> 19 ]];
    local l_v765_0 = v765 --[[ copy: 15 -> 20 ]];
    local v769;
    do
        local l_v761_0, l_v762_0 = v761, v762;
        v769 = function() --[[ Line: 10 ]]
            -- upvalues: l_v763_0 (copy), l_v762_0 (ref), l_v761_0 (ref), l_v764_0 (copy), l_v765_0 (copy)
            local v772 = require(game.ReplicatedStorage.CameraTools);
            local v773 = game.Workspace.Toys[l_v763_0];
            if not l_v762_0 then
                l_v762_0 = "CameraTarget";
            end;
            local l_v773_FirstChild_0 = v773:FindFirstChild(l_v762_0);
            local l_Position_29 = l_v773_FirstChild_0.Position;
            if not l_v761_0 then
                l_v761_0 = "CameraPos";
            end;
            local l_WorldPosition_29 = l_v773_FirstChild_0:FindFirstChild(l_v761_0).WorldPosition;
            local v777 = v772.GetActiveCFrame();
            local v778 = CFrame.new(l_WorldPosition_29, l_Position_29);
            return (v772.Cutscenes.ZoomDisplay(v777, v778, l_v764_0 or 1, l_v765_0 or 9999999999999));
        end;
    end;
    v760.Cutscene = v769;
    v760.DelayPresses = 1;
    v769 = "(It's staring longingly towards the Honey Wreath)";
    v761 = "(Its buzz sounds woefully disappointed)";
    v762 = {
        Text = "Buzz bzz zuh... zz...", 
        EndCutscene = true
    };
    v763 = "ZUHZZ BUZZUH!";
    v6(v757, 1, v758, v759, v760, v769, v761, v762, v763);
    v756.Say = v757;
    v755.Start = v756;
    v755.Ongoing = nil;
    v756 = {};
    v757 = {};
    v758 = "Bzz zzuh zuh!";
    v759 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)"
    };
    v769 = nil;
    v761 = nil;
    v762 = "Honey Bee Wreath";
    v763 = nil;
    v764 = nil;
    local l_v762_1 = v762 --[[ copy: 12 -> 21 ]];
    local l_v763_1 = v763 --[[ copy: 13 -> 22 ]];
    local l_v764_1 = v764 --[[ copy: 14 -> 23 ]];
    do
        local l_v769_0, l_v761_1 = v769, v761;
        v760 = function() --[[ Line: 10 ]]
            -- upvalues: l_v762_1 (copy), l_v761_1 (ref), l_v769_0 (ref), l_v763_1 (copy), l_v764_1 (copy)
            local v784 = require(game.ReplicatedStorage.CameraTools);
            local v785 = game.Workspace.Toys[l_v762_1];
            if not l_v761_1 then
                l_v761_1 = "CameraTarget";
            end;
            local l_v785_FirstChild_0 = v785:FindFirstChild(l_v761_1);
            local l_Position_30 = l_v785_FirstChild_0.Position;
            if not l_v769_0 then
                l_v769_0 = "CameraPos";
            end;
            local l_WorldPosition_30 = l_v785_FirstChild_0:FindFirstChild(l_v769_0).WorldPosition;
            local v789 = v784.GetActiveCFrame();
            local v790 = CFrame.new(l_WorldPosition_30, l_Position_30);
            return (v784.Cutscenes.ZoomDisplay(v789, v790, l_v763_1 or 1, l_v764_1 or 9999999999999));
        end;
    end;
    v759.Cutscene = v760;
    v759.DelayPresses = 1;
    v759.Action = function() --[[ Line: 7145 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("HoneyBeeXmas25");
    end;
    v760 = "(Its smile grows more and more grotesquely wide)";
    v769 = {
        Text = "BUZZZUH!!", 
        Action = function() --[[ Line: 7152 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("HoneyBeeXmas25");
        end
    };
    v761 = "(Pure satisfaction can be felt in the bee's gaze)";
    v762 = "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.";
    v763 = {
        Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.", 
        EndCutscene = true
    };
    v764 = "(You aren't sure what the bee is trying to say)";
    v765 = "(But somehow you can sense that the Honey Wreath will now grant x2 honey)";
    local v791 = "(And that it'll summon a Lvl 20 Honey Bee with each use... maybe)";
    local v792 = "Buzz buzz!";
    v6(v757, 1, v758, v759, v760, v769, v761, v762, v763, v764, v765, v791, v792);
    v756.Say = v757;
    v755.Finish = v756;
    v745:AddOverrideEvent(v755);
end;
v7.InitBubbleBeeMan = function(v793) --[[ Line: 7182 ]] --[[ Name: InitBubbleBeeMan ]]
    -- upvalues: l_Value_0 (copy)
    local v794 = {
        {
            Type = "Give Presents", 
            Amount = 16
        }
    };
    v793:AddOverrideEvent({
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
                    "Bubble Bee ManXmas2025"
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
                            "Bubble Bee ManXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBubble Bee ManXmas2025", 
                Action = function(v795) --[[ Line: 7229 ]] --[[ Name: Action ]]
                    -- upvalues: v794 (copy)
                    local v796 = require(game.ServerStorage.PlayerTools);
                    if not v796.CheckStatReqs(v795, v794) then
                        return;
                    else
                        local v797 = v796.GetStats(v795);
                        if not v797 then
                            return;
                        else
                            v796.GivePresent(v795, "Bubble Bee ManXmas2025");
                            v796.Alert(v795, "\240\159\142\129 Bubble Bee Man has given you some gifts! \240\159\142\129", "Festive");
                            local v798 = {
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
                            local v799 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v801 in ipairs(v798) do
                                v801.Alert = true;
                                v801.Logged = true;
                                if v799.CanGive(v801, v797, v795) then
                                    v799.Give(v801, v797, v795);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 7282 ]] --[[ Name: Say ]]
                        -- upvalues: v794 (copy)
                        if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v794) then
                            return {
                                "Placeholder"
                            };
                        else
                            return {
                                "Placeholder"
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
    v793:AddEvent({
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
            Name = "BBMXmas25", 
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
                "Placeholder"
            }
        }, 
        Start = {
            Say = {
                "Placeholder"
            }
        }, 
        Ongoing = {
            Say = {
                "I'm spying on high profile politicians"
            }
        }, 
        Finish = {
            Say = {
                "Placeholder"
            }
        }
    });
end;
v7.InitSunBear = function(v803) --[[ Line: 8268 ]] --[[ Name: InitSunBear ]]
    -- upvalues: l_Value_0 (copy)
    v803:AddOverrideEvent({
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
                    "Sun BearXmas2025"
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
                            "Sun BearXmas2025"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentSun BearXmas2025", 
                Action = function(v804) --[[ Line: 8305 ]] --[[ Name: Action ]]
                    local v805 = require(game.ServerStorage.PlayerTools);
                    local v806 = v805.GetStats(v804);
                    if not v806 then
                        return;
                    else
                        v805.GivePresent(v804, "Sun BearXmas2025");
                        v805.Alert(v804, "\240\159\142\129 Sun Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v807 = {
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
                        local v808 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v810 in ipairs(v807) do
                            v810.Alert = true;
                            v810.Logged = true;
                            if v808.CanGive(v810, v806, v804) then
                                v808.Give(v810, v806, v804);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Placeholder"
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