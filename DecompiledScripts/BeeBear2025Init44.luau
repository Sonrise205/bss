local l_select_0 = select;
local function v6(v1, v2, ...)
    local v3, v4 = {
        ...
    }, l_select_0("#", ...);
    for v5 = v2, v2 + v4 - 1 do
        v1[v5] = v3[v5 - v2 + 1];
    end;
end;
local function _(v7) --[[ Line: 1 ]] --[[ Name: taskHelpBears ]]
    return {
        Type = "Have Items", 
        Amount = v7, 
        Item = "Xmas2025Tracker", 
        DescriptionOverride = "Help " .. v7 .. " Characters Prepare for Beesmas.\n"
    };
end;
local function _(v9) --[[ Line: 11 ]] --[[ Name: taskOpenGifts ]]
    local v10 = "Gift Box";
    if v9 ~= 1 then
        v10 = v10 .. "es";
    end;
    return {
        Type = "Have Items", 
        Amount = v9, 
        Item = "Xmas2025GiftBox", 
        DescriptionOverride = "Open " .. v9 .. " " .. v10 .. " around the map."
    };
end;
local function _(v12) --[[ Line: 29 ]] --[[ Name: taskPurchaseBundles ]]
    return {
        Type = "Purchase Bee Bear's Catalog Items", 
        Amount = v12
    };
end;
local _ = function(v14, v15, v16, _) --[[ Line: 43 ]] --[[ Name: getCutscene ]]
    return function() --[[ Line: 44 ]]
        -- upvalues: v14 (copy), v15 (copy), v16 (copy)
        local v18 = require(game.ReplicatedStorage.CameraTools);
        local v19 = v18.GetActiveCFrame();
        local l_Value_0 = script:FindFirstChild(v14).Value;
        return (v18.Cutscenes.ZoomDisplay(v19, l_Value_0, v15 or 1, v16 or 9999999999999));
    end;
end;
return function(v22) --[[ Line: 55 ]] --[[ Name: init ]]
    local l_Value_1 = game.ReplicatedStorage.Xmas2025Deadline.Value;
    v22.DisplayName = "Bee Bear";
    v22.Expiration = l_Value_1;
    local v24 = 0;
    local function _(v25) --[[ Line: 67 ]] --[[ Name: pushEvent ]]
        -- upvalues: v24 (ref), l_Value_1 (copy), v22 (copy)
        if v25.Quest then
            v24 = v24 + 1;
            v25.Quest.Name = "BeeBear25_" .. v24;
            v25.Quest.Expiration = l_Value_1;
            v25.Quest.Theme = "Xmas";
            v25.Quest.DisplayName = v25.Quest.DisplayName;
        end;
        v22:AddEvent(v25);
    end;
    local v27 = {
        Quest = {
            DisplayName = "Beesmas Begins", 
            Tasks = {
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 400
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 200
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 200
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Snowflake", 
                    Amount = 5
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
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
                    Type = "CloudVial", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = l_Value_1
        }
    };
    local v28 = {};
    local v29 = {};
    local v30 = "Ho ho ho hoo! Merry Beesmas!!";
    local v31 = "Happy Honeydays!!!";
    local v32 = "It's me, Bee Bear! The magical half-bee, half-bear winter mascot of Beesmas.";
    local v33 = "Here to spread festive cheer with my jolly crew: Festive Bee, Reindeer Puppy Bee, and Cub Buddy too!";
    local v34 = "Yes, it's Beesmas, the most wonderful time of the year.";
    local v35 = "A time to celebrate our bees. A time for making honey. And a time for handing out [Presents]!";
    local v36 = "If you help me complete my quests, I've got many surprises in store for you.";
    local v37 = {
        Text = "Including [Presents] you can give to the bears around the map for [Ornaments] to hang on the Beesmas Tree!"
    };
    local v38 = "XmasTreeCamera";
    local v39 = 1;
    local v40 = nil;
    local l_v38_0 = v38 --[[ copy: 16 -> 23 ]];
    local l_v39_0 = v39 --[[ copy: 17 -> 24 ]];
    local l_v40_0 = v40 --[[ copy: 18 -> 25 ]];
    v37.Cutscene = function() --[[ Line: 44 ]]
        -- upvalues: l_v38_0 (copy), l_v39_0 (copy), l_v40_0 (copy)
        local v44 = require(game.ReplicatedStorage.CameraTools);
        local v45 = v44.GetActiveCFrame();
        local l_Value_2 = script:FindFirstChild(l_v38_0).Value;
        return (v44.Cutscenes.ZoomDisplay(v45, l_Value_2, l_v39_0 or 1, l_v40_0 or 9999999999999));
    end;
    v37.DelayPresses = 1;
    local v47 = "Each [Ornament] on the tree grants special boosts to you and your bees, all winter long!";
    v38 = "With all the boosts Beesmas has in store, it's never been a better time to play Bee Swarm Simulator!";
    v39 = {
        Text = "Ho ho! So lets get to the festivities! We've so much to do.", 
        EndCutscene = true
    };
    v40 = "The joy of all the bears and bees on the mountain depends on me and YOU!";
    local v48 = "Convert 400 Pollen into Honey at your hive...";
    local v49 = "Collect 200 Pollen in the Dandelion Field behind me...";
    local v50 = "Collect 200 Pollen from Red Flowers...";
    local v51 = "And collect 10 [Snowflakes], which you'll see fall onto the fields every now and then.";
    v6(v29, 1, v30, v31, v32, v33, v34, v35, v36, v37, v47, v38, v39, v40, v48, v49, v50, v51);
    v28.Say = v29;
    v27.Start = v28;
    v27.Ongoing = {
        Say = {
            "Beesmas is a blessing to every bear, bee and beekeeper.", 
            "With all the buffs the Beesmas tree provides, honey flows abundantly! NOONE has to go lacking!", 
            "But to get those buffs, we've got to spread some cheer with these quests.", 
            "That's how we make the [Presents]!"
        }
    };
    v27.Finish = {
        Say = {
            "\240\159\142\181 We wish you a merry Beesmas \240\159\142\181", 
            "\240\159\142\181 We Wish you a merry Beesmas.. \240\159\142\181", 
            "\240\159\142\181 We WISH you a merry Beesmas... \240\159\142\181", 
            "\240\159\142\181 Full of honey and cheer! \240\159\142\181", 
            "Splendid work, little one! We're off to a good start.", 
            "I've got a few rewards for you:", 
            "A [Royal Jelly], which you can use to transform a bee in your hive into a random type...", 
            "And a [Gingerbread Bear], which you can use to purchase goods from my extremely generously priced Catalog!", 
            "Have a look for yourself. To open my catalog Gingerbread Bear icon on the right of the screen.", 
            "In there, you can spend [Snowflakes] and [Gingerbread Bears] on all sorts of goodies!", 
            "I've got everything a beekeeper needs to start making serious moolah.", 
            "Now let's continue! Complete 1 more quest, and we'll wrap up the first [Present] for you to hand out."
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "Blooms For Beesmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 2500
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Ability", 
                    Amount = 25
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Any"
                    }, 
                    Amount = 50, 
                    Description = "Catch 50 Bloom Petals."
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
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "Collecting Pollen can be quite a chore if you aren't smart about it!", 
                "But there are so many magical things that really speed things up.", 
                "Like the Ability Tokens of your Bees! Boosts, Bombs, and so much more.", 
                "And there's something new and extra useful this year: Blooms!", 
                "Blooms are big flowers that sometimes pop up on the field. Collect pollen near them to pop them!", 
                "When they do, their petals will fly into the air. Catch them for honey and special, powerful buffs!", 
                "Ho ho hoo. Collecting petals is yet another joyful activity that will make this Beesmas truly special.", 
                "Go test them out to complete your first [Present]:", 
                "Collect 2,500 Pollen from Blue Flowers...", 
                "Collect 25 Ability Tokens spawned by your bees...", 
                "And catch 50 Petals from Blooms!"
            }
        }, 
        Ongoing = {
            Say = {
                "Catching Blooms of the same color in a short duration increases their power.", 
                "They reach their maximum potential at 100 stacks. Ho ho! That's a lot of Blooms to catch."
            }
        }, 
        Finish = {
            Say = {
                "Ho hoooo! I saw you catch those! You're quick!", 
                "But not as quick as me and my Festive Bee. Each Beesmas night, we fly around the world at 10,000MPH, delivering gifts to every cub and keeper.", 
                "I don't mean to brag. Just saying though - we're fast!", 
                "And we've just completed wrapping up the first [Present]!", 
                "Take this and deliver it to a bear of your choice.", 
                "You'll bring them so much Beesmas joy! And they'll give you something very special in return..."
            }
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "Time To Decorate", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 20000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 10000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Blooms", 
                        "DefeatedByLvl", 
                        "3"
                    }, 
                    Amount = 10, 
                    Description = "Pop 10 Level 3+ Blooms."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Green"
                    }, 
                    Amount = 10, 
                    Description = "Catch 10 Green Bloom Petals."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 1
                }, 
                {
                    Type = "Give Presents", 
                    Amount = 1
                }, 
                {
                    Type = "Have Items", 
                    Amount = 1, 
                    Item = "Xmas2025Tracker", 
                    DescriptionOverride = "Help a Character Decorate for Beesmas."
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
                    Amount = 5, 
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
                    Type = "PaperPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = l_Value_1
        }
    };
    v28 = {};
    v29 = {};
    v30 = "During Beesmas, the bears all work to set up seasonal decorations, which are as useful as they are pretty!";
    v31 = "But they need YOUR help to complete them. Beesmas is about teamwork, after all!";
    v32 = "So for my next quest, you'll need to complete someone ELSES quest, too.";
    v33 = {
        Text = "The more decorations you help set up, the more honey you'll be able to make!"
    };
    v35 = "BlackBearCameraCF";
    v36 = 1;
    v37 = nil;
    local l_v35_0 = v35 --[[ copy: 12 -> 26 ]];
    local l_v36_0 = v36 --[[ copy: 13 -> 27 ]];
    local l_v37_0 = v37 --[[ copy: 14 -> 28 ]];
    v33.Cutscene = function() --[[ Line: 44 ]]
        -- upvalues: l_v35_0 (copy), l_v36_0 (copy), l_v37_0 (copy)
        local v55 = require(game.ReplicatedStorage.CameraTools);
        local v56 = v55.GetActiveCFrame();
        local l_Value_3 = script:FindFirstChild(l_v35_0).Value;
        return (v55.Cutscenes.ZoomDisplay(v56, l_Value_3, l_v36_0 or 1, l_v37_0 or 9999999999999));
    end;
    v33.DelayPresses = 1;
    v34 = "Because each decoration offers special powerful perks and abilities.";
    v35 = {
        Text = "Now let's get out there and start sprucing this place up!", 
        EndCutscene = true
    };
    v36 = "Collect 20,000 pollen from the Clover Field...";
    v37 = "Collect 10,000 Pollen from White Flowers...";
    v47 = "Pop 10 Level 3 Blooms, or higher. Blooms increase in level each time you pop them!";
    v38 = "Catch 5 Green Bloom Petals, which you'll probably see on the Clover Field...";
    v39 = "Defeat 1 Spider...";
    v40 = "Deliver 1 [Present] to a character of your choosing...";
    v48 = "And complete one other character's Beesmas quest, to set up a special decoration.";
    v6(v29, 1, v30, v31, v32, v33, v34, v35, v36, v37, v47, v38, v39, v40, v48);
    v28.Say = v29;
    v27.Start = v28;
    v27.Ongoing = {
        Say = {
            "Green Blooms grant Critical Chance. Which is absolutely splendiforous!", 
            "Critical Chance grants your pollen collection and attacks a chance to be doubled in power."
        }
    };
    v27.Finish = {
        Say = {
            "\240\159\142\181 Oh Beesmas tree.. Oh Beesmas treeee... \240\159\142\181", 
            "\240\159\142\181 Your Beesmas buffs are growing \240\159\142\181", 
            "\240\159\142\181 Oh Beesmas tree, oh Beesmas tree... \240\159\142\181", 
            "\240\159\142\181 To get the honey flowing! \240\159\142\181", 
            "Ho ho! Oh yes, that [Ornament] looks so nice up there.", 
            "It's inspired awe in little Cub Buddy here.", 
            "And if you continue completing these quests, I think a Cub Buddy may just want to join you!", 
            "But we're still a ways from there...", 
            "Complete 1 more quest, and I'll have another [Present] for you to give out."
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "A Season For Stickers", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 100000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Any"
                    }, 
                    Amount = 250, 
                    Description = "Catch 250 Bloom Petals."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Pink"
                    }, 
                    Amount = 50, 
                    Description = "Catch 50 Pink Bloom Petals."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Bomb", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Strawberry", 
                    Amount = 50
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
                    Amount = 1, 
                    Description = "Collect a Sticker (without Trading)."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "StickersPlaced", 
                    Amount = 1, 
                    Description = "Stick a Sticker to your Hive."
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
                    Type = "GingerbreadBear", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "Beesmas is blooming with decorations and joy!", 
                "The whole map is getting more pretty. So lets make your hive more pretty, too!", 
                "Let's find a Sticker, somewhere around the map. You might see them stuck walls.", 
                "Collect them to stick on your hive. They purely cosmetic, but that stuff is important too!", 
                "Why? Because nobody wants to look at a boring old basic bland hive, silly.", 
                "Not during Beesmas! That wouldn't be right!", 
                "We're all trying to look our best out here, for this most wonderful time of the year.", 
                "Collect 100,000 Pollen from Red Flowers...", 
                "Catch 50 Bloom Petals...", 
                "Collect 10 Pink Bloom petals, often found on the Strawberry Field...", 
                "Collect 100 Bomb Ability Tokens...", 
                "Collect 50 [Strawberries]...", 
                "Collect a Sticker...", 
                "And stick a Sticker onto your hive."
            }
        }, 
        Ongoing = {
            Say = {
                "If you find a Sticker, be sure to look it up in the Sticker Index.", 
                "And try to learn the worth of each one of your Stickers.", 
                "Some are quite valuable - if you find one used in quests, you could trade it for some cool stuff!"
            }
        }, 
        Finish = {
            Say = {
                "Oh ho ho. That's a nice [Sticker] you stuck up there.", 
                "I think you deserve another [Present]!", 
                "Go hand this out, and stick another [Ornament] on the Beesmas tree.", 
                "Then come back for another quest. Make haste, the success of Beesmas depends on it!"
            }
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "Searching For Snowflakes", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 100000
                }, 
                {
                    Type = "Collect Goo", 
                    Amount = 5000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Blooms", 
                        "DefeatedByLvl", 
                        "4"
                    }, 
                    Amount = 10, 
                    Description = "Pop 10 Level 4+ Blooms."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "In", 
                        "Spider Field"
                    }, 
                    Amount = 50, 
                    Description = "Catch 50 Petals in the Spider Field."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "In", 
                        "Pineapple Patch"
                    }, 
                    Amount = 50, 
                    Description = "Catch 50 Petals in the Pineapple Patch."
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mantis", 
                    Amount = 3
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Honey Wreath", 
                    Amount = 2, 
                    DescriptionOverride = "Admire Black Bear's Honey Wreath."
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 500000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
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
                    Type = "AtomicTreat", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "[Snowflakes] are so special, and they only appear at this time of year.", 
                "You can use them to give temporary blessings to all players in your server!", 
                "They'll be very thankful, because those blessings speed up honeymaking.", 
                "But think before you use them - because you might want to spend them in my catalog.", 
                "It's quite a conundrum. Do you save them up for the catalog, or do you use them?", 
                "I'll let you choose... but you should probably save them. Just saying.", 
                "Collect 100,000 Pollen from White Flowers...", 
                "Collect 5,000 Goo by using [Gumdrops] on a field...", 
                "Catch 50 Bloom Petals in the Spider Field...", 
                "Catch 50 Bloom Petals in the Pineapple Patch...", 
                "Pop 10 Level 4+ Blooms...", 
                "Collect 100 [Snowflakes]...", 
                "Defeat 5 Mantises, which you can find on the Pineapple Patch and in the Pine Tree Forest...", 
                "Use Black Bear's Honey Wreath decoration...", 
                "And purchase 1 offer from Bee Bear's Catalog!"
            }
        }, 
        Ongoing = {
            Say = {
                "Every bundle in my catalog was meticulously assembled by hand, by one of my many Festive Bees back at my workshop.", 
                "There they work all day, 24/7, without even a peep of complaining. Because they live purely to spread the joy of others!", 
                "Isn't that right Festive Bee?", 
                "...", 
                "That's what I thought. Ho hoo!"
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 Siilent niight... \240\159\142\181", 
                "\240\159\142\181 Hooney night... \240\159\142\181", 
                "\240\159\142\181 Beesmas quests are quite alright \240\159\142\181", 
                "\240\159\142\181 Making honey, so sweet and so and mild \240\159\142\181", 
                "\240\159\142\181 Spreading joy to each bee, bear, and child \240\159\142\181", 
                "\240\159\142\181 [Snowflakes] make things a bree-eeze... \240\159\142\181", 
                "\240\159\142\181 [Snowflakes] make it a breeze! \240\159\142\181", 
                "Ho ho ho ho. [Snowflakes]!", 
                "Great work out there! Here, Festive Bee prepared something special just for you.", 
                "It's a [Ticket Planter]! Place this on a field, and it'll grow over time.", 
                "Once its fully grown, you can collect it for lots of special goodies and Nectar, which is extremely important.", 
                "Complete 1 more quest, and your next [Present] will be ready."
            }
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "Let Beesmas Joy Sprout", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Sunflower Field", 
                    Amount = 250000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Yellow"
                    }, 
                    Amount = 300, 
                    Description = "Catch 300 Yellow Bloom Petals."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Violet"
                    }, 
                    Amount = 50, 
                    Description = "Catch 50 Violet Bloom Petals."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Sprout", 
                    Amount = 50, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Gumdrops", 
                    Amount = 10
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 3
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 5
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1500000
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
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "MagicBean", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 2, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "Want to know the best way to collect lots and lots of [Treats] and fruits?", 
                "From Sprouts, of course! They're magical plants that spread gifts all around the field when popped.", 
                "These spawn every once in a while in the middle of fields. They've got huge spotlights on them, so you can't miss them.", 
                "They can be quite difficult to pop, so it's best to work as a team!", 
                "I'm sure other players will just love having you there to collect tokens from their Sprouts.", 
                "Because Beesmas is about sharing. And who wouldn't want to share with other players???", 
                "Collect 250,000 Pollen from the Sunflower Field...", 
                "Collect 300 Yellow Bloom Petals...", 
                "Collect 50 Violet Bloom Petals, which are quite rare, but you can sometimes find them on Mushroom, Clover, and Blue Flower field and more.", 
                "Collect 50 Tokens from Sprouts...", 
                "Collect 10 Gumdrops Tokens...", 
                "Defeat 3 Spiders...", 
                "And defeat a level 5 Snowbear! Talk to Panda Bear to learn more about that."
            }
        }, 
        Ongoing = {
            Say = {
                "Violet Petals are a little tricky, but they show up most often in the Clover Field.", 
                "They grant Super Crit Chance! It's like critical hits for critical hits!", 
                "And Super Crits even instantly convert! Sounds like magic to me."
            }
        }, 
        Finish = {
            Say = {
                "Wonderful! Your work out there has helped spread enough joy to manifest yet another [Present]!", 
                "Deliver it to another NPC to make them really happy, and to make the Beesmas Tree even more powerful."
            }
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "The Presents of Planters", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Bamboo Field", 
                    Amount = 800000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Mushroom Field", 
                    Amount = 500000
                }, 
                {
                    Type = "Collect Nectar", 
                    Amount = 7200
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Bamboo Field", 
                    Amount = 25, 
                    DisplayAsFrom = "Planters in the Bamboo Field"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Mushroom Field", 
                    Amount = 25, 
                    DisplayAsFrom = "Planters in the Mushroom Field"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Sparkles", 
                    Amount = 200, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Snowflake", 
                    Amount = 50
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Blooms", 
                        "DefeatedByLvl", 
                        "7"
                    }, 
                    Amount = 1, 
                    Description = "Pop a Level 7+ Bloom."
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Werewolf", 
                    Amount = 2
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Honey Wreath", 
                    Amount = 3, 
                    DescriptionOverride = "Admire Black Bear's Honey Wreath 3 times."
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
                    Type = "SoftWax", 
                    Amount = 3, 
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
                    Type = "GingerbreadBear", 
                    Amount = 2, 
                    IgnoreCap = true
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "What ARE Planters????", 
                "Do you know? Not many do. I gave you some earlier, but do you know how they work?", 
                "Well, I know! Because I'm magic. And also because I read up on them on the wiki.", 
                "Listen closely, little one. If you're serious about honeymaking, you NEED to use your Planters.", 
                "They are the best source of Nectar - special buffs which grant insane multipliers to your pollen and more!", 
                "Farming without Nectar is like shoveling snow with your hands instead of with a shovel.", 
                "Or like writing a book with a pencil, instead of with a computer...", 
                "Like, you COULD do it, but why would you?? Unless you just like taking 100 times longer to do stuff. Ho ho!", 
                "Nectar is magic, and magic is joy, and joy is love and love is what Beesmas is all about.", 
                "Plus, Planters give lots of materials you will need for crafting serious gear.", 
                "That's where Festive Bee gets all the fruits for her Festive Gifts, you know.", 
                "So for this next quest, go plant some Planters!"
            }
        }, 
        Ongoing = {
            Say = {
                "Want to know a jolly little tip for collecting Planter tokens fast?", 
                "Ho ho! Well, just use a [Paper Planter]!", 
                "[Paper Planters] may not give great Nectar, but they give plenty of Tokens, and they grow extra fast.", 
                "Don't forget, you can buy them in the shop near the Pineapple Patch."
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 Planter pot, planter pot, planter pot rock \240\159\142\181", 
                "\240\159\142\181 They're gonna bring you so many things  \240\159\142\181", 
                "\240\159\142\181 Wax and Nectar and even a [Treat] \240\159\142\181", 
                "\240\159\142\181 That's the Planter pot rocckk ~ \240\159\142\181", 
                "Ho hoooo! Did you get anything good in those things?", 
                "Maybe some [Soft Wax]? That stuff is great for crafting even BETTER planters!", 
                "Now, let's keep spreading that cheer to each and every field.", 
                "Complete my next quest, and I'll have another [Present] ready for you!"
            }
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "Slaying The Slimey Scrooges", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 2000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Brick Field", 
                    Amount = 300000, 
                    Challenge = true
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Brick Bloom", 
                    Amount = 100, 
                    DisplayAsFrom = "Brick Blooms"
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "DamageDealtBySource", 
                        "ClassicSlingshot"
                    }, 
                    Amount = 10000, 
                    Description = "Deal 10,000 Damage with the Slingshot."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Bloxiade BuffStacks", 
                    Amount = 1, 
                    Description = "Drink 1 Bloxiade in the Retro Swarm Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "ClassicEvent", 
                        "RoundsCompletions", 
                        "8"
                    }, 
                    Amount = 1, 
                    Description = "Complete Round 8 in the Retro Swarm Challenge."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Cyan"
                    }, 
                    Amount = 50, 
                    Description = "Catch 50 Cyan Petals."
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 2
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Ticket", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 2, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "The mountain is really starting to look merry, thanks to you and your bees!", 
                "But the mountain isn't the ONLY place we need to worry about. Every inch of the universe needs to know Beesmas cheer!", 
                "And there's one inch which is straight up un-jolly, overrun with nasty scrooges.", 
                "The Retro Swarm Challenge! A forsaken land, forgotten to time.", 
                "In there, nasty Zombies and Slimes from the year 2010 are terrorizing the hives, and RUINING Beesmas!", 
                "They come from a time before Bee Swarm even existed. A time before the world knew proper JOY! Sad!", 
                "And now they've come to destroy our fun in the present. Oh ho no no no, not on our watch.", 
                "Quickly, take yourself to the purple portal and go clean that place up.", 
                "Teach that naughty 1x1x1x1 the meaning of Beesmas, by obliterating his forces.", 
                "If you don't, Beesmas will be ruined, and this [Present] we're working on for you may as well go in the trash!"
            }
        }, 
        Ongoing = {
            Say = {
                "Reindeer Puppy Bee LOVES the Retro Swarm Challenge. Why?", 
                "Well, I think it thinks all the Slimes are just giant tennis balls!", 
                "A world full of smelly rotting Zombies and giant tennis balls?? That's like puppy heaven!"
            }
        }, 
        Finish = {
            Say = {
                "Ho hooo! We're saved! Cub Buddy was so worried, but you saved the day!", 
                "Not just for destroying those Slimes. But for helping to fund this whole operation through my catalog!", 
                "Every [Snowflake] and [Gingerbread Bear] spent there goes straight to my quest reward fund for next year", 
                "Will a small percentage kept to fund my jolly lifestyle, of course.", 
                "But that means it's actually YOU who is bringing Beesmas joy to all the Bee Swarm players!", 
                "And for that, you deserve the next [Present].", 
                "Go get yourself another [Ornament], and keep pumping up that Beesmas Tree!", 
                "I want it to glow bright and gaudy so that the naughty mobs might know its might."
            }
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "Festive Fetching Frolic", 
            Tasks = {
                {
                    Type = "Make Honey", 
                    Amount = 25000000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "In", 
                        "Hub Field"
                    }, 
                    Amount = 250, 
                    Description = "Catch 250 Petals in the Hub Field."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Merigold"
                    }, 
                    Amount = 50, 
                    Description = "Catch 50 Marigold Bloom Petals."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Periwinkle"
                    }, 
                    Amount = 25, 
                    Description = "Catch 25 Periwinkle Bloom Petals."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SunflowerSeed", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "MagicBean", 
                    Amount = 10
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Giant Ant", 
                    Amount = 5
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Gingerbread House", 
                    Amount = 2, 
                    DescriptionOverride = "Check Mother Bear's Gingerbread House 2 times."
                }, 
                {
                    Type = "Catch Falling Beesmas Lights", 
                    Amount = 10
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
                    Amount = 10, 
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
                    Type = "BloomShaker", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 2, 
                    IgnoreCap = true
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "This Reindeer Puppy Bee is useless in the fields nowadays. Why so?", 
                "Well, with all the falling Petals, [Snowflakes], and Beesmas Lights...", 
                "He just can't stay focused! He loses track of his ball, and keeps chasing random stuff around.", 
                "But maybe he's got the right idea. You see, those jolly things are great for honeymaking!", 
                "Blooms, especially, can amplify your boosting to an incredibly degree! You might even call it magic!", 
                "The Instant Conversion they provide can prevent your backpack from filling up too quickly.", 
                "Especially helpful when you have field boosts and other effects multiplying your pollen", 
                "Such as the Inspire stacks you obtain from the Falling Beesmas Lights.", 
                "So go make like a Puppy Bee and try to catch all the stuff you can!"
            }
        }, 
        Ongoing = {
            Say = {
                "Marigold Petals look like a dark, orangish yellow.", 
                "Sunflower Field is your best bet for finding them. Although they show up in lots of fields, like Clover and Blue Flower."
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 Jingle Blooms, Jingle Blooms, Jingle all the wayyy \240\159\142\181", 
                "\240\159\142\181 Oh what fun it is to catch those Petals as they sway!\240\159\142\181", 
                "\240\159\142\181 Jingle Blooms, Jingle Blooms, Jingle all the wayyyy \240\159\142\181", 
                "\240\159\142\181 Unique instant converting will help to save the day! \240\159\142\181", 
                "Yaaaay! That looked like so much fun.", 
                "But we don't have time to frolic around forever...", 
                "We've got many more [Presents] to wrap. So let's get right back into it!"
            }
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v27 = {
        Quest = {
            DisplayName = "An Extra Merry Mission", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 15000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Strawberry Field", 
                    Amount = 10000000
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Blooms", 
                        "DefeatedByLvl", 
                        "7"
                    }, 
                    Amount = 1, 
                    Description = "Pop a Level 7+ Bloom."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = {
                        "Petals", 
                        "Caught", 
                        "Red"
                    }, 
                    Amount = 500, 
                    Description = "Catch 500 Red Bloom Petals."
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
                    Type = "Collect Tokens", 
                    Tag = "Festive Gift", 
                    Amount = 100, 
                    DisplayAsFrom = "Festive Gifts"
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Snowflake", 
                    Amount = 250
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Honeysuckle", 
                    Amount = 10
                }, 
                {
                    Type = "Use Items", 
                    Item = "Treat", 
                    Amount = 100
                }, 
                {
                    Type = "Use Items", 
                    Item = "Pineapple", 
                    Amount = 50
                }, 
                {
                    Type = "Use Items", 
                    Item = "SoftWax", 
                    Amount = 10
                }, 
                {
                    Type = "Use Items", 
                    Item = "GingerbreadBear", 
                    Amount = 1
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
                    Amount = 5, 
                    Description = "Collect 5 Stickers (without Trading)."
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stocking", 
                    Amount = 10, 
                    DisplayAsFrom = "Brown Bear's Stockings"
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 7
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 50000000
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
                    Type = "GingerbreadBear", 
                    Amount = 2, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_1
        }, 
        Start = {
            Say = {
                "As a magical half-bee myself, I know how it can be for bees sometimes out there.", 
                "It's a hard life, digging around in flowers. Shooting lasers out your butt at ladybugs.", 
                "A thankless life, often. All that work for what? A couple hundred thousand [Treats]??", 
                "How is a poor little bee supposed to even fit those in its square little body?", 
                "But it's times like Beesmas that makes it all worth it.", 
                "Times when the WHOLE world comes together to celebrate these little troopers.", 
                "Their precious, wobbly little wings. Their derpy, low-resolution faces.", 
                "They bring us such joy! And they make us a LOT of honey!", 
                "Let's celebrate them extra hard with this next, more challenging quest.", 
                "Complete it, and I'll have another [Present], as well as a few more extra special things for you."
            }
        }, 
        Ongoing = {
            Say = {
                "Scarlet Petals are quite tricky to spot. They're basically just slightly darker Red Petals.", 
                "You can find a LOT of them in the Pepper Patch, if you're not a little noobie who can't even go there.", 
                "But for everyone else, the Rose Field's not a bad option, too. Ho ho!"
            }
        }, 
        Finish = {
            Say = {
                "Ho ho ho! That was faster than I expected!", 
                "Your bees seem so exhausted! But also fulfilled. That's exactly where they want to be - a day well lived!", 
                "And with that, Festive Bee and I have finished a few extra special rewards for you.", 
                "Cub Buddy helped wrap a little bit too. It's not very good at it but we try to keep it busy too.", 
                "Heres what you've earned: a [Present], of course...", 
                "But also a [Festive Planter]! This is the most special type of single-use Planter of all.", 
                "It grants TONS of Nectar and crafting goodies. You never know what you might get!", 
                "And you've also earned this: a [Ticket Voucher]!", 
                "You can redeem 1 [Ticket Voucher] per day for 100 [Tickets]!", 
                "A pretty decent chunk, if you need it. But you could also trade it.", 
                "Now, go enjoy your gifts, but return soon.", 
                "Because I think it might be time for you to start earning a Cub Buddy of your own..."
            }
        }
    };
    if v27.Quest then
        v24 = v24 + 1;
        v27.Quest.Name = "BeeBear25_" .. v24;
        v27.Quest.Expiration = l_Value_1;
        v27.Quest.Theme = "Xmas";
        v27.Quest.DisplayName = v27.Quest.DisplayName;
    end;
    v22:AddEvent(v27);
    v22:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "Beesmas is in full swing! But I'm wrapping up a few things for my next few quests...", 
                "Return in a few days, and I'll have more quests that reward a [Cub Buddy Voucher]!", 
                "Until then, keep helping the other bears with the decorating.", 
                "Let's cover this whole map in festive nonsense! To celebrate the bees!"
            }
        }
    });
end;