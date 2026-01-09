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
local l_Value_0 = game.ReplicatedStorage.Xmas2024Deadline.Value;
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
                    "Mother BearXmas2024"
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
                            "Mother BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentMother BearXmas2024", 
                Action = function(v24) --[[ Line: 73 ]] --[[ Name: Action ]]
                    local v25 = require(game.ServerStorage.PlayerTools);
                    local v26 = v25.GetStats(v24);
                    if not v26 then
                        return;
                    else
                        v25.GivePresent(v24, "Mother BearXmas2024");
                        v25.Alert(v24, "\240\159\142\129 Mother Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v27 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "MoonCharm", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Gumdrops", 
                                Amount = 25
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
                        "Aww! It's a trendy tumbler that can keep my drinks cool!", 
                        "Or warm, considering it's winter...", 
                        "Or is it winter? I'm so confused!", 
                        "My cubs are away at summer camp, yet this place is covered in snow.", 
                        "That's ok though. I'm just greatful to have you around to share the Honeydays with.", 
                        "Now for your gifts! I got you a few things", 
                        "A [Gingerbread Bear], some [Gumdrops] and [Moon Charms]...", 
                        "And the [Stuffed Heart Ornament]!", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Strawberry Field", 
                        "And +10% Pollen from Bees!", 
                        "Merry Beesmas! Hope you enjoy those!", 
                        "I'm off to fill my tumbler with a strawberry spritz."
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
            Name = "MotherBearXmas24", 
            DisplayName = "Mother Bear's Gingerbread House", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Sunflower Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Rake", 
                    Amount = 5000, 
                    Desc = "Collect 5,000 Pollen with the Rake."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Treat", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Strawberry", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gumdrops", 
                    Amount = 1
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Mother Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "Treat", 
                        Amount = 50
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Mother Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "Strawberry", 
                        Amount = 25
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Mother Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "Gumdrops", 
                        Amount = 5
                    }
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
                    Type = "JellyBeans", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SmoothDice", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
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
    local v32 = {};
    local v33 = {};
    local v34 = "[Treats] are great for increasing your bond with your bees...";
    local v35 = "And they're also great for arts and crafts!";
    local v36 = "Every Beesmas, I use them to construct a Gingerbread House";
    local v37 = {
        Text = "But this year, I'm struggling to bring it all together."
    };
    local v38 = nil;
    local v39 = nil;
    local v40 = "Gingerbread House";
    local v41 = nil;
    local v42 = nil;
    local l_v40_0 = v40 --[[ copy: 13 -> 17 ]];
    local l_v41_0 = v41 --[[ copy: 14 -> 18 ]];
    local l_v42_0 = v42 --[[ copy: 15 -> 19 ]];
    local v46;
    do
        local l_v38_0, l_v39_0 = v38, v39;
        v46 = function() --[[ Line: 10 ]]
            -- upvalues: l_v40_0 (copy), l_v39_0 (ref), l_v38_0 (ref), l_v41_0 (copy), l_v42_0 (copy)
            local v49 = require(game.ReplicatedStorage.CameraTools);
            local v50 = game.Workspace.Toys[l_v40_0];
            if not l_v39_0 then
                l_v39_0 = "CameraTarget";
            end;
            local l_v50_FirstChild_0 = v50:FindFirstChild(l_v39_0);
            local l_Position_1 = l_v50_FirstChild_0.Position;
            if not l_v38_0 then
                l_v38_0 = "CameraPos";
            end;
            local l_WorldPosition_1 = l_v50_FirstChild_0:FindFirstChild(l_v38_0).WorldPosition;
            local v54 = v49.GetActiveCFrame();
            local v55 = CFrame.new(l_WorldPosition_1, l_Position_1);
            return (v49.Cutscenes.ZoomDisplay(v54, v55, l_v41_0 or 1, l_v42_0 or 9999999999999));
        end;
    end;
    v37.Cutscene = v46;
    v37.DelayPresses = 1;
    v46 = "If it's not too much to ask, would you mind helping me collect materials to finish it up?";
    v38 = "I'll need some [Treats], [Strawberries], and [Gumdrops].";
    v39 = "You can find them from collecting leaves in fields and defeating bugs like Ladybugs.";
    v40 = "Once you've gathered them up, we can finish building the Gingerbread House together!";
    v41 = "Let's hurry, because there may be some special Gingerbread guests waiting to move in.";
    v6(v33, 1, v34, v35, v36, v37, v46, v38, v39, v40, v41);
    v32.Say = v33;
    v31.Start = v32;
    v32 = {};
    v33 = {};
    v34 = "Yay! This is just enough to finish the Gingerbread House!";
    v35 = {
        Text = "Let's just stack it all together and..."
    };
    v37 = nil;
    v46 = nil;
    v38 = "Gingerbread House";
    v39 = nil;
    v40 = nil;
    local l_v38_1 = v38 --[[ copy: 11 -> 20 ]];
    local l_v39_1 = v39 --[[ copy: 12 -> 21 ]];
    local l_v40_1 = v40 --[[ copy: 13 -> 22 ]];
    do
        local l_v37_0, l_v46_0 = v37, v46;
        v36 = function() --[[ Line: 10 ]]
            -- upvalues: l_v38_1 (copy), l_v46_0 (ref), l_v37_0 (ref), l_v39_1 (copy), l_v40_1 (copy)
            local v61 = require(game.ReplicatedStorage.CameraTools);
            local v62 = game.Workspace.Toys[l_v38_1];
            if not l_v46_0 then
                l_v46_0 = "CameraTarget";
            end;
            local l_v62_FirstChild_0 = v62:FindFirstChild(l_v46_0);
            local l_Position_2 = l_v62_FirstChild_0.Position;
            if not l_v37_0 then
                l_v37_0 = "CameraPos";
            end;
            local l_WorldPosition_2 = l_v62_FirstChild_0:FindFirstChild(l_v37_0).WorldPosition;
            local v66 = v61.GetActiveCFrame();
            local v67 = CFrame.new(l_WorldPosition_2, l_Position_2);
            return (v61.Cutscenes.ZoomDisplay(v66, v67, l_v39_1 or 1, l_v40_1 or 9999999999999));
        end;
    end;
    v35.Cutscene = v36;
    v35.DelayPresses = 1;
    v35.Action = function() --[[ Line: 330 ]] --[[ Name: Action ]]
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("MotherBearXmas24");
    end;
    v36 = {
        Text = "There! Adorable enough to eat!", 
        Action = function() --[[ Line: 337 ]] --[[ Name: Action ]]
            require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("MotherBearXmas24");
        end
    };
    v37 = "But let's not. I've got a better snack in mind.";
    v46 = "Now that the Gingerbread House is complete, it will generate [Gingerbread Bears]!";
    v38 = "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].";
    v39 = "The [Gingerbread Bears] store up even if you forget to check the house.";
    v40 = "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!";
    v41 = "In addition, you can also use them to purchase special things in Bee Bear's Catalog.";
    v42 = "They're only here during this time of year, so be sure to stock up!";
    local v68 = "Thank you so much for your help! Enjoy and Happy Honeydays!";
    v6(v33, 1, v34, v35, v36, v37, v46, v38, v39, v40, v41, v42, v68);
    v32.Say = v33;
    v31.Finish = v32;
    v23:AddOverrideEvent(v31);
end;
v7.InitBlackBear = function(v69) --[[ Line: 387 ]] --[[ Name: InitBlackBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v69:AddOverrideEvent({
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
                    "Black BearXmas2024"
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
                            "Black BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBlack BearXmas2024", 
                Action = function(v70) --[[ Line: 423 ]] --[[ Name: Action ]]
                    local v71 = require(game.ServerStorage.PlayerTools);
                    local v72 = v71.GetStats(v70);
                    if not v72 then
                        return;
                    else
                        v71.GivePresent(v70, "Black BearXmas2024");
                        v71.Alert(v70, "\240\159\142\129 Black Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v73 = {
                            {
                                Category = "Eggs", 
                                Type = "JellyBeans", 
                                Amount = 5, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Micro-Converter", 
                                Amount = 5, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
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
                        local v74 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v76 in ipairs(v73) do
                            v76.Alert = true;
                            v76.Logged = true;
                            if v74.CanGive(v76, v72, v70) then
                                v74.Give(v76, v72, v70);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "You're the first person to bring me a [Present] this year", 
                        "Which is strange, because I talk to basically every beekeeper.", 
                        "I can't wait to see what you got me!", 
                        "...(krumple krumple)...", 
                        "Wow! A honey-scented bowling ball! No wonder this was sooo heavy.", 
                        "I didn't even know they made scented bowling balls.", 
                        "I've also never gone bowling. But now I'm going to give it a shot!", 
                        "Thanks a bunch! I got something for you as well: the [Honey Jar Ornament]!", 
                        "With this on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Sunflower Field", 
                        "and +5% Honey Per Pollen!", 
                        "That should help your honeymaking this Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Black Bear."
            }
        }
    });
    local v77 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "BlackBearXmas24", 
            DisplayName = "Black Bear's Honey Wreath", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 5000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Leaves", 
                    Amount = 10, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    UnitName = "Stickers", 
                    Tag = {
                        "Stickers", 
                        "AnyReceived"
                    }, 
                    Amount = 1, 
                    Description = "Collect a Sticker."
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000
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
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Honeysuckle", 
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
    local v78 = {};
    local v79 = {};
    local v80 = "Every year, us bears decorate the mountain for Beesmas!";
    local v81 = "We're each responsible for one decoration.";
    local v82 = "And each decoration, when complete, helps you beekeepers make more honey somehow!";
    local v83 = "My decoration is this...";
    local v84 = {
        Text = "The Honey Wreath! Or, it's supposed to be."
    };
    local v85 = nil;
    local v86 = nil;
    local v87 = "Honey Wreath";
    local v88 = nil;
    local v89 = nil;
    local l_v87_0 = v87 --[[ copy: 14 -> 19 ]];
    local l_v88_0 = v88 --[[ copy: 15 -> 20 ]];
    local l_v89_0 = v89 --[[ copy: 16 -> 21 ]];
    local v93;
    do
        local l_v85_0, l_v86_0 = v85, v86;
        v93 = function() --[[ Line: 10 ]]
            -- upvalues: l_v87_0 (copy), l_v86_0 (ref), l_v85_0 (ref), l_v88_0 (copy), l_v89_0 (copy)
            local v96 = require(game.ReplicatedStorage.CameraTools);
            local v97 = game.Workspace.Toys[l_v87_0];
            if not l_v86_0 then
                l_v86_0 = "CameraTarget";
            end;
            local l_v97_FirstChild_0 = v97:FindFirstChild(l_v86_0);
            local l_Position_3 = l_v97_FirstChild_0.Position;
            if not l_v85_0 then
                l_v85_0 = "CameraPos";
            end;
            local l_WorldPosition_3 = l_v97_FirstChild_0:FindFirstChild(l_v85_0).WorldPosition;
            local v101 = v96.GetActiveCFrame();
            local v102 = CFrame.new(l_WorldPosition_3, l_Position_3);
            return (v96.Cutscenes.ZoomDisplay(v101, v102, l_v88_0 or 1, l_v89_0 or 9999999999999));
        end;
    end;
    v84.Cutscene = v93;
    v84.DelayPresses = 1;
    v93 = "There's nothing really \"honey\" about it right now. Could you help me fix that?";
    v85 = {
        Text = "Once it's finished, it'll be way more pretty. And helpful!", 
        EndCutscene = true
    };
    v86 = "To finish the wreath, I'll need you to find one Sticker around the map.";
    v87 = "Stickers are decorative decals that can be stuck to your hive.";
    v88 = "Sometimes you'll find them on the walls of shops or buildings.";
    v89 = "They could be hidden just about anywhere! So keep an eye out.";
    local v103 = "It doesn't matter which Sticker you find, and I'll let you keep it.";
    local v104 = "It's more about the process. Let's get to decorating!";
    v6(v79, 1, v80, v81, v82, v83, v84, v93, v85, v86, v87, v88, v89, v103, v104);
    v78.Say = v79;
    v77.Start = v78;
    v77.Ongoing = nil;
    v78 = {};
    v79 = {};
    v80 = "That's all we need to finish the wreath!";
    v81 = {
        Text = "I'll just go ahead and stick them on..."
    };
    v83 = nil;
    v84 = nil;
    v93 = "Honey Wreath";
    v85 = nil;
    v86 = nil;
    local l_v93_0 = v93 --[[ copy: 11 -> 22 ]];
    local l_v85_1 = v85 --[[ copy: 12 -> 23 ]];
    local l_v86_1 = v86 --[[ copy: 13 -> 24 ]];
    do
        local l_v83_0, l_v84_0 = v83, v84;
        v82 = function() --[[ Line: 10 ]]
            -- upvalues: l_v93_0 (copy), l_v84_0 (ref), l_v83_0 (ref), l_v85_1 (copy), l_v86_1 (copy)
            local v110 = require(game.ReplicatedStorage.CameraTools);
            local v111 = game.Workspace.Toys[l_v93_0];
            if not l_v84_0 then
                l_v84_0 = "CameraTarget";
            end;
            local l_v111_FirstChild_0 = v111:FindFirstChild(l_v84_0);
            local l_Position_4 = l_v111_FirstChild_0.Position;
            if not l_v83_0 then
                l_v83_0 = "CameraPos";
            end;
            local l_WorldPosition_4 = l_v111_FirstChild_0:FindFirstChild(l_v83_0).WorldPosition;
            local v115 = v110.GetActiveCFrame();
            local v116 = CFrame.new(l_WorldPosition_4, l_Position_4);
            return (v110.Cutscenes.ZoomDisplay(v115, v116, l_v85_1 or 1, l_v86_1 or 9999999999999));
        end;
    end;
    v81.Cutscene = v82;
    v81.DelayPresses = 1;
    v81.Action = function() --[[ Line: 663 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BlackBearXmas24");
    end;
    v82 = "...(cut cut)...(snip snip)...";
    v83 = {
        Text = "Ta-dah! The Honey Wreath in all its glory!", 
        Action = function() --[[ Line: 670 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BlackBearXmas24");
        end
    };
    v84 = "Now that it's done, you can admire it once every 30 minutes.";
    v93 = "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!";
    v85 = {
        Text = "That'll certainly speed up your honeymaking.", 
        EndCutscene = true
    };
    v86 = "Things are starting to look festive around here!";
    v87 = "If you talk to the other bears, they'll have other Beesmas decorations to work on.";
    v88 = "Merry Beesmas!";
    v6(v79, 1, v80, v81, v82, v83, v84, v93, v85, v86, v87, v88);
    v78.Say = v79;
    v77.Finish = v78;
    v69:AddOverrideEvent(v77);
end;
v7.InitBrownBear = function(v117) --[[ Line: 722 ]] --[[ Name: InitBrownBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v117:AddOverrideEvent({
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
                    "Brown BearXmas2024"
                }
            }
        }, 
        Start = {
            Say = {
                "Man, it's REALLY cold this summer!"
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
                            "Brown BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBrown BearXmas2024", 
                Action = function(v118) --[[ Line: 760 ]] --[[ Name: Action ]]
                    local v119 = require(game.ServerStorage.PlayerTools);
                    local v120 = v119.GetStats(v118);
                    if not v120 then
                        return;
                    else
                        v119.GivePresent(v118, "Brown BearXmas2024");
                        v119.Alert(v118, "\240\159\142\129 Brown Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v121 = {
                            {
                                Category = "Eggs", 
                                Type = "RoyalJelly", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Whirligig", 
                                Amount = 20, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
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
                        local v122 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v124 in ipairs(v121) do
                            v124.Alert = true;
                            v124.Logged = true;
                            if v122.CanGive(v124, v120, v118) then
                                v122.Give(v124, v120, v118);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "You got something in that [Present] that could warm me up?", 
                        "...(krumple krumple)...", 
                        "Whoa! It's a 90 day membership to Beequinox, the bougiest bee-themed gym around!", 
                        "I think they've even got a steam room! That'll warm me up for sure.", 
                        "Is this you hinting that I need to work out more?", 
                        "Haha! Just playing. Thanks bud!", 
                        "Now check out what I got YOU: the [Royal Jelly Ornament]!", 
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
    local v125 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "BrownBearXmas24", 
            DisplayName = "Brown Bear's Stockings", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 200000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Rare Bee", 
                    Amount = 200000, 
                    Desc = "Collect 200,000 Pollen with Rare Bees."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ladybug", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Brick", 
                    Amount = 50
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Brown Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "FieldDice", 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Brown Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Green Check Mark", 
                            "Green Plus Sign"
                        }, 
                        Amount = 1
                    }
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
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Whirligig", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedExtract", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlueExtract", 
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
    local v126 = {};
    local v127 = {};
    local v128 = "Hey there bud! Merry Beesmas!";
    local v129 = "Or is it Summersmas? Things are weird this year.";
    local v130 = "Look at all this snow! Wouldn't it be great if we could warm up around a fire?";
    local v131 = {
        Text = "That's why I've set up this fireplace!"
    };
    local v132 = nil;
    local v133 = nil;
    local v134 = "Stockings";
    local v135 = nil;
    local v136 = nil;
    local l_v134_0 = v134 --[[ copy: 13 -> 21 ]];
    local l_v135_0 = v135 --[[ copy: 14 -> 22 ]];
    local l_v136_0 = v136 --[[ copy: 15 -> 23 ]];
    local v140;
    do
        local l_v132_0, l_v133_0 = v132, v133;
        v140 = function() --[[ Line: 10 ]]
            -- upvalues: l_v134_0 (copy), l_v133_0 (ref), l_v132_0 (ref), l_v135_0 (copy), l_v136_0 (copy)
            local v143 = require(game.ReplicatedStorage.CameraTools);
            local v144 = game.Workspace.Toys[l_v134_0];
            if not l_v133_0 then
                l_v133_0 = "CameraTarget";
            end;
            local l_v144_FirstChild_0 = v144:FindFirstChild(l_v133_0);
            local l_Position_5 = l_v144_FirstChild_0.Position;
            if not l_v132_0 then
                l_v132_0 = "CameraPos";
            end;
            local l_WorldPosition_5 = l_v144_FirstChild_0:FindFirstChild(l_v132_0).WorldPosition;
            local v148 = v143.GetActiveCFrame();
            local v149 = CFrame.new(l_WorldPosition_5, l_Position_5);
            return (v143.Cutscenes.ZoomDisplay(v148, v149, l_v135_0 or 1, l_v136_0 or 9999999999999));
        end;
    end;
    v131.Cutscene = v140;
    v131.DelayPresses = 1;
    v140 = "But it's just not Beesmas without Stocking on the mantle...";
    v132 = "If you help me stuff some Stockings, I'll have some special rewards for you!";
    v133 = {
        Text = "It'll be fun! Sound like a deal?", 
        EndCutscene = true
    };
    v134 = "For this quest, you'll need to collect [Brick] tokens.";
    v135 = "Those can only be found through the portal near the Stump Field.";
    v136 = "HEY! You're paying attention, right? This is important, don't want you to get lost.";
    local v150 = "The portal to the Retro Swarm Challenge is past the Stump Field, behind the Pineapple Patch in the 10 Bee Zone.";
    local v151 = "Once you're in there, join a team and defeat some monsters and Brick Blooms!";
    local v152 = "You'll also need to find me a specific Sticker.";
    local v153 = "Look up the Sticker in the Sticker Index to see where it can be found.";
    local v154 = "Lets stuff those Stockings and get that fireplace rolling! Good luck!";
    v6(v127, 1, v128, v129, v130, v131, v140, v132, v133, v134, v135, v136, v150, v151, v152, v153, v154);
    v126.Say = v127;
    v125.Start = v126;
    v125.Ongoing = nil;
    v126 = {};
    v127 = {};
    v128 = "That's all we need. Let's stuff those Stockings!";
    v129 = "...(crump crump)...";
    v130 = {
        Text = "And now let's hang em up!"
    };
    v140 = nil;
    v132 = nil;
    v133 = "Stockings";
    v134 = nil;
    v135 = nil;
    local l_v133_1 = v133 --[[ copy: 12 -> 24 ]];
    local l_v134_1 = v134 --[[ copy: 13 -> 25 ]];
    local l_v135_1 = v135 --[[ copy: 14 -> 26 ]];
    do
        local l_v140_0, l_v132_1 = v140, v132;
        v131 = function() --[[ Line: 10 ]]
            -- upvalues: l_v133_1 (copy), l_v132_1 (ref), l_v140_0 (ref), l_v134_1 (copy), l_v135_1 (copy)
            local v160 = require(game.ReplicatedStorage.CameraTools);
            local v161 = game.Workspace.Toys[l_v133_1];
            if not l_v132_1 then
                l_v132_1 = "CameraTarget";
            end;
            local l_v161_FirstChild_0 = v161:FindFirstChild(l_v132_1);
            local l_Position_6 = l_v161_FirstChild_0.Position;
            if not l_v140_0 then
                l_v140_0 = "CameraPos";
            end;
            local l_WorldPosition_6 = l_v161_FirstChild_0:FindFirstChild(l_v140_0).WorldPosition;
            local v165 = v160.GetActiveCFrame();
            local v166 = CFrame.new(l_WorldPosition_6, l_Position_6);
            return (v160.Cutscenes.ZoomDisplay(v165, v166, l_v134_1 or 1, l_v135_1 or 9999999999999));
        end;
    end;
    v130.Cutscene = v131;
    v130.DelayPresses = 1;
    v130.Action = function() --[[ Line: 999 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BrownBearXmas24");
    end;
    v131 = {
        Text = "Alright! Now that's what I call a fireplace!", 
        Action = function() --[[ Line: 1005 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BrownBearXmas24");
        end
    };
    v140 = "There's a little bit of everything in those Stockings.";
    v132 = "Now that there up there, you can use them once every hour.";
    v133 = "You'll get 3 suprises each time, and you never know what they'll be!";
    v134 = "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.";
    v135 = {
        Text = "Thanks for the help bud! Happy Honeydays!", 
        EndCutscene = true
    };
    v6(v127, 1, v128, v129, v130, v131, v140, v132, v133, v134, v135);
    v126.Say = v127;
    v125.Finish = v126;
    v117:AddOverrideEvent(v125);
end;
v7.InitPandaBear = function(v167) --[[ Line: 1053 ]] --[[ Name: InitPandaBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v167:AddOverrideEvent({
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
                    "Panda BearXmas2024"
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
                            "Panda BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPanda BearXmas2024", 
                Action = function(v168) --[[ Line: 1092 ]] --[[ Name: Action ]]
                    local v169 = require(game.ServerStorage.PlayerTools);
                    local v170 = v169.GetStats(v168);
                    if not v170 then
                        return;
                    else
                        v169.GivePresent(v168, "Panda BearXmas2024");
                        v169.Alert(v168, "\240\159\142\129 Panda Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v171 = {
                            {
                                Category = "Eggs", 
                                Type = "AntPass", 
                                Amount = 3, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Stinger", 
                                Amount = 10
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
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
                        local v172 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v174 in ipairs(v171) do
                            v174.Alert = true;
                            v174.Logged = true;
                            if v172.CanGive(v174, v170, v168) then
                                v172.Give(v174, v170, v168);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A gift? Well, thank you. I'll open it now.", 
                        "...(krumple krumple)...", 
                        "WHOA! A [Rose Headband Beequip] with a +9% Bee Attack Hive Bonus!", 
                        "I didn't even know they got that high.", 
                        "I don't have any bees that can equip this, but I'll lend this out to beekeepers in need.", 
                        "I got you something as well. It's the [Boxing Glove Ornament].", 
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
    local v175 = {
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
            Name = "PandaBearXmas24", 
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
                    MonsterType = "Zombie", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Snowflake", 
                    Amount = 25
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
                        Type = "Stinger", 
                        Amount = 10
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
                    Amount = 250000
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
                    Type = "FieldDice", 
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
                    Category = "Eggs", 
                    Type = "AntPass", 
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
    local v176 = {};
    local v177 = {};
    local v178 = "Beesmas is fun, sure, but DON'T let your guard down.";
    local v179 = "The baddies don't rest for the honeydays, and neither should we!";
    local v180 = {
        Text = "That's why I'm working on something that will toughen you and your bees up."
    };
    local v181 = nil;
    local v182 = nil;
    local v183 = "Snowbear";
    local v184 = nil;
    local v185 = nil;
    local l_v183_0 = v183 --[[ copy: 12 -> 22 ]];
    local l_v184_0 = v184 --[[ copy: 13 -> 23 ]];
    local l_v185_0 = v185 --[[ copy: 14 -> 24 ]];
    local v189;
    do
        local l_v181_0, l_v182_0 = v181, v182;
        v189 = function() --[[ Line: 10 ]]
            -- upvalues: l_v183_0 (copy), l_v182_0 (ref), l_v181_0 (ref), l_v184_0 (copy), l_v185_0 (copy)
            local v192 = require(game.ReplicatedStorage.CameraTools);
            local v193 = game.Workspace.Toys[l_v183_0];
            if not l_v182_0 then
                l_v182_0 = "CameraTarget";
            end;
            local l_v193_FirstChild_0 = v193:FindFirstChild(l_v182_0);
            local l_Position_7 = l_v193_FirstChild_0.Position;
            if not l_v181_0 then
                l_v181_0 = "CameraPos";
            end;
            local l_WorldPosition_7 = l_v193_FirstChild_0:FindFirstChild(l_v181_0).WorldPosition;
            local v197 = v192.GetActiveCFrame();
            local v198 = CFrame.new(l_WorldPosition_7, l_Position_7);
            return (v192.Cutscenes.ZoomDisplay(v197, v198, l_v184_0 or 1, l_v185_0 or 9999999999999));
        end;
    end;
    v180.Cutscene = v189;
    v180.DelayPresses = 1;
    v189 = "It's a Snowbear. Or it will be, once we finish a few things up.";
    v181 = "Complete this quest, and it'll spring to life ready to FIGHT.";
    v182 = {
        Text = "No time to waste so lets get to work.", 
        EndCutscene = true
    };
    v183 = "First things first, you'll need to defeat some Spiders and Zombies.";
    v184 = "Zombies can ONLY be found in the Retro Swarm Challenge through the purple portal near the Stump Field.";
    v185 = "Their undead essense will instill the Snowbear with pure rage.";
    local v199 = "And that's exactly what we need to test your bees to the max.";
    v6(v177, 1, v178, v179, v180, v189, v181, v182, v183, v184, v185, v199);
    v176.Say = v177;
    v175.Start = v176;
    v175.Ongoing = nil;
    v176 = {};
    v177 = {};
    v178 = "Good work. This is everything we need.";
    v179 = {
        Text = "50 [Snowflakes] for the ears..."
    };
    v189 = nil;
    v181 = nil;
    v182 = "Snowbear";
    v183 = nil;
    v184 = nil;
    local l_v182_1 = v182 --[[ copy: 11 -> 25 ]];
    local l_v183_1 = v183 --[[ copy: 12 -> 26 ]];
    local l_v184_1 = v184 --[[ copy: 13 -> 27 ]];
    do
        local l_v189_0, l_v181_1 = v189, v181;
        v180 = function() --[[ Line: 10 ]]
            -- upvalues: l_v182_1 (copy), l_v181_1 (ref), l_v189_0 (ref), l_v183_1 (copy), l_v184_1 (copy)
            local v205 = require(game.ReplicatedStorage.CameraTools);
            local v206 = game.Workspace.Toys[l_v182_1];
            if not l_v181_1 then
                l_v181_1 = "CameraTarget";
            end;
            local l_v206_FirstChild_0 = v206:FindFirstChild(l_v181_1);
            local l_Position_8 = l_v206_FirstChild_0.Position;
            if not l_v189_0 then
                l_v189_0 = "CameraPos";
            end;
            local l_WorldPosition_8 = l_v206_FirstChild_0:FindFirstChild(l_v189_0).WorldPosition;
            local v210 = v205.GetActiveCFrame();
            local v211 = CFrame.new(l_WorldPosition_8, l_Position_8);
            return (v205.Cutscenes.ZoomDisplay(v210, v211, l_v183_1 or 1, l_v184_1 or 9999999999999));
        end;
    end;
    v179.Cutscene = v180;
    v179.DelayPresses = 1;
    v179.Action = function() --[[ Line: 1315 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PandaBearXmas24");
    end;
    v180 = "2 [Blueberries] for the eyes...";
    v189 = "10 [Stingers] for the arms and teeth...";
    v181 = "5 Spider Souls for that hunting spirit...";
    v182 = {
        Text = "And 50 Zombie Undead Essences to animate the non-living into a fighting machine!", 
        Action = function() --[[ Line: 1324 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PandaBearXmas24");
        end
    };
    v183 = "OK! The Snowbear is ready for action!";
    v184 = "Now you'll be able to summon a Snowbear in the Spider Field once every 90 minutes.";
    v185 = "You'll have 60 seconds to defeat it before it melts, so be prepared.";
    v199 = "They're as TOUGH as they are cold. You may even need some friends to back you up.";
    local v212 = "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.";
    local v213 = "They'll just keep growing, leveling up, and getting stronger.";
    local v214 = "That makes them the perfect punching bags for putting your bees to the test.";
    local v215 = "Oh, and they're also a great source of [Snowflakes]";
    local v216 = "The higher level your Snowbear, the more [Snowflakes] you'll get by defeating it.";
    local v217 = {
        Text = "Now train. The safety of Beesmas depends on it.", 
        EndCutscene = true
    };
    v6(v177, 1, v178, v179, v180, v189, v181, v182, v183, v184, v185, v199, v212, v213, v214, v215, v216, v217);
    v176.Say = v177;
    v175.Finish = v176;
    v167:AddOverrideEvent(v175);
end;
v7.InitScienceBear = function(v218) --[[ Line: 1384 ]] --[[ Name: InitScienceBear ]]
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
                    "Science BearXmas2024"
                }
            }
        }, 
        Start = {
            Say = {
                "Beesmas in July? How peculiar..."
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
                            "Science BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentScience BearXmas2024", 
                Action = function(v219) --[[ Line: 1426 ]] --[[ Name: Action ]]
                    local v220 = require(game.ServerStorage.PlayerTools);
                    local v221 = v220.GetStats(v219);
                    if not v221 then
                        return;
                    else
                        v220.GivePresent(v219, "Science BearXmas2024");
                        v220.Alert(v219, "\240\159\142\129 Science Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v222 = {
                            {
                                Category = "Eggs", 
                                Type = "Neonberry", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Enzymes", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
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
                        "Time has been operating rather strangely this year.", 
                        "Somehow the seasons have swapped! Could the passage of time itself be altering?", 
                        "Time-dilation? Climate change? What gives?", 
                        "Either way, we still need to exchange our Beesmas [Presents].", 
                        "I'll open mine first!", 
                        "...(krumple krumple)...", 
                        "Fascinating! An intricate poster displaying every bee type discovered so far!", 
                        "Oh, but on closer inspection, some of these don't look right...", 
                        "In fact, some are missing wings, and others are in strange, organic, non-cube shapes!", 
                        "Surely this poster was generated by AI. How interesting!", 
                        "I'd be curious to know the prompt you used. Thank you!", 
                        "Now, for you, I've got something very special: the [Conical Flask Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Pineapple Patch", 
                        "And +25% Convert Rate at the Hive!", 
                        "That should speed up the conversion process considerably.", 
                        "However, it won't apply to conversion that occurs in the flower fields.", 
                        "Thanks again for all your help. Happy Honeydays!", 
                        "Now if you'll excuse me, I'm going to investigate this Summer Beesmas phenomenon further..."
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
            Name = "ScienceBearXmas24", 
            DisplayName = "Science Bear's Beesmas Lights", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 2997924
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 654321
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Pulsar", 
                    Amount = 65536, 
                    Desc = "Collect 65,536 Pollen with the Pulsar."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Happenings", 
                        "ChasedFireflies"
                    }, 
                    Amount = 77, 
                    Description = "Chase 77 Fireflies."
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Science Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "MoonCharm", 
                        Amount = 25
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Science Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "Neonberry", 
                        Amount = 5
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Science Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Simple Sun", 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Science Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Traffic Light", 
                        Amount = 1
                    }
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
                    Amount = 3275822
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glue", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Whirligig", 
                    Amount = 3, 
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
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v226) --[[ Line: 1620 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerAbilitiesManager).Add(v226, "Beesmas Lights");
            end, 
            Expiration = l_Value_0
        }
    };
    local v228 = {};
    local v229 = {};
    local v230 = "Isn't it fascinating - Beesmas in July!";
    local v231 = "And seemingly without a cause. Rather concerning.";
    local v232 = "Neverless, there must be an answer. I'd typically look into it - but I'm a bit busy at the moment.";
    local v233 = {
        Text = "You see, It's my duty each year to string up Beesmas lights on the mountain."
    };
    local v234 = nil;
    local v235 = nil;
    local v236 = "Beesmas Lights Switch";
    local v237 = nil;
    local v238 = nil;
    local l_v236_0 = v236 --[[ copy: 13 -> 16 ]];
    local l_v237_0 = v237 --[[ copy: 14 -> 17 ]];
    local v241;
    do
        local l_v234_0, l_v235_0 = v234, v235;
        v241 = function() --[[ Line: 10 ]]
            -- upvalues: l_v236_0 (copy), l_v235_0 (ref), l_v234_0 (ref), l_v237_0 (copy), v238 (copy)
            local v244 = require(game.ReplicatedStorage.CameraTools);
            local v245 = game.Workspace.Toys[l_v236_0];
            if not l_v235_0 then
                l_v235_0 = "CameraTarget";
            end;
            local l_v245_FirstChild_0 = v245:FindFirstChild(l_v235_0);
            local l_Position_9 = l_v245_FirstChild_0.Position;
            if not l_v234_0 then
                l_v234_0 = "CameraPos";
            end;
            local l_WorldPosition_9 = l_v245_FirstChild_0:FindFirstChild(l_v234_0).WorldPosition;
            local v249 = v244.GetActiveCFrame();
            local v250 = CFrame.new(l_WorldPosition_9, l_Position_9);
            return (v244.Cutscenes.ZoomDisplay(v249, v250, l_v237_0 or 1, v238 or 9999999999999));
        end;
    end;
    v233.Cutscene = v241;
    v233.DelayPresses = 1;
    v241 = "I've hung them up, but I'm having difficulties getting them to turn on.";
    v234 = "I believe I've identified the source malfunction, but I need some items for the repair job.";
    v235 = {
        Text = "Could you gather them for me? Let's illuminate the mountain together!", 
        EndCutscene = true
    };
    v6(v229, 1, v230, v231, v232, v233, v241, v234, v235);
    v228.Say = v229;
    v227.Start = v228;
    v227.Ongoing = nil;
    v228 = {};
    v229 = {};
    v230 = "Fantastic! That's everything I need to get these lights operational.";
    v231 = {
        Text = "Just a moment ...(twist twist)...(click clack)..."
    };
    v233 = nil;
    v241 = nil;
    v234 = "Beesmas Lights Switch";
    v235 = nil;
    v236 = nil;
    local l_v234_1 = v234 --[[ copy: 11 -> 18 ]];
    local l_v235_1 = v235 --[[ copy: 12 -> 19 ]];
    local l_v236_1 = v236 --[[ copy: 13 -> 20 ]];
    do
        local l_v233_0, l_v241_0 = v233, v241;
        v232 = function() --[[ Line: 10 ]]
            -- upvalues: l_v234_1 (copy), l_v241_0 (ref), l_v233_0 (ref), l_v235_1 (copy), l_v236_1 (copy)
            local v256 = require(game.ReplicatedStorage.CameraTools);
            local v257 = game.Workspace.Toys[l_v234_1];
            if not l_v241_0 then
                l_v241_0 = "CameraTarget";
            end;
            local l_v257_FirstChild_0 = v257:FindFirstChild(l_v241_0);
            local l_Position_10 = l_v257_FirstChild_0.Position;
            if not l_v233_0 then
                l_v233_0 = "CameraPos";
            end;
            local l_WorldPosition_10 = l_v257_FirstChild_0:FindFirstChild(l_v233_0).WorldPosition;
            local v261 = v256.GetActiveCFrame();
            local v262 = CFrame.new(l_WorldPosition_10, l_Position_10);
            return (v256.Cutscenes.ZoomDisplay(v261, v262, l_v235_1 or 1, l_v236_1 or 9999999999999));
        end;
    end;
    v231.Cutscene = v232;
    v231.DelayPresses = 1;
    v231.Action = function() --[[ Line: 1693 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("ScienceBearXmas24");
    end;
    v232 = {
        Text = "Ah ha! They're on!", 
        Action = function() --[[ Line: 1700 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("ScienceBearXmas24");
        end
    };
    v233 = "With the Beesmas Lights working, they can occasionally spawn \240\159\140\159 Falling Beesmas Lights \240\159\140\159 as you gather!";
    v241 = "You can see where they're going to fall marked as glowing green disks.";
    v234 = "If you catch them, they'll convert pollen in your bag to honey, and give you a short x2 pollen boost!";
    v235 = {
        Text = "Beesmas Decorations aren't just for looks - they're great for productivity as well.", 
        EndCutscene = true
    };
    v236 = "Now that that's complete, I'll investigate this strange seasonal distruption.";
    v237 = "Thank you, and Merry Beesmas, apparently!";
    v6(v229, 1, v230, v231, v232, v233, v241, v234, v235, v236, v237);
    v228.Say = v229;
    v227.Finish = v228;
    v218:AddOverrideEvent(v227);
end;
v7.InitPolarBear = function(v263) --[[ Line: 1762 ]] --[[ Name: InitPolarBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v263:AddOverrideEvent({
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
                    "Polar BearXmas2024"
                }
            }
        }, 
        Start = {
            Say = {
                "I was worried it wasn't going to snow at all this year..."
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
                            "Polar BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentPolar BearXmas2024", 
                Action = function(v264) --[[ Line: 1803 ]] --[[ Name: Action ]]
                    local v265 = require(game.ServerStorage.PlayerTools);
                    local v266 = v265.GetStats(v264);
                    if not v266 then
                        return;
                    else
                        v265.GivePresent(v264, "Polar BearXmas2024");
                        v265.Alert(v264, "\240\159\142\129 Polar Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v267 = {
                            {
                                Category = "Eggs", 
                                Type = "SoftWax", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Oil", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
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
                        local v268 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v270 in ipairs(v267) do
                            v270.Alert = true;
                            v270.Logged = true;
                            if v268.CanGive(v270, v266, v264) then
                                v268.Give(v270, v266, v264);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Bee Bear is my cousin, and he's been eccentric from the start.", 
                        "Something's been up with him, and I wonder if that's why Beesmas is so late.", 
                        "Or, early? I don't even know anymore. He operates by his own rules.", 
                        "And apparently he also rules the weather! He's sure got some crazy technology up his sleeves.", 
                        "Anyways, let's see what you brought me!", 
                        "...(krumple krumple)...", 
                        "Niiiice! It's a bottle of Truffle Oil!", 
                        "This will really spruce up my dishes with an earthy, umami flavor!", 
                        "How many Puffshrooms did you have to pop to get this?", 
                        "Thank you! Now for your present: the [Cast Iron Skillet Ornament]!", 
                        "With this on the tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Pumpkin Patch", 
                        "And +10% White Field Capacity!", 
                        "Thanks for humoring my cousin, and good luck with all his Sticker quests!", 
                        "Happy Honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Polar Bear."
            }
        }
    });
    local v271 = {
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
            Name = "PolarBearXmas24", 
            DisplayName = "Polar Bear's Beesmas Feast", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pumpkin Patch", 
                    Amount = 8000000
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Amount = 50
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Polar Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "SunflowerSeed", 
                        Amount = 100
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Polar Bear", 
                    Pack = {
                        Category = "Eggs", 
                        Type = "Bitterberry", 
                        Amount = 25
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Polar Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Rubber Duck", 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Polar Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Wishbone", 
                            "Giraffe"
                        }, 
                        Amount = 1
                    }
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
                    Amount = 15
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 500
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "HardWax", 
                    Amount = 3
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
    local v272 = {};
    local v273 = {};
    local v274 = "So... funny thing";
    local v275 = "I actually cooked up an entire Beesmas Feast about 6 months ago.";
    local v276 = "It was all ready to go, and then I get a call from Bee Bear:";
    local v277 = "\"Ho ho ho-ld off on the feast! It's unnecessary and I haven't time to elaborate, ho ho!\"";
    local v278 = "And then he hung up. Something like that.";
    local v279 = "I would have been mad, except I was realllly hungry. So I just ate it all myself.";
    local v280 = {
        Text = "And now suddenly it looks like Beesmas is back, and I have to cook it all over again."
    };
    local v281 = nil;
    local v282 = nil;
    local v283 = "Beesmas Feast";
    local v284 = nil;
    local v285 = nil;
    local l_v283_0 = v283 --[[ copy: 16 -> 22 ]];
    local l_v284_0 = v284 --[[ copy: 17 -> 23 ]];
    local l_v285_0 = v285 --[[ copy: 18 -> 24 ]];
    local v289;
    do
        local l_v281_0, l_v282_0 = v281, v282;
        v289 = function() --[[ Line: 10 ]]
            -- upvalues: l_v283_0 (copy), l_v282_0 (ref), l_v281_0 (ref), l_v284_0 (copy), l_v285_0 (copy)
            local v292 = require(game.ReplicatedStorage.CameraTools);
            local v293 = game.Workspace.Toys[l_v283_0];
            if not l_v282_0 then
                l_v282_0 = "CameraTarget";
            end;
            local l_v293_FirstChild_0 = v293:FindFirstChild(l_v282_0);
            local l_Position_11 = l_v293_FirstChild_0.Position;
            if not l_v281_0 then
                l_v281_0 = "CameraPos";
            end;
            local l_WorldPosition_11 = l_v293_FirstChild_0:FindFirstChild(l_v281_0).WorldPosition;
            local v297 = v292.GetActiveCFrame();
            local v298 = CFrame.new(l_WorldPosition_11, l_Position_11);
            return (v292.Cutscenes.ZoomDisplay(v297, v298, l_v284_0 or 1, l_v285_0 or 9999999999999));
        end;
    end;
    v280.Cutscene = v289;
    v280.DelayPresses = 1;
    v289 = "This will be hard because some ingredients are out of season. Could you help me gather them?";
    v281 = "The sooner you do, the faster we can dig in!";
    v6(v273, 1, v274, v275, v276, v277, v278, v279, v280, v289, v281);
    v272.Say = v273;
    v271.Start = v272;
    v271.Ongoing = nil;
    v272 = {};
    v273 = {};
    v274 = "You actually managed to find all the ingredients? Let's go!";
    v275 = "I'll get out my knives and fire up the oven. Time to cook!";
    v276 = {
        Text = "...(chop)...(chop)..."
    };
    v278 = nil;
    v279 = nil;
    v280 = "Beesmas Feast";
    v289 = nil;
    v281 = nil;
    local l_v280_0 = v280 --[[ copy: 12 -> 25 ]];
    local l_v289_0 = v289 --[[ copy: 13 -> 26 ]];
    local l_v281_1 = v281 --[[ copy: 14 -> 27 ]];
    do
        local l_v278_0, l_v279_0 = v278, v279;
        v277 = function() --[[ Line: 10 ]]
            -- upvalues: l_v280_0 (copy), l_v279_0 (ref), l_v278_0 (ref), l_v289_0 (copy), l_v281_1 (copy)
            local v304 = require(game.ReplicatedStorage.CameraTools);
            local v305 = game.Workspace.Toys[l_v280_0];
            if not l_v279_0 then
                l_v279_0 = "CameraTarget";
            end;
            local l_v305_FirstChild_0 = v305:FindFirstChild(l_v279_0);
            local l_Position_12 = l_v305_FirstChild_0.Position;
            if not l_v278_0 then
                l_v278_0 = "CameraPos";
            end;
            local l_WorldPosition_12 = l_v305_FirstChild_0:FindFirstChild(l_v278_0).WorldPosition;
            local v309 = v304.GetActiveCFrame();
            local v310 = CFrame.new(l_WorldPosition_12, l_Position_12);
            return (v304.Cutscenes.ZoomDisplay(v309, v310, l_v289_0 or 1, l_v281_1 or 9999999999999));
        end;
    end;
    v276.Cutscene = v277;
    v276.DelayPresses = 1;
    v276.Action = function() --[[ Line: 2059 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("PolarBearXmas24");
    end;
    v277 = "...(sizzle)...";
    v278 = "Hmm, needs a little honey...";
    v279 = "...(dash dash)...";
    v280 = "...(stir)...";
    v289 = "No! Too much honey!";
    v281 = "...(splash splash)...";
    v282 = "...(chop)...";
    v283 = "You can't rush culinary perfection.";
    v284 = "...(stir)...";
    v285 = "...(stir stir)...";
    local v311 = "...(chop)...(stir)...";
    local v312 = {
        Text = "(ding!) All done!", 
        Action = function() --[[ Line: 2077 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("PolarBearXmas24");
        end
    };
    local v313 = "A big ol' turkey and treat dinner made special for the Honeydays.";
    v6(v273, 1, v274, v275, v276, v277, v278, v279, v280, v289, v281, v282, v283, v284, v285, v311, v312, v313);
    v274 = "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v275 = "It will grant Bond to ALL your bees, and make them very happy!";
    v276 = "In addition, it'll give you a variety of treats, including [Bitterberries]!";
    v277 = "If you want larger servings, you'll need more Polar Power from completing my quests.";
    v278 = "The more Polar Power you have, the better your rewards from Beesmas Feast will be!";
    v279 = {
        Text = "Thanks for saving the day!", 
        EndCutscene = true
    };
    v280 = "And for being my sous-chef! Merry Beesmas!";
    v6(v273, 17, v274, v275, v276, v277, v278, v279, v280);
    v272.Say = v273;
    v271.Finish = v272;
    v263:AddOverrideEvent(v271);
end;
v7.InitBuckoBee = function(v314) --[[ Line: 2144 ]] --[[ Name: InitBuckoBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v314:AddOverrideEvent({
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
                    "Gifted Bucko BeeXmas2024"
                }
            }
        }, 
        Start = {
            Say = {
                "Look at all that beautiful snow!"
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
                            "Gifted Bucko BeeXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Bucko BeeXmas2024", 
                Action = function(v315) --[[ Line: 2183 ]] --[[ Name: Action ]]
                    local v316 = require(game.ServerStorage.PlayerTools);
                    local v317 = v316.GetStats(v315);
                    if not v317 then
                        return;
                    else
                        v316.GivePresent(v315, "Gifted Bucko BeeXmas2024");
                        v316.Alert(v315, "\240\159\142\129 Gifted Bucko Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v318 = {
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "BlueExtract", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "SmoothDice", 
                                Amount = 5, 
                                IgnoreCap = true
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
                        local v319 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v321 in ipairs(v318) do
                            v321.Alert = true;
                            v321.Logged = true;
                            if v319.CanGive(v321, v317, v315) then
                                v319.Give(v321, v317, v315);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "You brought me a [Present]? Now that's what I call cool.", 
                        "I'll go ahead and open it up!", 
                        "...(krumple krumple)...", 
                        "What is this thing? Oh, an automatic bubble blower!", 
                        "Wow, with one of these, my boosts will be better than ever!", 
                        "We might just break the Pop Star record with this.", 
                        "Guess I don't need any Bubble or Tadpole Bees around anymore!", 
                        "Just kidding, haha. Thanks for the thoughtful gift!", 
                        "I also got you something: the [Snowman Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Blue Flower Field and Pine Tree Forest", 
                        "and +15% Pollen from Bubbles!", 
                        "Enjoy it! And have a merry blue Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Bucko Bee."
            }
        }
    });
    local v322 = {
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
            Name = "BuckoXmas24", 
            DisplayName = "Bucko Bee's Snow Machine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Color = "Blue", 
                    Amount = 10000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bubble Wand", 
                    Amount = 5000000, 
                    Desc = "Collect 5,000,000 Pollen with the Bubble Wand."
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Brick Field", 
                    Amount = 10000000, 
                    Challenge = true
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Blue Clay Planter", 
                    Amount = 30, 
                    DisplayAsFrom = "Blue Clay Planters"
                }, 
                {
                    Type = "Pop Bubbles", 
                    Amount = 1000
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Bucko Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Simple Cloud", 
                            "Small Dandelion", 
                            "Simple Mountain"
                        }, 
                        Amount = {
                            5, 
                            5, 
                            3
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Bucko Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Bubble Wand", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Bucko Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Blue Square", 
                            "Window"
                        }, 
                        Amount = {
                            1, 
                            2
                        }
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 50000000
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
                    Type = "StarJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Beequip", 
                    Type = "Snowglobe", 
                    Amount = 1, 
                    Quality = {
                        0.6, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "LoadedDice", 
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
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v323 = {};
    local v324 = {};
    local v325 = "Beesmas in the summer has been a real blessing for us Blue Bees.";
    local v326 = "We can't stand the heat or humidity. So we're thrilled about this change of pace.";
    local v327 = {
        Text = "But things can always get cooler! That's why we're working on this."
    };
    local v328 = nil;
    local v329 = nil;
    local v330 = "Snow Machine";
    local v331 = nil;
    local v332 = nil;
    local l_v330_0 = v330 --[[ copy: 12 -> 15 ]];
    local l_v331_0 = v331 --[[ copy: 13 -> 16 ]];
    local v335;
    do
        local l_v328_0, l_v329_0 = v328, v329;
        v335 = function() --[[ Line: 10 ]]
            -- upvalues: l_v330_0 (copy), l_v329_0 (ref), l_v328_0 (ref), l_v331_0 (copy), v332 (copy)
            local v338 = require(game.ReplicatedStorage.CameraTools);
            local v339 = game.Workspace.Toys[l_v330_0];
            if not l_v329_0 then
                l_v329_0 = "CameraTarget";
            end;
            local l_v339_FirstChild_0 = v339:FindFirstChild(l_v329_0);
            local l_Position_13 = l_v339_FirstChild_0.Position;
            if not l_v328_0 then
                l_v328_0 = "CameraPos";
            end;
            local l_WorldPosition_13 = l_v339_FirstChild_0:FindFirstChild(l_v328_0).WorldPosition;
            local v343 = v338.GetActiveCFrame();
            local v344 = CFrame.new(l_WorldPosition_13, l_Position_13);
            return (v338.Cutscenes.ZoomDisplay(v343, v344, l_v331_0 or 1, v332 or 9999999999999));
        end;
    end;
    v327.Cutscene = v335;
    v327.DelayPresses = 1;
    v335 = "It's a Snow Machine that'll let us summon Snow Storms on command!";
    v328 = "Unfortunately, construction is still under way.";
    v329 = "If you and your swarm pitch in, we should have it operational in no time.";
    v330 = {
        Text = "Let's take this summertime Beesmas from cool to coldest!", 
        EndCutscene = true
    };
    v6(v324, 1, v325, v326, v327, v335, v328, v329, v330);
    v323.Say = v324;
    v322.Start = v323;
    v322.Ongoing = nil;
    v323 = {};
    v324 = {};
    v325 = "That's everything we need to fix this Snow Machine right up!";
    v326 = {
        Text = "Just a few more adjustments and..."
    };
    v335 = nil;
    v328 = nil;
    v329 = "Snow Machine";
    v330 = nil;
    v331 = nil;
    local l_v329_1 = v329 --[[ copy: 11 -> 17 ]];
    local l_v330_1 = v330 --[[ copy: 12 -> 18 ]];
    do
        local l_v335_0, l_v328_1 = v335, v328;
        v327 = function() --[[ Line: 10 ]]
            -- upvalues: l_v329_1 (copy), l_v328_1 (ref), l_v335_0 (ref), l_v330_1 (copy), v331 (copy)
            local v349 = require(game.ReplicatedStorage.CameraTools);
            local v350 = game.Workspace.Toys[l_v329_1];
            if not l_v328_1 then
                l_v328_1 = "CameraTarget";
            end;
            local l_v350_FirstChild_0 = v350:FindFirstChild(l_v328_1);
            local l_Position_14 = l_v350_FirstChild_0.Position;
            if not l_v335_0 then
                l_v335_0 = "CameraPos";
            end;
            local l_WorldPosition_14 = l_v350_FirstChild_0:FindFirstChild(l_v335_0).WorldPosition;
            local v354 = v349.GetActiveCFrame();
            local v355 = CFrame.new(l_WorldPosition_14, l_Position_14);
            return (v349.Cutscenes.ZoomDisplay(v354, v355, l_v330_1 or 1, v331 or 9999999999999));
        end;
    end;
    v326.Cutscene = v327;
    v326.DelayPresses = 1;
    v326.Action = function() --[[ Line: 2446 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BuckoXmas24");
    end;
    v327 = {
        Text = "It's online! Now that's cool.", 
        Action = function() --[[ Line: 2452 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BuckoXmas24");
        end
    };
    v335 = "Using the Snow Machine, you'll be able to summon Snow Storms on command every 2 hours.";
    v328 = "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.";
    v329 = {
        Text = "We here at the Blue HQ can't thank you enough.", 
        EndCutscene = true
    };
    v330 = "Now it's time to enjoy our Blue Beesmas!";
    v6(v324, 1, v325, v326, v327, v335, v328, v329, v330);
    v323.Say = v324;
    v322.Finish = v323;
    v314:AddOverrideEvent(v322);
end;
v7.InitOnett = function(v356) --[[ Line: 2499 ]] --[[ Name: InitOnett ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v356:AddOverrideEvent({
        ForceSkipMain = true, 
        Type = "Dialogue", 
        StartReqs = {
            {
                Negate = true, 
                Type = "Have Flags", 
                Flags = {
                    "Xmas2024Boost"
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
                    "Xmas2024Boost"
                }
            }
        }, 
        Start = {
            Say = function() --[[ Line: 2504 ]] --[[ Name: getOnettHoneydayDialogue ]]
                local v357 = require(game.ReplicatedStorage.ClientStatCache):Get();
                if not v357.Totals.Honey or v357.Totals.Honey < 1000 or (require(game.ReplicatedStorage.StatTools).CountBees(v357) or 0) <= 24 then
                    return {
                        "Hello! I'm Onett, the developer of Bee Swarm Simulator.", 
                        "We're currently in the middle of an event in Bee Swarm, called Beesmas. The first time players log in during that event, I give them these gifts:", 
                        "The [Honeyday Event] buff, which grants x2 Pollen and Honey Conversion Rate for 48 hours, starting now...", 
                        "A [Star Jelly], that can be used to transform a bee into a random powerful \"Gifted\" Bee...", 
                        "A [Present] that can be gifted to a NPC for prizes...", 
                        "And some Stickers. You can stick them to your hive and trade them, etc... I'm wearing some right now.", 
                        "Anyways, I'll give you these and let you dive in. This is good timing - these'll make starting this game easier.", 
                        "Good luck, any Happy Honeymaking!"
                    };
                else
                    return {
                        "Hello! It's me, the developer of Sticker Swarm Simulator.", 
                        "It's Beesmas in July! And an opportunity for me to do something I've always wanted.", 
                        "These tradable hive Stickers, which you can collect from a bunch of different things in the game, as well as the quests that require them...", 
                        "Are inspired by earlier online games I played growing up.", 
                        "I was really into collecting and trading, and found online game economies fascinating.", 
                        "I ran a shop in Neopets selling retired food items, looked for deals in the Trading Post,", 
                        "And gathered random items for Faerie Quests.", 
                        "I traded furniture in Habbo Hotel, built up a collection of rares, and used those to decorate and host game rooms.", 
                        "And in Maplestory, I spent countless hours hunting for rare loot, and upgrading equipment to sell.", 
                        "I remember the thrill and satisfaction I felt when I got a valuable drop, or made a smart trade.", 
                        "I also remember how much real pain I went through when I made a bad trade...", 
                        "And the countless hours I spent farming inefficient mobs in Maplestory just hoping for rare loot to drop.", 
                        "Entire nights waiting for an Arwen's Glass Shoe from Fire Boars, or a Nependeath's Honey from Nependeaths.", 
                        "It was all a relentless grind, with no guarantee of success... Progress was slow...", 
                        "But obtaining my goals in those games are some of my most cherished memories.", 
                        "The economies of those virtual worlds made those games feel so much more alive. Created many highs and lows.", 
                        "Now I want to inflict this experience, like generational trauma, onto whoever sticks around this game!", 
                        "Just kidding. But really, I hope you'll find a similar joy in Stickers.", 
                        "It's difficult to balance supply and force demand while trying to keep things interesting.", 
                        "It might not be everyone's cup of tea. But I'll watch and adjust stuff to try to keep it fun.", 
                        "I really appreciate those who've continued to play through Bee Swarm's changes over the years", 
                        "And for that, I'd like to give you these to kick your Summersmas off:", 
                        "A [Present] you can exchange with an NPC of your choice for an Ornament,", 
                        "A [Star Jelly] which can transform a bee into a random Gifted Bee,", 
                        "Some randomized Stickers, which you can use to kickstart your collection,", 
                        "And the [\240\159\142\129 Honeyday Event Buff]! Which grants x2 Pollen and Convert Amount for 48 hours.", 
                        "Talk to Bee Bear to learn more. And good luck trading your way up to the Doodle Cub Buddy!", 
                        "Thanks so much for playing, and Happy Honeydays!"
                    };
                end;
            end, 
            Requirements = {
                {
                    Type = "Before Deadline", 
                    Deadline = l_Value_0
                }, 
                {
                    Type = "Have Flags", 
                    Flags = {
                        "Xmas2024Boost"
                    }, 
                    Negate = true
                }
            }, 
            ActionTag = "ReceiveXmas2024Boost", 
            Action = function(v358) --[[ Line: 2643 ]] --[[ Name: Action ]]
                local v359 = require(game.ServerStorage.PlayerTools);
                local v360 = v359.GetStats(v358);
                if not v360 then
                    return;
                else
                    local v361 = require(game.ReplicatedStorage.StatTools);
                    if v361.HasFlag(v360, "Xmas2024Boost") then
                        return;
                    else
                        v361.SetFlag(v360, "Xmas2024Boost");
                        v359.Alert(v358, "\240\159\142\129 Merry Summersmas from Bee Swarm Simulator! \240\159\142\129", "Festive");
                        local v362 = {
                            {
                                "Green Plus Sign", 
                                "Green Check Mark", 
                                "Rubber Duck", 
                                "Yellow Umbrella", 
                                "Yellow Coffee Mug", 
                                "Simple Sun", 
                                "Green Circle"
                            }, 
                            {
                                "Elliptic Leaf", 
                                "Cunate Leaf", 
                                "Lyrate Leaf", 
                                "Lanceolate Leaf", 
                                "Cordate Leaf", 
                                "Hastate Leaf", 
                                "Rhomboid Leaf", 
                                "Spatulate Leaf"
                            }, 
                            {
                                "Happy Fish", 
                                "Blue Square", 
                                "Small Dandelion", 
                                "Small Tickseed", 
                                "Small White Daisy", 
                                "Small Pink Tulip", 
                                "Alert Icon", 
                                "Simple Cloud", 
                                "Waxing Crescent", 
                                "Silly Tongue", 
                                "Window", 
                                "Cop And Robber", 
                                "Theatrical Intruder", 
                                "Interrobang Block", 
                                "Evil Pig", 
                                "Tough Potato", 
                                "Desperate Booth", 
                                "Orphan Dog", 
                                "Pizza Delivery Man", 
                                "Built Ship", 
                                "Grey Shape Companion"
                            }
                        };
                        local v363 = {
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
                                Category = "Sticker", 
                                Type = v362[1][math.random(#v362[1])], 
                                Amount = 1
                            }, 
                            {
                                Category = "Sticker", 
                                Type = v362[2][math.random(#v362[2])], 
                                Amount = 1
                            }, 
                            {
                                Category = "Sticker", 
                                Type = v362[3][math.random(#v362[3])], 
                                Amount = 1, 
                                OpenMenu = true
                            }
                        };
                        local v364 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v366 in ipairs(v363) do
                            v366.Alert = true;
                            v366.Logged = true;
                            if v364.CanGive(v366, v360, v358) then
                                v364.Give(v366, v360, v358);
                            end;
                        end;
                        return;
                    end;
                end;
            end
        }
    });
    v356:AddOverrideEvent({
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
                    "OnettXmas2024"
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
                            "OnettXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentOnettXmas2024", 
                Action = function(v367) --[[ Line: 2749 ]] --[[ Name: Action ]]
                    local v368 = require(game.ServerStorage.PlayerTools);
                    local v369 = v368.GetStats(v367);
                    if not v369 then
                        return;
                    else
                        v368.GivePresent(v367, "OnettXmas2024");
                        v368.Alert(v367, "\240\159\142\129 Onett has given you some gifts! \240\159\142\129", "Festive");
                        local v370 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Glue", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Glitter", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "PinkBalloon", 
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
                        local v371 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v373 in ipairs(v370) do
                            v373.Alert = true;
                            v373.Logged = true;
                            if v371.CanGive(v373, v369, v367) then
                                v371.Give(v373, v369, v367);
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
                        "Oh! It's a calandar...", 
                        "I get it, cause I'm releasing Beesmas in July. Hah, that's funny!", 
                        "Well, I appreciate it, but this probably won't help me.", 
                        "I'll either forget to use it, or I'll lose it...", 
                        "I lose everything. It's a real problem.", 
                        "But thanks anyways! I got something for you too.", 
                        "It's the [Candy Cane Reindeer Ornament]! I made it myself.", 
                        "With this on the Beesmas tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity on the Mountain Top Field", 
                        "and +20% Pollen from Tools!", 
                        "Well, hope you enjoy it and have fun honeymaking on your summer break (if you're on it)!", 
                        "Remember to use the Sticker Stack - the boost adds up.", 
                        "Merry Beesmas!"
                    }
                }
            }, 
            {
                Text = "Talk to Onett."
            }
        }
    });
    local v374 = {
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
            Name = "OnettXmas24", 
            DisplayName = "Onett's Yard Art on The Lid", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Mountain Top Field", 
                    Amount = 25000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Gifted Bee", 
                    Amount = 10000000, 
                    Desc = "Collect 10,000,000 Pollen with Gifted Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Porcelain Dipper", 
                    Amount = 10000000, 
                    Desc = "Collect 10,000,000 Pollen with the Porcelain Dipper."
                }, 
                {
                    Type = "Earn Badges", 
                    Set = "Sticker Stack", 
                    Amount = 2
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    UnitName = "Stickers", 
                    Tag = {
                        "Stickers", 
                        "ReceivedBySource", 
                        "Found By Tool"
                    }, 
                    Amount = 1, 
                    Description = "Collect a Sticker spawned by your Tool while Gathering."
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Onett", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Green Circle", 
                            "Blue Square", 
                            "Green Circle"
                        }, 
                        Amount = {
                            4, 
                            2, 
                            4
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Onett", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Happy Fish", 
                            "Blob Bumble Bee"
                        }, 
                        Amount = {
                            4, 
                            1
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Onett", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "White Button Mushroom", 
                            "Porcini Mushroom", 
                            "Fly Agaric Mushroom"
                        }, 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Onett", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Porcelain Dipper", 
                            "Golden Rake"
                        }, 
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
                    Category = "Beequip", 
                    Type = "Paper Angel", 
                    Amount = 1, 
                    Quality = {
                        0.4, 
                        0.8
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "WhiteBalloon", 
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
    local v375 = {};
    local v376 = {};
    local v377 = "This lid has been a formidable foe of mine for years now.";
    local v378 = "By lid I mean this white platform to my left... I can't undo it no matter what.";
    local v379 = "Like, it's really on there tight. And if anything neat was under it, well it's probably gone by now.";
    local v380 = "So I've given up trying to open it this summer and instead I'm using the lid as a canvas.";
    local v381 = {
        Text = "A canvas for my Beesmas yard art! It's a nativity scene!"
    };
    local v382 = nil;
    local v383 = nil;
    local v384 = "Onett's Lid Art";
    local v385 = nil;
    local v386 = nil;
    local l_v384_0 = v384 --[[ copy: 15 -> 23 ]];
    local l_v385_0 = v385 --[[ copy: 16 -> 24 ]];
    local l_v386_0 = v386 --[[ copy: 17 -> 25 ]];
    local v390;
    do
        local l_v382_0, l_v383_0 = v382, v383;
        v390 = function() --[[ Line: 10 ]]
            -- upvalues: l_v384_0 (copy), l_v383_0 (ref), l_v382_0 (ref), l_v385_0 (copy), l_v386_0 (copy)
            local v393 = require(game.ReplicatedStorage.CameraTools);
            local v394 = game.Workspace.Toys[l_v384_0];
            if not l_v383_0 then
                l_v383_0 = "CameraTarget";
            end;
            local l_v394_FirstChild_0 = v394:FindFirstChild(l_v383_0);
            local l_Position_15 = l_v394_FirstChild_0.Position;
            if not l_v382_0 then
                l_v382_0 = "CameraPos";
            end;
            local l_WorldPosition_15 = l_v394_FirstChild_0:FindFirstChild(l_v382_0).WorldPosition;
            local v398 = v393.GetActiveCFrame();
            local v399 = CFrame.new(l_WorldPosition_15, l_Position_15);
            return (v393.Cutscenes.ZoomDisplay(v398, v399, l_v385_0 or 1, l_v386_0 or 9999999999999));
        end;
    end;
    v381.Cutscene = v390;
    v381.DelayPresses = 1;
    v390 = "As you can see, it's almost complete. Got some of my favorite Bee Swarm friends up there.";
    v382 = "But the cradle in the middle is empty... I just can't figure out what should go there.";
    v383 = {
        Text = "I'll need your help to rekindle my inspiration.", 
        EndCutscene = true
    };
    v384 = "You know, decorating with Stickers can be pretty artistic.";
    v385 = "If you gather some Stickers for me, I think that'll get my creative juices flowing.";
    v386 = "But gathering Stickers isn't easy. I recommend you trade with friends to speed up the process.";
    local v400 = "After I finish this yard art, I think it could really inspire you and your bees!";
    local v401 = "Oh, by the way, have you been using the Sticker Stack?";
    local v402 = "You can add 1 of each type of Sticker to the Sticker Stack in the 15 Bee Zone, near Honey Bee.";
    local v403 = "And when you do, it activates a special Sticker Stack boost.";
    local v404 = "The boost improves with every Sticker you add to the stack, in both stats and duration.";
    v6(v376, 1, v377, v378, v379, v380, v381, v390, v382, v383, v384, v385, v386, v400, v401, v402, v403, v404);
    v377 = "So Stickers aren't technically just cosmetics after all...";
    v378 = "(cough)";
    v379 = "They're more like a bunch of tiny perks that can add up.";
    v380 = "Once you have enough of them it's pretty strong!";
    v381 = "And you'll need to have a Sticker Stack height of 50 Stickers to complete this quest anyhow.";
    v6(v376, 17, v377, v378, v379, v380, v381);
    v375.Say = v376;
    v374.Start = v375;
    v374.Ongoing = nil;
    v375 = {};
    v376 = {};
    v377 = "Wow, you actually got all those Stickers? Now THAT'S what I call inspiring.";
    v378 = "Hmm, yep, and now the answer is so clear...";
    v379 = {
        Text = "Exactly what this yard art needs. It can only be one thing."
    };
    v381 = "CameraPosBaby";
    v390 = "CameraTargetBaby";
    v382 = "Onett's Lid Art";
    v383 = nil;
    v384 = nil;
    local l_v382_1 = v382 --[[ copy: 13 -> 26 ]];
    local l_v383_1 = v383 --[[ copy: 14 -> 27 ]];
    local l_v384_1 = v384 --[[ copy: 15 -> 28 ]];
    do
        local l_v381_0, l_v390_0 = v381, v390;
        v380 = function() --[[ Line: 10 ]]
            -- upvalues: l_v382_1 (copy), l_v390_0 (ref), l_v381_0 (ref), l_v383_1 (copy), l_v384_1 (copy)
            local v410 = require(game.ReplicatedStorage.CameraTools);
            local v411 = game.Workspace.Toys[l_v382_1];
            if not l_v390_0 then
                l_v390_0 = "CameraTarget";
            end;
            local l_v411_FirstChild_0 = v411:FindFirstChild(l_v390_0);
            local l_Position_16 = l_v411_FirstChild_0.Position;
            if not l_v381_0 then
                l_v381_0 = "CameraPos";
            end;
            local l_WorldPosition_16 = l_v411_FirstChild_0:FindFirstChild(l_v381_0).WorldPosition;
            local v415 = v410.GetActiveCFrame();
            local v416 = CFrame.new(l_WorldPosition_16, l_Position_16);
            return (v410.Cutscenes.ZoomDisplay(v415, v416, l_v383_1 or 1, l_v384_1 or 9999999999999));
        end;
    end;
    v379.Cutscene = v380;
    v379.DelayPresses = 1;
    v379.Action = function() --[[ Line: 3068 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("OnettXmas24");
    end;
    v380 = {
        Text = "A Baby Bee! The perfect symbol of hope, joy and cheer!", 
        Action = function() --[[ Line: 3074 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("OnettXmas24");
        end
    };
    v381 = "And pretty easy to draw, so that's nice.";
    v390 = "Anyways, now that this yard art is done, you can gander at it once every 8 hours.";
    v382 = "When you do, it'll summon 3 temporary bees to join your swarm for 30 minutes.";
    v383 = "It'll also give you a variety of random gifts. Hopefully to make up for the resources you spent on those Stickers.";
    v384 = "And best of all, it'll summon a \240\159\140\159 Guiding Star \240\159\140\159 in a random field for you and your friends to use!";
    v385 = "Guiding Stars boost pollen, convert rate, and capacity for all players in the field.";
    v386 = "They usually go to fields you've collected the least in, so they're a great way to catch up on your badges.";
    v400 = {
        Text = "Hope this helps you throughout this entire Beesmas!", 
        EndCutscene = true
    };
    v401 = "Thanks for gathering all those Stickers for me! And for playing my game!";
    v402 = "Happy Summersmas! Or whatever we're calling this.";
    v6(v376, 1, v377, v378, v379, v380, v381, v390, v382, v383, v384, v385, v386, v400, v401, v402);
    v375.Say = v376;
    v374.Finish = v375;
    v356:AddOverrideEvent(v374);
end;
v7.InitRileyBee = function(v417) --[[ Line: 3139 ]] --[[ Name: InitRileyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v417:AddOverrideEvent({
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
                    "Gifted Riley BeeXmas2024"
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
                            "Gifted Riley BeeXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGifted Riley BeeXmas2024", 
                Action = function(v418) --[[ Line: 3180 ]] --[[ Name: Action ]]
                    local v419 = require(game.ServerStorage.PlayerTools);
                    local v420 = v419.GetStats(v418);
                    if not v420 then
                        return;
                    else
                        v419.GivePresent(v418, "Gifted Riley BeeXmas2024");
                        v419.Alert(v418, "\240\159\142\129 Gifted Riley Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v421 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RedExtract", 
                                Amount = 3
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RedBalloon", 
                                Amount = 3, 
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
                        local v422 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v424 in ipairs(v421) do
                            v424.Alert = true;
                            v424.Logged = true;
                            if v422.CanGive(v424, v420, v418) then
                                v422.Give(v424, v420, v418);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "What's that in your hands?? GET OUT!!", 
                        "A [present] for me? What could it be?!", 
                        "...(krumple krumple)...", 
                        "WOOOOW! It's a whole book of [Red Palm Hand Stickers]!", 
                        "How many are in here??? Like 50? This is crazy!", 
                        "I'm going to stick these all over the HQ.", 
                        "And if I don't want to talk to someone I'll just stick one of these on them", 
                        "And I'll say \"talk to the hand\", LOL! That'll be awesome!", 
                        "Thanks so much! And hey, I got YOU a [present] too...", 
                        "It's the [Electric Candle Ornament]!", 
                        "With that on the Beesmas Tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Rose Field and Mushroom Field", 
                        "and +15% Pollen from Flames!", 
                        "That should heat things up for the Honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Gifted Riley Bee."
            }
        }
    });
    local v425 = {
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
            Name = "RileyXmas24", 
            DisplayName = "Riley Bee's Honeyday Candles", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Color = "Red", 
                    Amount = 10000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Scythe", 
                    Amount = 5000000, 
                    Desc = "Collect 5,000,000 Pollen with the Scythe."
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Red Brick Field", 
                    Amount = 10000000, 
                    Challenge = true
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Red Clay Planter", 
                    Amount = 30, 
                    DisplayAsFrom = "Red Clay Planters"
                }, 
                {
                    Type = "Spawn Flames", 
                    Amount = 250
                }, 
                {
                    Type = "Use Items", 
                    Item = "SoftWax", 
                    Amount = 10
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Riley Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Small Flame", 
                            "Waxing Crescent Moon", 
                            "Blowing Leaf"
                        }, 
                        Amount = {
                            3, 
                            4, 
                            4
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Riley Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Scythe", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Riley Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Red Palm Hand", 
                            "Alert Icon"
                        }, 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 50000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 25, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedExtract", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Beequip", 
                    Type = "Electric Candle", 
                    Amount = 1, 
                    Quality = {
                        0.6, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
                    Amount = 2, 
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
    local v426 = {};
    local v427 = {};
    local v428 = "WHY is it so COLD in the summer??? It just ain't right.";
    local v429 = "Is this some sort of sick joke?";
    local v430 = "The flowers are going to DIE if it keeps snowing like this!";
    local v431 = "It's just not right. Not natural. Everything's falling apart around here!";
    local v432 = "What the heck did Bucko Bee do? The Blue Bees have really gone too far this time.";
    local v433 = {
        Text = "At least we've got these candles. Once we light them up, it'll be a little warmer..."
    };
    local v434 = nil;
    local v435 = nil;
    local v436 = "Honeyday Candles";
    local v437 = nil;
    local v438 = nil;
    local v439;
    do
        local l_v434_0, l_v435_0 = v434, v435;
        v439 = function() --[[ Line: 10 ]]
            -- upvalues: v436 (copy), l_v435_0 (ref), l_v434_0 (ref), v437 (copy), v438 (copy)
            local v442 = require(game.ReplicatedStorage.CameraTools);
            local v443 = game.Workspace.Toys[v436];
            if not l_v435_0 then
                l_v435_0 = "CameraTarget";
            end;
            local l_v443_FirstChild_0 = v443:FindFirstChild(l_v435_0);
            local l_Position_17 = l_v443_FirstChild_0.Position;
            if not l_v434_0 then
                l_v434_0 = "CameraPos";
            end;
            local l_WorldPosition_17 = l_v443_FirstChild_0:FindFirstChild(l_v434_0).WorldPosition;
            local v447 = v442.GetActiveCFrame();
            local v448 = CFrame.new(l_WorldPosition_17, l_Position_17);
            return (v442.Cutscenes.ZoomDisplay(v447, v448, v437 or 1, v438 or 9999999999999));
        end;
    end;
    v433.Cutscene = v439;
    v433.DelayPresses = 1;
    v439 = "But I can't leave my post so I'll need you to do it!";
    v434 = {
        Text = "Completing this quest should ignite their flames.", 
        EndCutscene = true
    };
    v435 = "But please hurry! I'm freezing my wings off!";
    v6(v427, 1, v428, v429, v430, v431, v432, v433, v439, v434, v435);
    v426.Say = v427;
    v425.Start = v426;
    v425.Ongoing = nil;
    v426 = {};
    v427 = {};
    v428 = "Go go go! Light em up!";
    v429 = {
        Text = "Everyone look! The beekeeper's lighting the candles!"
    };
    v431 = nil;
    v432 = nil;
    v433 = "Honeyday Candles";
    v439 = nil;
    v434 = nil;
    local l_v433_0 = v433 --[[ copy: 11 -> 18 ]];
    local l_v439_0 = v439 --[[ copy: 12 -> 19 ]];
    local l_v434_1 = v434 --[[ copy: 13 -> 20 ]];
    do
        local l_v431_0, l_v432_0 = v431, v432;
        v430 = function() --[[ Line: 10 ]]
            -- upvalues: l_v433_0 (copy), l_v432_0 (ref), l_v431_0 (ref), l_v439_0 (copy), l_v434_1 (copy)
            local v454 = require(game.ReplicatedStorage.CameraTools);
            local v455 = game.Workspace.Toys[l_v433_0];
            if not l_v432_0 then
                l_v432_0 = "CameraTarget";
            end;
            local l_v455_FirstChild_0 = v455:FindFirstChild(l_v432_0);
            local l_Position_18 = l_v455_FirstChild_0.Position;
            if not l_v431_0 then
                l_v431_0 = "CameraPos";
            end;
            local l_WorldPosition_18 = l_v455_FirstChild_0:FindFirstChild(l_v431_0).WorldPosition;
            local v459 = v454.GetActiveCFrame();
            local v460 = CFrame.new(l_WorldPosition_18, l_Position_18);
            return (v454.Cutscenes.ZoomDisplay(v459, v460, l_v439_0 or 1, l_v434_1 or 9999999999999));
        end;
    end;
    v429.Cutscene = v430;
    v429.DelayPresses = 1;
    v429.Action = function() --[[ Line: 3440 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RileyXmas24");
    end;
    v430 = {
        Text = "Yaaaaaaaaaaay! We won't freeze to death!", 
        Action = function() --[[ Line: 3446 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RileyXmas24");
        end
    };
    v431 = "With the Honeyday Candles lit, the Red Bees are back in action!";
    v432 = "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...";
    v433 = "And it'll also give you some Wax! Usually [Soft Wax], but sometimes rarer ones!";
    v439 = {
        Text = "Thank you so much! Now I can finally start enjoying Beesmas!", 
        EndCutscene = true
    };
    v434 = "And I hope you can as well! Have fun out there!";
    v435 = "Just don't you dare help Bucko Bee with that Snow Machine, got it?";
    v6(v427, 1, v428, v429, v430, v431, v432, v433, v439, v434, v435);
    v426.Say = v427;
    v425.Finish = v426;
    v417:AddOverrideEvent(v425);
end;
v7.InitDapperBear = function(v461) --[[ Line: 3500 ]] --[[ Name: InitDapperBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v461:AddOverrideEvent({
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
                    "Dapper BearXmas2024"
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
                            "Dapper BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentDapper BearXmas2024", 
                Action = function(v462) --[[ Line: 3537 ]] --[[ Name: Action ]]
                    local v463 = require(game.ServerStorage.PlayerTools);
                    local v464 = v463.GetStats(v462);
                    if not v464 then
                        return;
                    else
                        v463.GivePresent(v462, "Dapper BearXmas2024");
                        v463.Alert(v462, "\240\159\142\129 Dapper Bear has given you some gifts! \240\159\142\129", "Festive");
                        local l_Name_0 = require(game.ReplicatedStorage.NectarTypes).GetRandomType().Name;
                        local v466 = {
                            {
                                Category = "Eggs", 
                                Type = "TicketPlanter", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = l_Name_0 .. "Vial", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Snowflake", 
                                Amount = 25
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
                        local v467 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v469 in ipairs(v466) do
                            v469.Alert = true;
                            v469.Logged = true;
                            if v467.CanGive(v469, v464, v462) then
                                v467.Give(v469, v464, v462);
                            end;
                        end;
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "A present? You must really like me, huh?", 
                        "Well, the feeling's mutual! Let's open these bad boys up.", 
                        "...(krumple krumple)...", 
                        "Of course! A [Sticker Planter]! So up my alley.", 
                        "These colorful, single-use planters are guaranteed to give Stickers when they're harvested.", 
                        "I'm assuming you got this from the Sticker Sprout in the Hub Field, right? So neat.", 
                        "You know, when I first moved here, Stickers weren't a thing.", 
                        "But now that they're here, I'm obsessed.", 
                        "They're perfect little tools of self-expression. Quirky, varied, and extremely collectable.", 
                        "I'd love to integrate them into my identity somehow.", 
                        "This [Sticker Planter] will kick-start my journey. Thanks, genuinely!", 
                        "And now for you: heh, a [Ticket Planter], a Nectar Vial...", 
                        "And the [Potpourri Ornament].", 
                        "It's filled with flowers and leaves I grew in my Planters.", 
                        "The fragrance is pretty strong... but hey, smells like Beesmas.", 
                        "With this on the tree, you'll receive the following boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Dandelion Field", 
                        "And +5% Nectar.", 
                        "Hope you like it. Thanks for kickstarting my Sticker collection!", 
                        "And good luck with yours. Happy Honeydays!"
                    }
                }
            }, 
            {
                Text = "Talk to Dapper Bear."
            }
        }
    });
    local v470 = {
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
            Name = "DapperBearXmas24", 
            DisplayName = "Dapper Bear's Samovar", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 2500000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Cactus Field", 
                    Amount = 2500000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Satisfying", 
                    Amount = 14400
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter", 
                    Amount = 100, 
                    DisplayAsFrom = "Planters"
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Dapper Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Yellow Coffee Mug", 
                        Amount = 4
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Dapper Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Lanceolate Leaf", 
                            "Cordate Leaf", 
                            "Hastate Leaf"
                        }, 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Dapper Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Spore Covered Puffshroom", 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SatisfyingVial", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Elf Cap", 
                    Amount = 1, 
                    Quality = {
                        0.6, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "SoftWax", 
                    Amount = 10, 
                    IgnoreCap = true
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
    local v471 = {};
    local v472 = {};
    local v473 = "It's unnaturally cold for this time of year.";
    local v474 = "Thankfully I've got this snazzy coat. As well insulated as it is stylish.";
    local v475 = "And I keep the temperature nice and cozy in my shop no matter what.";
    local v476 = "But you and your bees must be freezing out there in the fields.";
    local v477 = {
        Text = "Bet you'd like some nice warm Nectar, huh?"
    };
    local v478 = "CamDialoguePos";
    local v479 = nil;
    local v480 = "Samovar";
    local v481 = nil;
    local v482 = nil;
    local l_v480_0 = v480 --[[ copy: 14 -> 18 ]];
    local l_v481_0 = v481 --[[ copy: 15 -> 19 ]];
    local l_v482_0 = v482 --[[ copy: 16 -> 20 ]];
    local v486;
    do
        local l_v478_0, l_v479_0 = v478, v479;
        v486 = function() --[[ Line: 10 ]]
            -- upvalues: l_v480_0 (copy), l_v479_0 (ref), l_v478_0 (ref), l_v481_0 (copy), l_v482_0 (copy)
            local v489 = require(game.ReplicatedStorage.CameraTools);
            local v490 = game.Workspace.Toys[l_v480_0];
            if not l_v479_0 then
                l_v479_0 = "CameraTarget";
            end;
            local l_v490_FirstChild_0 = v490:FindFirstChild(l_v479_0);
            local l_Position_19 = l_v490_FirstChild_0.Position;
            if not l_v478_0 then
                l_v478_0 = "CameraPos";
            end;
            local l_WorldPosition_19 = l_v490_FirstChild_0:FindFirstChild(l_v478_0).WorldPosition;
            local v494 = v489.GetActiveCFrame();
            local v495 = CFrame.new(l_WorldPosition_19, l_Position_19);
            return (v489.Cutscenes.ZoomDisplay(v494, v495, l_v481_0 or 1, l_v482_0 or 9999999999999));
        end;
    end;
    v477.Cutscene = v486;
    v477.DelayPresses = 1;
    v486 = "Well, if you help me polish up my Samovar, there'll be plenty to go around.";
    v478 = "A Samovar is a traditional device originating from Russia usually used for tea.";
    v479 = "But I like to use it for warming Nectar, and to reconstitute dried [Honeysuckles].";
    v480 = {
        Text = "Help me complete this quest, and I'll let you use it free of charge.", 
        EndCutscene = true
    };
    v481 = "Well, apart from the Stickers I'll need you to get. Those will be your fee, heh.";
    v6(v472, 1, v473, v474, v475, v476, v477, v486, v478, v479, v480, v481);
    v471.Say = v472;
    v470.Start = v471;
    v470.Ongoing = nil;
    v471 = {};
    v472 = {};
    v473 = "That was quicker than I expected! You must be thirsty.";
    v474 = {
        Text = "Well, let's go ahead and polish the Samovar right up."
    };
    v476 = "CamDialoguePos";
    v477 = nil;
    v486 = "Samovar";
    v478 = nil;
    v479 = nil;
    local l_v486_0 = v486 --[[ copy: 11 -> 21 ]];
    local l_v478_1 = v478 --[[ copy: 12 -> 22 ]];
    local l_v479_1 = v479 --[[ copy: 13 -> 23 ]];
    do
        local l_v476_0, l_v477_0 = v476, v477;
        v475 = function() --[[ Line: 10 ]]
            -- upvalues: l_v486_0 (copy), l_v477_0 (ref), l_v476_0 (ref), l_v478_1 (copy), l_v479_1 (copy)
            local v501 = require(game.ReplicatedStorage.CameraTools);
            local v502 = game.Workspace.Toys[l_v486_0];
            if not l_v477_0 then
                l_v477_0 = "CameraTarget";
            end;
            local l_v502_FirstChild_0 = v502:FindFirstChild(l_v477_0);
            local l_Position_20 = l_v502_FirstChild_0.Position;
            if not l_v476_0 then
                l_v476_0 = "CameraPos";
            end;
            local l_WorldPosition_20 = l_v502_FirstChild_0:FindFirstChild(l_v476_0).WorldPosition;
            local v506 = v501.GetActiveCFrame();
            local v507 = CFrame.new(l_WorldPosition_20, l_Position_20);
            return (v501.Cutscenes.ZoomDisplay(v506, v507, l_v478_1 or 1, l_v479_1 or 9999999999999));
        end;
    end;
    v474.Cutscene = v475;
    v474.DelayPresses = 1;
    v474.Action = function() --[[ Line: 3809 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("DapperBearXmas24", "CamDialoguePos");
    end;
    v475 = "...(scrub scrub)...";
    v476 = {
        Text = "Mmhmm, shiny! A Diamond Bee in the rough.", 
        Action = function() --[[ Line: 3816 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("DapperBearXmas24", "CamDialoguePos");
        end
    };
    v477 = "As pretty as the day I thrifted it.";
    v486 = "Now that it's ready, you can use the Samovar once every 6 hours for some Nectar, [Honeysuckles], and other rewards";
    v478 = "The Nectar you get will always be a random type, and starts at 1 hour.";
    v479 = "Each time you use it, the amount of Nectar goes up by 5 minutes (up to 4 hours).";
    v480 = "As the Samovar's brew gets stronger, you'll also get more [Honeysuckles].";
    v481 = {
        Text = "Use it enough and you might be surprised how much joy it can bring you.", 
        EndCutscene = true
    };
    v482 = "I hope it keeps you warm out there while you're grinding away in the snow.";
    local v508 = "Happy Honeydays! Check in with you soon.";
    v6(v472, 1, v473, v474, v475, v476, v477, v486, v478, v479, v480, v481, v482, v508);
    v471.Say = v472;
    v470.Finish = v471;
    v461:AddOverrideEvent(v470);
end;
v7.InitStickBug = function(v509) --[[ Line: 3886 ]] --[[ Name: InitStickBug ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v509:AddOverrideEvent({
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
                    "Stick BugXmas2024"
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
                            "Stick BugXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentStick BugXmas2024", 
                Action = function(v510) --[[ Line: 3925 ]] --[[ Name: Action ]]
                    local v511 = require(game.ServerStorage.PlayerTools);
                    local v512 = v511.GetStats(v510);
                    if not v512 then
                        return;
                    else
                        v511.GivePresent(v510, "Stick BugXmas2024");
                        v511.Alert(v510, "\240\159\142\129 Stick Bug has given you some gifts! \240\159\142\129", "Festive");
                        local v513 = {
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
                                Category = "Eggs", 
                                Type = "Stinger", 
                                Amount = 25
                            }, 
                            {
                                Category = "Ornament", 
                                Type = "Partridge In A Stick Bug"
                            }
                        };
                        local v514 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v516 in ipairs(v513) do
                            v516.Alert = true;
                            v516.Logged = true;
                            if v514.CanGive(v516, v512, v510) then
                                v514.Give(v516, v512, v510);
                            end;
                        end;
                        local v517 = require(game.ServerStorage.StickBugChallenge);
                        if v517.IsRunning() then
                            return;
                        else
                            local v518 = require(game.ServerStorage.PlayerTools);
                            local v519 = {
                                {
                                    Type = "Completed Quests", 
                                    Quests = {
                                        "StickBugXmas24"
                                    }
                                }
                            };
                            local v520 = nil;
                            if v518.CheckStatReqs(v510, v519) then
                                v520 = {
                                    Festive = true
                                };
                            end;
                            v517.Run(v510, v520);
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "They keep me entertained for sure.", 
                        "Now, let's see what you've brought me.", 
                        "...(krumple krumple)...", 
                        "Oh wow, it's an entire gallon of spinner oil!", 
                        "These will keep my spinner traps well lubricated. They were starting to slow down!", 
                        "Extremely thoughtful of you, flesh bug. But you just might regret it, heheh.", 
                        "Now for your gift: it's a [Partridge In A Stick Bug Ornament].", 
                        "With that on the tree, you'll receive the following buffs:", 
                        "+25% Convert Rate...", 
                        "+25% Capacity on the Cactus Field and Pepper Patch...", 
                        "And +5% Gifted Bee Pollen.", 
                        "Hope you find it useful. But first, let's test out that spinner oil."
                    }
                }
            }, 
            {
                Text = "Talk to Stick Bug."
            }
        }
    });
    local v523 = {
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
            Name = "StickBugXmas24", 
            DisplayName = "Stick Bug's Nymph Hats", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 3000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 2000000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 1000000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Bug", 
                    Amount = 400, 
                    DisplayAsFrom = "Stick Bug"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Defense Totem", 
                    Amount = 200, 
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Stick Bug", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Right Facing Stump Snail", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Stick Bug", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Forward Facing Spider", 
                            "Small Blue Chick"
                        }, 
                        Amount = 2
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Stick Bug", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Menacing Mantis", 
                            "Little Scorpion"
                        }, 
                        Amount = 2
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Stick Bug", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Left Facing Ant", 
                            "Forward Facing Aphid"
                        }, 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Stick Bug", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Walking Stick Nymph", 
                        Amount = 4
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 20000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 100, 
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
                    Category = "Beequip", 
                    Type = "Kazoo", 
                    Quality = {
                        0.5, 
                        1
                    }, 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 20, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 10, 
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
                    Type = "RoboPass", 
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
            OnComplete = function(v521) --[[ Line: 4140 ]] --[[ Name: OnComplete ]]
                spawn(function() --[[ Line: 4141 ]]
                    -- upvalues: v521 (copy)
                    wait(2);
                    if not require(game.ServerStorage.PlayerTools).IsActive(v521) then
                        return;
                    else
                        local v522 = require(game.ServerStorage.StickBugChallenge);
                        if v522.IsRunning() then
                            return;
                        else
                            v522.Run(v521, {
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
    local v524 = {};
    local v525 = {};
    local v526 = "Hey there flesh-bug.";
    local v527 = "Think you could lend me a hand?";
    local v528 = {
        Text = "The Stick Nymphs really want to get dolled up for the season."
    };
    local v529 = nil;
    local v530 = nil;
    local v531 = "Festive Nymphs";
    local v532 = nil;
    local v533 = nil;
    local l_v531_0 = v531 --[[ copy: 12 -> 15 ]];
    local l_v532_0 = v532 --[[ copy: 13 -> 16 ]];
    local v536;
    do
        local l_v529_0, l_v530_0 = v529, v530;
        v536 = function() --[[ Line: 10 ]]
            -- upvalues: l_v531_0 (copy), l_v530_0 (ref), l_v529_0 (ref), l_v532_0 (copy), v533 (copy)
            local v539 = require(game.ReplicatedStorage.CameraTools);
            local v540 = game.Workspace.Toys[l_v531_0];
            if not l_v530_0 then
                l_v530_0 = "CameraTarget";
            end;
            local l_v540_FirstChild_0 = v540:FindFirstChild(l_v530_0);
            local l_Position_21 = l_v540_FirstChild_0.Position;
            if not l_v529_0 then
                l_v529_0 = "CameraPos";
            end;
            local l_WorldPosition_21 = l_v540_FirstChild_0:FindFirstChild(l_v529_0).WorldPosition;
            local v544 = v539.GetActiveCFrame();
            local v545 = CFrame.new(l_WorldPosition_21, l_Position_21);
            return (v539.Cutscenes.ZoomDisplay(v544, v545, l_v532_0 or 1, v533 or 9999999999999));
        end;
    end;
    v528.Cutscene = v536;
    v528.DelayPresses = 1;
    v536 = "But I don't have any festive hats, or the stuff I need to make them.";
    v529 = "I'm not really a festive sort of bug, and I don't keep a lot of stuff on hand.";
    v530 = "But just look at those nymphs, so barren and bummed.";
    v531 = {
        Text = "Could you collect what I need to cheer them up?", 
        EndCutscene = true
    };
    v6(v525, 1, v526, v527, v528, v536, v529, v530, v531);
    v524.Say = v525;
    v523.Start = v524;
    v523.Ongoing = nil;
    v524 = {};
    v525 = {};
    v526 = "Now let's take those Stickers and turn them into hats somehow.";
    v527 = {
        Text = "Here you go little twigs - the flesh bug's got your back."
    };
    v536 = nil;
    v529 = nil;
    v530 = "Festive Nymphs";
    v531 = nil;
    v532 = nil;
    local l_v530_1 = v530 --[[ copy: 11 -> 17 ]];
    local l_v531_1 = v531 --[[ copy: 12 -> 18 ]];
    local l_v532_1 = v532 --[[ copy: 13 -> 19 ]];
    do
        local l_v536_0, l_v529_1 = v536, v529;
        v528 = function() --[[ Line: 10 ]]
            -- upvalues: l_v530_1 (copy), l_v529_1 (ref), l_v536_0 (ref), l_v531_1 (copy), l_v532_1 (copy)
            local v551 = require(game.ReplicatedStorage.CameraTools);
            local v552 = game.Workspace.Toys[l_v530_1];
            if not l_v529_1 then
                l_v529_1 = "CameraTarget";
            end;
            local l_v552_FirstChild_0 = v552:FindFirstChild(l_v529_1);
            local l_Position_22 = l_v552_FirstChild_0.Position;
            if not l_v536_0 then
                l_v536_0 = "CameraPos";
            end;
            local l_WorldPosition_22 = l_v552_FirstChild_0:FindFirstChild(l_v536_0).WorldPosition;
            local v556 = v551.GetActiveCFrame();
            local v557 = CFrame.new(l_WorldPosition_22, l_Position_22);
            return (v551.Cutscenes.ZoomDisplay(v556, v557, l_v531_1 or 1, l_v532_1 or 9999999999999));
        end;
    end;
    v527.Cutscene = v528;
    v527.DelayPresses = 1;
    v527.Action = function() --[[ Line: 4204 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("StickBugXmas24");
    end;
    v528 = {
        Text = "There. Happy?", 
        Action = function() --[[ Line: 4210 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("StickBugXmas24");
        end
    };
    v536 = "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.";
    v529 = "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.";
    v530 = "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.";
    v531 = "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.";
    v532 = {
        Text = "Seems like the Nymphs are raring to go. How about we test their new hats out.", 
        EndCutscene = true
    };
    v6(v525, 1, v526, v527, v528, v536, v529, v530, v531, v532);
    v524.Say = v525;
    v523.Finish = v524;
    v509:AddOverrideEvent(v523);
end;
v7.InitRoboBearOptions = function(v558, v559) --[[ Line: 4263 ]] --[[ Name: InitRoboBearOptions ]]
    -- upvalues: l_Value_0 (copy)
    v558:AddOverrideEvent({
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
                    "Robo BearXmas2024"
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
                            "Robo BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentRobo BearXmas2024", 
                Action = function(v560) --[[ Line: 4309 ]] --[[ Name: Action ]]
                    local v561 = require(game.ServerStorage.PlayerTools);
                    local v562 = v561.GetStats(v560);
                    if not v562 then
                        return;
                    else
                        v561.GivePresent(v560, "Robo BearXmas2024");
                        v561.Alert(v560, "\240\159\142\129 Robo Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v563 = {
                            {
                                Category = "Eggs", 
                                Type = "HardWax", 
                                Amount = 2
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1, 
                                IgnoreCap = true
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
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
                        local v564 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v566 in ipairs(v563) do
                            v566.Alert = true;
                            v566.Logged = true;
                            if v564.CanGive(v566, v562, v560) then
                                v564.Give(v566, v562, v560);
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
                        "Thank you generous beekeeper.", 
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
                Action = function(v567) --[[ Line: 4393 ]] --[[ Name: Action ]]
                    if not require(game.ServerStorage.PlayerTools).GetStats(v567) then
                        return;
                    else
                        local v568 = {
                            {
                                Type = "During Robo Bear Challenge"
                            }
                        };
                        local v569 = require(game.ServerStorage.PlayerTools);
                        if v569.CheckStatReqs(v567, v568) then
                            return;
                        else
                            local _ = require(game.ReplicatedStorage.ItemPackages);
                            local v571 = {
                                Category = "Eggs", 
                                Type = "RoboPass", 
                                Amount = 1
                            };
                            if not v569.HasItem(v567, v571) then
                                return;
                            else
                                v569.TakeItem(v567, v571);
                                require(game.ServerStorage.RoboBearChallenge).RunForPlayer(v567);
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
                    Say = v559
                }
            }
        }
    });
end;
v7.InitRoboBearQuest = function(v572, _) --[[ Line: 4457 ]] --[[ Name: InitRoboBearQuest ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v574 = {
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
                Quest = "RoboBearXmas24", 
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
            Name = "RoboBearXmas24", 
            DisplayName = "Robo Bear's Party Cake", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Amount = 16777216
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Cog", 
                    Amount = 512
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCLegendaryUpgradesPurchased", 
                    Amount = 2, 
                    Description = "Purchase 2 Legendary Upgrade in Robo Bear's Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCEpicUpgradesPurchased", 
                    Amount = 4, 
                    Description = "Purchase 4 Epic Upgrades in Robo Bear's Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCRareUpgradesPurchased", 
                    Amount = 8, 
                    Description = "Purchase 8 Rare Upgrades in Robo Bear's Challenge."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Cogmower", 
                    Amount = 32
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Legendary", 
                    Amount = 16
                }, 
                {
                    Type = "Pick Bees In RBC", 
                    Rarity = "Rare", 
                    Amount = 8
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Golden Cogmower", 
                    Amount = 1
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Convert Pollen", 
                    Amount = 1
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Robo Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Pink Cupcake", 
                        Amount = 4
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Robo Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Lightning", 
                            "Barcode"
                        }, 
                        Amount = 4
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Robo Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Magnet", 
                            "Electro-Magnet", 
                            "Pulsar"
                        }, 
                        Amount = 2
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 268435456
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 64
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 32
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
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
                    Amount = 4, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "CausticWax", 
                    Amount = 2, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoboPass", 
                    Amount = 2, 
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
    local v575 = {};
    local v576 = {};
    local v577 = "*BEEP* *BOOP* *BEEP BEEP*";
    local v578 = ">> Commencing Anniversary Celebratory Sequence";
    local v579 = "Dear User, I am pleased to inform you that this game, Bee Swarm Simulator,";
    local v580 = "Is now over 6 years old!";
    local v581 = {
        Text = "For that reason, I have begun assembling the foundations for a Robo Party Cake."
    };
    local v582 = nil;
    local v583 = nil;
    local v584 = "Robo Party Cake";
    local v585 = nil;
    local v586 = nil;
    local l_v584_0 = v584 --[[ copy: 15 -> 23 ]];
    local l_v585_0 = v585 --[[ copy: 16 -> 24 ]];
    local l_v586_0 = v586 --[[ copy: 17 -> 25 ]];
    local v590;
    do
        local l_v582_0, l_v583_0 = v582, v583;
        v590 = function() --[[ Line: 10 ]]
            -- upvalues: l_v584_0 (copy), l_v583_0 (ref), l_v582_0 (ref), l_v585_0 (copy), l_v586_0 (copy)
            local v593 = require(game.ReplicatedStorage.CameraTools);
            local v594 = game.Workspace.Toys[l_v584_0];
            if not l_v583_0 then
                l_v583_0 = "CameraTarget";
            end;
            local l_v594_FirstChild_0 = v594:FindFirstChild(l_v583_0);
            local l_Position_23 = l_v594_FirstChild_0.Position;
            if not l_v582_0 then
                l_v582_0 = "CameraPos";
            end;
            local l_WorldPosition_23 = l_v594_FirstChild_0:FindFirstChild(l_v582_0).WorldPosition;
            local v598 = v593.GetActiveCFrame();
            local v599 = CFrame.new(l_WorldPosition_23, l_Position_23);
            return (v593.Cutscenes.ZoomDisplay(v598, v599, l_v585_0 or 1, l_v586_0 or 9999999999999));
        end;
    end;
    v581.Cutscene = v590;
    v581.DelayPresses = 1;
    v590 = "As you may be able to deduce, the cake has not finished loading.";
    v582 = "I require your assistance to assemble the remainder.";
    v583 = "If you complete the cake, you'll be able to host Robo Parties";
    v584 = "And surprise the entire server with a celebratory robot invasion!";
    v585 = {
        Text = "One moment please.", 
        EndCutscene = true
    };
    v586 = ">> UPLOADING QUEST TO USER'S QUEST MENU";
    local v600 = ">> UPLOAD COMPLETE";
    local v601 = "Good Luck!";
    v6(v576, 1, v577, v578, v579, v580, v581, v590, v582, v583, v584, v585, v586, v600, v601);
    v575.Say = v576;
    v574.Start = v575;
    v574.Ongoing = nil;
    v575 = {};
    v576 = {};
    v577 = "*BEEP* *BOOP* *BEEP BEEP*";
    v578 = "QUEST COMPLETION DETECTED";
    v579 = "Good work User!";
    v580 = "We're now able to assemble the remaining elements of the Robo Party Cake";
    v581 = {
        Text = ">> UPLOADING CAKE PARTS TO SCAFFOLDING"
    };
    v582 = nil;
    v583 = nil;
    v584 = "Robo Party Cake";
    v585 = nil;
    v586 = nil;
    local l_v584_1 = v584 --[[ copy: 15 -> 26 ]];
    local l_v585_1 = v585 --[[ copy: 16 -> 27 ]];
    local l_v586_1 = v586 --[[ copy: 17 -> 28 ]];
    do
        local l_v582_1, l_v583_1 = v582, v583;
        v590 = function() --[[ Line: 10 ]]
            -- upvalues: l_v584_1 (copy), l_v583_1 (ref), l_v582_1 (ref), l_v585_1 (copy), l_v586_1 (copy)
            local v607 = require(game.ReplicatedStorage.CameraTools);
            local v608 = game.Workspace.Toys[l_v584_1];
            if not l_v583_1 then
                l_v583_1 = "CameraTarget";
            end;
            local l_v608_FirstChild_0 = v608:FindFirstChild(l_v583_1);
            local l_Position_24 = l_v608_FirstChild_0.Position;
            if not l_v582_1 then
                l_v582_1 = "CameraPos";
            end;
            local l_WorldPosition_24 = l_v608_FirstChild_0:FindFirstChild(l_v582_1).WorldPosition;
            local v612 = v607.GetActiveCFrame();
            local v613 = CFrame.new(l_WorldPosition_24, l_Position_24);
            return (v607.Cutscenes.ZoomDisplay(v612, v613, l_v585_1 or 1, l_v586_1 or 9999999999999));
        end;
    end;
    v581.Cutscene = v590;
    v581.DelayPresses = 1;
    v581.Action = function() --[[ Line: 4601 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("RoboBearXmas24");
    end;
    v590 = "...";
    v582 = {
        Text = ">> CAKE ASSEMBLED! READY TO PARTY", 
        Action = function() --[[ Line: 4608 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("RoboBearXmas24");
        end
    };
    v583 = "Now that this delicious cake is complete, you can initiate a Robo Party once every 3 hours.";
    v584 = "When you do, an assortment of Party Robots will spawn all over the map.";
    v585 = "You and the rest of the players in the server will have 3 minutes to defeat them.";
    v586 = "Defeating Party Robots can grant items and [Robo Party Blessing].";
    v600 = "Defeating all the robots grants bonus rewards and blessing, and ranks up your cake!";
    v601 = "But failing to defeat all the robots in 3 mins ranks your cake down : (";
    local v614 = "The higher the rank, the stronger the robots, and the better your rewards.";
    local v615 = {
        Text = "Work together with other players to complete your Robo Parties.", 
        EndCutscene = true
    };
    local v616 = "Teamwork is optimal for maximizing jubilation, and benefits everyone.";
    v6(v576, 1, v577, v578, v579, v580, v581, v590, v582, v583, v584, v585, v586, v600, v601, v614, v615, v616);
    v577 = "Happy Anniversary! And Good Luck!";
    v6(v576, 17, v577);
    v575.Say = v576;
    v574.Finish = v575;
    v572:AddOverrideEvent(v574);
end;
v7.InitSpiritBear = function(v617) --[[ Line: 4632 ]] --[[ Name: InitSpiritBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    v617:AddOverrideEvent({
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
                    "Spirit BearXmas2024"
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
                            "Spirit BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentSpirit BearXmas2024", 
                Action = function(v618) --[[ Line: 4673 ]] --[[ Name: Action ]]
                    local v619 = require(game.ServerStorage.PlayerTools);
                    local v620 = v619.GetStats(v618);
                    if not v620 then
                        return;
                    else
                        v619.GivePresent(v618, "Spirit BearXmas2024");
                        v619.Alert(v618, "\240\159\142\129 Spirit Bear has given you some gifts! \240\159\142\129", "Festive");
                        local v621 = {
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
                        local v622 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v624 in ipairs(v621) do
                            v624.Alert = true;
                            v624.Logged = true;
                            if v622.CanGive(v624, v620, v618) then
                                v622.Give(v624, v620, v618);
                            end;
                        end;
                        require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
                        require(game.ServerStorage.GameEffectsServer).Run({
                            Type = "WindySwarm", 
                            Field = "Dandelion Field", 
                            Count = 1, 
                            Level = 8
                        });
                        spawn(function() --[[ Line: 4717 ]]
                            wait(2);
                            local v625 = require(game.ServerStorage.WindShrine);
                            v625.PlaySound(1);
                            v625.BlowChimes();
                        end);
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "...", 
                        "Huh? I'm up, I'm up.", 
                        "Hello.", 
                        "Good to you see you.", 
                        "Hmm... what?", 
                        "Wait. What's in your hands?", 
                        "Oh! What?", 
                        "Wait a second...", 
                        "(She looks around)", 
                        "Why have you got that? Why does everything look like this? What's going on?", 
                        "What day IS it, dear???", 
                        "...", 
                        "That doesn't add up. But I've honestly no sense of time any more.", 
                        "You could tell me it was October and I'd believe you.", 
                        "Although, I had a suspicion I had forgotten something this year...", 
                        "Hmm. Oh! Wait.", 
                        "(She reaches into her [Petal Bag])", 
                        "Heheh, I hadn't forgotten at all!", 
                        "I've had a [Present] waiting for you in all along...", 
                        "How long has it been in there? So long I don't even remember what it is!", 
                        "But it has your name on it, so surely it's meant for you.", 
                        "The one you brought me looks nicer, though.", 
                        "So I suppose I should go ahead and open it.", 
                        "Unless...", 
                        "...", 
                        "Would it not be wrong?", 
                        "To open this now... willy nilly... whenever...", 
                        "I thought the point of Beesmas gifts was that they were an annual tradition?", 
                        "The rhythms of the seasons, accentuated by the Honeydays, or other customs...", 
                        "Produces a familiar sway that acts as a point of reference, no? For our progress...", 
                        "For our growth...", 
                        "Mmmh. They give the structure to our lives upon which change can grow!", 
                        "Our daily, our monthly, our yearly routines, establish themselves like vines on that lattice.", 
                        "So would we dare shake it up!?", 
                        "(Cough)", 
                        "Dare to exchange these NOW? And risk losing that rhythm?", 
                        "Might knock our petals off!", 
                        "Before you know it, you'll be just like me.", 
                        "Lost in a timeless, sleepy fog. No clue what month it is.", 
                        "...", 
                        "Hmm, but you do have a point, dear. The rhythm's already lost!", 
                        "Perhaps we've already moved on to this, mmm, post-annular era.", 
                        "Perhaps the years themselves are getting longer...", 
                        "Or maybe tradition was always a silly concept. A cage more than a stage.", 
                        "I mean, I've always been an innovator. A trailblaizer.", 
                        "Always tried to switch things up - to never settle into a groove.", 
                        "So why shouldn't Beesmas be now?", 
                        "We could open these [Presents] up, and begin to make it so.", 
                        "So. Let's see what you brought Spirit Bear!", 
                        "...(krumple krumple)...", 
                        "Oh! A Flying Windy Bee Sticker!", 
                        "I don't remember seeing this Sticker in the, what do you call it", 
                        "That menu that lists all the Stickers, you know, dear.", 
                        "The compendium? No.", 
                        "That's not right.", 
                        "...", 
                        "The Index! Yes, of course. The Sticker Index.", 
                        "Well, last I checked this Sticker wasn't in it.", 
                        "That makes it extra special!", 
                        "Thank you so much, dear! I'll stick this somewhere nice.", 
                        "(She sticks it on her [Petal Wand])", 
                        "Ok. Now, you open yours!", 
                        "Go on!", 
                        "...(krumple krumple)...", 
                        "That's the [Memory Match Ornament]! My Memory Match Ornament.", 
                        "The one I won myself way back in... well, it was a long time ago.", 
                        "Oh, it says right there: way back in 1983! Probably before you were born, you do look so young.", 
                        "With that on the tree, you'll receive these boosts:", 
                        "+25% Convert Rate", 
                        "+25% Capacity in the Stump Field", 
                        "And +5% Pollen from Bee Abilities!", 
                        "Don't think they give these out anymore. The Memory Match Committee isn't what it used to be.", 
                        "People don't need to practice to keep their memory sharp when they've got smartphones. Every answer in their pocket.", 
                        "As if Memory Match actually helps with memory at all. I mean, look at me.", 
                        "Memory Match Champ and I can't even keep track of the month.", 
                        "But you enjoy that, it'll look nice on the tree!", 
                        "Happy Honeydays, I suppose!"
                    }
                }
            }, 
            {
                Text = "Talk to Spirit Bear."
            }
        }
    });
    local v627 = {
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
            Name = "SpiritBearXmas24", 
            DisplayName = "Spirit Bear's Galentine's Shrine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 110000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "White Brick Field", 
                    Amount = 4000000, 
                    Challenge = true
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Rose Field", 
                    Amount = 4000000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "NectarCondenserUses", 
                    Amount = 1, 
                    Description = "Use the Nectar Condenser."
                }, 
                {
                    Type = "Match Pairs", 
                    Amount = 40
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    UnitName = "Stickers", 
                    Tag = {
                        "Stickers", 
                        "ReceivedBySource", 
                        "Found By Bee"
                    }, 
                    Amount = 10, 
                    Description = "Collect 10 Stickers found by your Bees while Gathering."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Brick Bloom", 
                    Amount = 200, 
                    DisplayAsFrom = "Brick Blooms"
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "HardWax", 
                    Amount = 10
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "StarJelly", 
                    Amount = 1
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Spirit Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Small Pink Tulip", 
                            "Pink Chair", 
                            "Shrugging Heart"
                        }, 
                        Amount = {
                            6, 
                            3, 
                            2
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Spirit Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Window", 
                            "Simple Skyscraper"
                        }, 
                        Amount = 4
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Spirit Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Pale Heart", 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Spirit Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Diamond Cluster", 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 250000000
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
                    Category = "Beequip", 
                    Type = "Horn Ornament", 
                    Amount = 1, 
                    Quality = {
                        0.2, 
                        1
                    }
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "PinkBalloon", 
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
            OnComplete = function(_) --[[ Line: 5025 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end, 
            Expiration = l_Value_0
        }
    };
    local v628 = {};
    local v629 = {
        "...", 
        "Is it snowing, or did someone get into my [Glitter] stash?", 
        "Because it's definitely NOT winter, no no.", 
        "Even I know that, and I've hardly a sense of time at all.", 
        "Heheh. But I do have a lot of [Glitter].", 
        "Have always loved [Glitter], and anything else that makes things shine.", 
        "I've always had a desire to shine myself.", 
        "And, yes, I did use to doll myself up with that stuff. Buuut, not for suitors.", 
        "For the beauty of it alone! And I was often alone, and liked that.", 
        "Never had too much time for others.", 
        "(Cough)", 
        "So it may surprise you to hear how much I love: Love.", 
        "And I'm talking about the romantic stuff! The good stuff! The hot stuff!", 
        "Not that stuff, silly, get your mind out of the gutter.", 
        "But that sweet sensation of loooove. Young love, old love, all love.", 
        "And the celebration of it!"
    };
    local v630 = "Maybe I like it so much because I never got enough of it.";
    local v631 = "Heheh. That's a lie, I had my fill. But still.";
    local v632 = "I never did lock it down. Tie the knot. You know, til death do they part type stuff.";
    local v633 = "But, I do hope everyone has the chance to experience love.";
    local v634 = "...";
    local v635 = "Why am I on about love?";
    local v636 = "I have a point, don't worry dear.";
    local v637 = "I'm on about love because it's time to decorate the Galentine's Shrine!";
    local v638 = {
        Text = "The Galentine's Shrine, well, it's actually just the Wind Shrine"
    };
    local v639 = nil;
    local v640 = nil;
    local v641 = "Galentines Shrine";
    local v642 = nil;
    local v643 = nil;
    local l_v641_0 = v641 --[[ copy: 18 -> 27 ]];
    local l_v642_0 = v642 --[[ copy: 19 -> 28 ]];
    local l_v643_0 = v643 --[[ copy: 20 -> 29 ]];
    local v647;
    do
        local l_v639_0, l_v640_0 = v639, v640;
        v647 = function() --[[ Line: 10 ]]
            -- upvalues: l_v641_0 (copy), l_v640_0 (ref), l_v639_0 (ref), l_v642_0 (copy), l_v643_0 (copy)
            local v650 = require(game.ReplicatedStorage.CameraTools);
            local v651 = game.Workspace.Toys[l_v641_0];
            if not l_v640_0 then
                l_v640_0 = "CameraTarget";
            end;
            local l_v651_FirstChild_0 = v651:FindFirstChild(l_v640_0);
            local l_Position_25 = l_v651_FirstChild_0.Position;
            if not l_v639_0 then
                l_v639_0 = "CameraPos";
            end;
            local l_WorldPosition_25 = l_v651_FirstChild_0:FindFirstChild(l_v639_0).WorldPosition;
            local v655 = v650.GetActiveCFrame();
            local v656 = CFrame.new(l_WorldPosition_25, l_Position_25);
            return (v650.Cutscenes.ZoomDisplay(v655, v656, l_v642_0 or 1, l_v643_0 or 9999999999999));
        end;
    end;
    v638.Cutscene = v647;
    v638.DelayPresses = 1;
    v647 = "Except we paint it all pink and doll it up with bows and hearts!";
    v639 = "We do this, to celebrate love! Each and every year, for Galentine's Day.";
    v640 = "And legend says the Galentine's Shrine brings true love to all who visit it...";
    v641 = "Like Cupid's arrow, in the form of a warm breeze. A gale. Love that sweeeeps you off your feet.";
    v642 = {
        Text = "Doesn't that sound lovely?", 
        EndCutscene = true
    };
    v643 = "Now, I do enjoy decorating it, but I'm not so fond of gathering the supplies.";
    local v657 = "Takes a lot of movement, and I'm old, right?";
    v6(v629, 17, v630, v631, v632, v633, v634, v635, v636, v637, v638, v647, v639, v640, v641, v642, v643, v657);
    v630 = "And some of the supplies can only be gathered in the White Brick Field.";
    v631 = "Do you realize where that is? All the way in the Retro Swarm Challenge...";
    v632 = "Can you imagine ME in THERE? Slashing at slimes, at my age?";
    v633 = "Heh. Well, I could probably hold my own in there. But still, I'm quite tired.";
    v634 = "So how about you gather them up and then we decorate it together?";
    v635 = "Sound nice?";
    v636 = "...";
    v637 = "Hmmm?";
    v638 = "Too busy? Oh, well that's unfortunate.";
    v647 = "I guess you'll just be alone forever then. Just you and your bees, like me and Windy.";
    v639 = "Guess you'll be standing up here, like me, one day";
    v640 = "With nobody to keep you company except thousands of busy beekeepers who don't have time for love.";
    v641 = "Heheh. No, I'm sure you've got your admirers. But not everyone is so fortunate!";
    v642 = "So let's do this for them - those who need a little help";
    v643 = "Those too timid to start the journey towards romantic companionship.";
    v657 = "They need an excuse to get started. An excuse like the Galentines Blessing...";
    v6(v629, 33, v630, v631, v632, v633, v634, v635, v636, v637, v638, v647, v639, v640, v641, v642, v643, v657);
    v630 = "Decorate the Galentine's Shrine, and let's bring love to the mountain!";
    v631 = "...";
    v632 = "And if you're really such a misanthrope, well, you'll want to help me anyways.";
    v633 = "Because if you do, I've give you the password to the Winter Memory Match game.";
    v634 = "And you can win some sweet stuff in there.";
    v6(v629, 49, v630, v631, v632, v633, v634);
    v628.Say = v629;
    v627.Start = v628;
    v627.Ongoing = nil;
    v628 = {};
    v629 = {};
    v630 = "(Yawn)";
    v631 = "I ain't gonna worry I ain't gonna push-";
    v632 = "Oh! It's you, dear.";
    v633 = "And it's snowing?";
    v634 = "...";
    v635 = "Oh yes, that's right. Bee Bear's magic.";
    v636 = "Silly fellow. Charming. I do adore his whimsical antics.";
    v637 = "And, I've heard he's a lot older than he looks...";
    v638 = "Maybe just about my age, hmmm?";
    v647 = "Could it be? A match made for the Galentine's Shrine?";
    v639 = "HAH! You should see the look on your face.";
    v640 = "Don't worry, dear, I won't be making any moves.";
    v641 = "I wouldn't put you through that. Heheh.";
    v642 = "But, speaking of the Galentine's Shrine, you've brought all the supplies, yes?";
    v643 = {
        Text = "Well then, let's get decorating!"
    };
    local v658 = nil;
    local v659 = nil;
    local v660 = "Galentines Shrine";
    local v661 = nil;
    local v662 = nil;
    do
        local l_v658_0, l_v659_0 = v658, v659;
        v657 = function() --[[ Line: 10 ]]
            -- upvalues: v660 (copy), l_v659_0 (ref), l_v658_0 (ref), v661 (copy), v662 (copy)
            local v665 = require(game.ReplicatedStorage.CameraTools);
            local v666 = game.Workspace.Toys[v660];
            if not l_v659_0 then
                l_v659_0 = "CameraTarget";
            end;
            local l_v666_FirstChild_0 = v666:FindFirstChild(l_v659_0);
            local l_Position_26 = l_v666_FirstChild_0.Position;
            if not l_v658_0 then
                l_v658_0 = "CameraPos";
            end;
            local l_WorldPosition_26 = l_v666_FirstChild_0:FindFirstChild(l_v658_0).WorldPosition;
            local v670 = v665.GetActiveCFrame();
            local v671 = CFrame.new(l_WorldPosition_26, l_Position_26);
            return (v665.Cutscenes.ZoomDisplay(v670, v671, v661 or 1, v662 or 9999999999999));
        end;
    end;
    v643.Cutscene = v657;
    v643.DelayPresses = 1;
    v643.Action = function() --[[ Line: 5267 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("SpiritBearXmas24");
    end;
    v657 = "...(snip snip)...";
    v6(v629, 1, v630, v631, v632, v633, v634, v635, v636, v637, v638, v647, v639, v640, v641, v642, v643, v657);
    v630 = "...(shtick shtack)...";
    v631 = {
        Text = "Lovely! This Galentine's Shrine is the prettiest yet.", 
        Action = function() --[[ Line: 5275 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("SpiritBearXmas24");
        end
    };
    v632 = "Just gazing at it really gets you in the mood!";
    v633 = "But if you really want to feel the love, there's a trick.";
    v634 = "Try donating [Strawberries] to the Galentine's Shrine, and just keep at it.";
    v635 = "Eventually, true love will take over! And you'll also get some special rewards.";
    v636 = {
        Text = "And we all love rewards.", 
        EndCutscene = true
    };
    v637 = "Thank you for your help! And sorry if all this lovey dovey talk has made you uncomfortable.";
    v638 = "You're not out here with the bees to think about LOVE. You're here for honey!";
    v647 = "So, go ahead, take this:";
    v639 = "(She scribbles a password on your backpack)";
    v640 = "That's my Winter Memory Match password.";
    v641 = "Now, for the cost of 100 [Snowflakes], you can play Winter Memory Match once every 5 hours.";
    v642 = "You can win all sorts of helpful supplies in that thing. Trust me, I'm a former Memory Match champ.";
    v643 = "And you know how much [Glitter] I have.";
    v657 = "Have fun with that dear, and do try donating [Strawberries] to the shrine!";
    v6(v629, 17, v630, v631, v632, v633, v634, v635, v636, v637, v638, v647, v639, v640, v641, v642, v643, v657);
    v630 = "Love will be waiting for you, when you're ready.";
    v631 = "It blows us all over, in time.";
    v6(v629, 33, v630, v631);
    v628.Say = v629;
    v627.Finish = v628;
    v617:AddOverrideEvent(v627);
end;
v7.InitGummyBear = function(v672) --[[ Line: 5457 ]] --[[ Name: InitGummyBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v673 = {
        {
            Type = "Completed Quests", 
            Quests = {
                "GummyBearXmas24"
            }
        }
    };
    local function v677(v674) --[[ Line: 5470 ]] --[[ Name: tpPlayerBack ]]
        local l_Character_0 = v674.Character;
        if not l_Character_0 then
            return;
        else
            local v676 = v674:WaitForChild("SpawnPos", 1);
            if v676 and v676.Value.p.Y > -1000 then
                l_Character_0:MoveTo(v676.Value.Position);
                return;
            else
                l_Character_0:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0, 0));
                return;
            end;
        end;
    end;
    v672:AddOverrideEvent({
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
                    "Gummy BearXmas2024"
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
                            "Gummy BearXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentGummy BearXmas2024", 
                Action = function(v678) --[[ Line: 5525 ]] --[[ Name: Action ]]
                    -- upvalues: v673 (copy)
                    local v679 = require(game.ServerStorage.PlayerTools);
                    if not v679.CheckStatReqs(v678, v673) then
                        return;
                    else
                        local v680 = v679.GetStats(v678);
                        if not v680 then
                            return;
                        else
                            v679.GivePresent(v678, "Gummy BearXmas2024");
                            v679.Alert(v678, "\240\159\142\129 Gummy Bear has given you some gifts! \240\159\142\129", "Festive");
                            local v681 = {
                                {
                                    Category = "Eggs", 
                                    Type = "GingerbreadBear", 
                                    Amount = 1, 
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
                                    Type = "LoadedDice", 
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
                            local v682 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v684 in ipairs(v681) do
                                v684.Alert = true;
                                v684.Logged = true;
                                if v682.CanGive(v684, v680, v678) then
                                    v682.Give(v684, v680, v678);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 5574 ]] --[[ Name: Say ]]
                        -- upvalues: v673 (copy)
                        if require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v673) then
                            return {
                                "I do not recognize the ungooey cultural customs of you beekeepers.", 
                                "So primitive, so weak, so unsticky...", 
                                "But I will make an exception for you, Gummy Soldier, and receive your gift at once.", 
                                "...(krumple krumple)...", 
                                "AHAHA! An entire crate of highly volatile and likely illegal GUMMYWORKS!", 
                                "With these we can fill the sky with goo!", 
                                "Blind our enemies with an EXPLOSIVE DISPLAY of SWEETNESS!", 
                                "BOOM! BOOM! KABOOM!", 
                                "Gummy Bee is pleased.", 
                                "And Gummy Bee insists that we grant you this in return: the [Gummy Globe Ornament]!", 
                                "With that ornament on that puny tree of Beesmas, you'll receive the following boosts:", 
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
                Action = v677, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    v672:AddOverrideEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "Gummy BearXmas2024"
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
                    "GummyBearXmas24"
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
                Action = v677, 
                Response = {
                    Say = {
                        "Back to work, soldier!"
                    }
                }
            }
        }
    });
    local v685 = {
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
            Name = "GummyBearXmas24", 
            DisplayName = "Gummy Bear's Goo Years Beacon", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Color = "White", 
                    Amount = 10000000000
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
                    Amount = 1000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Flying Ant", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Mechsquito", 
                    Amount = 200
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Slime", 
                    Amount = 400
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Goo", 
                    Amount = 3
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Epic", 
                    Amount = 3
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
                            "Launching Rocket", 
                            "Saturn", 
                            "Glowing Smile"
                        }, 
                        Amount = {
                            8, 
                            3, 
                            2
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "White Flag", 
                            "Alert Icon", 
                            "Atom Symbol"
                        }, 
                        Amount = {
                            6, 
                            4, 
                            5
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "TNT", 
                        Amount = 4
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Precise Eye", 
                            "Fuzz Bomb", 
                            "Purple Fleuron"
                        }, 
                        Amount = {
                            2, 
                            3, 
                            1
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Yellow Sticky Hand", 
                        Amount = 3
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Dark Flame", 
                            "Black Diamond"
                        }, 
                        Amount = {
                            1, 
                            2
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Small Shield", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Gummy Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Gummyballer", 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 100000000000
                }, 
                {
                    Category = "Sticker", 
                    Type = "Glowering Gummy Bear", 
                    Amount = 1
                }, 
                {
                    Category = "Beequip", 
                    Type = "Candy Ring", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 100, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 2500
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
                    Type = "CausticWax", 
                    Amount = 5, 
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
    local v686 = {};
    local v687 = {};
    local v688 = "Gummy Bee and I have been watching your progress.";
    local v689 = "You've crafted our gear, and begun your march down the sweet and sticky path of a Gummy Soldier.";
    local v690 = "GOO-d decision, beekeeper. Now PROVE yourself to me!";
    local v691 = "The asinine Bee Bear insists on enacting Beesmas in July.";
    local v692 = "But there is no room for SNOW in this season - now is the time for GOO!";
    local v693 = "Let's bring a swift and sticky end to Beesmas, and usher in the New Year - the GOO YEAR!";
    local v694 = "GUNK UP their gaudy decorations with the might of your [Gumdrops]!";
    local v695 = "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!";
    local v696 = "And pave the way for a full on Goo Year's Invasion.";
    local v697 = {
        Text = "This beacon requires a lot of goo to activate..."
    };
    local v698 = nil;
    local v699 = nil;
    local v700 = "Gummy Beacon";
    local v701 = 0;
    local v702 = nil;
    local l_v700_0 = v700 --[[ copy: 21 -> 24 ]];
    local v704;
    do
        local l_v698_0, l_v699_0 = v698, v699;
        v704 = function() --[[ Line: 10 ]]
            -- upvalues: l_v700_0 (copy), l_v699_0 (ref), l_v698_0 (ref), v701 (copy), v702 (copy)
            local v707 = require(game.ReplicatedStorage.CameraTools);
            local v708 = game.Workspace.Toys[l_v700_0];
            if not l_v699_0 then
                l_v699_0 = "CameraTarget";
            end;
            local l_v708_FirstChild_0 = v708:FindFirstChild(l_v699_0);
            local l_Position_27 = l_v708_FirstChild_0.Position;
            if not l_v698_0 then
                l_v698_0 = "CameraPos";
            end;
            local l_WorldPosition_27 = l_v708_FirstChild_0:FindFirstChild(l_v698_0).WorldPosition;
            local v712 = v707.GetActiveCFrame();
            local v713 = CFrame.new(l_WorldPosition_27, l_Position_27);
            return (v707.Cutscenes.ZoomDisplay(v712, v713, v701 or 1, v702 or 9999999999999));
        end;
    end;
    v697.Cutscene = v704;
    v697.DelayPresses = 1;
    v704 = "As well as a large variety of Stickers essential to its operation.";
    v698 = "But when the beacon is charged, Gummy Bee and I will be able to begin phase 2!";
    v699 = {
        Text = "YOU are the front line of the Gummy Empire!", 
        EndCutscene = true
    };
    v700 = "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v6(v687, 1, v688, v689, v690, v691, v692, v693, v694, v695, v696, v697, v704, v698, v699, v700);
    v686.Say = v687;
    v685.Start = v686;
    v686 = {};
    v687 = {};
    v688 = "GOO-d work, soldier! The beacon is nearly charged!";
    v689 = {
        Text = "Gummy Bee, initiate confiGOOration sequence."
    };
    v691 = nil;
    v692 = nil;
    v693 = "Gummy Beacon";
    v694 = 0;
    v695 = nil;
    local l_v693_0 = v693 --[[ copy: 13 -> 25 ]];
    local l_v694_0 = v694 --[[ copy: 14 -> 26 ]];
    local l_v695_0 = v695 --[[ copy: 15 -> 27 ]];
    do
        local l_v691_0, l_v692_0 = v691, v692;
        v690 = function() --[[ Line: 10 ]]
            -- upvalues: l_v693_0 (copy), l_v692_0 (ref), l_v691_0 (ref), l_v694_0 (copy), l_v695_0 (copy)
            local v719 = require(game.ReplicatedStorage.CameraTools);
            local v720 = game.Workspace.Toys[l_v693_0];
            if not l_v692_0 then
                l_v692_0 = "CameraTarget";
            end;
            local l_v720_FirstChild_0 = v720:FindFirstChild(l_v692_0);
            local l_Position_28 = l_v720_FirstChild_0.Position;
            if not l_v691_0 then
                l_v691_0 = "CameraPos";
            end;
            local l_WorldPosition_28 = l_v720_FirstChild_0:FindFirstChild(l_v691_0).WorldPosition;
            local v724 = v719.GetActiveCFrame();
            local v725 = CFrame.new(l_WorldPosition_28, l_Position_28);
            return (v719.Cutscenes.ZoomDisplay(v724, v725, l_v694_0 or 1, l_v695_0 or 9999999999999));
        end;
    end;
    v689.Cutscene = v690;
    v689.DelayPresses = 1;
    v689.Action = function() --[[ Line: 5956 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("GummyBearXmas24");
    end;
    v690 = "Aligning sugar signals... proceeding with pectin protocol...";
    v691 = {
        Text = "HAHAH! The Gummy Beacon is online!", 
        Action = function() --[[ Line: 5963 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("GummyBearXmas24");
        end
    };
    v692 = "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.";
    v693 = "Using my Gummy Cannon, I'll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...";
    v694 = "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!";
    v695 = {
        Text = "Bee Bear was a FOOL to attempt Beesmas this late!", 
        EndCutscene = true
    };
    v696 = "It ends now! Let's usher in the GOO YEAR with a BANG!";
    v6(v687, 1, v688, v689, v690, v691, v692, v693, v694, v695, v696);
    v686.Say = v687;
    v685.Finish = v686;
    v672:AddOverrideEvent(v685);
end;
v7.InitHoneyBee = function(v726) --[[ Line: 5986 ]] --[[ Name: InitHoneyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local _ = {
        {
            Type = "Equip Accessory", 
            Accessory = "Honey Mask"
        }
    };
    v726:AddOverrideEvent({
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
                    "Honey BeeXmas2024"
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
                            "Honey BeeXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentHoney BeeXmas2024", 
                Action = function(v728) --[[ Line: 6033 ]] --[[ Name: Action ]]
                    local v729 = require(game.ServerStorage.PlayerTools);
                    local v730 = v729.GetStats(v728);
                    if not v730 then
                        return;
                    else
                        v729.TakeItem(v728, {
                            Category = "Honey", 
                            Amount = math.min(4500, v730.Honey), 
                            Alert = true, 
                            Logged = true
                        });
                        v729.GivePresent(v728, "Honey BeeXmas2024");
                        v729.Alert(v728, "\240\159\142\129 Honey Bee has given you some gifts! \240\159\142\129", "Festive");
                        local v731 = {
                            {
                                Category = "Eggs", 
                                Type = "GingerbreadBear", 
                                Amount = 1
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "Honeysuckle", 
                                Amount = 33
                            }, 
                            {
                                Category = "Eggs", 
                                Type = "TropicalDrink", 
                                Amount = 3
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
                        local v732 = require(game.ReplicatedStorage.ItemPackages);
                        for _, v734 in ipairs(v731) do
                            v734.Alert = true;
                            v734.Logged = true;
                            if v732.CanGive(v734, v730, v728) then
                                v732.Give(v734, v730, v728);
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
                        "(The box contains a slip of paper)", 
                        "(On the paper is written: \"I Owe You 4,500 Honey\"", 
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
    local v736 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "BlackBearXmas24"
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
            Name = "HoneyBeeXmas24", 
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
                    Amount = 9999
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honeystorm", 
                    Amount = 999, 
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
                    Type = "Obtain To Give", 
                    NPC = "Honey Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Silly Tongue", 
                        Amount = 9
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Honey Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Honey Dipper", 
                        Amount = 9
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Honey Bee", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Honey Bee Bear", 
                        Amount = 9
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 999999999
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 99, 
                    IgnoreCap = true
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
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 999999, 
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
                    Category = "Eggs", 
                    Type = "Xmas2025Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 6272 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end, 
            Expiration = l_Value_0
        }
    };
    local v737 = {};
    local v738 = {};
    local v739 = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?";
    local v740 = "(Honey Bee sounds concerned)";
    local v741 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?"
    };
    local v742 = nil;
    local v743 = nil;
    local v744 = "Honey Bee Wreath";
    local v745 = 0.5;
    local v746 = nil;
    local l_v744_0 = v744 --[[ copy: 13 -> 18 ]];
    local l_v745_0 = v745 --[[ copy: 14 -> 19 ]];
    local l_v746_0 = v746 --[[ copy: 15 -> 20 ]];
    local v750;
    do
        local l_v742_0, l_v743_0 = v742, v743;
        v750 = function() --[[ Line: 10 ]]
            -- upvalues: l_v744_0 (copy), l_v743_0 (ref), l_v742_0 (ref), l_v745_0 (copy), l_v746_0 (copy)
            local v753 = require(game.ReplicatedStorage.CameraTools);
            local v754 = game.Workspace.Toys[l_v744_0];
            if not l_v743_0 then
                l_v743_0 = "CameraTarget";
            end;
            local l_v754_FirstChild_0 = v754:FindFirstChild(l_v743_0);
            local l_Position_29 = l_v754_FirstChild_0.Position;
            if not l_v742_0 then
                l_v742_0 = "CameraPos";
            end;
            local l_WorldPosition_29 = l_v754_FirstChild_0:FindFirstChild(l_v742_0).WorldPosition;
            local v758 = v753.GetActiveCFrame();
            local v759 = CFrame.new(l_WorldPosition_29, l_Position_29);
            return (v753.Cutscenes.ZoomDisplay(v758, v759, l_v745_0 or 1, l_v746_0 or 9999999999999));
        end;
    end;
    v741.Cutscene = v750;
    v741.DelayPresses = 1;
    v750 = "(It's staring longingly towards the Honey Wreath)";
    v742 = "(Its buzz sounds woefully disappointed)";
    v743 = {
        Text = "Buzz bzz zuh... zz...", 
        EndCutscene = true
    };
    v744 = "ZUHZZ BUZZUH!";
    v6(v738, 1, v739, v740, v741, v750, v742, v743, v744);
    v737.Say = v738;
    v736.Start = v737;
    v736.Ongoing = nil;
    v737 = {};
    v738 = {};
    v739 = "Bzz zzuh zuh!";
    v740 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)"
    };
    v750 = nil;
    v742 = nil;
    v743 = "Honey Bee Wreath";
    v744 = nil;
    v745 = nil;
    local l_v743_1 = v743 --[[ copy: 12 -> 21 ]];
    local l_v744_1 = v744 --[[ copy: 13 -> 22 ]];
    local l_v745_1 = v745 --[[ copy: 14 -> 23 ]];
    do
        local l_v750_0, l_v742_1 = v750, v742;
        v741 = function() --[[ Line: 10 ]]
            -- upvalues: l_v743_1 (copy), l_v742_1 (ref), l_v750_0 (ref), l_v744_1 (copy), l_v745_1 (copy)
            local v765 = require(game.ReplicatedStorage.CameraTools);
            local v766 = game.Workspace.Toys[l_v743_1];
            if not l_v742_1 then
                l_v742_1 = "CameraTarget";
            end;
            local l_v766_FirstChild_0 = v766:FindFirstChild(l_v742_1);
            local l_Position_30 = l_v766_FirstChild_0.Position;
            if not l_v750_0 then
                l_v750_0 = "CameraPos";
            end;
            local l_WorldPosition_30 = l_v766_FirstChild_0:FindFirstChild(l_v750_0).WorldPosition;
            local v770 = v765.GetActiveCFrame();
            local v771 = CFrame.new(l_WorldPosition_30, l_Position_30);
            return (v765.Cutscenes.ZoomDisplay(v770, v771, l_v744_1 or 1, l_v745_1 or 9999999999999));
        end;
    end;
    v740.Cutscene = v741;
    v740.DelayPresses = 1;
    v740.Action = function() --[[ Line: 6309 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("HoneyBeeXmas24");
    end;
    v741 = "(Its smile grows more and more grotesquely wide)";
    v750 = {
        Text = "BUZZZUH!!", 
        Action = function() --[[ Line: 6316 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("HoneyBeeXmas24");
        end
    };
    v742 = "(Pure satisfaction can be felt in the bee's gaze)";
    v743 = "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.";
    v744 = {
        Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.", 
        EndCutscene = true
    };
    v745 = "(You aren't sure what the bee is trying to say)";
    v746 = "(But somehow you can sense that the Honey Wreath will now grant x2 honey)";
    local v772 = "(And that it'll summon a Lvl 20 Honey Bee with each use... maybe)";
    local v773 = "Buzz buzz!";
    v6(v738, 1, v739, v740, v741, v750, v742, v743, v744, v745, v746, v772, v773);
    v737.Say = v738;
    v736.Finish = v737;
    v726:AddOverrideEvent(v736);
end;
v7.InitBubbleBeeMan = function(v774) --[[ Line: 6345 ]] --[[ Name: InitBubbleBeeMan ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v775 = {
        {
            Type = "Give Presents", 
            Amount = 15
        }
    };
    v774:AddOverrideEvent({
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
                    "Bubble Bee ManXmas2024"
                }
            }
        }, 
        Start = {
            Say = {
                "uhhhhhhhhhhhhhh"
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
                            "Bubble Bee ManXmas2024"
                        }, 
                        Negate = true
                    }
                }, 
                ActionTag = "GivePresentBubble Bee ManXmas2024", 
                Action = function(v776) --[[ Line: 6391 ]] --[[ Name: Action ]]
                    -- upvalues: v775 (copy)
                    local v777 = require(game.ServerStorage.PlayerTools);
                    if not v777.CheckStatReqs(v776, v775) then
                        return;
                    else
                        local v778 = v777.GetStats(v776);
                        if not v778 then
                            return;
                        else
                            v777.GivePresent(v776, "Bubble Bee ManXmas2024");
                            v777.Alert(v776, "\240\159\142\129 Bubble Bee Man has given you some gifts! \240\159\142\129", "Festive");
                            local v779 = {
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
                            local v780 = require(game.ReplicatedStorage.ItemPackages);
                            for _, v782 in ipairs(v779) do
                                v782.Alert = true;
                                v782.Logged = true;
                                if v780.CanGive(v782, v778, v776) then
                                    v780.Give(v782, v778, v776);
                                end;
                            end;
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = function() --[[ Line: 6444 ]] --[[ Name: Say ]]
                        -- upvalues: v775 (copy)
                        if not require(game.ReplicatedStorage.ClientStatTools).CheckReqs(v775) then
                            return {
                                "Look. Look.", 
                                "look. That [Present], jjust, you hang right on to that", 
                                "it isn't MEANT for me. Beesmas is about the bees", 
                                "So give it to the bees. wait", 
                                "err,.", 
                                "2 of them are bees but they don't have to be bees", 
                                "Just give them to the NPCs. The other NPCs, not me.", 
                                "Cause I don't need anything I have everything I'd ever want, ever", 
                                "..", 
                                "If, like, you end up giving a [Present] to EVERY other NPC, well", 
                                "Then yeah ok I'll take it. To humor you but I don't NEED it", 
                                "but that means you have to give out 15 other [Presents] first", 
                                "do you even know how to get that many [Presents]? Ddint think so", 
                                "One of them you gotta get when Onett gives them out and like", 
                                "he doesn't even know when that'll be.", 
                                "One of them you gotta get from rank 25 of the robot cake. Can you get that? Doubt it", 
                                ".. I mean, you probably can and I believe in you. Because", 
                                "because you believe in me, and the spirit of Beesmas, etc", 
                                "You can do it champ"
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
    local v784 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "BeeBear24_20"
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
            Name = "BBMXmas24", 
            Theme = "Xmas", 
            Requirements = {
                {
                    Type = "Completed Quests", 
                    Quests = {
                        "BeeBear24_20"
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
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Zone = "Coconut Field", 
                    Amount = 13333333337
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Red", 
                    Amount = 53432100000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bee", 
                    Amount = 777911911911, 
                    Desc = "Collect 711,911,911,911 Pollen with Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bubble Wand", 
                    Amount = 10000430009, 
                    Desc = "Collect 10,000,430,009 Pollen with the Bubble Wand."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bumble Bee", 
                    Amount = 3222100000, 
                    Desc = "Collect 3,222,100,000 Pollen with Bumble Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Bubble Bee", 
                    Amount = 4000430009, 
                    Desc = "Collect 4,000,430,009 Pollen with Bubble Bees."
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Fetch", 
                    Amount = 280808911, 
                    Desc = "Collect 280,808,911 Pollen with Fetch."
                }, 
                {
                    Type = "Pop Bubbles", 
                    Amount = 55504
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Brick", 
                    Amount = 19999
                }, 
                {
                    Type = "Get Score", 
                    Challenge = "RetroSwarm", 
                    Amount = 2121212, 
                    Description = "Have a Highscore of 2,121,212 or more in the Retro Swarm Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporapry = true, 
                    Tag = "Coconut Combo BuffStacks", 
                    Amount = 3211, 
                    Description = "Collect 3,211 Stacks of Coconut Combo."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Puffshroom Blessing BuffStacks", 
                    Amount = 1123, 
                    Description = "Collect 1,123 Stacks of Puffshroom Blessing."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "SnowballsCaught", 
                    Amount = 114, 
                    Description = "Get hit by Snowbear's Snowballs 114 times."
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 20
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Basic Blue Hive Skin", 
                            "Basic Red Hive Skin", 
                            "Basic Pink Hive Skin", 
                            "Basic Green Hive Skin", 
                            "Basic Black Hive Skin", 
                            "Basic White Hive Skin"
                        }, 
                        Amount = {
                            5, 
                            5, 
                            4, 
                            4, 
                            3, 
                            3
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Royal Symbol", 
                            "Cool Backpack", 
                            "Triple Exclamation"
                        }, 
                        Amount = {
                            1, 
                            2, 
                            4
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Black Truffle Mushroom", 
                            "Shiitake Mushroom", 
                            "Morel Mushroom"
                        }, 
                        Amount = {
                            5, 
                            4, 
                            4
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Eviction", 
                            "Ionic Column Top", 
                            "Ionic Column Base"
                        }, 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Pine Tree Forest Stamp", 
                            "Rose Field Stamp", 
                            "Pumpkin Patch Stamp", 
                            "Cactus Field Stamp", 
                            "Mountain Top Field Stamp", 
                            "Hub Field Stamp", 
                            "Coconut Field Stamp", 
                            "Pepper Patch Stamp", 
                            "Dandelion Field Stamp", 
                            "Mushroom Field Stamp", 
                            "Blue Flower Field Stamp", 
                            "Sunflower Field Stamp", 
                            "Clover Field Stamp", 
                            "Pineapple Patch Stamp", 
                            "Bamboo Field Stamp", 
                            "Strawberry Field Stamp"
                        }, 
                        Amount = 6
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Coiled Snake", 
                            "Standing Bean Bug", 
                            "Young Elf", 
                            "Prehistoric Boar", 
                            "Prehistoric Hand"
                        }, 
                        Amount = {
                            5, 
                            2, 
                            5, 
                            2, 
                            2
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Tornado", 
                            "Pearl Girl", 
                            "Diamond Diamond Bee"
                        }, 
                        Amount = {
                            1, 
                            2, 
                            2
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Flying Bee Bear", 
                            "Flying Festive Bee"
                        }, 
                        Amount = {
                            3, 
                            1
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Squashed Head Bear", 
                            "Stretched Head Bear", 
                            "Uplooking Bear"
                        }, 
                        Amount = {
                            1, 
                            1, 
                            3
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Abstract Color Painting", 
                            "Banana Painting", 
                            "Prism Painting"
                        }, 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Purple Fleuron", 
                            "Purple 4-Point Flower", 
                            "Mythic M", 
                            "Royal Bear"
                        }, 
                        Amount = {
                            3, 
                            3, 
                            3, 
                            1
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Red X", 
                        Amount = 12
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Standing Beekeeper", 
                            "AFK"
                        }, 
                        Amount = {
                            4, 
                            2
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Round Basic Bee", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Red Wailing Cry", 
                        Amount = 1
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "BBM", 
                    Pack = {
                        Category = "Sticker", 
                        Type = "Stick Cub Skin", 
                        Amount = 1
                    }
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1234567890000
                }, 
                {
                    Category = "Eggs", 
                    Type = "BubbleBeeJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 112, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "NectarTester", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "SoftWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "DebugWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Cog", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Brick", 
                    Amount = 1
                }, 
                {
                    Category = "Sticker", 
                    Type = "x2 Convert Speed Voucher", 
                    Amount = 5
                }, 
                {
                    Category = "Sticker", 
                    Type = "Yellow Hi", 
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
                "?????", 
                "Beesmas is a feeling its a faith its a wonder", 
                "Its not a day of the year, dude.", 
                "Beesmas is, it's the joy that the bees bring and sometimes", 
                "Sometimes the bees bring it early. Sometimes late, whatever.", 
                "And its your job as a person playing Bee Swarm Simulator to decorate for beesmas", 
                "Whenver duty calls. And it calls you to help the other NPCs do it now", 
                "An. And I'm not gonna waste your time. With my quest", 
                "Unlesa until you've spread the cheer from far to near.", 
                " cause my quest is a burden that Beesmas can't afford right now"
            }
        }
    };
    local v785 = {};
    local v786 = {};
    local v787 = "i see you when youre sleeping";
    local v788 = "i see her when shes sLeeping";
    local v789 = "i see him when hes sleeping";
    local v790 = "i see them when theyre sleeping";
    local v791 = "i see i see i see i see i see i see i see i see it ALL busta";
    local v792 = "i c u i c u i c u";
    local v793 = "and u and u and u and u and u and u and uR LIL dog too";
    local v794 = "I see us all for who we are.........";
    local v795 = "And you've all been b-b-b-b-BAD this year. Yup";
    local v796 = {
        Text = "So I'm making this list. i AM checkin it twice"
    };
    local v797 = nil;
    local v798 = nil;
    local v799 = "Naughty List";
    local v800 = 1;
    local v801 = nil;
    local l_v799_0 = v799 --[[ copy: 21 -> 24 ]];
    local l_v800_0 = v800 --[[ copy: 22 -> 25 ]];
    local l_v801_0 = v801 --[[ copy: 23 -> 26 ]];
    local v805;
    do
        local l_v797_0, l_v798_0 = v797, v798;
        v805 = function() --[[ Line: 10 ]]
            -- upvalues: l_v799_0 (copy), l_v798_0 (ref), l_v797_0 (ref), l_v800_0 (copy), l_v801_0 (copy)
            local v808 = require(game.ReplicatedStorage.CameraTools);
            local v809 = game.Workspace.Toys[l_v799_0];
            if not l_v798_0 then
                l_v798_0 = "CameraTarget";
            end;
            local l_v809_FirstChild_0 = v809:FindFirstChild(l_v798_0);
            local l_Position_31 = l_v809_FirstChild_0.Position;
            if not l_v797_0 then
                l_v797_0 = "CameraPos";
            end;
            local l_WorldPosition_31 = l_v809_FirstChild_0:FindFirstChild(l_v797_0).WorldPosition;
            local v813 = v808.GetActiveCFrame();
            local v814 = CFrame.new(l_WorldPosition_31, l_Position_31);
            return (v808.Cutscenes.ZoomDisplay(v813, v814, l_v800_0 or 1, l_v801_0 or 9999999999999));
        end;
    end;
    v796.Cutscene = v805;
    v796.DelayPresses = 1;
    v805 = "Jotting down baddies and lo[gging their vice";
    v797 = "Cause it's not just Beesmas- it's judgement day, fellas";
    v798 = "Your time is up, omega day, the end of times is here";
    v799 = "You been naughty? You beeen nice? rhetorical qUestion cause i already know";
    v800 = "(ccough)";
    v801 = "But I still got to write it down. And uhhh i need your help for that.";
    v6(v786, 1, v787, v788, v789, v790, v791, v792, v793, v794, v795, v796, v805, v797, v798, v799, v800, v801);
    v787 = "Go spy on everyone will ya? Like, I already can see everything";
    v788 = "But lets be thorough here and get a second opinion";
    v789 = "You complete this quest and by the end of it I'll know.";
    v790 = "I'll really know whose been naughty or nice";
    v791 = "And I'll write the names down and serve up justice";
    v792 = "This is the Naughty List\226\132\162";
    v793 = ".....";
    v794 = {
        Text = "Did that make sense at all?", 
        EndCutscene = true
    };
    v795 = "Doesnt matter, quest is ready, you know the drill";
    v796 = "go get those stickers happy beesmas";
    v6(v786, 17, v787, v788, v789, v790, v791, v792, v793, v794, v795, v796);
    v785.Say = v786;
    v784.Start = v785;
    v784.Ongoing = {
        Say = {
            "I sometimes wish I didn't see everything"
        }
    };
    v785 = {};
    v786 = {};
    v787 = "Whats the report chief";
    v788 = "Whose been naughty?????";
    v789 = "......";
    v790 = "literally everyone?";
    v791 = "U mean to tell me that every single individual on this forsaken planet has sinned within the past year";
    v792 = ",errmmm.";
    v793 = "i knew it";
    v794 = "Welp.";
    v795 = {
        Text = "Let's just write down literally every name"
    };
    v805 = nil;
    v797 = nil;
    v798 = "Naughty List";
    v799 = nil;
    v800 = nil;
    local l_v798_1 = v798 --[[ copy: 20 -> 27 ]];
    local l_v799_1 = v799 --[[ copy: 21 -> 28 ]];
    local l_v800_1 = v800 --[[ copy: 22 -> 29 ]];
    do
        local l_v805_0, l_v797_1 = v805, v797;
        v796 = function() --[[ Line: 10 ]]
            -- upvalues: l_v798_1 (copy), l_v797_1 (ref), l_v805_0 (ref), l_v799_1 (copy), l_v800_1 (copy)
            local v820 = require(game.ReplicatedStorage.CameraTools);
            local v821 = game.Workspace.Toys[l_v798_1];
            if not l_v797_1 then
                l_v797_1 = "CameraTarget";
            end;
            local l_v821_FirstChild_0 = v821:FindFirstChild(l_v797_1);
            local l_Position_32 = l_v821_FirstChild_0.Position;
            if not l_v805_0 then
                l_v805_0 = "CameraPos";
            end;
            local l_WorldPosition_32 = l_v821_FirstChild_0:FindFirstChild(l_v805_0).WorldPosition;
            local v825 = v820.GetActiveCFrame();
            local v826 = CFrame.new(l_WorldPosition_32, l_Position_32);
            return (v820.Cutscenes.ZoomDisplay(v825, v826, l_v799_1 or 1, l_v800_1 or 9999999999999));
        end;
    end;
    v795.Cutscene = v796;
    v795.DelayPresses = 1;
    v795.Action = function() --[[ Line: 7093 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BBMXmas24");
    end;
    v796 = "Kind of sad but it is what it is.";
    v805 = "...(scribble scribble)...";
    v797 = {
        Text = "iT's done i m ean, thats it", 
        Action = function() --[[ Line: 7101 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BBMXmas24");
        end
    };
    v798 = "Now that we've got their names, you can punish people using the Naughty List every 8 hours.";
    v799 = "i won't elaborate any further because its just too upsetting";
    v800 = {
        Text = "But there's always next year, right? Like, theres always hope for us to be nice", 
        EndCutscene = true
    };
    v801 = "Throguh the magic of bees. And belief. Unquestioned faith in Beesmas and me, anything can be done";
    v6(v786, 1, v787, v788, v789, v790, v791, v792, v793, v794, v795, v796, v805, v797, v798, v799, v800, v801);
    v787 = "I mean. I sure hope so cause, this is a lot of nauties this year and its frankly depressing";
    v788 = "my only solice is you. The MASTER of beesmas summer 2024";
    v789 = "Bless you devoted child and may your Beesmas be full and merry";
    v790 = "keep beelievein*";
    v6(v786, 17, v787, v788, v789, v790);
    v785.Say = v786;
    v784.Finish = v785;
    v774:AddEvent(v784);
end;
return v7;