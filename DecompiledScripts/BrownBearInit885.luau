local v0 = require(game.ReplicatedStorage.Utils.BrownBearPrizes);
return function(v1) --[[ Line: 4 ]] --[[ Name: init ]]
    -- upvalues: v0 (copy)
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitBrownBear(v1);
    local l_Value_0 = game.ReplicatedStorage.EggHunt2020Deadline.Value;
    v1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_0
            }
        }, 
        Quest = {
            Name = "Commando Chick's Hideout", 
            Theme = "EggHunt", 
            Tasks = {
                {
                    Type = "Have Flags", 
                    Flag = "CutVines", 
                    Description = "Cut the Vines.", 
                    UnitName = ""
                }, 
                {
                    Type = "Capture Chicks", 
                    MonsterType = "Commando Chick", 
                    Amount = 1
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
                    Type = "RoyalJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "FieldDice", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 25
                }
            }, 
            GiveOnStart = {
                {
                    Category = "Eggs", 
                    Type = "RageBeeJelly", 
                    Amount = 1, 
                    VisibleSource = "Brown Bear"
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 5, 
                    VisibleSource = "Brown Bear"
                }
            }, 
            OnComplete = function(v3) --[[ Line: 43 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerTools).IncrementTotal(v3, "ChickQuests", 1, true);
            end, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "These Chicks \240\159\144\163 are really getting out of hand...", 
                "The longer we wait, the more dangerous they become!", 
                "I saw one that look totally mad! It had glowing red eyes, and looked up to no good.", 
                "Tried to catch it, but it was too fast.", 
                "It ran away behind the vines near the Wealth Clock.", 
                "We've got to catch it, but be careful. This is no ordinary Chick \240\159\144\163...", 
                "I think it could be armed and dangerous.", 
                "Here, I'll give you a [Rage Bee Jelly] and some [Stingers] to help in the fight."
            }
        }, 
        Ongoing = {
            Say = {
                "The strange Chick \240\159\144\163 is hiding behind the vines near the Wealth Clock.", 
                "You'll need to equip a certain tool to cut through...", 
                "I think a pair of Clippers should do the trick. You can buy them for 2200 Honey in Noob Bear's Shop."
            }
        }, 
        Finish = {
            Say = {
                "Phew, that looked intense!", 
                "Thanks to you, that crazy Chick \240\159\144\163 is back in a basket where it belongs.", 
                "I think we just might be able to get this Chick \240\159\144\163 infestation under control after all.", 
                "Great job bud! Here's some rewards for your effort!"
            }
        }
    });
    local l_Value_1 = game.ReplicatedStorage.Xmas2019Deadline.Value;
    v1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_1
            }
        }, 
        Quest = {
            Name = "Brown Bear's Ornament", 
            Xmas = true, 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Ability", 
                    Amount = 50
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ladybug", 
                    Amount = 5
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
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "Ho ho ho! Merry Beesmas bud!", 
                "Can you believe another year has gone by already?", 
                "They seem to be getting faster and faster.", 
                "But the year's not complete until the Beesmas Tree is decorated!", 
                "And I've got a royal idea for an [Ornament]...", 
                "I'll start working on it while you finish these tasks:", 
                "Collect 25,000 Pollen from the Clover Field...", 
                "Collect 50 Ability Tokens...", 
                "And defeat 5 Ladybugs!"
            }
        }, 
        Ongoing = nil, 
        Finish = {
            Say = {
                "That was fast! Ok then, let me just finish up.", 
                "...(Snip snip snip)...", 
                "...(Glue glue glue)...", 
                "Oh... didn't quite turn out as I expected.", 
                "But it'll work! It's a [Royal Jelly Ornament]!", 
                "It represents the thousands of [Royal Jellies] I give out every day!", 
                "See, I even drew my face on it.", 
                "With this on the Beesmas Tree, you'll receive the following boosts:", 
                "+10% Capacity", 
                "x1.15 Pollen from \"Bomb\" Bee Abilities", 
                "And x1.25 Pollen from the Clover Field!", 
                "Don't forget to keep an eye out for gift boxes hidden around the map.", 
                "Once you've put enough [Ornaments] on the tree, they're yours to open!", 
                "Good luck, and Happy Honeydays!"
            }
        }
    });
    local l_Value_2 = game.ReplicatedStorage.EggHuntDeadline.Value;
    v1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Before Deadline", 
                Deadline = l_Value_2
            }
        }, 
        Quest = {
            Name = "Egg Hunt: Brown Bear", 
            Tasks = {
                {
                    Type = "Have Items", 
                    Item = "PlasticEgg", 
                    Amount = 3
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1500
                }, 
                {
                    Category = "Eggs", 
                    Type = "MarshmallowBee", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Micro-Converter", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_2, 
            OnComplete = function(v6) --[[ Line: 188 ]] --[[ Name: OnComplete ]]
                local v7 = {
                    Category = "Eggs", 
                    Type = "PlasticEgg", 
                    Amount = 3
                };
                require(game.ServerStorage.PlayerTools).TakeItem(v6, v7);
            end
        }, 
        Start = {
            Say = {
                "Hey there bud! You here for the Egg Hunt?", 
                "Well then, let's get right to it!", 
                "When it comes to Egg Hunts, I like to keep things traditional.", 
                "I've gone ahead and hidden 3 [Plastic Eggs] around the map for you to hunt down!", 
                "Snoop around and check all the nooks and crannys. Some of them are pretty sneaky.", 
                "Return all 3 to me, and I'll give you a tasty [Marshmallow Bee].", 
                "You'll need 3 of those if you want to earn Bee Swarm's Egg Hunt Egg!", 
                "Got it? Great! Happy hunting."
            }
        }, 
        Ongoing = {
            Say = {
                "Having trouble? Here's a hint.", 
                "All 3 of the [Plastic Eggs] are hidden right here in the starting zone!", 
                "No need to search behind any of the bee gates. That should save you time."
            }
        }, 
        Finish = {
            Say = {
                "Great work! I thought I had you with the one in the maze.", 
                "I'll just take those [Plastic Eggs] and reuse them next year...", 
                "And in return - here's one delicious [Marshmallow Bee]!", 
                "But don't eat it!! You'll need to turn in 3 for the Egg Hunt Egg."
            }
        }
    });
    v1:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "SunBearWait2"
                }
            }
        }, 
        Quest = {
            DisplayName = "\226\140\155 Waiting With Sun Bear (3/6): And Brown Bear", 
            Theme = "TheGames", 
            Name = "SunBearWait3", 
            Expiration = 0, 
            Tasks = {
                {
                    Type = "Earn Badges", 
                    Set = "Clover", 
                    Amount = 3
                }, 
                {
                    Type = "Use Items", 
                    Item = "RoyalJelly", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 12500000
                }, 
                {
                    Type = "Collect Pollen", 
                    Tag = "Vacuum", 
                    Amount = 5000000, 
                    Desc = "Collect 5,000,000 Pollen with the Vacuum."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honeystorm", 
                    Amount = 250, 
                    DisplayAsFrom = "Honeystorms"
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Stinger", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "HardWax", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Items", 
                    Item = "RedExtract", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Items", 
                    Item = "BlueExtract", 
                    Amount = 5
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Clover Field Boost BuffStacks", 
                    Amount = 10, 
                    Description = "Apply 10 Stacks of Clover Field Boost."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Giant Ant", 
                    Amount = 10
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
                    Amount = 20, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 5, 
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
                    Type = "StarJelly", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }
        }, 
        Start = {
            Say = {
                "Hey there bud! Mother Bear sent you, right?", 
                "No need to explain. Sun Bear told me the whole spiel.", 
                "Us bears are giving you quests to buy more time for the developer of this game.", 
                "Well, let's get right into it! I'm not gonna ask questions.", 
                "This quest out to keep you busy for a while!"
            }
        }, 
        Ongoing = nil, 
        Finish = {
            Say = {
                "Guess that quest was too easy!", 
                "Either that, or Onett is just WAY slower than we thought.", 
                "Nah. He's always been slow!", 
                "He's been trying to open some lid up there for over 6 years. Everything lines up!", 
                "Three more quests to go to earn that [Stranded Sun Bear Sticker].", 
                "I think Polar Bear's got the next one for you."
            }
        }
    });
    v1:AddEvent({
        Type = "Dialogue", 
        Ongoing = {
            Say = {
                "Hey there! I'm Brown Bear.", 
                "You ever heard of [Royal Jelly]?", 
                "It's a special food that changes a bee's type!", 
                "Apply it to a bee's honeycomb cell, and it'll instantly transform!", 
                "The great thing is the new type will always be Rare, Epic, or Legendary.", 
                "Well, I happen to have a LOT of [Royal Jelly]...", 
                "Don't ask me how I got it.", 
                "And if you complete my quests I'll give you some.", 
                "I'll only give you 1 quest every hour, though.", 
                "Talk to me again whenever you're ready for a quest!"
            }
        }
    });
    v1:AddEvent({
        Type = "Repeat Quest", 
        QuestPool = "Brown Bear 2", 
        Unready = {
            Say = {
                "Hmm..."
            }
        }, 
        Cooldown = {
            Say = function() --[[ Line: 336 ]] --[[ Name: Say ]]
                local v8 = {};
                local v9 = require(game.ReplicatedStorage.RepeatQuests);
                local v10 = require(game.ReplicatedStorage.Quests);
                local v11 = require(game.ReplicatedStorage.ClientStatCache):Get();
                if not v11 then
                    return "Hmm, check back with me later.";
                else
                    local v12 = v10:GetPoolTimer("Brown Bear 2", v11) + v9.GetPoolCooldown("Brown Bear 2") - require(game.ReplicatedStorage.OsTime)();
                    local v13 = require(game.ReplicatedStorage.TimeString);
                    table.insert(v8, "Remember, I can only give a quest once an hour.");
                    table.insert(v8, "I need a bit more time to finish preparing your next reward.");
                    local v14 = "Check back with me in ";
                    local v15 = v13(v12);
                    table.insert(v8, (if string.len(v15) <= 0 then v14 .. " a little while" else v14 .. v15) .. ", and we'll be good to go!");
                    return v8;
                end;
            end
        }, 
        Start = {
            Say = function() --[[ Line: 385 ]] --[[ Name: Say ]]
                local v16 = nil;
                local v17 = require(game.ReplicatedStorage.ClientStatCache):Get();
                if not v17 then
                    return "Hmm, looks like you haven't finished loading. Check back in a bit.";
                else
                    local _ = require(game.ReplicatedStorage.NumberCommas);
                    if (v17.Totals.QuestPoolCounts["Brown Bear 2"] or 0) <= 0 then
                        return {
                            "Hey there bud! Ready to get started?", 
                            "The road to an awesome hive is paved in [Royal Jelly]!", 
                            "If you want to unlock Epic, Legendary, and even Mythic Bees, you'll need [Royal Jelly] for sure.", 
                            "I've got plenty to share. And not just [Royal Jelly]...", 
                            "After certain milestones, I'll give all sorts of cool rewards, including Gold, Diamond, and even Mythic [Eggs]!", 
                            "But those'll come way down the road. For now, let's keep it simple.", 
                            "Check out the quest I've put in your Quest Menu, and report back when you've collected all the pollen."
                        };
                    else
                        v16 = {
                            "Welcome back! You ready for a new quest?", 
                            "Complete it and I'll give you some [Royal Jelly] - and a [Ticket]!"
                        };
                        local v19 = require(game.ReplicatedStorage.NumberCommas);
                        local v20 = v17.Totals.QuestPoolCounts["Brown Bear 2"] or 0;
                        if v20 == 1 then
                            table.insert(v16, "You've completed 1 of my quests so far.");
                        else
                            table.insert(v16, "You've completed " .. v19(v20) .. " of my quests so far.");
                        end;
                        table.insert(v16, "And every new quest becomes a bit more challenging.");
                        table.insert(v16, "Check your Quest Menu to see what's up next!");
                        return v16;
                    end;
                end;
            end
        }, 
        Ongoing = {
            Say = {
                "Looks like you haven't quite finished my quest.", 
                "Check the quest menu, then collect all of the requested pollen.", 
                "Come back when the meters are filled all the way up, and I'll give you your prize!"
            }
        }, 
        Finish = {
            Say = function() --[[ Line: 448 ]] --[[ Name: Say ]]
                -- upvalues: v0 (ref)
                local v21 = {
                    "Great job bud! Here's some [Royal Jelly]."
                };
                local v22 = require(game.ReplicatedStorage.ClientStatCache):Get();
                if not v22 then
                    return "And a [Ticket] to boot!";
                else
                    local v23 = require(game.ReplicatedStorage.NumberCommas);
                    local v24 = (v22.Totals.QuestPoolCounts["Brown Bear 2"] or 0) + 1;
                    local v25 = v0[v24];
                    local v26 = require(game.ReplicatedStorage.ItemPackages);
                    if v25 then
                        local v27 = nil;
                        v27 = v25.BrownBearNotify and "And, more importantly," or "And as a bonus:";
                        table.insert(v21, (if v25.Amount > 1 then v27 .. " " else v27 .. " a") .. " [" .. v26.Title(v25) .. "]!");
                    end;
                    table.insert(v21, "You've completed " .. v23(v24) .. " of my quests so far.");
                    local v28 = 1e999;
                    local v29 = nil;
                    local v30 = 1e999;
                    local v31 = nil;
                    for v32, v33 in pairs(v0) do
                        if v24 < v32 then
                            if v32 < v28 then
                                v28 = v32;
                                v29 = v33;
                            end;
                            if v33.BrownBearNotify and v32 < v30 then
                                v30 = v32;
                                v31 = v33;
                            end;
                        end;
                    end;
                    if v29 then
                        local v34 = "Complete " .. v28 - v24 .. " more, and I'll give you";
                        v34 = (if v29.Amount > 1 then v34 .. " " else if v29.An then v34 .. " an " else v34 .. " a ") .. "[" .. v26.Title(v29, v22) .. "]";
                        if not v31 or v29 == v31 then
                            table.insert(v21, v34 .. "!");
                        else
                            table.insert(v21, v34 .. ".");
                            local v35 = "And if you complete " .. v30 - v24 .. " more, I'll give you";
                            table.insert(v21, (if v31.Amount > 1 then v35 .. " " else if v25 and (not (v31.Type ~= v25.Type) or v31.Type == v29.Type) then v35 .. " another " else if v31.An then v35 .. " an " else v35 .. " a ") .. "[" .. v26.Title(v31, v22) .. "]!");
                        end;
                    end;
                    local v36 = require(game.ReplicatedStorage.RepeatQuests);
                    local v37 = require(game.ReplicatedStorage.Quests):GetPoolTimer("Brown Bear 2", v22) + v36.GetPoolCooldown("Brown Bear 2") - require(game.ReplicatedStorage.OsTime)();
                    if v37 <= 0 then
                        table.insert(v21, "Looks like it's been over an hour since I gave you the last quest.");
                        table.insert(v21, "Talk to me again whenever you're ready for the next one.");
                        return v21;
                    else
                        local v38 = require(game.ReplicatedStorage.TimeString);
                        table.insert(v21, "I haven't quite finished preparing the next quest for you.");
                        local v39 = v38(v37);
                        table.insert(v21, "Check back in with me " .. (string.len(v39) <= 0 and "a bit later" or "in " .. v39) .. ", and we'll be ready to roll.");
                        return v21;
                    end;
                end;
            end
        }
    });
    v1:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "That's all I've got for now!"
            }
        }
    });
end;