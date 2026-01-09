local l_select_0 = select;
local function v6(v1, v2, ...)
    local v3, v4 = {
        ...
    }, l_select_0("#", ...);
    for v5 = v2, v2 + v4 - 1 do
        v1[v5] = v3[v5 - v2 + 1];
    end;
end;
local v7 = {
    ["Wide View"] = {
        Camera = Vector3.new(-196.66099548339844, 59.76300048828125, 327.385009765625, 0), 
        Target = Vector3.new(-161.39999389648438, 15.48799991607666, 251.5399932861328, 0)
    }, 
    ["Dandelion Field"] = {
        Camera = Vector3.new(-99.85099792480469, 36.34400177001953, 184.01600646972656, 0), 
        Target = Vector3.new(-48.4370002746582, 1.725000023841858, 225.3159942626953, 0)
    }, 
    ["Blue Flower Field"] = {
        Camera = Vector3.new(150.10400390625, 32.106998443603516, 115.04199981689453, 0), 
        Target = Vector3.new(118.36299896240234, 3.134999990463257, 86.54499816894531, 0)
    }, 
    ["Sunflower Field"] = {
        Camera = Vector3.new(-153.8260040283203, 49.69200134277344, 223.5469970703125, 0), 
        Target = Vector3.new(-199.83999633789062, 5.61299991607666, 186.9600067138672, 0)
    }, 
    ["Noob Shop"] = {
        Camera = Vector3.new(6.434000015258789, 37.904998779296875, 276.12799072265625, 0), 
        Target = Vector3.new(57.891998291015625, 27.590999603271484, 292.6180114746094, 0)
    }
};
local _ = function(v8, v9, v10, _) --[[ Line: 34 ]] --[[ Name: getCutscene ]]
    -- upvalues: v7 (copy)
    return function() --[[ Line: 35 ]]
        -- upvalues: v7 (ref), v8 (copy), v9 (copy), v10 (copy)
        local v12 = require(game.ReplicatedStorage.CameraTools);
        local v13 = v7[v8];
        local l_Camera_0 = v13.Camera;
        local l_Target_0 = v13.Target;
        local v16 = v12.GetActiveCFrame();
        local v17 = CFrame.new(l_Camera_0, l_Target_0);
        return (v12.Cutscenes.ZoomDisplay(v16, v17, v9 or 1, v10 or 9999999999999));
    end;
end;
return function(v19) --[[ Line: 50 ]] --[[ Name: init ]]
    -- upvalues: v7 (copy)
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitSunBear(v19);
    v19.DisplayName = "Sun Bear";
    v19.Expiration = 0;
    local v20 = {
        Quest = {
            DisplayName = "\226\155\179 Golfing With Sun Bear (1/3): Let The Golf Begin", 
            Name = "SunBearGolf1", 
            Theme = "TheGames", 
            Tasks = {
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "BoostBalls", 
                        "Zones", 
                        "Dandelion Field", 
                        "Scores"
                    }, 
                    Amount = 1, 
                    Description = "Hit a Golf Ball into the Hole on the Dandelion Field."
                }, 
                {
                    Type = "Collect Pollen", 
                    Amount = 200
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = 0
        }
    };
    local v21 = {};
    local v22 = {};
    local v23 = "Hey, the name's Sun Bear. Pulled in a while ago in my RV.";
    local v24 = "I've been sent to this quaint mountain town to introduce you to a new sport!";
    local v25 = "As you can see, I've got a golf club in my hand.";
    local v26 = {
        Text = "I've also set up Golf Balls and Holes around the flower fields."
    };
    local v27 = "Wide View";
    local v28 = 1;
    local v29 = nil;
    local l_v27_0 = v27 --[[ copy: 11 -> 22 ]];
    local l_v28_0 = v28 --[[ copy: 12 -> 23 ]];
    local l_v29_0 = v29 --[[ copy: 13 -> 24 ]];
    v26.Cutscene = function() --[[ Line: 35 ]]
        -- upvalues: v7 (ref), l_v27_0 (copy), l_v28_0 (copy), l_v29_0 (copy)
        local v33 = require(game.ReplicatedStorage.CameraTools);
        local v34 = v7[l_v27_0];
        local l_Camera_1 = v34.Camera;
        local l_Target_1 = v34.Target;
        local v37 = v33.GetActiveCFrame();
        local v38 = CFrame.new(l_Camera_1, l_Target_1);
        return (v33.Cutscenes.ZoomDisplay(v37, v38, l_v28_0 or 1, l_v29_0 or 9999999999999));
    end;
    v26.DelayPresses = 1;
    local v39 = "That's right - we're playing golf in Bee Swarm Simulator!";
    v27 = "Hopefully this snow won't make things too tricky...";
    v28 = {
        Text = "I've got some exclusive loot to give out. That is, if you can impress me with these golfing quests...", 
        EndCutscene = true
    };
    v29 = "Sound good? Awesome! To start, let me give you some golfing pointers:";
    local v40 = "To hit a Golf Ball, you first need to fill its pollen meter by collecting pollen from flowers near the ball.";
    local v41 = {
        Text = "Find a Golf Ball in a flower field, and click or tap to scoop up pollen with your shovel."
    };
    local v42 = "Dandelion Field";
    local v43 = 2;
    local v44 = nil;
    local l_v42_0 = v42 --[[ copy: 17 -> 25 ]];
    local l_v43_0 = v43 --[[ copy: 18 -> 26 ]];
    local l_v44_0 = v44 --[[ copy: 19 -> 27 ]];
    v41.Cutscene = function() --[[ Line: 35 ]]
        -- upvalues: v7 (ref), l_v42_0 (copy), l_v43_0 (copy), l_v44_0 (copy)
        local v48 = require(game.ReplicatedStorage.CameraTools);
        local v49 = v7[l_v42_0];
        local l_Camera_2 = v49.Camera;
        local l_Target_2 = v49.Target;
        local v52 = v48.GetActiveCFrame();
        local v53 = CFrame.new(l_Camera_2, l_Target_2);
        return (v48.Cutscenes.ZoomDisplay(v52, v53, l_v43_0 or 1, l_v44_0 or 9999999999999));
    end;
    v41.DelayPresses = 1;
    local v54 = "Once the ball's meter is full, launch it by scooping while facing the ball.";
    v42 = "The further you stand from the ball when you launch it, the stronger the launch will be. You can do precise putts, or hard swings!";
    v43 = "Anyone who contributes to the pollen meter of a Golf Ball gets credit if it makes it to the hole. No need to fight over them.";
    v44 = "Oh, and watch out for Mud Traps. Dark brown patches of flowers. If a ball lands in one of those, it'll sink!";
    local v55 = {
        Text = "You get all that? I hope so, cause it's time to get golfing!", 
        EndCutscene = true
    };
    local v56 = "Here's what you'll need to do for this first quest:";
    v6(v22, 1, v23, v24, v25, v26, v39, v27, v28, v29, v40, v41, v54, v42, v43, v44, v55, v56);
    v23 = "Collect 200 pollen from flowers...";
    v24 = "And hit 1 Golf Ball into the hole on the Dandelion Field to your right.";
    v25 = "Get out there and hit those balls!";
    v6(v22, 17, v23, v24, v25);
    v21.Say = v22;
    v20.Start = v21;
    v20.Ongoing = {
        Say = {
            "To hit a Golf Ball, you'll need to fill its pollen meter by collecting pollen from flowers around the ball.", 
            "Once the meter is full, launch it by scooping with your collector while facing the ball.", 
            "The closer you stand to the ball, the softer the launch will be. Pretty cool, huh?"
        }
    };
    v20.Finish = {
        Say = {
            "Pretty good work out there! You're a natural on the green... er, or white?", 
            "Here's 5 [Tickets] for your good form! Save those up to buy special things in the tent behind you.", 
            "Talk to me again when you're ready to tackle the next hole!"
        }
    };
    v19:AddEvent(v20);
    v20 = {
        Quest = {
            DisplayName = "\226\155\179 Golfing With Sun Bear (2/3): Right On Target", 
            Name = "SunBearGolf2", 
            Theme = "TheGames", 
            Tasks = {
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "BoostBalls", 
                        "Zones", 
                        "Blue Flower Field", 
                        "Scores"
                    }, 
                    Amount = 2, 
                    Description = "Hit 2 Golf Balls into the Hole on the Blue Flower Field."
                }, 
                {
                    Type = "Have Total", 
                    Tag = {
                        "BoostBalls", 
                        "TargetsActivated"
                    }, 
                    Amount = 2, 
                    Description = "Activate 2 Targets with Golf Balls."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 2
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2500
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "FieldDice", 
                    Amount = 3, 
                    IgnoreCap = true
                }
            }, 
            Expiration = 0
        }
    };
    v21 = {};
    v22 = {};
    v23 = "Honestly, golf isn't the most exciting sport. That's why I'm trying to re-invent it. Make it hip.";
    v24 = {
        Text = "You may have noticed some \240\159\142\175 Targets placed around the fields."
    };
    v26 = "Blue Flower Field";
    v39 = 2;
    v27 = nil;
    local l_v26_0 = v26 --[[ copy: 9 -> 28 ]];
    local l_v39_0 = v39 --[[ copy: 10 -> 29 ]];
    local l_v27_1 = v27 --[[ copy: 11 -> 30 ]];
    v24.Cutscene = function() --[[ Line: 35 ]]
        -- upvalues: v7 (ref), l_v26_0 (copy), l_v39_0 (copy), l_v27_1 (copy)
        local v60 = require(game.ReplicatedStorage.CameraTools);
        local v61 = v7[l_v26_0];
        local l_Camera_3 = v61.Camera;
        local l_Target_3 = v61.Target;
        local v64 = v60.GetActiveCFrame();
        local v65 = CFrame.new(l_Camera_3, l_Target_3);
        return (v60.Cutscenes.ZoomDisplay(v64, v65, l_v39_0 or 1, l_v27_1 or 9999999999999));
    end;
    v24.DelayPresses = 1;
    v25 = "If you hit those with a Golf Ball, you'll get some sweet rewards!";
    v26 = "Takes some precision, but you've got it in you, right?";
    v39 = "Once a \240\159\142\175 Target has been hit, it'll turn green to show that it's been activated.";
    v27 = "\240\159\142\175 Targets only reward items the first time you hit them.";
    v28 = {
        Text = "If you want this next [\"The Games\" Silver], you'll need to impress me with your accuracy!", 
        EndCutscene = true
    };
    v29 = "Hit 2 Golf Balls into the hole on the Blue Flower Field...";
    v40 = "Activate 2 different \240\159\142\175 Targets by hitting them with Golf Balls...";
    v41 = "And defeat 2 Rhino Beetles, which will probably try to interrupt your flow anyhow.";
    v6(v22, 1, v23, v24, v25, v26, v39, v27, v28, v29, v40, v41);
    v21.Say = v22;
    v20.Start = v21;
    v20.Ongoing = {
        Say = {
            "To hit a Golf Ball, you'll need to fill its pollen meter by collecting pollen from flowers around the ball.", 
            "Once the meter is full, launch it by scooping with your collector while facing the ball.", 
            "The closer you stand to the ball, the softer the launch will be.", 
            "And remember, there's no downside to teamwork. Everyone who helps hit the ball gets credit."
        }
    };
    v20.Finish = {
        Say = {
            "Wow, that was some good aim! Not the best I've seen, but still good.", 
            "Good enough to earn these: 5 [Tickets] and 3 [Field Dice]!", 
            "Oh, and a [Royal Jelly]. Just a little something extra from yours truly.", 
            "Drag that [Royal Jelly] onto a bee's hive slot to transform it into a random special type of bee!", 
            "Don't use it on the same one you used your [Star Jelly] on, though. It'll get rid of the Gifted status.", 
            "OK, one more hole to go, for now. And this one will be the trickiest yet.", 
            "Talk to me again when you're ready to attempt it."
        }
    };
    v19:AddEvent(v20);
    v20 = {
        Quest = {
            DisplayName = "\226\155\179 Golfing With Sun Bear (3/3): Hole In One", 
            Name = "SunBearGolf3", 
            Theme = "TheGames", 
            Tasks = {
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "BoostBalls", 
                        "Zones", 
                        "Sunflower Field", 
                        "Scores"
                    }, 
                    Amount = 3, 
                    Description = "Hit 3 Golf Balls into the Hole on the Sunflower Field."
                }, 
                {
                    Type = "Have Total", 
                    Tag = {
                        "BoostBalls", 
                        "TargetsActivated"
                    }, 
                    Amount = 3, 
                    Description = "Activate 3 Targets with Golf Balls."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "BoostBalls", 
                        "Pars", 
                        "1"
                    }, 
                    Amount = 1, 
                    Description = "Get a Hole in One on any Field."
                }, 
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 2500
                }, 
                {
                    Type = "Have Bees", 
                    Amount = 3
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 5000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 25, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "AtomicTreat", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = 0
        }
    };
    v21 = {};
    v22 = {};
    v23 = "This is it, the last hole! At least, that's set up for now.";
    v24 = "If you finish this one, I'll give you some rare loot, like an [Atomic Treat]!";
    v25 = "These are pretty valuable, so I'm not handing this out willy-nilly. I'm putting your golfing skills to the test.";
    v26 = "For this quest, you'll need to hit a Hole in One!";
    v39 = "That means you'll have to get a Golf Ball into a Hole in just a single launch.";
    v27 = "Sounds tricky, huh? Not to tricky for you, though, am I right?";
    v28 = {
        Text = "You'll also need to play a round on the Sunflower Field."
    };
    v40 = "Sunflower Field";
    v41 = 1;
    v54 = nil;
    local l_v40_0 = v40 --[[ copy: 14 -> 31 ]];
    local l_v41_0 = v41 --[[ copy: 15 -> 32 ]];
    local l_v54_0 = v54 --[[ copy: 16 -> 33 ]];
    v28.Cutscene = function() --[[ Line: 35 ]]
        -- upvalues: v7 (ref), l_v40_0 (copy), l_v41_0 (copy), l_v54_0 (copy)
        local v69 = require(game.ReplicatedStorage.CameraTools);
        local v70 = v7[l_v40_0];
        local l_Camera_4 = v70.Camera;
        local l_Target_4 = v70.Target;
        local v73 = v69.GetActiveCFrame();
        local v74 = CFrame.new(l_Camera_4, l_Target_4);
        return (v69.Cutscenes.ZoomDisplay(v73, v74, l_v41_0 or 1, l_v54_0 or 9999999999999));
    end;
    v28.DelayPresses = 1;
    v29 = "The Golf Balls there require way more pollen to activate. If it's taking too long, try working as a team with other players,";
    v40 = "Remember, all players who help fill the meter get credit when the ball goes in the hole!";
    v41 = {
        Text = "And if other players aren't enough, you should try buying new tools in the shop past Bee Bear."
    };
    v42 = "Noob Shop";
    v43 = 1;
    v44 = nil;
    local l_v42_1 = v42 --[[ copy: 17 -> 34 ]];
    local l_v43_1 = v43 --[[ copy: 18 -> 35 ]];
    local l_v44_1 = v44 --[[ copy: 19 -> 36 ]];
    v41.Cutscene = function() --[[ Line: 35 ]]
        -- upvalues: v7 (ref), l_v42_1 (copy), l_v43_1 (copy), l_v44_1 (copy)
        local v78 = require(game.ReplicatedStorage.CameraTools);
        local v79 = v7[l_v42_1];
        local l_Camera_5 = v79.Camera;
        local l_Target_5 = v79.Target;
        local v82 = v78.GetActiveCFrame();
        local v83 = CFrame.new(l_Camera_5, l_Target_5);
        return (v78.Cutscenes.ZoomDisplay(v82, v83, l_v43_1 or 1, l_v44_1 or 9999999999999));
    end;
    v41.DelayPresses = 1;
    v54 = "A [Rake] or some [Clippers] will really speed up the pollen-collection process. And a new [Backpack] can increase the amount of pollen you can hold before having to return to the hive.";
    v42 = {
        Text = "Get ready to give your all! If you want this last Silver, you'll need to wow me.", 
        EndCutscene = true
    };
    v43 = "Have at least 3 bees in your hive...";
    v44 = "Convert 2,500 Pollen into Honey at your hive...";
    v55 = "Hit 3 Golf Balls into the hole on the Sunflower Field...";
    v56 = "Activate another \240\159\142\175 Target by hitting it with a Golf Ball...";
    v6(v22, 1, v23, v24, v25, v26, v39, v27, v28, v29, v40, v41, v54, v42, v43, v44, v55, v56);
    v23 = "And get a Hole in One on ANY flower field!";
    v6(v22, 17, v23);
    v21.Say = v22;
    v20.Start = v21;
    v20.Ongoing = {
        Say = {
            "To hit a Golf Ball, you'll need to fill its pollen meter by collecting pollen from flowers around the ball.", 
            "Once the meter is full, launch it by scooping with your collector while facing the ball.", 
            "The closer you stand to the ball, the softer the launch will be.", 
            "If you're having trouble aiming, it might help to reflect the Balls off the boundaries of the flower fields.", 
            "I've been to a few tournaments. Seen the real pros pull that stuff."
        }
    };
    v20.Finish = {
        Say = {
            "Now that was a sight to see! A Hole in One!", 
            "You've earned an [Atomic Treat]! Feed it to a bee to give them a beneficial upgrade to one of their stats.", 
            "And I'll also throw in a [Ticket Planter]!", 
            "Plop this down on a field and let it grow. When it's done, it'll reward you with [Tickets] and Nectar.", 
            "Impressive stuff! You beekeepers have a bunch of talents up your sleeves.", 
            "There's more golfing to come, if your up for it -", 
            "Wait...", 
            "Uhh..."
        }
    };
    v19:AddEvent(v20);
    v19:AddEvent({
        Quest = {
            DisplayName = "\226\140\155 Waiting With Sun Bear (1/6)", 
            Name = "SunBearWait1", 
            Theme = "TheGames", 
            Expiration = 0, 
            Tasks = {
                {
                    Type = "Earn Badges", 
                    Set = "Ability", 
                    Amount = 2
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Haste", 
                    Amount = 400
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Focus", 
                    Amount = 400
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Bean Bug", 
                    Amount = 50, 
                    DisplayAsFrom = "Bean Bugs"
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
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glue", 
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
                    Type = "RoyalJelly", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = 0
        }, 
        Start = {
            Say = {
                "Soo... SOMEONE was supposed to set up more golf courses a few months ago.", 
                "Should be here any day now. I mean, I hope so. I got places to be.", 
                "I talked with some of the other bears. Nobody has a clue what's happening.", 
                "But we'll just give you some filler quests to do for now, I guess.", 
                "If you complete all 7 of these quests before Onett finishes whatever he was working on...", 
                "You'll earn the Limited Edition [Stranded Sun Bear Sticker] featuring yours truly!", 
                "Who wouldn't want a drawing of me on their hive?", 
                "Oh, and we'll also give you 250 [Tickets], and a uh, a [Super Smoothie]!", 
                "Us bears pitched it together to gather those prizes. That stuff ain't cheap!", 
                "Sooo... how about them Ability Tokens?", 
                "Some types of bees create Ability Tokens while gathering from flowers.", 
                "Pick them up to activate cool effects, like making you walk faster, or unlocking critical hits!", 
                "I want to see those tokens action!", 
                "Earn the Ability Ace Badge by collecting a lifetime total of 25,000 Ability Tokens...", 
                "Collect 400 Haste Tokens...", 
                "And collect 400 Focus Tokens.", 
                "...", 
                "Hmm, that might not keep you busy long enough.", 
                "How about you also collect 50 tokens created by Bean Bugs?", 
                "What's a Bean Bug? Basically a weird purple critter shaped like a walking jelly bean.", 
                "They pop up in flower fields every now and then, you can't miss them.", 
                "Keep yourself busy with that quest while we keep waiting..."
            }
        }, 
        Ongoing = {
            Say = {
                "Guess I didn't get to put an ornament on the Beesmas Tree this year after all...", 
                "Way to make a traveling bear feel at home, Onett."
            }
        }, 
        Finish = {
            Say = {
                "Those Ability Tokens were pretty cool, not gonna lie!", 
                "Unfortunately, Onett's still not done with whatever he's doing.", 
                "So Mother Bear's agreed to keep you busy for a while.", 
                "Why don't you check in with her next?"
            }
        }
    });
    v19:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "SunBearWait5"
                }
            }
        }, 
        Quest = {
            DisplayName = "\226\140\155 Waiting With Sun Bear (6/6): Still Stranded", 
            Theme = "TheGames", 
            Name = "SunBearWait6", 
            Expiration = 0, 
            Tasks = {
                {
                    Type = "Earn Badges", 
                    Set = "Ability", 
                    Amount = 3
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Boost", 
                    Amount = 4000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Mark", 
                    Amount = 2000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Token Link", 
                    Amount = 2000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Rage", 
                    Amount = 500
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Flower Field", 
                    Amount = 300000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 150000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Bean Bug", 
                    Amount = 100, 
                    DisplayAsFrom = "Bean Bugs"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Brick Bloom", 
                    Amount = 500, 
                    DisplayAsFrom = "Brick Blooms"
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    UnitName = "Rounds", 
                    Tag = {
                        "ClassicEvent", 
                        "RoundsCompleted"
                    }, 
                    Amount = 20, 
                    Description = "Complete 20 Rounds of the Retro Swarm Challenge."
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Sun Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "Satisfying Nectar Icon", 
                            "Refreshing Nectar Icon", 
                            "Motivating Nectar Icon", 
                            "Invigorating Nectar Icon", 
                            "Comforting Nectar Icon", 
                            "Traffic Light", 
                            "Red Beesmas Light", 
                            "Blue Beesmas Light", 
                            "Yellow Beesmas Light", 
                            "Green Beesmas Light"
                        }, 
                        Amount = {
                            1, 
                            1, 
                            1, 
                            1, 
                            1, 
                            5, 
                            1, 
                            1, 
                            1, 
                            1
                        }
                    }
                }, 
                {
                    Type = "Obtain To Give", 
                    NPC = "Sun Bear", 
                    Pack = {
                        Category = "Sticker", 
                        Type = {
                            "AFK", 
                            "Standing Beekeeper", 
                            "Hourglass"
                        }, 
                        Amount = {
                            6, 
                            3, 
                            1
                        }
                    }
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
                    Amount = 250, 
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
                    Type = "BlackBalloon", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Sticker", 
                    Type = "Stranded Sun Bear", 
                    Amount = 1
                }
            }
        }, 
        Start = {
            Say = {
                "Man, you did ALL that and the rest of the golf courses still ain't done?", 
                "Amazing how this game still has players when it takes this long to update!", 
                "I can't wait around forever - I have places to be! And I'm not even sure if my RV will start up at this point.", 
                "Anyways, we'll go ahead with this one last quest.", 
                "Finish this, and the Limited Edition [Stranded Sun Bear Sticker] is all yours!", 
                "With that, you'll get to stare at my cool sunglasses even when I'm gone.", 
                "Go out there and impress me! Uh, but don't finish it too fast.", 
                "We're still waiting here, after all..."
            }
        }, 
        Ongoing = nil, 
        Finish = {
            Say = {
                "Hot diggity! You and your bees put on an impressive show.", 
                "At least you've kept me entertained while I've been stuck here waiting on Onett.", 
                "You've really earned this: the [Stranded Sun Bear Sticker]!", 
                "It's cool, handsome, rare, and will probably be worth a fortune some day.", 
                "Great stuff.", 
                "...", 
                "Welp.", 
                "That was fun. But, uh.", 
                "Back to waiting..."
            }
        }
    });
    v19:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "There were supposed to be more golf courses...", 
                "I set up the first three, and SOMEONE never set up the others.", 
                "I've missed 4 other stops on my roadtrip because of the delay.", 
                "Guess people just work slower in a sleepy mountain town like this.", 
                "I'll wait a little longer, but I won't stick around forever."
            }
        }
    });
end;