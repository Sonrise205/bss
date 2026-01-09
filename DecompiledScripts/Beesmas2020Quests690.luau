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
local l_Value_0 = game.ReplicatedStorage.Xmas2020Deadline.Value;
local function _(v10, v11, v12, v13, v14) --[[ Line: 10 ]] --[[ Name: getToyCutscene ]]
    return function() --[[ Line: 11 ]]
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
v7.InitMotherBear = function(v23) --[[ Line: 38 ]] --[[ Name: InitMotherBear ]]
    -- upvalues: l_Value_0 (copy)
    local v24 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "Mother Bear's Gingerbread House", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 3000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Strawberry", 
                    Amount = 3
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Blueberry", 
                    Amount = 3
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gumdrops", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 6000
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "MoonCharm", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "FieldDice", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v25 = {};
    local v26 = {};
    local v27 = "Beesmas is about much more than free honey and gifts.";
    local v28 = "The true meaning of Beesmas is spending quality time with the ones you love!";
    local v29 = "My cubs and I simply adore building a Gingerbread House together each year.";
    local v30 = {
        Text = "But with my cubs away at camp, I'm having a... messy time making one this year."
    };
    local v31 = nil;
    local v32 = nil;
    local v33 = "Gingerbread House";
    local v34 = nil;
    local v35 = nil;
    local l_v33_0 = v33 --[[ copy: 13 -> 18 ]];
    local l_v34_0 = v34 --[[ copy: 14 -> 19 ]];
    local l_v35_0 = v35 --[[ copy: 15 -> 20 ]];
    local v39;
    do
        local l_v31_0, l_v32_0 = v31, v32;
        v39 = function() --[[ Line: 11 ]]
            -- upvalues: l_v33_0 (copy), l_v32_0 (ref), l_v31_0 (ref), l_v34_0 (copy), l_v35_0 (copy)
            local v42 = require(game.ReplicatedStorage.CameraTools);
            local v43 = game.Workspace.Toys[l_v33_0];
            if not l_v32_0 then
                l_v32_0 = "CameraTarget";
            end;
            local l_v43_FirstChild_0 = v43:FindFirstChild(l_v32_0);
            local l_Position_1 = l_v43_FirstChild_0.Position;
            if not l_v31_0 then
                l_v31_0 = "CameraPos";
            end;
            local l_WorldPosition_1 = l_v43_FirstChild_0:FindFirstChild(l_v31_0).WorldPosition;
            local v47 = v42.GetActiveCFrame();
            local v48 = CFrame.new(l_WorldPosition_1, l_Position_1);
            return (v42.Cutscenes.ZoomDisplay(v47, v48, l_v34_0 or 1, l_v35_0 or 9999999999999));
        end;
    end;
    v30.Cutscene = v39;
    v30.DelayPresses = 1;
    v39 = "Say, would you and your bees be willing to help me complete it?";
    v31 = "Together, we'll build the sweetest Gingerbread House this mountain has ever seen!";
    v32 = "I'll need you to collect some pollen, and a few different types Tokens.";
    v33 = "You can find Tokens by collecting in the field or defeating monsters.";
    v34 = "Collect 3,000 White pollen...";
    v35 = "Collect 3 Strawberry Token...";
    local v49 = "Collect 3 Blueberry Token...";
    local v50 = "And collect 1 Gumdrops Token!";
    v6(v26, 1, v27, v28, v29, v30, v39, v31, v32, v33, v34, v35, v49, v50);
    v25.Say = v26;
    v24.Start = v25;
    v25 = {};
    v26 = {};
    v27 = "This is everything we need to finish the Gingerbread House!";
    v28 = {
        Text = "Just a few more adjustments and..."
    };
    v30 = nil;
    v39 = nil;
    v31 = "Gingerbread House";
    v32 = nil;
    v33 = nil;
    local l_v31_1 = v31 --[[ copy: 11 -> 21 ]];
    local l_v32_1 = v32 --[[ copy: 12 -> 22 ]];
    local l_v33_1 = v33 --[[ copy: 13 -> 23 ]];
    do
        local l_v30_0, l_v39_0 = v30, v39;
        v29 = function() --[[ Line: 11 ]]
            -- upvalues: l_v31_1 (copy), l_v39_0 (ref), l_v30_0 (ref), l_v32_1 (copy), l_v33_1 (copy)
            local v56 = require(game.ReplicatedStorage.CameraTools);
            local v57 = game.Workspace.Toys[l_v31_1];
            if not l_v39_0 then
                l_v39_0 = "CameraTarget";
            end;
            local l_v57_FirstChild_0 = v57:FindFirstChild(l_v39_0);
            local l_Position_2 = l_v57_FirstChild_0.Position;
            if not l_v30_0 then
                l_v30_0 = "CameraPos";
            end;
            local l_WorldPosition_2 = l_v57_FirstChild_0:FindFirstChild(l_v30_0).WorldPosition;
            local v61 = v56.GetActiveCFrame();
            local v62 = CFrame.new(l_WorldPosition_2, l_Position_2);
            return (v56.Cutscenes.ZoomDisplay(v61, v62, l_v32_1 or 1, l_v33_1 or 9999999999999));
        end;
    end;
    v28.Cutscene = v29;
    v28.DelayPresses = 1;
    v28.Action = function() --[[ Line: 220 ]] --[[ Name: Action ]]
        require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateAnticipation("Mother Bear's Gingerbread House");
    end;
    v29 = {
        Text = "There! How adorable is that?", 
        Action = function() --[[ Line: 228 ]] --[[ Name: Action ]]
            require(game.ReplicatedStorage.BeesmasDecorations2020).AnimateCompletion("Mother Bear's Gingerbread House");
        end
    };
    v30 = "Now that it's complete, the Gingerbread House will generate [Gingerbread Bears] for you!";
    v39 = "For every 2 hours you spend in game, it will generate 1 [Gingerbread Bear].";
    v31 = "The [Gingerbread Bears] generate even if you forget to check the house.";
    v32 = "Whenever you do check it, it'll give all the stored [Gingerbread Bears] to you!";
    v33 = "[Gingerbread Bears] are beloved by bees, and even have a chance to turn them Gifted!";
    v34 = "In addition, you can also use them to purchase special things in Bee Bear's Catalog.";
    v35 = "They're only here during this time of year, so be sure to stock up!";
    v6(v26, 1, v27, v28, v29, v30, v39, v31, v32, v33, v34, v35);
    v25.Say = v26;
    v24.Finish = v25;
    v23:AddOverrideEvent(v24);
end;
v7.InitBlackBear = function(v63) --[[ Line: 256 ]] --[[ Name: InitBlackBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v64 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "Black Bear's Honey Wreath", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Mushroom Field", 
                    Amount = 500
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Flower Field", 
                    Amount = 500
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 25
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "FieldDice", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v65 = {};
    local v66 = {};
    local v67 = "Can you believe it's already winter?";
    local v68 = "Winter isn't the best season for making honey. But it's still a great one for eating it!";
    local v69 = "This year, I'm making a special Wreath to celebrate my love of honey.";
    local v70 = {
        Text = "But as you can see, it's looking a bit generic."
    };
    local v71 = nil;
    local v72 = nil;
    local v73 = "Honey Wreath";
    local v74 = nil;
    local v75 = nil;
    local l_v73_0 = v73 --[[ copy: 13 -> 16 ]];
    local l_v74_0 = v74 --[[ copy: 14 -> 17 ]];
    local l_v75_0 = v75 --[[ copy: 15 -> 18 ]];
    local v79;
    do
        local l_v71_0, l_v72_0 = v71, v72;
        v79 = function() --[[ Line: 11 ]]
            -- upvalues: l_v73_0 (copy), l_v72_0 (ref), l_v71_0 (ref), l_v74_0 (copy), l_v75_0 (copy)
            local v82 = require(game.ReplicatedStorage.CameraTools);
            local v83 = game.Workspace.Toys[l_v73_0];
            if not l_v72_0 then
                l_v72_0 = "CameraTarget";
            end;
            local l_v83_FirstChild_0 = v83:FindFirstChild(l_v72_0);
            local l_Position_3 = l_v83_FirstChild_0.Position;
            if not l_v71_0 then
                l_v71_0 = "CameraPos";
            end;
            local l_WorldPosition_3 = l_v83_FirstChild_0:FindFirstChild(l_v71_0).WorldPosition;
            local v87 = v82.GetActiveCFrame();
            local v88 = CFrame.new(l_WorldPosition_3, l_Position_3);
            return (v82.Cutscenes.ZoomDisplay(v87, v88, l_v74_0 or 1, l_v75_0 or 9999999999999));
        end;
    end;
    v70.Cutscene = v79;
    v70.DelayPresses = 1;
    v79 = "If you and your bees help me decorate it, we'll all be able to admire it.";
    v71 = {
        Text = "Trust me, you'll love the design I have in mind:", 
        EndCutscene = true
    };
    v72 = "Collect 500 pollen from the Mushroom Field...";
    v73 = "Collect 500 pollen from the Blue Flower Field...";
    v74 = "And collect 25 Honey Tokens!";
    v6(v66, 1, v67, v68, v69, v70, v79, v71, v72, v73, v74);
    v65.Say = v66;
    v64.Start = v65;
    v64.Ongoing = nil;
    v65 = {};
    v66 = {};
    v67 = "You gathered the ingredients, now I'll do the hard work.";
    v68 = {
        Text = "...(cut cut)...(snip snip)..."
    };
    v70 = nil;
    v79 = nil;
    v71 = "Honey Wreath";
    v72 = nil;
    v73 = nil;
    local l_v71_1 = v71 --[[ copy: 11 -> 19 ]];
    local l_v72_1 = v72 --[[ copy: 12 -> 20 ]];
    local l_v73_1 = v73 --[[ copy: 13 -> 21 ]];
    do
        local l_v70_0, l_v79_0 = v70, v79;
        v69 = function() --[[ Line: 11 ]]
            -- upvalues: l_v71_1 (copy), l_v79_0 (ref), l_v70_0 (ref), l_v72_1 (copy), l_v73_1 (copy)
            local v94 = require(game.ReplicatedStorage.CameraTools);
            local v95 = game.Workspace.Toys[l_v71_1];
            if not l_v79_0 then
                l_v79_0 = "CameraTarget";
            end;
            local l_v95_FirstChild_0 = v95:FindFirstChild(l_v79_0);
            local l_Position_4 = l_v95_FirstChild_0.Position;
            if not l_v70_0 then
                l_v70_0 = "CameraPos";
            end;
            local l_WorldPosition_4 = l_v95_FirstChild_0:FindFirstChild(l_v70_0).WorldPosition;
            local v99 = v94.GetActiveCFrame();
            local v100 = CFrame.new(l_WorldPosition_4, l_Position_4);
            return (v94.Cutscenes.ZoomDisplay(v99, v100, l_v72_1 or 1, l_v73_1 or 9999999999999));
        end;
    end;
    v68.Cutscene = v69;
    v68.DelayPresses = 1;
    v68.Action = function() --[[ Line: 421 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Black Bear's Honey Wreath");
    end;
    v69 = {
        Text = "Ta-dah! The Honey Wreath!", 
        Action = function() --[[ Line: 428 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Black Bear's Honey Wreath");
        end
    };
    v70 = "It looks even better than I imagined.";
    v79 = "Now that it's done, you may admire it once every 30 minutes.";
    v71 = "When you do, its splendor will instantly convert all pollen in your bag into Honey Tokens!";
    v72 = {
        Text = "That'll certainly speed up your honeymaking.", 
        EndCutscene = true
    };
    v73 = "Things are starting to look festive around here!";
    v74 = "If you talk to the other bears, I'm sure they'll have other Beesmas decorations to work on.";
    v75 = "Merry Beesmas!";
    v6(v66, 1, v67, v68, v69, v70, v79, v71, v72, v73, v74, v75);
    v65.Say = v66;
    v64.Finish = v65;
    v63:AddOverrideEvent(v64);
end;
v7.InitBrownBear = function(v101) --[[ Line: 452 ]] --[[ Name: InitBrownBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v102 = {
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "Brown Bear's Stockings", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 10000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 10000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Ladybug", 
                    Amount = 20, 
                    DisplayAsFrom = "Ladybugs"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Ability", 
                    Amount = 30
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 25000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v103 = {};
    local v104 = {};
    local v105 = "Hey there bud! Merry Beesmas!";
    local v106 = "I've been working overtime to try to put together something special for you beekeepers...";
    local v107 = {
        Text = "But I'm falling a bit behind, heh."
    };
    local v108 = nil;
    local v109 = nil;
    local v110 = "Stockings";
    local v111 = nil;
    local v112 = nil;
    local l_v110_0 = v110 --[[ copy: 12 -> 15 ]];
    local l_v111_0 = v111 --[[ copy: 13 -> 16 ]];
    local l_v112_0 = v112 --[[ copy: 14 -> 17 ]];
    local v116;
    do
        local l_v108_0, l_v109_0 = v108, v109;
        v116 = function() --[[ Line: 11 ]]
            -- upvalues: l_v110_0 (copy), l_v109_0 (ref), l_v108_0 (ref), l_v111_0 (copy), l_v112_0 (copy)
            local v119 = require(game.ReplicatedStorage.CameraTools);
            local v120 = game.Workspace.Toys[l_v110_0];
            if not l_v109_0 then
                l_v109_0 = "CameraTarget";
            end;
            local l_v120_FirstChild_0 = v120:FindFirstChild(l_v109_0);
            local l_Position_5 = l_v120_FirstChild_0.Position;
            if not l_v108_0 then
                l_v108_0 = "CameraPos";
            end;
            local l_WorldPosition_5 = l_v120_FirstChild_0:FindFirstChild(l_v108_0).WorldPosition;
            local v124 = v119.GetActiveCFrame();
            local v125 = CFrame.new(l_WorldPosition_5, l_Position_5);
            return (v119.Cutscenes.ZoomDisplay(v124, v125, l_v111_0 or 1, l_v112_0 or 9999999999999));
        end;
    end;
    v107.Cutscene = v116;
    v107.DelayPresses = 1;
    v116 = "See, those hooks are made for Stockings, and that's just what we'll do.";
    v108 = "Help me stuff those Stockings, and some [Royal Jelly] I'll give to you.";
    v109 = "Here's what we'll need:";
    v110 = {
        Text = "Collect 10,000 pollen from the Blue Flower Field...", 
        EndCutscene = true
    };
    v111 = "Collect 10,000 pollen from the Mushroom Field...";
    v112 = "Collect 15 Tokens from Ladybugs and collect 30 Ability Tokens!";
    v6(v104, 1, v105, v106, v107, v116, v108, v109, v110, v111, v112);
    v103.Say = v104;
    v102.Start = v103;
    v102.Ongoing = nil;
    v103 = {};
    v104 = {};
    v105 = "That's all we need. Lets just stuff em right up!";
    v106 = {
        Text = "We're putting a little bit of everything in these..."
    };
    v116 = nil;
    v108 = nil;
    v109 = "Stockings";
    v110 = nil;
    v111 = nil;
    local l_v109_1 = v109 --[[ copy: 11 -> 18 ]];
    local l_v110_1 = v110 --[[ copy: 12 -> 19 ]];
    local l_v111_1 = v111 --[[ copy: 13 -> 20 ]];
    do
        local l_v116_0, l_v108_1 = v116, v108;
        v107 = function() --[[ Line: 11 ]]
            -- upvalues: l_v109_1 (copy), l_v108_1 (ref), l_v116_0 (ref), l_v110_1 (copy), l_v111_1 (copy)
            local v131 = require(game.ReplicatedStorage.CameraTools);
            local v132 = game.Workspace.Toys[l_v109_1];
            if not l_v108_1 then
                l_v108_1 = "CameraTarget";
            end;
            local l_v132_FirstChild_0 = v132:FindFirstChild(l_v108_1);
            local l_Position_6 = l_v132_FirstChild_0.Position;
            if not l_v116_0 then
                l_v116_0 = "CameraPos";
            end;
            local l_WorldPosition_6 = l_v132_FirstChild_0:FindFirstChild(l_v116_0).WorldPosition;
            local v136 = v131.GetActiveCFrame();
            local v137 = CFrame.new(l_WorldPosition_6, l_Position_6);
            return (v131.Cutscenes.ZoomDisplay(v136, v137, l_v110_1 or 1, l_v111_1 or 9999999999999));
        end;
    end;
    v106.Cutscene = v107;
    v106.DelayPresses = 1;
    v106.Action = function() --[[ Line: 657 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Brown Bear's Stockings");
    end;
    v107 = {
        Text = "Alright!", 
        Action = function() --[[ Line: 664 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Brown Bear's Stockings");
        end
    };
    v116 = "Those are some well-stuffed Stockings! Double-stuffed with Beesmas fluff!";
    v108 = "Now that there up there, you can use the Stockings once every hour.";
    v109 = "You'll get 3 suprises each time, and you never know what they'll be!";
    v110 = "But I can guarantee at least 1 will be a Beequip for your bees to enjoy.";
    v111 = {
        Text = "Thanks for the help bud! Happy Honeydays!", 
        EndCutscene = true
    };
    v6(v104, 1, v105, v106, v107, v116, v108, v109, v110, v111);
    v103.Say = v104;
    v102.Finish = v103;
    v101:AddOverrideEvent(v102);
end;
v7.InitPandaBear = function(v138) --[[ Line: 685 ]] --[[ Name: InitPandaBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v139 = {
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
            Name = "Panda Bear's Snowbear", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 100000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 10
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
                    Amount = 100000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 15
                }, 
                {
                    Category = "Eggs", 
                    Type = "Coconut", 
                    Amount = 5, 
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
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v140 = {};
    local v141 = {};
    local v142 = "While everyone else is busy dreaming of a White Beesmas...";
    local v143 = "I'm here dreaming of a world where you beekeepers can actually defend yourselves.";
    local v144 = "Danger doesn't take time off for the Honeydays. Neither should we!";
    local v145 = {
        Text = "That's why this Beesmas, I'm putting together a Snowbear that'll help you hone your combat skills."
    };
    local v146 = nil;
    local v147 = nil;
    local v148 = "Snowbear";
    local v149 = nil;
    local v150 = nil;
    local l_v148_0 = v148 --[[ copy: 13 -> 19 ]];
    local l_v149_0 = v149 --[[ copy: 14 -> 20 ]];
    local l_v150_0 = v150 --[[ copy: 15 -> 21 ]];
    local v154;
    do
        local l_v146_0, l_v147_0 = v146, v147;
        v154 = function() --[[ Line: 11 ]]
            -- upvalues: l_v148_0 (copy), l_v147_0 (ref), l_v146_0 (ref), l_v149_0 (copy), l_v150_0 (copy)
            local v157 = require(game.ReplicatedStorage.CameraTools);
            local v158 = game.Workspace.Toys[l_v148_0];
            if not l_v147_0 then
                l_v147_0 = "CameraTarget";
            end;
            local l_v158_FirstChild_0 = v158:FindFirstChild(l_v147_0);
            local l_Position_7 = l_v158_FirstChild_0.Position;
            if not l_v146_0 then
                l_v146_0 = "CameraPos";
            end;
            local l_WorldPosition_7 = l_v158_FirstChild_0:FindFirstChild(l_v146_0).WorldPosition;
            local v162 = v157.GetActiveCFrame();
            local v163 = CFrame.new(l_WorldPosition_7, l_Position_7);
            return (v157.Cutscenes.ZoomDisplay(v162, v163, l_v149_0 or 1, l_v150_0 or 9999999999999));
        end;
    end;
    v145.Cutscene = v154;
    v145.DelayPresses = 1;
    v154 = "So far, it's not looking all that tough...";
    v146 = "But if you help me finish it, you'll be in for a real challenge.";
    v147 = {
        Text = "Let's hustle. Here's what I need:", 
        EndCutscene = true
    };
    v148 = "Collect 100,000 White pollen...";
    v149 = "Defeat 10 Rhino Beetles...";
    v150 = "And collect 25 [Snowflakes] Tokens.";
    local v164 = "That shouldn't be hard. It's the middle of winter - [Snowflakes] are falling all over the fields.";
    v6(v141, 1, v142, v143, v144, v145, v154, v146, v147, v148, v149, v150, v164);
    v140.Say = v141;
    v139.Start = v140;
    v139.Ongoing = nil;
    v140 = {};
    v141 = {};
    v142 = "Good work catching all those [Snowflakes].";
    v143 = {
        Text = "Now we can wrap this up."
    };
    v145 = nil;
    v154 = nil;
    v146 = "Snowbear";
    v147 = nil;
    v148 = nil;
    local l_v146_1 = v146 --[[ copy: 11 -> 22 ]];
    local l_v147_1 = v147 --[[ copy: 12 -> 23 ]];
    local l_v148_1 = v148 --[[ copy: 13 -> 24 ]];
    do
        local l_v145_0, l_v154_0 = v145, v154;
        v144 = function() --[[ Line: 11 ]]
            -- upvalues: l_v146_1 (copy), l_v154_0 (ref), l_v145_0 (ref), l_v147_1 (copy), l_v148_1 (copy)
            local v170 = require(game.ReplicatedStorage.CameraTools);
            local v171 = game.Workspace.Toys[l_v146_1];
            if not l_v154_0 then
                l_v154_0 = "CameraTarget";
            end;
            local l_v171_FirstChild_0 = v171:FindFirstChild(l_v154_0);
            local l_Position_8 = l_v171_FirstChild_0.Position;
            if not l_v145_0 then
                l_v145_0 = "CameraPos";
            end;
            local l_WorldPosition_8 = l_v171_FirstChild_0:FindFirstChild(l_v145_0).WorldPosition;
            local v175 = v170.GetActiveCFrame();
            local v176 = CFrame.new(l_WorldPosition_8, l_Position_8);
            return (v170.Cutscenes.ZoomDisplay(v175, v176, l_v147_1 or 1, l_v148_1 or 9999999999999));
        end;
    end;
    v143.Cutscene = v144;
    v143.DelayPresses = 1;
    v143.Action = function() --[[ Line: 856 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Panda Bear's Snowbear");
    end;
    v144 = "A few buttons here... a few sticks there... annnnd";
    v145 = {
        Text = "BAM! The Snowbear's ready for action.", 
        Action = function() --[[ Line: 864 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Panda Bear's Snowbear");
        end
    };
    v154 = "Now you'll be able to summon a Snowbear in the Spider Field once every 90 minutes.";
    v146 = "You'll have 60 seconds to defeat it before it melts, so be prepared.";
    v147 = "They're as TOUGH as they are cold. You may even need some friends to back you up.";
    v148 = "Each time you defeat a Snowbear you summoned, the next one you summon will be bigger.";
    v149 = "They'll just keep growing, leveling up, and getting stronger.";
    v150 = "That makes them the perfect punching bags for putting your bees to the test.";
    v164 = "Oh, and they're also a great source of [Snowflakes]";
    local v177 = "The higher level your Snowbear, the more [Snowflakes] you'll get by defeating it.";
    local v178 = {
        Text = "Thanks for the help. Stay safe, keep getting stronger, and have a Happy Honeydays.", 
        EndCutscene = true
    };
    v6(v141, 1, v142, v143, v144, v145, v154, v146, v147, v148, v149, v150, v164, v177, v178);
    v140.Say = v141;
    v139.Finish = v140;
    v138:AddOverrideEvent(v139);
end;
v7.InitScienceBear = function(v179) --[[ Line: 890 ]] --[[ Name: InitScienceBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v181 = {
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
            Name = "Science Bear's Beesmas Lights", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Bamboo Field", 
                    Amount = 111111
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Spider Field", 
                    Amount = 111111
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 1
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Bomb", 
                    Amount = 111
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Fireflies", 
                    Amount = 11, 
                    DisplayAsFrom = true
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 299792
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 20, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Neonberry", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glue", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v180) --[[ Line: 1027 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerAbilitiesManager).Add(v180, "Beesmas Lights");
            end, 
            Expiration = l_Value_0
        }
    };
    local v182 = {};
    local v183 = {};
    local v184 = "Oh, good thing you're here! I'll need your help.";
    local v185 = {
        Text = "I'm having some technical difficulties with the Beesmas Lights I recently strung up. They won't turn on."
    };
    local v186 = nil;
    local v187 = nil;
    local v188 = "Beesmas Lights Switch";
    local v189 = nil;
    local v190 = nil;
    local l_v188_0 = v188 --[[ copy: 11 -> 21 ]];
    local l_v189_0 = v189 --[[ copy: 12 -> 22 ]];
    local l_v190_0 = v190 --[[ copy: 13 -> 23 ]];
    local v194;
    do
        local l_v186_0, l_v187_0 = v186, v187;
        v194 = function() --[[ Line: 11 ]]
            -- upvalues: l_v188_0 (copy), l_v187_0 (ref), l_v186_0 (ref), l_v189_0 (copy), l_v190_0 (copy)
            local v197 = require(game.ReplicatedStorage.CameraTools);
            local v198 = game.Workspace.Toys[l_v188_0];
            if not l_v187_0 then
                l_v187_0 = "CameraTarget";
            end;
            local l_v198_FirstChild_0 = v198:FindFirstChild(l_v187_0);
            local l_Position_9 = l_v198_FirstChild_0.Position;
            if not l_v186_0 then
                l_v186_0 = "CameraPos";
            end;
            local l_WorldPosition_9 = l_v198_FirstChild_0:FindFirstChild(l_v186_0).WorldPosition;
            local v202 = v197.GetActiveCFrame();
            local v203 = CFrame.new(l_WorldPosition_9, l_Position_9);
            return (v197.Cutscenes.ZoomDisplay(v202, v203, l_v189_0 or 1, l_v190_0 or 9999999999999));
        end;
    end;
    v185.Cutscene = v194;
    v185.DelayPresses = 1;
    v194 = "I've investigated their circuitry and believe I've identified the problem.";
    v186 = "But in order to solve it, I'll need you and your bees to gather some resources.";
    v187 = "These lights are important! Beesmas decorations have been shown to increase the happiness";
    v188 = "And thus the work yield of bees in many peer-reviewed studies.";
    v189 = "Twinkling Beesmas Lights may inspire a sense of magic...";
    v190 = "But the psychological effects they have on us, inclding their capacity to reduce stress levels,";
    local v204 = "Aren't just magic - they're scientifically verifiable!";
    local v205 = {
        Text = "Ok. Here's what we'll need to get the lights working:", 
        EndCutscene = true
    };
    local v206 = "Collect 111,111 pollen from the Bamboo Field and Spider Field...";
    local v207 = "Collect 111 \"Bomb\" Ability Tokens...";
    local v208 = "Defeat 1 Spider...";
    local v209 = "And collect 11 tokens from Fireflies.";
    local v210 = "To get those, you'll need to wait until nighttime and chase the Fireflies that visit the fields.";
    v6(v183, 1, v184, v185, v194, v186, v187, v188, v189, v190, v204, v205, v206, v207, v208, v209, v210);
    v182.Say = v183;
    v181.Start = v182;
    v181.Ongoing = nil;
    v182 = {};
    v183 = {};
    v184 = "Fantastic! With these, I believe I should be able to get the lights working.";
    v185 = {
        Text = "Just a moment ...(twist twist)...(click clack)..."
    };
    v186 = nil;
    v187 = nil;
    v188 = "Beesmas Lights Switch";
    v189 = nil;
    v190 = nil;
    local l_v188_1 = v188 --[[ copy: 11 -> 24 ]];
    local l_v189_1 = v189 --[[ copy: 12 -> 25 ]];
    local l_v190_1 = v190 --[[ copy: 13 -> 26 ]];
    do
        local l_v186_1, l_v187_1 = v186, v187;
        v194 = function() --[[ Line: 11 ]]
            -- upvalues: l_v188_1 (copy), l_v187_1 (ref), l_v186_1 (ref), l_v189_1 (copy), l_v190_1 (copy)
            local v216 = require(game.ReplicatedStorage.CameraTools);
            local v217 = game.Workspace.Toys[l_v188_1];
            if not l_v187_1 then
                l_v187_1 = "CameraTarget";
            end;
            local l_v217_FirstChild_0 = v217:FindFirstChild(l_v187_1);
            local l_Position_10 = l_v217_FirstChild_0.Position;
            if not l_v186_1 then
                l_v186_1 = "CameraPos";
            end;
            local l_WorldPosition_10 = l_v217_FirstChild_0:FindFirstChild(l_v186_1).WorldPosition;
            local v221 = v216.GetActiveCFrame();
            local v222 = CFrame.new(l_WorldPosition_10, l_Position_10);
            return (v216.Cutscenes.ZoomDisplay(v221, v222, l_v189_1 or 1, l_v190_1 or 9999999999999));
        end;
    end;
    v185.Cutscene = v194;
    v185.DelayPresses = 1;
    v185.Action = function() --[[ Line: 1074 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Science Bear's Beesmas Lights");
    end;
    v194 = {
        Text = "There they go!", 
        Action = function() --[[ Line: 1081 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Science Bear's Beesmas Lights");
        end
    };
    v186 = "With the Beesmas Lights working, they can occasionally spawn \240\159\140\159 Falling Beesmas Lights \240\159\140\159 as you gather!";
    v187 = "You can see where they're going to fall marked as glowing green disks.";
    v188 = "If you catch them, they'll convert pollen in your bag to honey, and give you a short x2 pollen boost!";
    v189 = {
        Text = "See, decorations aren't just for looks - they're great for productivity as well.", 
        EndCutscene = true
    };
    v190 = "Oh, and you may even need to catch Falling Beesmas Lights in certain quests. So start practicing!";
    v204 = "Anyways, thank you for the help. Happy Honeydays!";
    v6(v183, 1, v184, v185, v194, v186, v187, v188, v189, v190, v204);
    v182.Say = v183;
    v181.Finish = v182;
    v179:AddOverrideEvent(v181);
end;
v7.InitPolarBear = function(v223) --[[ Line: 1105 ]] --[[ Name: InitPolarBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v224 = {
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
            Name = "Polar Bear's Beesmas Feast", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Pumpkin Patch", 
                    Amount = 250000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 250000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Strawberry Field", 
                    Amount = 250000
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
                    Tag = "Sprout", 
                    Amount = 50, 
                    DisplayAsFrom = true
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 750000
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v225 = {};
    local v226 = {};
    local v227 = "We're running behind on Beesmas big time.";
    local v228 = "My cousin, Bee Bear, has been a bit distracted this year...";
    local v229 = "In fact, we all have. This year has been a challenge for us all.";
    local v230 = {
        Text = "As you can see, I haven't even begun the Beesmas Feast..."
    };
    local v231 = nil;
    local v232 = nil;
    local v233 = "Beesmas Feast";
    local v234 = nil;
    local v235 = nil;
    local l_v233_0 = v233 --[[ copy: 13 -> 22 ]];
    local l_v234_0 = v234 --[[ copy: 14 -> 23 ]];
    local l_v235_0 = v235 --[[ copy: 15 -> 24 ]];
    local v239;
    do
        local l_v231_0, l_v232_0 = v231, v232;
        v239 = function() --[[ Line: 11 ]]
            -- upvalues: l_v233_0 (copy), l_v232_0 (ref), l_v231_0 (ref), l_v234_0 (copy), l_v235_0 (copy)
            local v242 = require(game.ReplicatedStorage.CameraTools);
            local v243 = game.Workspace.Toys[l_v233_0];
            if not l_v232_0 then
                l_v232_0 = "CameraTarget";
            end;
            local l_v243_FirstChild_0 = v243:FindFirstChild(l_v232_0);
            local l_Position_11 = l_v243_FirstChild_0.Position;
            if not l_v231_0 then
                l_v231_0 = "CameraPos";
            end;
            local l_WorldPosition_11 = l_v243_FirstChild_0:FindFirstChild(l_v231_0).WorldPosition;
            local v247 = v242.GetActiveCFrame();
            local v248 = CFrame.new(l_WorldPosition_11, l_Position_11);
            return (v242.Cutscenes.ZoomDisplay(v247, v248, l_v234_0 or 1, l_v235_0 or 9999999999999));
        end;
    end;
    v230.Cutscene = v239;
    v230.DelayPresses = 1;
    v239 = "It's supposed to be the most special meal of the year!";
    v231 = "But with all that's been going on, I've been lacking culinary inspiration...";
    v232 = "With your help, we may still be able to whip something tasty up in time!";
    v233 = {
        Text = "While I prepare the hors d'oeuvres, you collect ingredients for the main course:", 
        EndCutscene = true
    };
    v234 = "Collect 250,000 pollen from the Pumpkin Patch, Pineapple Patch, and Strawberry Field...";
    v235 = "Collect 25 [Treat] Tokens and [Pineapple] Tokens...";
    local v249 = "And collect 50 Tokens from Sprouts.";
    v6(v226, 1, v227, v228, v229, v230, v239, v231, v232, v233, v234, v235, v249);
    v225.Say = v226;
    v224.Start = v225;
    v224.Ongoing = nil;
    v225 = {};
    v226 = {};
    v227 = "Oh, finally! My hors d'oeuvres have been done for ages. Now, for the main event...";
    v228 = {
        Text = "...(chop)...(chop)..."
    };
    v230 = nil;
    v239 = nil;
    v231 = "Beesmas Feast";
    v232 = nil;
    v233 = nil;
    local l_v231_1 = v231 --[[ copy: 11 -> 25 ]];
    local l_v232_1 = v232 --[[ copy: 12 -> 26 ]];
    local l_v233_1 = v233 --[[ copy: 13 -> 27 ]];
    do
        local l_v230_0, l_v239_0 = v230, v239;
        v229 = function() --[[ Line: 11 ]]
            -- upvalues: l_v231_1 (copy), l_v239_0 (ref), l_v230_0 (ref), l_v232_1 (copy), l_v233_1 (copy)
            local v255 = require(game.ReplicatedStorage.CameraTools);
            local v256 = game.Workspace.Toys[l_v231_1];
            if not l_v239_0 then
                l_v239_0 = "CameraTarget";
            end;
            local l_v256_FirstChild_0 = v256:FindFirstChild(l_v239_0);
            local l_Position_12 = l_v256_FirstChild_0.Position;
            if not l_v230_0 then
                l_v230_0 = "CameraPos";
            end;
            local l_WorldPosition_12 = l_v256_FirstChild_0:FindFirstChild(l_v230_0).WorldPosition;
            local v260 = v255.GetActiveCFrame();
            local v261 = CFrame.new(l_WorldPosition_12, l_Position_12);
            return (v255.Cutscenes.ZoomDisplay(v260, v261, l_v232_1 or 1, l_v233_1 or 9999999999999));
        end;
    end;
    v228.Cutscene = v229;
    v228.DelayPresses = 1;
    v228.Action = function() --[[ Line: 1280 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Polar Bear's Beesmas Feast");
    end;
    v229 = "...(sizzle)...";
    v230 = "Hmm, needs a little honey...";
    v239 = "...(dash dash)...";
    v231 = "...(stir)...";
    v232 = "No! Too much honey!";
    v233 = "...(splash splash)...";
    v234 = "...(chop)...";
    v235 = "You can't rush culinary perfection.";
    v249 = "...(stir)...";
    local v262 = "...(stir stir)...";
    local v263 = "...(chop)...(stir)...";
    local v264 = {
        Text = "(ding!) All done!", 
        Action = function() --[[ Line: 1297 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Polar Bear's Beesmas Feast");
        end
    };
    local v265 = "A big ol' turkey and treat dinner made special for the Honeydays.";
    local v266 = "Now that the Beesmas Feast is ready, you may sample it once every 90 minutes.";
    v6(v226, 1, v227, v228, v229, v230, v239, v231, v232, v233, v234, v235, v249, v262, v263, v264, v265, v266);
    v227 = "It will grant Bond to ALL your bees, and make them very happy!";
    v228 = "In addition, it'll give you a variety of treats, including [Bitterberries]!";
    v229 = "If you want larger servings, you'll need more Polar Power from completing my quests.";
    v230 = "The more Polar Power you have, the better your rewards from Beesmas Feast will be!";
    v239 = {
        Text = "Thanks for bringing back my inspiration!", 
        EndCutscene = true
    };
    v231 = "And thanks for humoring my eccentric cousin. Merry Beesmas!";
    v6(v226, 17, v227, v228, v229, v230, v239, v231);
    v225.Say = v226;
    v224.Finish = v225;
    v223:AddOverrideEvent(v224);
end;
v7.InitBuckoBee = function(v267) --[[ Line: 1319 ]] --[[ Name: InitBuckoBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v268 = {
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
            Name = "Bucko Bee's Snow Machine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 150000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Flower Field", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Blue Boost", 
                    Amount = 1000
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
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
                    Amount = 250000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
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
                    Type = "BlueExtract", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v269 = {};
    local v270 = {};
    local v271 = "Winter is when Blue Bees truly excel.";
    local v272 = "We crave the crisp, cool air. We thrive in the soothing snow.";
    local v273 = "But sometimes winters are just a bit too mild for our liking.";
    local v274 = {
        Text = "That's why this year, we're giving nature a helping hand."
    };
    local v275 = nil;
    local v276 = nil;
    local v277 = "Snow Machine";
    local v278 = nil;
    local v279 = nil;
    local l_v277_0 = v277 --[[ copy: 13 -> 20 ]];
    local l_v278_0 = v278 --[[ copy: 14 -> 21 ]];
    local l_v279_0 = v279 --[[ copy: 15 -> 22 ]];
    local v283;
    do
        local l_v275_0, l_v276_0 = v275, v276;
        v283 = function() --[[ Line: 11 ]]
            -- upvalues: l_v277_0 (copy), l_v276_0 (ref), l_v275_0 (ref), l_v278_0 (copy), l_v279_0 (copy)
            local v286 = require(game.ReplicatedStorage.CameraTools);
            local v287 = game.Workspace.Toys[l_v277_0];
            if not l_v276_0 then
                l_v276_0 = "CameraTarget";
            end;
            local l_v287_FirstChild_0 = v287:FindFirstChild(l_v276_0);
            local l_Position_13 = l_v287_FirstChild_0.Position;
            if not l_v275_0 then
                l_v275_0 = "CameraPos";
            end;
            local l_WorldPosition_13 = l_v287_FirstChild_0:FindFirstChild(l_v275_0).WorldPosition;
            local v291 = v286.GetActiveCFrame();
            local v292 = CFrame.new(l_WorldPosition_13, l_Position_13);
            return (v286.Cutscenes.ZoomDisplay(v291, v292, l_v278_0 or 1, l_v279_0 or 9999999999999));
        end;
    end;
    v274.Cutscene = v283;
    v274.DelayPresses = 1;
    v283 = "With this Snow Machine, we'll be able to summon Snow Storms on command!";
    v275 = "Unfortunately, construction is still under way.";
    v276 = "If you and your swarm pitch in, we should have it operational in no time.";
    v277 = {
        Text = "Time to paint this Beesmas white and blue:", 
        EndCutscene = true
    };
    v278 = "Collect 150,000,000 Blue Pollen...";
    v279 = "Collect 50,000,000 pollen from the Blue Flower Field...";
    local v293 = "Collect 50,000,000 pollen from the Pineapple Patch...";
    local v294 = "Collect 1,000 \"Blue Boost\" Tokens...";
    local v295 = "Defeat 10 Spiders...";
    local v296 = "And use 250 Snowflakes.";
    v6(v270, 1, v271, v272, v273, v274, v283, v275, v276, v277, v278, v279, v293, v294, v295, v296);
    v269.Say = v270;
    v268.Start = v269;
    v268.Ongoing = nil;
    v269 = {};
    v270 = {};
    v271 = "Beautiful! The Snow Machine is just about ready to go.";
    v272 = {
        Text = "Just a few more adjustments and..."
    };
    v274 = nil;
    v283 = nil;
    v275 = "Snow Machine";
    v276 = nil;
    v277 = nil;
    local l_v275_1 = v275 --[[ copy: 11 -> 23 ]];
    local l_v276_1 = v276 --[[ copy: 12 -> 24 ]];
    do
        local l_v274_0, l_v283_0 = v274, v283;
        v273 = function() --[[ Line: 11 ]]
            -- upvalues: l_v275_1 (copy), l_v283_0 (ref), l_v274_0 (ref), l_v276_1 (copy), v277 (copy)
            local v301 = require(game.ReplicatedStorage.CameraTools);
            local v302 = game.Workspace.Toys[l_v275_1];
            if not l_v283_0 then
                l_v283_0 = "CameraTarget";
            end;
            local l_v302_FirstChild_0 = v302:FindFirstChild(l_v283_0);
            local l_Position_14 = l_v302_FirstChild_0.Position;
            if not l_v274_0 then
                l_v274_0 = "CameraPos";
            end;
            local l_WorldPosition_14 = l_v302_FirstChild_0:FindFirstChild(l_v274_0).WorldPosition;
            local v306 = v301.GetActiveCFrame();
            local v307 = CFrame.new(l_WorldPosition_14, l_Position_14);
            return (v301.Cutscenes.ZoomDisplay(v306, v307, l_v276_1 or 1, v277 or 9999999999999));
        end;
    end;
    v272.Cutscene = v273;
    v272.DelayPresses = 1;
    v272.Action = function() --[[ Line: 1491 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Bucko Bee's Snow Machine");
    end;
    v273 = {
        Text = "It's online! Now that's cool.", 
        Action = function() --[[ Line: 1497 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Bucko Bee's Snow Machine");
        end
    };
    v274 = "Using the Snow Machine, you'll be able to summon Snow Storms on command every 2 hours.";
    v283 = "Think of all those [Snowflakes]. I bet your friends will really appreciate it too.";
    v275 = {
        Text = "We here at the Blue HQ can't thank you enough.", 
        EndCutscene = true
    };
    v276 = "Now it's time to enjoy our Blue Beesmas!";
    v6(v270, 1, v271, v272, v273, v274, v283, v275, v276);
    v269.Say = v270;
    v268.Finish = v269;
    v267:AddOverrideEvent(v268);
end;
v7.InitOnett = function(v308) --[[ Line: 1519 ]] --[[ Name: InitOnett ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v309 = {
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
            Name = "Onett's Yard Art on The Lid", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 50000000
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Use Items", 
                    Item = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Honey Wreath", 
                    Amount = 3, 
                    DescriptionOverride = "Admire Black Bear's Honey Wreath 3 times."
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Gingerbread House", 
                    Amount = 3, 
                    DescriptionOverride = "Check Mother Bear's Gingerbread House 3 times."
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Beesmas Feast", 
                    Amount = 3, 
                    DescriptionOverride = "Dig in to Polar Bear's Beesmas Feast 3 times."
                }, 
                {
                    Type = "Catch Falling Beesmas Lights", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Inspire", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Werewolf", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "King Beetle", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 3
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 100000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 5, 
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
                    Type = "SuperSmoothie", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v310 = {};
    local v311 = {};
    local v312 = "This is Bee Swarm's latest-to-arrive Winter Update yet!";
    local v313 = "This time I didn't even finish by Christmas day...";
    local v314 = "But I have a good excuse.";
    local v315 = {
        Text = "I was working on this. It's my Yard Art."
    };
    local v316 = nil;
    local v317 = nil;
    local v318 = "Onett's Lid Art";
    local v319 = nil;
    local v320 = nil;
    local l_v318_0 = v318 --[[ copy: 13 -> 22 ]];
    local l_v319_0 = v319 --[[ copy: 14 -> 23 ]];
    local l_v320_0 = v320 --[[ copy: 15 -> 24 ]];
    local v324;
    do
        local l_v316_0, l_v317_0 = v316, v317;
        v324 = function() --[[ Line: 11 ]]
            -- upvalues: l_v318_0 (copy), l_v317_0 (ref), l_v316_0 (ref), l_v319_0 (copy), l_v320_0 (copy)
            local v327 = require(game.ReplicatedStorage.CameraTools);
            local v328 = game.Workspace.Toys[l_v318_0];
            if not l_v317_0 then
                l_v317_0 = "CameraTarget";
            end;
            local l_v328_FirstChild_0 = v328:FindFirstChild(l_v317_0);
            local l_Position_15 = l_v328_FirstChild_0.Position;
            if not l_v316_0 then
                l_v316_0 = "CameraPos";
            end;
            local l_WorldPosition_15 = l_v328_FirstChild_0:FindFirstChild(l_v316_0).WorldPosition;
            local v332 = v327.GetActiveCFrame();
            local v333 = CFrame.new(l_WorldPosition_15, l_Position_15);
            return (v327.Cutscenes.ZoomDisplay(v332, v333, l_v319_0 or 1, l_v320_0 or 9999999999999));
        end;
    end;
    v315.Cutscene = v324;
    v315.DelayPresses = 1;
    v324 = "Well, it's kind of yard art. I don't have a yard, so I'm using it to decorate the lid.";
    v316 = "The big white platform - that's the lid that I've been trying to open. Anyways";
    v317 = "Look, there's Black Bear and Mother Bear in the center, staring at something.";
    v318 = "On the right, that's King Stick Bug and King Bumble Bee. They're wise and came from far away.";
    v319 = "On the left, that's Queen Spirit Bear, who rode King Beetle over 100 miles just to join the scene.";
    v320 = "So, as you can see, it's coming along. But...";
    local v334 = "I just feel like it's missing something. I don't know what exactly.";
    local v335 = {
        Text = "If you complete my quest, maybe it'll come to me.", 
        EndCutscene = true
    };
    local v336 = "After that, I can keep working on the rest of the Beesmas update.";
    local v337 = "I've put the Quest in your Quest menu. It's a lot of Beesmas related stuff!";
    local v338 = "Oh, and you'll need to collect some Inspire Tokens. Those are created by Gifted Bees.";
    local v339 = "You can get one by purchasing the [Star Jelly] in Bee Bear's Catalog.";
    v6(v311, 1, v312, v313, v314, v315, v324, v316, v317, v318, v319, v320, v334, v335, v336, v337, v338, v339);
    v312 = "Hopefully if we do a little bit of everything, that'll get my creativity flowing.";
    v6(v311, 17, v312);
    v310.Say = v311;
    v309.Start = v310;
    v309.Ongoing = nil;
    v310 = {};
    v311 = {};
    v312 = "Oh! You finished my quest!";
    v313 = "Well, sorry to tell you this, but I don't need your help anymore. That's ok though.";
    v314 = "It came to me in a vision... I know what my Lid Art needs...";
    v315 = {
        Text = "Something very special..."
    };
    v316 = "CameraPosBaby";
    v317 = "CameraTargetBaby";
    v318 = "Onett's Lid Art";
    v319 = nil;
    v320 = nil;
    local l_v318_1 = v318 --[[ copy: 13 -> 25 ]];
    local l_v319_1 = v319 --[[ copy: 14 -> 26 ]];
    local l_v320_1 = v320 --[[ copy: 15 -> 27 ]];
    do
        local l_v316_1, l_v317_1 = v316, v317;
        v324 = function() --[[ Line: 11 ]]
            -- upvalues: l_v318_1 (copy), l_v317_1 (ref), l_v316_1 (ref), l_v319_1 (copy), l_v320_1 (copy)
            local v345 = require(game.ReplicatedStorage.CameraTools);
            local v346 = game.Workspace.Toys[l_v318_1];
            if not l_v317_1 then
                l_v317_1 = "CameraTarget";
            end;
            local l_v346_FirstChild_0 = v346:FindFirstChild(l_v317_1);
            local l_Position_16 = l_v346_FirstChild_0.Position;
            if not l_v316_1 then
                l_v316_1 = "CameraPos";
            end;
            local l_WorldPosition_16 = l_v346_FirstChild_0:FindFirstChild(l_v316_1).WorldPosition;
            local v350 = v345.GetActiveCFrame();
            local v351 = CFrame.new(l_WorldPosition_16, l_Position_16);
            return (v345.Cutscenes.ZoomDisplay(v350, v351, l_v319_1 or 1, l_v320_1 or 9999999999999));
        end;
    end;
    v315.Cutscene = v324;
    v315.DelayPresses = 1;
    v315.Action = function() --[[ Line: 1803 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Onett's Yard Art on The Lid");
    end;
    v324 = {
        Text = "Look! It's Baby Bee in the manger!", 
        Action = function() --[[ Line: 1809 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Onett's Yard Art on The Lid");
        end
    };
    v316 = "Finally it's done!";
    v317 = "Now that I see it complete, I can say it was definitely worth delaying the update to finish it.";
    v318 = "And it's not just for looks: Now, you'll be able to gander at it once every 8 hours.";
    v319 = "When you do, it'll summon 3 temporary bees to join your swarm for 30 minutes.";
    v320 = "It'll also give you a variety of random gifts.";
    v334 = "And best of all, it'll summon a \240\159\140\159 Guiding Star \240\159\140\159 in a random field for you and your friends to use!";
    v335 = "Guiding Stars boost pollen and capacity for all players in the field.";
    v336 = "They usually go to fields you've collected the least in, so they're a great way to catch up on your badges.";
    v337 = {
        Text = "Anyways, you'll be able to enjoy the winter activities in Bee Swarm until February", 
        EndCutscene = true
    };
    v338 = "Cause that's just how late we do things around here.";
    v339 = "If you come back in a week or so, Spirit Bear and Stick Bug will have quests ready for you, I think.";
    v6(v311, 1, v312, v313, v314, v315, v324, v316, v317, v318, v319, v320, v334, v335, v336, v337, v338, v339);
    v312 = "Well, that's all I've got to say! Except for Merry Beesmas!";
    v6(v311, 17, v312);
    v310.Say = v311;
    v309.Finish = v310;
    v308:AddOverrideEvent(v309);
end;
v7.InitRileyBee = function(v352) --[[ Line: 1840 ]] --[[ Name: InitRileyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v353 = {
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
            Name = "Riley Bee's Honeyday Candles", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 150000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Mushroom Field", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 50000000
                }, 
                {
                    Type = "Spawn Flames", 
                    Amount = 500
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Red Bomb", 
                    Amount = 500
                }, 
                {
                    Type = "Use Items", 
                    Item = "Oil", 
                    Amount = 5
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 250000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "FieldDice", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedExtract", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v354 = {};
    local v355 = {};
    local v356 = "This is the worst Beesmas ever!";
    local v357 = "It's so cold the Fire Bees can't even ignite the flowers.";
    local v358 = "Demon Bee is threatening to return to the underworld.";
    local v359 = "And Spicy Bee's engine is freezing up!";
    local v360 = "The Blue Bees are trying to make it even WORSE with their Snow Machine!";
    local v361 = "But there's still hope... if we can ignite the Honeyday Candles.";
    local v362 = {
        Text = "They'll provide enough heat to get Red HQ operational again."
    };
    local v363 = nil;
    local v364 = nil;
    local v365 = "Honeyday Candles";
    local v366 = nil;
    local v367 = nil;
    local l_v365_0 = v365 --[[ copy: 16 -> 21 ]];
    local l_v366_0 = v366 --[[ copy: 17 -> 22 ]];
    local l_v367_0 = v367 --[[ copy: 18 -> 23 ]];
    local v371;
    do
        local l_v363_0, l_v364_0 = v363, v364;
        v371 = function() --[[ Line: 11 ]]
            -- upvalues: l_v365_0 (copy), l_v364_0 (ref), l_v363_0 (ref), l_v366_0 (copy), l_v367_0 (copy)
            local v374 = require(game.ReplicatedStorage.CameraTools);
            local v375 = game.Workspace.Toys[l_v365_0];
            if not l_v364_0 then
                l_v364_0 = "CameraTarget";
            end;
            local l_v375_FirstChild_0 = v375:FindFirstChild(l_v364_0);
            local l_Position_17 = l_v375_FirstChild_0.Position;
            if not l_v363_0 then
                l_v363_0 = "CameraPos";
            end;
            local l_WorldPosition_17 = l_v375_FirstChild_0:FindFirstChild(l_v363_0).WorldPosition;
            local v379 = v374.GetActiveCFrame();
            local v380 = CFrame.new(l_WorldPosition_17, l_Position_17);
            return (v374.Cutscenes.ZoomDisplay(v379, v380, l_v366_0 or 1, l_v367_0 or 9999999999999));
        end;
    end;
    v362.Cutscene = v371;
    v362.DelayPresses = 1;
    v371 = "But we'll need your help!";
    v363 = {
        Text = "Hurry up, before we all freeze to death:", 
        EndCutscene = true
    };
    v364 = "Collect 150,000,000 Red Pollen...";
    v365 = "Collect 50,000,000 pollen from the Mushroom Field...";
    v366 = "Collect 50,000,000 pollen from the Pineapple Patch...";
    v367 = "Spawn 500 Flames";
    local v381 = "Defeat 50 Scorpions...";
    local v382 = "And use 5 [Oils]!";
    v6(v355, 1, v356, v357, v358, v359, v360, v361, v362, v371, v363, v364, v365, v366, v367, v381, v382);
    v354.Say = v355;
    v353.Start = v354;
    v353.Ongoing = nil;
    v354 = {};
    v355 = {};
    v356 = "Hurry hurry hurry, light them up!";
    v357 = {
        Text = "Everyone look! The beekeeper's lighting the candles!"
    };
    v359 = nil;
    v360 = nil;
    v361 = "Honeyday Candles";
    v362 = nil;
    v371 = nil;
    local l_v361_0 = v361 --[[ copy: 11 -> 24 ]];
    local l_v362_0 = v362 --[[ copy: 12 -> 25 ]];
    local l_v371_0 = v371 --[[ copy: 13 -> 26 ]];
    do
        local l_v359_0, l_v360_0 = v359, v360;
        v358 = function() --[[ Line: 11 ]]
            -- upvalues: l_v361_0 (copy), l_v360_0 (ref), l_v359_0 (ref), l_v362_0 (copy), l_v371_0 (copy)
            local v388 = require(game.ReplicatedStorage.CameraTools);
            local v389 = game.Workspace.Toys[l_v361_0];
            if not l_v360_0 then
                l_v360_0 = "CameraTarget";
            end;
            local l_v389_FirstChild_0 = v389:FindFirstChild(l_v360_0);
            local l_Position_18 = l_v389_FirstChild_0.Position;
            if not l_v359_0 then
                l_v359_0 = "CameraPos";
            end;
            local l_WorldPosition_18 = l_v389_FirstChild_0:FindFirstChild(l_v359_0).WorldPosition;
            local v393 = v388.GetActiveCFrame();
            local v394 = CFrame.new(l_WorldPosition_18, l_Position_18);
            return (v388.Cutscenes.ZoomDisplay(v393, v394, l_v362_0 or 1, l_v371_0 or 9999999999999));
        end;
    end;
    v357.Cutscene = v358;
    v357.DelayPresses = 1;
    v357.Action = function() --[[ Line: 2016 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Riley Bee's Honeyday Candles");
    end;
    v358 = {
        Text = "Yaaaaaaaaaaay! We're saved!", 
        Action = function() --[[ Line: 2022 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Riley Bee's Honeyday Candles");
        end
    };
    v359 = "With the Honeyday Candles lit, the Red Bees are back in action!";
    v360 = "Now every 4 hours, you can use it to recruit 3 temporary Red Bees for 30 minutes...";
    v361 = "And it'll also give you a [Swirled Wax]!";
    v362 = "[Swirled Waxes] can be used to re-roll the stats of a Bee's Beequip, for better or worse.";
    v371 = "Beequips with higher potential are more likely to roll better stats.";
    v363 = "If you have a beequip with high potential and want to test your luck, test them out!";
    v364 = "To use a [Swirled Wax], just drag it to the hive slot of the bee holding the Beequip you want to alter.";
    v365 = {
        Text = "It's pretty rad! Well, thanks for bringing warmth back to Beesmas.", 
        EndCutscene = true
    };
    v366 = "Tell Bucko Bee the Snow Machine is powerless now! Happy Honeydays!";
    v6(v355, 1, v356, v357, v358, v359, v360, v361, v362, v371, v363, v364, v365, v366);
    v354.Say = v355;
    v353.Finish = v354;
    v352:AddOverrideEvent(v353);
end;
v7.InitStickBug = function(v395) --[[ Line: 2045 ]] --[[ Name: InitStickBug ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v398 = {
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
            Name = "Stick Bug's Nymph Hats", 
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
                    Amount = 100, 
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Sprout", 
                    Amount = 500, 
                    DisplayAsFrom = "Sprouts"
                }, 
                {
                    Type = "Craft Ingredients", 
                    Amount = 150
                }, 
                {
                    Type = "Discard Beequips", 
                    Amount = 25
                }, 
                {
                    Type = "Catch Falling Coconuts", 
                    Amount = 500
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Werewolf", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "King Beetle", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 50000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 50, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Bitterberry", 
                    Amount = 250, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "TropicalDrink", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Pinecone", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(v396) --[[ Line: 2201 ]] --[[ Name: OnComplete ]]
                spawn(function() --[[ Line: 2202 ]]
                    -- upvalues: v396 (copy)
                    wait(2);
                    if not require(game.ServerStorage.PlayerTools).IsActive(v396) then
                        return;
                    else
                        local v397 = require(game.ServerStorage.StickBugChallenge);
                        if v397.IsRunning() then
                            return;
                        else
                            v397.Run(v396, {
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
    local v399 = {};
    local v400 = {};
    local v401 = "Hey there flesh-bug.";
    local v402 = "Your bees are looking pretty fresh with their new Beequips.";
    local v403 = {
        Text = "The Stick Nymphs have definitely noticed. And now they want in on the fashion fun."
    };
    local v404 = nil;
    local v405 = nil;
    local v406 = "Festive Nymphs";
    local v407 = nil;
    local v408 = nil;
    local l_v406_0 = v406 --[[ copy: 12 -> 15 ]];
    local l_v407_0 = v407 --[[ copy: 13 -> 16 ]];
    local v411;
    do
        local l_v404_0, l_v405_0 = v404, v405;
        v411 = function() --[[ Line: 11 ]]
            -- upvalues: l_v406_0 (copy), l_v405_0 (ref), l_v404_0 (ref), l_v407_0 (copy), v408 (copy)
            local v414 = require(game.ReplicatedStorage.CameraTools);
            local v415 = game.Workspace.Toys[l_v406_0];
            if not l_v405_0 then
                l_v405_0 = "CameraTarget";
            end;
            local l_v415_FirstChild_0 = v415:FindFirstChild(l_v405_0);
            local l_Position_19 = l_v415_FirstChild_0.Position;
            if not l_v404_0 then
                l_v404_0 = "CameraPos";
            end;
            local l_WorldPosition_19 = l_v415_FirstChild_0:FindFirstChild(l_v404_0).WorldPosition;
            local v419 = v414.GetActiveCFrame();
            local v420 = CFrame.new(l_WorldPosition_19, l_Position_19);
            return (v414.Cutscenes.ZoomDisplay(v419, v420, l_v407_0 or 1, v408 or 9999999999999));
        end;
    end;
    v403.Cutscene = v411;
    v403.DelayPresses = 1;
    v411 = "They're pretty bummed about being left out. Can't even get them to dance.";
    v404 = "We've got to cheer them up. Think you could help me make some hats for the nymphs?";
    v405 = {
        Text = "If you do, I'll make it worth your while.", 
        EndCutscene = true
    };
    v6(v400, 1, v401, v402, v403, v411, v404, v405);
    v399.Say = v400;
    v398.Start = v399;
    v398.Ongoing = nil;
    v399 = {};
    v400 = {};
    v401 = "You pulled through, flesh-bug.";
    v402 = {
        Text = "These hats'll be a perfect fit. Go ahead Nymphs, try them on."
    };
    v411 = nil;
    v404 = nil;
    v405 = "Festive Nymphs";
    v406 = nil;
    v407 = nil;
    local l_v405_1 = v405 --[[ copy: 11 -> 17 ]];
    local l_v406_1 = v406 --[[ copy: 12 -> 18 ]];
    local l_v407_1 = v407 --[[ copy: 13 -> 19 ]];
    do
        local l_v411_0, l_v404_1 = v411, v404;
        v403 = function() --[[ Line: 11 ]]
            -- upvalues: l_v405_1 (copy), l_v404_1 (ref), l_v411_0 (ref), l_v406_1 (copy), l_v407_1 (copy)
            local v426 = require(game.ReplicatedStorage.CameraTools);
            local v427 = game.Workspace.Toys[l_v405_1];
            if not l_v404_1 then
                l_v404_1 = "CameraTarget";
            end;
            local l_v427_FirstChild_0 = v427:FindFirstChild(l_v404_1);
            local l_Position_20 = l_v427_FirstChild_0.Position;
            if not l_v411_0 then
                l_v411_0 = "CameraPos";
            end;
            local l_WorldPosition_20 = l_v427_FirstChild_0:FindFirstChild(l_v411_0).WorldPosition;
            local v431 = v426.GetActiveCFrame();
            local v432 = CFrame.new(l_WorldPosition_20, l_Position_20);
            return (v426.Cutscenes.ZoomDisplay(v431, v432, l_v406_1 or 1, l_v407_1 or 9999999999999));
        end;
    end;
    v402.Cutscene = v403;
    v402.DelayPresses = 1;
    v402.Action = function() --[[ Line: 2245 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Stick Bug's Nymph Hats");
    end;
    v403 = {
        Text = "Nice! They look dapper in those things, and they're cheering up already.", 
        Action = function() --[[ Line: 2251 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Stick Bug's Nymph Hats");
        end
    };
    v411 = "Now that the Stick Nymphs have hats, Festive Nymphs may spawn during challenges you start with me.";
    v404 = "Festive Nymphs give improved loot, and grant a stack of \"Festive Nymph Blessing\" when you defeat them.";
    v405 = "That blessing gives bonus Capacity, Instant Bee Gather Conversion, Honey Per Pollen, and Bee Attack.";
    v406 = "It stacks up to 250 times and lasts 8 hours. Should be a nice boost to your hive.";
    v407 = {
        Text = "My Stick Nymphs are happy and raring to go. How about we test their new hats out now.", 
        EndCutscene = true
    };
    v6(v400, 1, v401, v402, v403, v411, v404, v405, v406, v407);
    v399.Say = v400;
    v398.Finish = v399;
    v395:AddOverrideEvent(v398);
end;
v7.InitSpiritBear = function(v433) --[[ Line: 2274 ]] --[[ Name: InitSpiritBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local v435 = {
        StartReqs = {
            {
                Type = "Have Bees", 
                Amount = 35
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "Spirit Bear's Galentine's Shrine", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 240000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Zone = "Rose Field", 
                    Amount = 40000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Zone = "Strawberry Field", 
                    Amount = 40000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Zone = "Blue Flower Field", 
                    Amount = 40000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Red", 
                    Amount = 4000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Moon Charm", 
                    Amount = 250
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "Strawberry", 
                    Amount = 300
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "RedExtract", 
                    Amount = 10
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "MagicBean", 
                    Amount = 5
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "TropicalDrink", 
                    Amount = 3
                }, 
                {
                    Type = "Donate To Wind Shrine", 
                    Item = "StarJelly", 
                    Amount = 1
                }, 
                {
                    Type = "Use Items", 
                    Item = "Glitter", 
                    Amount = 5
                }, 
                {
                    Type = "Use Items", 
                    Item = "CloudVial", 
                    Amount = 25
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Match Pairs", 
                    Amount = 25
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 250000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glitter", 
                    Amount = 10, 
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
                    Type = "JellyBeans", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "SuperSmoothie", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 2493 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Happenings.FallingSnowflakesManager).TriggerSnowStorm(45, "Spirit Bear");
            end, 
            Expiration = l_Value_0
        }
    };
    local v436 = {};
    local v437 = {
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
    local v438 = "(Cough)";
    local v439 = "\240\159\142\181 It's the tiiime of the seeeason for loviiing!\240\159\142\181 ";
    local v440 = "Ok ok, enough singing. You're frightening the bees again, Spirit Bear.";
    local v441 = "And don't worry, dear. I'm not asking you out on a date.";
    local v442 = "But I do need your help.";
    local v443 = "You see, one of my most cherished Honeydays is nearly here...";
    local v444 = "Galentine's Day! A special day which commemorates love, and how it moves us all like a swift breeze!";
    local v445 = "No, not Valentine's Day, dear. GALEntines. Gale is another word for wind.";
    local v446 = {
        Text = "Each Galentine's Day, I decorate the Wind Shrine with lovely hearts and bows."
    };
    local v447 = nil;
    local v448 = nil;
    local v449 = "Galentines Shrine";
    local v450 = nil;
    local v451 = nil;
    local l_v449_0 = v449 --[[ copy: 18 -> 22 ]];
    local l_v450_0 = v450 --[[ copy: 19 -> 23 ]];
    local l_v451_0 = v451 --[[ copy: 20 -> 24 ]];
    local v455;
    do
        local l_v447_0, l_v448_0 = v447, v448;
        v455 = function() --[[ Line: 11 ]]
            -- upvalues: l_v449_0 (copy), l_v448_0 (ref), l_v447_0 (ref), l_v450_0 (copy), l_v451_0 (copy)
            local v458 = require(game.ReplicatedStorage.CameraTools);
            local v459 = game.Workspace.Toys[l_v449_0];
            if not l_v448_0 then
                l_v448_0 = "CameraTarget";
            end;
            local l_v459_FirstChild_0 = v459:FindFirstChild(l_v448_0);
            local l_Position_21 = l_v459_FirstChild_0.Position;
            if not l_v447_0 then
                l_v447_0 = "CameraPos";
            end;
            local l_WorldPosition_21 = l_v459_FirstChild_0:FindFirstChild(l_v447_0).WorldPosition;
            local v463 = v458.GetActiveCFrame();
            local v464 = CFrame.new(l_WorldPosition_21, l_Position_21);
            return (v458.Cutscenes.ZoomDisplay(v463, v464, l_v450_0 or 1, l_v451_0 or 9999999999999));
        end;
    end;
    v446.Cutscene = v455;
    v446.DelayPresses = 1;
    v455 = "But old Spirit Bear is just not feeling up to it this year. Booo!";
    v447 = "Without the Galentine's Day decorations, theres nothing to balance out all this";
    v448 = "(She waves her Petal Wand around)";
    v449 = "All this Beesmas. We need those hearts on the Shrine, dear. It's imperative.";
    v450 = "...";
    v451 = "What's wrong? Your bees don't want Beesmas to end?";
    local v465 = "Oh, I know, sweethearts, I know. We all wish the magic could last forever!";
    v6(v437, 17, v438, v439, v440, v441, v442, v443, v444, v445, v446, v455, v447, v448, v449, v450, v451, v465);
    v438 = "But Galentine's Day is a whole other type of magic - and just as fun!";
    v439 = "The magic of loooove!";
    v440 = "Yes yes I know. Love isn't as much fun as toys and gifts.";
    v441 = "But Spirit Bear likes what she likes, and every year she likes seeing a dolled up Wind Shrine on Galentine's Day.";
    v442 = "Frankly, I don't care about the winds of love. Took down my sails ages ago (although I got good use out of them).";
    v443 = "But I do very much care about keeping things pretty around here.";
    v444 = "...";
    v445 = {
        Text = "Tell you what, if you decorate the Wind Shrine, I'll give you something special.", 
        EndCutscene = true
    };
    v446 = "My Winter Memory Match membership info! Heheh.";
    v455 = "You can't play Winter Memory Match without a membership, and you can't get new ones! I'm grandfathered in.";
    v447 = "Winter Memory Match is a true delight. The prizes are outstanding, from my experience.";
    v448 = "If you want to play Winter Memory Match, all you need to do is liven up that Shrine.";
    v449 = "Hearts and bows, and a fresh coat of paint. It'll be just lovely!";
    v450 = "(Cough)";
    v451 = "Excuse me, dear. I'm not feeling so well.";
    v465 = "I'm not sick. When you get to my age some days are just coughing days.";
    v6(v437, 33, v438, v439, v440, v441, v442, v443, v444, v445, v446, v455, v447, v448, v449, v450, v451, v465);
    v438 = "...";
    v439 = "You wouldn't subject an old coughing bear to the fumes of Galentine's Day paint, though, would you?";
    v440 = "I didn't think so. Oooh, you're a real sweetheart.";
    v441 = "So go on now! Go make the Shrine pretty for Spirit Bear!";
    v442 = "And who knows, maybe the Galentine's Shrine will help you find a little sweetheart of your own!";
    v443 = "Heheh. Oh, I'm just teasing you.";
    v444 = "No room for romance in the busy life of a honeymaker. Isn't that right?";
    v445 = "(Cough)";
    v446 = "Ach.";
    v6(v437, 49, v438, v439, v440, v441, v442, v443, v444, v445, v446);
    v436.Say = v437;
    v435.Start = v436;
    v435.Ongoing = nil;
    v436 = {};
    v437 = {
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
        "What? Really?"
    };
    v438 = "Oh! Where did the time go?";
    v439 = "Oh, but does Beesmas really have to end?";
    v440 = "Who says the festive magic can't last all year long?";
    v441 = "Huh? I said that?";
    v442 = "Don't put words in my mouth, dear.";
    v443 = "Although, now that I hear you say them, they do make some sense.";
    v444 = "Well then, if it's nearly Galentine's Day, we'll need to decorate the Wind Shrine.";
    v445 = "Oh! You've done it already? Taking initiative yourself, how refreshing!";
    v446 = {
        Text = "Let's take a look then."
    };
    v447 = nil;
    v448 = nil;
    v449 = "Galentines Shrine";
    v450 = nil;
    v451 = nil;
    local l_v449_1 = v449 --[[ copy: 18 -> 25 ]];
    local l_v450_1 = v450 --[[ copy: 19 -> 26 ]];
    local l_v451_1 = v451 --[[ copy: 20 -> 27 ]];
    do
        local l_v447_1, l_v448_1 = v447, v448;
        v455 = function() --[[ Line: 11 ]]
            -- upvalues: l_v449_1 (copy), l_v448_1 (ref), l_v447_1 (ref), l_v450_1 (copy), l_v451_1 (copy)
            local v471 = require(game.ReplicatedStorage.CameraTools);
            local v472 = game.Workspace.Toys[l_v449_1];
            if not l_v448_1 then
                l_v448_1 = "CameraTarget";
            end;
            local l_v472_FirstChild_0 = v472:FindFirstChild(l_v448_1);
            local l_Position_22 = l_v472_FirstChild_0.Position;
            if not l_v447_1 then
                l_v447_1 = "CameraPos";
            end;
            local l_WorldPosition_22 = l_v472_FirstChild_0:FindFirstChild(l_v447_1).WorldPosition;
            local v476 = v471.GetActiveCFrame();
            local v477 = CFrame.new(l_WorldPosition_22, l_Position_22);
            return (v471.Cutscenes.ZoomDisplay(v476, v477, l_v450_1 or 1, l_v451_1 or 9999999999999));
        end;
    end;
    v446.Cutscene = v455;
    v446.DelayPresses = 1;
    v446.Action = function() --[[ Line: 2606 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Spirit Bear's Galentine's Shrine");
    end;
    v455 = {
        Text = "How lovely! Much nicer than when I do it myself.", 
        Action = function() --[[ Line: 2612 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Spirit Bear's Galentine's Shrine");
        end
    };
    v447 = "You perfectly captured the essense of being lovestuck by Cupid's gale.";
    v448 = "Are you really sure you haven't been bitten by a love bug yourself? Heheh.";
    v449 = "(Yawn)";
    v450 = "Well, thank you for dolling up the Shrine!";
    v451 = "I'll be admiring it all Galentine's Day. So long, dear!";
    v465 = "...";
    v6(v437, 17, v438, v439, v440, v441, v442, v443, v444, v445, v446, v455, v447, v448, v449, v450, v451, v465);
    v438 = "What's that? You want to know what the decorations do?";
    v439 = "They inspire lovey dovey feelings when you look at them, that's all.";
    v440 = {
        Text = "What did you expect? They're just decorations.", 
        EndCutscene = true
    };
    v441 = "Although, there is an old wive's tale about donating [Strawberries] to the Galentine's Shrine.";
    v442 = "Apparently it can bring true love. Just a silly superstition, unless...";
    v443 = "...";
    v444 = "Well, goodbye now!";
    v445 = "...";
    v446 = "Huh? My Winter Memory Match password?";
    v455 = "Like I would ever tell you.";
    v447 = "Oh?";
    v448 = "Oh, did I tell you I would tell you my password if you decorated the Shrine?";
    v449 = "That does sound a bit like something I would say...";
    v450 = "Eh... Why not. But keep it a secret!";
    v451 = "(She leans over and whispers the login credential in your ear)";
    v465 = "Wait... wait no. That's my online banking info.";
    v6(v437, 33, v438, v439, v440, v441, v442, v443, v444, v445, v446, v455, v447, v448, v449, v450, v451, v465);
    v438 = "Or was it? No, that wasn't it.";
    v439 = "Hold on a moment, dear.";
    v440 = "(She searches through her Petal Belt)";
    v441 = "(She pulls out a folded piece of paper)";
    v442 = "This must be it.";
    v443 = "Hmm... yes, yes. This is my Winter Memory Match info.";
    v444 = "(She leans over and whispers the login credential in your ear)";
    v445 = "Got it? Good!";
    v446 = "You can find the Winter Memory Match near Honey Bee.";
    v455 = "Go collect [Snowflakes] to play and give it a try!";
    v6(v437, 49, v438, v439, v440, v441, v442, v443, v444, v445, v446, v455);
    v436.Say = v437;
    v435.Finish = v436;
    v433:AddOverrideEvent(v435);
end;
v7.InitGummyBear = function(v478) --[[ Line: 2662 ]] --[[ Name: InitGummyBear ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local _ = {
        {
            Type = "Have Items", 
            Items = {
                {
                    Category = "Accessory", 
                    Type = "Gummy Boots"
                }
            }
        }, 
        {
            Type = "Completed Quests", 
            Quests = {
                "Gummy Bear's Goo Years Beacon"
            }
        }
    };
    local function _(v480) --[[ Line: 2675 ]] --[[ Name: tpPlayerBack ]]
        local l_Character_0 = v480.Character;
        if not l_Character_0 then
            return;
        else
            local v482 = v480:WaitForChild("SpawnPos", 1);
            if v482 and v482.Value.p.Y > -1000 then
                l_Character_0:MoveTo(v482.Value.Position);
                return;
            else
                l_Character_0:MoveTo(workspace.SpawnLocation.Position + Vector3.new(0, 5, 0, 0));
                return;
            end;
        end;
    end;
    local v484 = {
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
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "Gummy Bear's Goo Years Beacon", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Amount = 75000000000
                }, 
                {
                    Type = "Collect Goo", 
                    Amount = 7500000000, 
                    Color = "Red"
                }, 
                {
                    Type = "Collect Goo", 
                    Amount = 7500000000, 
                    Color = "Blue"
                }, 
                {
                    Type = "Collect Goo", 
                    Amount = 7500000000, 
                    Zone = "Clover Field"
                }, 
                {
                    Type = "Collect Goo", 
                    Amount = 7500000000, 
                    Zone = "Coconut Field"
                }, 
                {
                    Type = "Use Items", 
                    Item = "Gumdrops", 
                    Amount = 750
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gumdrops", 
                    Amount = 75
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Gummy Ability", 
                    Amount = 750, 
                    DisplayAsFrom = "Gummy Bee"
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ladybug", 
                    Amount = 75
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 75
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ant", 
                    Amount = 75
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Spider", 
                    Amount = 75, 
                    DisplayAsFrom = "Spiders"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Mondo Chick", 
                    Amount = 75, 
                    DisplayAsFrom = "Mondo Chick"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Coconut Crab", 
                    Amount = 75, 
                    DisplayAsFrom = "Coconut Crab"
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Red Cannon", 
                    Amount = 7
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Yellow Cannon", 
                    Amount = 7
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Blue Cannon", 
                    Amount = 7
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 50000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Snowflake", 
                    Amount = 500
                }, 
                {
                    Category = "Eggs", 
                    Type = "AtomicTreat", 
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
                    Type = "Ticket", 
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
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }
    };
    local v485 = {};
    local v486 = {};
    local v487 = "Gummy Bee and I have been watching your progress.";
    local v488 = "You've crafted the mask, and begun your march down the sweet and sticky path of a Gummy Soldier.";
    local v489 = "GOO-d decision, beekeeper. Now PROVE yourself to me!";
    local v490 = "The asinine Bee Bear has overstayed his welcome on your mountain.";
    local v491 = "Let's bring a swift and gooey end to Beesmas, and usher in the New Year - the GOO YEAR!";
    local v492 = "GUNK UP their gaudy decorations with the might of your [Gumdrops]!";
    local v493 = "Light up the sky with OOEY GOOEY GUMMY EXPLOSIONS!";
    local v494 = "And pave the way for a full on Goo Year's Invasion.";
    local v495 = {
        Text = "This beacon requires a lot of goo to activate..."
    };
    local v496 = nil;
    local v497 = nil;
    local v498 = "Gummy Beacon";
    local v499 = 0;
    local v500 = nil;
    local l_v498_0 = v498 --[[ copy: 20 -> 23 ]];
    local v502;
    do
        local l_v496_0, l_v497_0 = v496, v497;
        v502 = function() --[[ Line: 11 ]]
            -- upvalues: l_v498_0 (copy), l_v497_0 (ref), l_v496_0 (ref), v499 (copy), v500 (copy)
            local v505 = require(game.ReplicatedStorage.CameraTools);
            local v506 = game.Workspace.Toys[l_v498_0];
            if not l_v497_0 then
                l_v497_0 = "CameraTarget";
            end;
            local l_v506_FirstChild_0 = v506:FindFirstChild(l_v497_0);
            local l_Position_23 = l_v506_FirstChild_0.Position;
            if not l_v496_0 then
                l_v496_0 = "CameraPos";
            end;
            local l_WorldPosition_23 = l_v506_FirstChild_0:FindFirstChild(l_v496_0).WorldPosition;
            local v510 = v505.GetActiveCFrame();
            local v511 = CFrame.new(l_WorldPosition_23, l_Position_23);
            return (v505.Cutscenes.ZoomDisplay(v510, v511, v499 or 1, v500 or 9999999999999));
        end;
    end;
    v495.Cutscene = v502;
    v495.DelayPresses = 1;
    v502 = "You'll also need to defeat many foes to collect the intel required for its operation.";
    v496 = "But when it's charged, Gummy Bee and I will be able to begin phase 2!";
    v497 = {
        Text = "YOU are the front line of the Gummy Empire!", 
        EndCutscene = true
    };
    v498 = "Through you, a saccharinely sweet ending to Beesmas is imminent! HAH!";
    v6(v486, 1, v487, v488, v489, v490, v491, v492, v493, v494, v495, v502, v496, v497, v498);
    v485.Say = v486;
    v484.Start = v485;
    v484.Ongoing = {
        Say = {
            "A new year, a GOO YEAR, has begun!", 
            "Your goo year's resolution: Prepare the beacon at once."
        }
    };
    v485 = {};
    v486 = {};
    v487 = "GOO-d work, soldier! The beacon is nearly charged!";
    v488 = {
        Text = "Gummy Bee, initiate confiGOOration sequence."
    };
    v490 = nil;
    v491 = nil;
    v492 = "Gummy Beacon";
    v493 = 0;
    v494 = nil;
    local l_v492_0 = v492 --[[ copy: 13 -> 24 ]];
    local l_v493_0 = v493 --[[ copy: 14 -> 25 ]];
    local l_v494_0 = v494 --[[ copy: 15 -> 26 ]];
    do
        local l_v490_0, l_v491_0 = v490, v491;
        v489 = function() --[[ Line: 11 ]]
            -- upvalues: l_v492_0 (copy), l_v491_0 (ref), l_v490_0 (ref), l_v493_0 (copy), l_v494_0 (copy)
            local v517 = require(game.ReplicatedStorage.CameraTools);
            local v518 = game.Workspace.Toys[l_v492_0];
            if not l_v491_0 then
                l_v491_0 = "CameraTarget";
            end;
            local l_v518_FirstChild_0 = v518:FindFirstChild(l_v491_0);
            local l_Position_24 = l_v518_FirstChild_0.Position;
            if not l_v490_0 then
                l_v490_0 = "CameraPos";
            end;
            local l_WorldPosition_24 = l_v518_FirstChild_0:FindFirstChild(l_v490_0).WorldPosition;
            local v522 = v517.GetActiveCFrame();
            local v523 = CFrame.new(l_WorldPosition_24, l_Position_24);
            return (v517.Cutscenes.ZoomDisplay(v522, v523, l_v493_0 or 1, l_v494_0 or 9999999999999));
        end;
    end;
    v488.Cutscene = v489;
    v488.DelayPresses = 1;
    v488.Action = function() --[[ Line: 2974 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Gummy Bear's Goo Years Beacon");
    end;
    v489 = "Aligning sugar signals... proceeding with pectin protocol...";
    v490 = {
        Text = "HAHAH! The Gummy Beacon is online!", 
        Action = function() --[[ Line: 2981 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Gummy Bear's Goo Years Beacon");
        end
    };
    v491 = "With this, you can teleport Gummy Bee and myself to the mountain for a Gummy Siege every 8 hours.";
    v492 = "Using my Gummy Cannon, I'll bombard the flowers with GLORIOUS [GUMDROPS] AND GOO...";
    v493 = "While my Gummy Bees aid you in a swift and brutally goo-ful blitz!";
    v494 = {
        Text = "Bee Bear was a FOOL to drag Beesmas on this long.", 
        EndCutscene = true
    };
    v495 = "It ends now! Let's usher in the GOO YEAR with a BANG!";
    v6(v486, 1, v487, v488, v489, v490, v491, v492, v493, v494, v495);
    v485.Say = v486;
    v484.Finish = v485;
    v478:AddOverrideEvent(v484);
end;
v7.InitHoneyBee = function(v524) --[[ Line: 3004 ]] --[[ Name: InitHoneyBee ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local _ = {
        {
            Type = "Equip Accessory", 
            Accessory = "Honey Mask"
        }
    };
    local v527 = {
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
                    "Black Bear's Honey Wreath"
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
            Name = "Honey Bee's Honey Wreath?", 
            Theme = "Xmas", 
            Tasks = {
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 99999
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Coin Scatter", 
                    Amount = 9999, 
                    DisplayAsFrom = "Coin Scatter"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey Gift", 
                    Amount = 999
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Treat", 
                    Amount = 999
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
                    Item = "Treat", 
                    Amount = 9999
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
                    Type = "Micro-Converter", 
                    Amount = 9, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Oil", 
                    Amount = 9
                }, 
                {
                    Category = "Buff", 
                    Type = "Conversion Boost", 
                    Amount = 8
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            OnComplete = function(_) --[[ Line: 3158 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.Honeystorm).Trigger("Honey Bee");
            end, 
            Expiration = l_Value_0
        }
    };
    local v528 = {};
    local v529 = {};
    local v530 = "Bzzzz... BUZZ BZZZZ! Buzzz zz ZZ?";
    local v531 = "(Honey Bee sounds concerned)";
    local v532 = {
        Text = "Buzz bzzz? Bzz bzz? BZ BZZ?"
    };
    local v533 = nil;
    local v534 = nil;
    local v535 = "Honey Bee Wreath";
    local v536 = 0.5;
    local v537 = nil;
    local l_v535_0 = v535 --[[ copy: 13 -> 18 ]];
    local l_v536_0 = v536 --[[ copy: 14 -> 19 ]];
    local l_v537_0 = v537 --[[ copy: 15 -> 20 ]];
    local v541;
    do
        local l_v533_0, l_v534_0 = v533, v534;
        v541 = function() --[[ Line: 11 ]]
            -- upvalues: l_v535_0 (copy), l_v534_0 (ref), l_v533_0 (ref), l_v536_0 (copy), l_v537_0 (copy)
            local v544 = require(game.ReplicatedStorage.CameraTools);
            local v545 = game.Workspace.Toys[l_v535_0];
            if not l_v534_0 then
                l_v534_0 = "CameraTarget";
            end;
            local l_v545_FirstChild_0 = v545:FindFirstChild(l_v534_0);
            local l_Position_25 = l_v545_FirstChild_0.Position;
            if not l_v533_0 then
                l_v533_0 = "CameraPos";
            end;
            local l_WorldPosition_25 = l_v545_FirstChild_0:FindFirstChild(l_v533_0).WorldPosition;
            local v549 = v544.GetActiveCFrame();
            local v550 = CFrame.new(l_WorldPosition_25, l_Position_25);
            return (v544.Cutscenes.ZoomDisplay(v549, v550, l_v536_0 or 1, l_v537_0 or 9999999999999));
        end;
    end;
    v532.Cutscene = v541;
    v532.DelayPresses = 1;
    v541 = "(It's staring longingly towards the Honey Wreath)";
    v533 = "(Its buzz sounds woefully disappointed)";
    v534 = {
        Text = "Buzz bzz zuh... zz...", 
        EndCutscene = true
    };
    v535 = "ZUHZZ BUZZUH!";
    v6(v529, 1, v530, v531, v532, v541, v533, v534, v535);
    v528.Say = v529;
    v527.Start = v528;
    v527.Ongoing = nil;
    v528 = {};
    v529 = {};
    v530 = "Bzz zzuh zuh!";
    v531 = {
        Text = "(Honey Bee smiles towards the Honey Wreath)"
    };
    v541 = nil;
    v533 = nil;
    v534 = "Honey Bee Wreath";
    v535 = nil;
    v536 = nil;
    local l_v534_1 = v534 --[[ copy: 12 -> 21 ]];
    local l_v535_1 = v535 --[[ copy: 13 -> 22 ]];
    local l_v536_1 = v536 --[[ copy: 14 -> 23 ]];
    do
        local l_v541_0, l_v533_1 = v541, v533;
        v532 = function() --[[ Line: 11 ]]
            -- upvalues: l_v534_1 (copy), l_v533_1 (ref), l_v541_0 (ref), l_v535_1 (copy), l_v536_1 (copy)
            local v556 = require(game.ReplicatedStorage.CameraTools);
            local v557 = game.Workspace.Toys[l_v534_1];
            if not l_v533_1 then
                l_v533_1 = "CameraTarget";
            end;
            local l_v557_FirstChild_0 = v557:FindFirstChild(l_v533_1);
            local l_Position_26 = l_v557_FirstChild_0.Position;
            if not l_v541_0 then
                l_v541_0 = "CameraPos";
            end;
            local l_WorldPosition_26 = l_v557_FirstChild_0:FindFirstChild(l_v541_0).WorldPosition;
            local v561 = v556.GetActiveCFrame();
            local v562 = CFrame.new(l_WorldPosition_26, l_Position_26);
            return (v556.Cutscenes.ZoomDisplay(v561, v562, l_v535_1 or 1, l_v536_1 or 9999999999999));
        end;
    end;
    v531.Cutscene = v532;
    v531.DelayPresses = 1;
    v531.Action = function() --[[ Line: 3195 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("Honey Bee's Honey Wreath?");
    end;
    v532 = "(Its smile grows more and more grotesquely wide)";
    v541 = {
        Text = "BUZZZUH!!", 
        Action = function() --[[ Line: 3202 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("Honey Bee's Honey Wreath?");
        end
    };
    v533 = "(Pure satisfaction can be felt in the bee's gaze)";
    v534 = "Bzzz zzz buzz zuh. Zuh zuzh zhhzhh zzz zuh zuh.";
    v535 = {
        Text = "Buzz buzz zuh. Zzzz ZZZZ bzz.", 
        EndCutscene = true
    };
    v536 = "(You aren't sure what the bee is trying to say)";
    v537 = "(But somehow you can sense that the Honey Wreath will now grant 50% more honey)";
    local v563 = "(And that it'll summon a Lvl 20 Honey Bee with each use... maybe)";
    local v564 = "Buzz buzz!";
    v6(v529, 1, v530, v531, v532, v541, v533, v534, v535, v536, v537, v563, v564);
    v528.Say = v529;
    v527.Finish = v528;
    v524:AddOverrideEvent(v527);
end;
v7.InitBubbleBeeMan = function(v565) --[[ Line: 3231 ]] --[[ Name: InitBubbleBeeMan ]]
    -- upvalues: l_Value_0 (copy), v8 (copy)
    local _ = {
        {
            Type = "Give Presents 2020", 
            Amount = 13
        }
    };
    local l_l_Value_0_0 = l_Value_0;
    local v568 = {
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "Bee Bear 2020 25"
                }
            }, 
            {
                Type = "Have Items", 
                Items = {
                    {
                        Category = "Eggs", 
                        Type = "Xmas2020Tracker", 
                        Amount = 13
                    }
                }
            }, 
            {
                Type = "Before Deadline", 
                Deadline = l_l_Value_0_0
            }
        }, 
        Quest = {
            Name = "BBM's Naughty List", 
            Theme = "Xmas", 
            Requirements = {
                {
                    Type = "Completed Quests", 
                    Quests = {
                        "Bee Bear 2020 25"
                    }
                }, 
                {
                    Type = "Have Items", 
                    Items = {
                        {
                            Category = "Eggs", 
                            Type = "Xmas2020Tracker", 
                            Amount = 13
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
                    Amount = 404668675309
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Stump Field", 
                    Amount = 77718675309
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Flower Field", 
                    Amount = 44118675309
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Festive Mark", 
                    Amount = 2021, 
                    DisplayAsFrom = "Festive Mark"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Festive Nymph", 
                    Amount = 1234, 
                    DisplayAsFrom = "Festive Nymphs"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Blueberry", 
                    Amount = 4040
                }, 
                {
                    Type = "Use Items", 
                    Item = "Blueberry", 
                    Amount = 6000
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 3333
                }, 
                {
                    Type = "Pop Bubbles", 
                    Amount = 43210
                }, 
                {
                    Type = "Catch Fuzz Bombs", 
                    Amount = 2663
                }, 
                {
                    Type = "Catch Mythic Meteors", 
                    Amount = 321
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterTypes = {
                        "Vicious Bee", 
                        "Gifted Vicious Bee"
                    }, 
                    Amount = 21, 
                    MonsterType = "Vicious Bee"
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Tunnel Bear", 
                    Amount = 4
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Stump Snail", 
                    Amount = 2
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 18
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1000000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Silver", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "BubbleBee", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Xmas2020Tracker", 
                    Amount = 1
                }
            }, 
            Expiration = l_l_Value_0_0
        }, 
        Unready = {
            Say = {
                "\240\159\142\181 I C U When youre.. when you're asleeping and \240\159\142\181 (?)", 
                "I KNOW when you';re, not asleep... you're awake", 
                "\240\159\142\181 And when you've been bad or good. I know I know I know. \240\159\142\181", 
                "So be good for the sake of.. just making the world how you'd want it to be...", 
                "(couhg)", 
                "Annnyways.. I'm not giving out my quest anymore.", 
                "Just I'm just here for the stragglers. The slowbies that already accepted my quest.", 
                "I'll be gone next week.", 
                "So uh, talk to me again next year I guess. Happy March..."
            }
        }
    };
    local v569 = {};
    local v570 = {};
    local v571 = "(Bubble Bee Man is reading outloud to himself)";
    local v572 = "Whose been Naughty and whose been Nice";
    local v573 = "That's the purpose of this essay on this scroll. Or rather..";
    local v574 = "Not so much an essay, but a list of...";
    local v575 = "...";
    local v576 = "Can I help you?";
    local v577 = "UHh.. Sorry... I'm a busy/ a little bit busy working on something.";
    local v578 = "Doesn't Bee Bear have some quests for you?";
    local v579 = "What? You finished them already??";
    local v580 = "Uhh, that was fast. Beesmas isn't even here yet OH Wait it's like February";
    local v581 = "I guess... wow... I'm really behind.";
    local v582 = "Look, I know this is technically cheating, but could you help me finish this?";
    local v583 = {
        Text = "My Naughty List. Like, basically the names of every person whose been bad this year."
    };
    local v584 = nil;
    local v585 = nil;
    local v586 = "Naughty List";
    local v587 = 1;
    local v588 = nil;
    local v589;
    do
        local l_v584_0, l_v585_0 = v584, v585;
        v589 = function() --[[ Line: 11 ]]
            -- upvalues: v586 (copy), l_v585_0 (ref), l_v584_0 (ref), v587 (copy), v588 (copy)
            local v592 = require(game.ReplicatedStorage.CameraTools);
            local v593 = game.Workspace.Toys[v586];
            if not l_v585_0 then
                l_v585_0 = "CameraTarget";
            end;
            local l_v593_FirstChild_0 = v593:FindFirstChild(l_v585_0);
            local l_Position_27 = l_v593_FirstChild_0.Position;
            if not l_v584_0 then
                l_v584_0 = "CameraPos";
            end;
            local l_WorldPosition_27 = l_v593_FirstChild_0:FindFirstChild(l_v584_0).WorldPosition;
            local v597 = v592.GetActiveCFrame();
            local v598 = CFrame.new(l_WorldPosition_27, l_Position_27);
            return (v592.Cutscenes.ZoomDisplay(v597, v598, v587 or 1, v588 or 9999999999999));
        end;
    end;
    v583.Cutscene = v589;
    v583.DelayPresses = 1;
    v589 = "(cough) ALOt of names. You just, you just pick a person, or a bee... whatever";
    v584 = "Then you REALLY look at them. Like, you see EVERYTHING you see it all";
    v585 = "You spy on them when they're boosting. And you watch them AFK for hours and hours.";
    v6(v570, 1, v571, v572, v573, v574, v575, v576, v577, v578, v579, v580, v581, v582, v583, v589, v584, v585);
    v571 = "And you check, like, their social media.";
    v572 = "SOmetimes I bribe their bees to tell me what their beekeeper does when they think nobodys looking.";
    v573 = "But it gets harder every year, cause, like... Bee Bear tells everyone I'm always watching.";
    v574 = "And then people sort of just always act like someone is watching them at all times.";
    v575 = "Like... an eye of Sauron type situation...";
    v576 = "Or like, Big Brother, sort of. More of an... internalized panopticon of sorts.";
    v577 = "And it's like: come on guys - I know you're being naughty. You can't hide from me.";
    v578 = "But they sort of can. And that's why this list is taking so long.";
    v579 = {
        Text = "We need to.. classify EVERYONE as naughty or nice.", 
        EndCutscene = true
    };
    v580 = "Have they been a Sainte \240\159\152\135? Or a Grunch \240\159\145\191?";
    v581 = "ERr.. so while you just go figure that out, I'll uh keep working on the intro.";
    v6(v570, 17, v571, v572, v573, v574, v575, v576, v577, v578, v579, v580, v581);
    v569.Say = v570;
    v568.Start = v569;
    v568.Ongoing = {
        Say = {
            "Theres too many people...", 
            "Theres way too many... All naiughty..."
        }
    };
    v569 = {};
    v570 = {};
    v571 = "Uhh, are you serious?";
    v572 = "Yiu mean to tell me that everyone, like... 100% of the population has been naughty?";
    v573 = "Yeah, that makes sense. A bunch of grunches. That's all we are.";
    v574 = {
        Text = "Welp, I guess let's just write them ALL down"
    };
    v576 = nil;
    v577 = nil;
    v578 = "Naughty List";
    v579 = nil;
    v580 = nil;
    local l_v578_0 = v578 --[[ copy: 15 -> 27 ]];
    local l_v579_0 = v579 --[[ copy: 16 -> 28 ]];
    local l_v580_0 = v580 --[[ copy: 17 -> 29 ]];
    do
        local l_v576_0, l_v577_0 = v576, v577;
        v575 = function() --[[ Line: 11 ]]
            -- upvalues: l_v578_0 (copy), l_v577_0 (ref), l_v576_0 (ref), l_v579_0 (copy), l_v580_0 (copy)
            local v604 = require(game.ReplicatedStorage.CameraTools);
            local v605 = game.Workspace.Toys[l_v578_0];
            if not l_v577_0 then
                l_v577_0 = "CameraTarget";
            end;
            local l_v605_FirstChild_0 = v605:FindFirstChild(l_v577_0);
            local l_Position_28 = l_v605_FirstChild_0.Position;
            if not l_v576_0 then
                l_v576_0 = "CameraPos";
            end;
            local l_WorldPosition_28 = l_v605_FirstChild_0:FindFirstChild(l_v576_0).WorldPosition;
            local v609 = v604.GetActiveCFrame();
            local v610 = CFrame.new(l_WorldPosition_28, l_Position_28);
            return (v604.Cutscenes.ZoomDisplay(v609, v610, l_v579_0 or 1, l_v580_0 or 9999999999999));
        end;
    end;
    v574.Cutscene = v575;
    v574.DelayPresses = 1;
    v574.Action = function() --[[ Line: 3514 ]] --[[ Name: Action ]]
        -- upvalues: v8 (ref)
        v8.AnimateAnticipation("BBM's Naughty List");
    end;
    v575 = "Don't worry, uh... I'm magic so it'll only take a second.";
    v576 = "...(scribble scribble)...";
    v577 = {
        Text = "OK that's good enough.", 
        Action = function() --[[ Line: 3523 ]] --[[ Name: Action ]]
            -- upvalues: v8 (ref)
            v8.AnimateCompletion("BBM's Naughty List");
        end
    };
    v578 = "Now that we've got their names, you can  punish them using the Naughty List every 8 hours.";
    v579 = "You'll just have to try it to see what it does. Because I'm over this.";
    v580 = {
        Text = "Whose idea was it to drag out Beesmas into February anyways?", 
        EndCutscene = true
    };
    v581 = "Like, I'm sort of the boss of Beesmas, and even I'm sick of it.";
    v582 = "Bee Bear's the one who won't let it go. He's... he has a problem.";
    v583 = "Besmas Beesmas is special to me too, but like, too much of a good thing, you know";
    v589 = "But whatever? Merry Beesmas.";
    v584 = "Keep beliving in me and, uh... don't you dare be naughty next year.";
    v6(v570, 1, v571, v572, v573, v574, v575, v576, v577, v578, v579, v580, v581, v582, v583, v589, v584);
    v569.Say = v570;
    v568.Finish = v569;
    v565:AddEvent(v568);
end;
return v7;