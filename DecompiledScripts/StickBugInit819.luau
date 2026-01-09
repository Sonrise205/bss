return function(v0) --[[ Line: 4 ]] --[[ Name: init ]]
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitStickBug(v0);
    local l_Value_0 = game.ReplicatedStorage.Xmas2019Deadline.Value;
    v0:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }, 
            {
                Type = "Have Flags", 
                Flags = {
                    "StickBugTranslated"
                }
            }
        }, 
        Quest = {
            Name = "Stick Bug's Ornament", 
            Xmas = true, 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 11111111111
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pepper Patch", 
                    Amount = 1111111111
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 1111111111
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Bamboo Field", 
                    Amount = 1111111111
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Sunflower Field", 
                    Amount = 111111111
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Nymph", 
                    Amount = 1111, 
                    DisplayAsFrom = "Stick Nymphs"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Bug", 
                    Amount = 111, 
                    DisplayAsFrom = "Stick Bug"
                }, 
                {
                    Type = "Catch Falling Coconuts", 
                    Amount = 111
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Werewolf", 
                    Amount = 11
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Coconut Crab", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 5000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "TropicalDrink", 
                    Amount = 10
                }, 
                {
                    Category = "Ornament", 
                    Type = "Partridge In A Stick Bug"
                }
            }, 
            OnStart = function(v2) --[[ Line: 45 ]] --[[ Name: OnStart ]]
                local v3 = require(game.ServerStorage.StickBugChallenge);
                if not v3.IsRunning() then
                    v3.Run(v2);
                end;
            end, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "Hey there flesh bug.", 
                "Feeling festive?", 
                "I can get down with that.", 
                "Beesmas - doesn't mean much to me.", 
                "But it brings a jolly energy to the mountain that I can certainly vibe with.", 
                "Been watching you all put [Ornaments] up on that tree.", 
                "Gave me an idea for an [Ornament] of my own.", 
                "I'll tell you more about it later."
            }
        }, 
        Ongoing = nil, 
        Finish = {
            Say = {
                "So, my [Ornament]", 
                "Theres this Beesmas song, \"The 12 Days of Beesmas\"", 
                "It lists days 12 days, and the first is this:", 
                "A Partridge in a Pear Tree", 
                "I figure since I look sort of like a tree, my ornament could represent that.", 
                "Here, I made it while we were doing a challenge:", 
                "The [Partridge In A Stick Bug Ornament].", 
                "With this on the Beesmas Tree, you'll receive the following boosts:", 
                "+10% Capacity", 
                "+10% Pollen", 
                "x1.25 Pollen from the Cactus Field", 
                "And x1.25 Pollen from the Pepper Patch.", 
                "It's a little rough, but I never claimed to be good at arts and crafts.", 
                "Dance is my art. Happy holidays."
            }
        }
    });
    local l_Value_1 = game.ReplicatedStorage.EggHuntDeadline.Value;
    v0:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_1
            }, 
            {
                Type = "Have Flags", 
                Flags = {
                    "StickBugTranslated"
                }
            }
        }, 
        Quest = {
            Name = "Egg Hunt: Stick Bug", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Nymph", 
                    Amount = 2500, 
                    DisplayAsFrom = "Stick Nymphs"
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 25000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "MarshmallowBee", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "JellyBeans", 
                    Amount = 5
                }
            }, 
            OnStart = function(v5) --[[ Line: 125 ]] --[[ Name: OnStart ]]
                print("in on start for stickbug");
                local v6 = require(game.ServerStorage.StickBugChallenge);
                if not v6.IsRunning() then
                    v6.Run(v5);
                end;
                spawn(function() --[[ Line: 134 ]]
                    local v7 = require(game.ServerStorage.Happenings.SproutManager);
                    local v8 = {
                        Name = "Stick Bug"
                    };
                    wait(5);
                    for _ = 1, 10 do
                        v7.GenerateRandomSprout(v8);
                        wait(60);
                    end;
                end);
            end, 
            OnComplete = function(_) --[[ Line: 148 ]] --[[ Name: OnComplete ]]
                spawn(function() --[[ Line: 151 ]]
                    local v11 = require(game.ServerStorage.Happenings.SproutManager);
                    local _ = {
                        Name = "Stick Bug"
                    };
                    wait(6 + math.random() * 5);
                    v11.GenerateRandomSprout({
                        Name = "Stick Bug"
                    }, nil, "Epic");
                    wait(5 + math.random() * 5);
                    v11.GenerateRandomSprout({
                        Name = "Stick Bug"
                    }, nil, "Legendary");
                    wait(10 + math.random() * 5);
                    v11.GenerateRandomSprout({
                        Name = "Stick Bug"
                    }, nil, "Mythical");
                end);
            end, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "Hunting for Eggs, we do it all the time.", 
                "You've been hunting for eggs since you got here.", 
                "Those secrets tucked away, with playful intention.", 
                "They keep us on our toes - remind us that we don't have it all figured out.", 
                "Easter eggs are everywhere if you know how to look for them.", 
                "Here's one that's obvious."
            }
        }, 
        Ongoing = nil, 
        Finish = {
            Say = {
                "I've been around so long that not much surprises me.", 
                "I've got to keep things interesting myself.", 
                "How about you, flesh bug?"
            }
        }
    });
    v0:AddEvent({
        Type = "Options", 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "StickBugTranslated"
                }
            }
        }, 
        Start = {
            Say = {
                "Tsk tsk tsk tsk.", 
                "T tuh tsk TSKK VRZz tsk tsk!", 
                "(Stick Bug is speaking in bug noises)"
            }
        }, 
        Unready = {
            Say = {
                "Tsk tsk tsk tsk."
            }
        }, 
        Options = {
            {
                Text = "Give Translator to Stick Bug.", 
                Requirements = {
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Translator", 
                                Amount = 1
                            }
                        }
                    }
                }, 
                ActionTag = "GiveTranslatorToStickBug", 
                Action = function(v13) --[[ Line: 232 ]] --[[ Name: Action ]]
                    require(game.ServerStorage.PlayerTools).GiveTranslator(v13, "StickBugTranslated");
                end, 
                Response = {
                    Say = {
                        "Hey there flesh-bug.", 
                        "I am Stick Bug.", 
                        "I move, I jump, I step to my own beat!", 
                        "I was here before the bees and honey.", 
                        "Jump into my world...", 
                        "You think you and your bees can take on me?", 
                        "Think you can match my stide?", 
                        "You'll be in over your head. But I'd like to see you try.", 
                        "Come back if you're brave."
                    }
                }
            }, 
            {
                Text = "Leave", 
                Response = {
                    Say = {
                        "VRRZZZ. Tsk tsk."
                    }
                }
            }
        }
    });
    v0:AddEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "StickBugTranslated"
                }
            }
        }, 
        Start = {
            Say = {
                "Hey there flesh-bug.", 
                "Feeling brave?", 
                "How about you and your friends join in my dance?", 
                "Once it starts, I'll hop into the fields.", 
                "Deal as much damage as you can to me in 10 minutes to earn rewards.", 
                "The higher your score, the better they'll be.", 
                "Ready to get down?"
            }
        }, 
        Unready = {
            Say = {
                "Tsk tsk tsk tsk 1."
            }
        }, 
        Finish = {
            Say = {
                "Tsk tsk tsk tsk."
            }
        }, 
        Options = {
            {
                Text = function() --[[ Line: 367 ]] --[[ Name: Text ]]
                    local v14 = require(game.ReplicatedStorage.ClientStatCache):Get();
                    local v15 = require(game.ReplicatedStorage.StatTools).GetLastCooldownTime(v14, "StickBugFreeEntry");
                    local v16 = require(game.ReplicatedStorage.OsTime)() - v15;
                    if v16 >= 129600 then
                        return "Use free entry to start the challenge.";
                    else
                        return "Use free entry to start the challenge. (" .. require(game.ReplicatedStorage.TimeString)(129600 - v16) .. ")";
                    end;
                end, 
                ActionTag = "StartFreeStickBugEvent", 
                Requirements = {
                    {
                        Type = "System Cooldown", 
                        Tag = "StickBugFreeEntry", 
                        Length = 129600
                    }
                }, 
                Action = function(v17) --[[ Line: 400 ]] --[[ Name: Action ]]
                    local v18 = require(game.ServerStorage.StickBugChallenge);
                    if v18.IsRunning() then
                        return;
                    else
                        local v19 = nil;
                        local v20 = require(game.ServerStorage.PlayerTools);
                        if game.ReplicatedFirst.IsBeesmas.Value then
                            local v21 = {
                                {
                                    Type = "Completed Quests", 
                                    Quests = {
                                        "StickBugXmas25"
                                    }
                                }
                            };
                            if v20.CheckStatReqs(v17, v21) then
                                v19 = {
                                    Festive = true
                                };
                            end;
                        end;
                        v18.Run(v17, v19);
                        v20.SetCooldown(v17, "StickBugFreeEntry");
                        return;
                    end;
                end, 
                Response = {
                    Say = {
                        "Ok then - You're on flesh-bug!!"
                    }
                }
            }, 
            {
                Text = "Pay " .. 50 .. " Tickets to start the challenge.", 
                SafeSelectionText = "Pay " .. 50 .. " Tickets?", 
                ActionTag = "StartPaidStickBugEvent", 
                Requirements = {
                    {
                        Negate = true, 
                        Type = "System Cooldown", 
                        Tag = "StickBugFreeEntry", 
                        Length = 129600
                    }, 
                    {
                        Type = "Have Items", 
                        Items = {
                            {
                                Category = "Eggs", 
                                Type = "Ticket", 
                                Amount = 50
                            }
                        }
                    }
                }, 
                Action = function(v22) --[[ Line: 463 ]] --[[ Name: Action ]]
                    local v23 = require(game.ServerStorage.StickBugChallenge);
                    if v23.IsRunning() then
                        return;
                    else
                        local v24 = require(game.ServerStorage.PlayerTools).GetStats(v22);
                        if not v24 then
                            return;
                        else
                            local v25 = nil;
                            local v26 = require(game.ServerStorage.PlayerTools);
                            if game.ReplicatedFirst.IsBeesmas.Value then
                                local v27 = {
                                    {
                                        Type = "Completed Quests", 
                                        Quests = {
                                            "StickBugXmas25"
                                        }
                                    }
                                };
                                if v26.CheckStatReqs(v22, v27) then
                                    v25 = {
                                        Festive = true
                                    };
                                end;
                            end;
                            v23.Run(v22, v25);
                            local v28 = require(game.ReplicatedStorage.ItemPackages);
                            local v29 = {
                                Category = "Eggs", 
                                Type = "Ticket", 
                                Amount = 50
                            };
                            v28.Take(v29, v24, v22);
                            return;
                        end;
                    end;
                end, 
                Response = {
                    Say = {
                        "Ok then. Let's groove."
                    }
                }
            }, 
            {
                Text = "Cancel", 
                Response = {
                    Say = {
                        "Cold feet? I'll wait."
                    }
                }
            }
        }
    });
end;