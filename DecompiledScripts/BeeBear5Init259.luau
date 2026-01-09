local l_select_0 = select;
local function v6(v1, v2, ...)
    local v3, v4 = {
        ...
    }, l_select_0("#", ...);
    for v5 = v2, v2 + v4 - 1 do
        v1[v5] = v3[v5 - v2 + 1];
    end;
end;
local function _(v7) --[[ Line: 3 ]] --[[ Name: taskHelpBears ]]
    return {
        Type = "Have Items", 
        Amount = v7, 
        Item = "Xmas2022Tracker", 
        DescriptionOverride = "Help " .. v7 .. " Characters Prepare for Beesmas.\n"
    };
end;
local function _(v9) --[[ Line: 13 ]] --[[ Name: taskOpenGifts ]]
    local v10 = "Gift Box";
    if v9 ~= 1 then
        v10 = v10 .. "es";
    end;
    return {
        Type = "Have Items", 
        Amount = v9, 
        Item = "Xmas2022GiftBox", 
        DescriptionOverride = "Open " .. v9 .. " " .. v10 .. " around the map."
    };
end;
local function _(v12) --[[ Line: 32 ]] --[[ Name: taskPurchaseBundles ]]
    return {
        Type = "Purchase Bee Bear's Catalog Items", 
        Amount = v12
    };
end;
return function(v14) --[[ Line: 45 ]] --[[ Name: init ]]
    local l_Value_0 = game.ReplicatedStorage.Xmas2022Deadline.Value;
    v14.DisplayName = "Bee Bear";
    v14.Expiration = l_Value_0;
    local v16 = 0;
    local function _(v17) --[[ Line: 59 ]] --[[ Name: pushEvent ]]
        -- upvalues: v16 (ref), l_Value_0 (copy), v14 (copy)
        if v17.Quest then
            v16 = v16 + 1;
            v17.Quest.Name = "BeeBear22_" .. v16;
            v17.Quest.Expiration = l_Value_0;
            v17.Quest.Theme = "Xmas";
        end;
        v14:AddEvent(v17);
    end;
    local v19 = {
        Quest = {
            DisplayName = "Robotic Beesmas", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Treat", 
                    Amount = 1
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
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Strawberry", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Blueberry", 
                    Amount = 5, 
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
                    Type = "GingerbreadBear", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "Ho ho ho! Look who's arrived with the snow!", 
                "It's me, Bee Bear! The magical mascot of this most wonderful time of year...", 
                "A time of joy! A time of gifts! A time of bees!", 
                "Yes, it's Beesmas!!!", 
                "The season where we all celebrate and cherish those most important in our lives.", 
                "Our bees!", 
                "I've brought along my entire crew...", 
                "There's Festive Bee! And Reindeer Puppy Bee!", 
                "And the Cub Buddy too!", 
                "But that's not all, oh ho ho, oh no.", 
                "I've brought along someone a little more novel than those guys.", 
                "The Robo Bear!!! Or so that's what I've been told its name is.", 
                "It's a gift from a secret friend of sorts.", 
                "And Beesmas is all about the joy of gifts!!! How apt! Ho hooo!", 
                "The Robo Bear is near the Rose Field, in the 15 Bee zone.", 
                "(If you don't have 15 bees, well, you can peek at it from the Sunflower Field)", 
                "It's got a nifty little cog-themed shop set up! Jankilly jolly!", 
                "But don't get too excited just yet.", 
                "The Robo Bear isn't working, you see... It's broken!", 
                "Broken because of a lack of Beesmas joy!", 
                "There's only 1 way to fix it: by partaking in Honeyday festivities!", 
                "Each time you give a [Present], that poor Robo Bear's mechanical heart heals just a bit.", 
                "Every time you complete one of my joyous quests, a short circuit repairs itself.", 
                "And every purchase you make from my oh so generous Catalog", 
                "Which you can access by pressing the [Gingerbear] timer on the right hand side of your screen", 
                "Tightens its bolts and untangles its wires!", 
                "Ho ho ho ho! You see, we'll all benefit!", 
                "So let's get to making those [Presents].", 
                "There's no time to lose!", 
                "Let's spread that joy before Robo Bear blows another fuse!"
            }
        }, 
        Ongoing = {
            Say = {
                "Some say my Cub Buddies are robots too!", 
                "I suppose they are in a way. But instead of batteries, they operate on magic!", 
                "Cub Buddy - give the beekeeper some of that magic so they can complete my quest."
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 It's beginning to look a lot like Beesmas \240\159\142\181", 
                "\240\159\142\181 The maps covered in snow \240\159\142\181", 
                "\240\159\142\181 We'll make [Presents] through the night \240\159\142\181", 
                "\240\159\142\181 Spreading Honeyday delight \240\159\142\181", 
                "\240\159\142\181 To repair RO-BO \240\159\142\181", 
                "Ho ho! Spectacular! We're one step closer to making a [Present].", 
                "It takes 2 of my quests to make a [Present]. That's how special they are!", 
                "And it'll take at least 5 of my quests before the Robo Bear even starts to begin healing.", 
                "Beesmas is joyful! But Beesmas ain't easy!", 
                "For now, I've got a [Gingerbread Bear] just for you!", 
                "But think twice before you take a bite. You just might want to spend that bear in my Catalog."
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Let's Get Festive", 
            Tasks = {
                {
                    Type = "Make Honey", 
                    Amount = 10000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 5000
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 10
                }, 
                {
                    Type = "Use Items", 
                    Item = "Treat", 
                    Amount = 5
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Honey Wreath", 
                    Amount = 1, 
                    DescriptionOverride = "Admire Black Bear's Honey Wreath."
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "JellyBeans", 
                    Amount = 3, 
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
                    Type = "CloudVial", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "The bees do so much for us all year long.", 
                "Beesmas is our chance to show them that we appreciate their hard work!", 
                "But that doesn't mean we don't treat ourselves at the same time.", 
                "If you complete this quest, I'll give you a [Present]!", 
                "But it's not for you, you see... Not directly at least.", 
                "Give it to any other bear of your choice and they'll give something back!", 
                "That's what Beesmas is all about! Getting something back!", 
                "For example: I took this [Glitched Drive] from the Robo Bear.", 
                "And in return, I gave it a ride to Bee Swarm Simulator! Ho ho ho!", 
                "Now, if we're going to finish this [Present], we'll need a little jovial inspiration.", 
                "Let's decorate this place up a bit!", 
                "If it weren't for me and my bees, you'd never know it was Beesmas. How sad!", 
                "Go, go! The fates of Beesmas and the poor Robo Bear are both on the line!"
            }
        }, 
        Ongoing = {
            Say = {
                "[Snowflakes] are one of the simple joys of winter.", 
                "Using a [Snowflake] forces that simple joy on ALL players in the server.", 
                "They'll be sure to appreciate it!"
            }
        }, 
        Finish = {
            Say = {
                "Good work little one!", 
                "Yes, I could admire Black Bear's wreath all day!", 
                "It's much nicer than the one Festive Bee insists on wearing.", 
                "Now that that quest is done, we can finish this [Present]!", 
                "Deliver it at once, don't be shy!", 
                "You'll bring pure Beesmas joy to whoever you choose to give it to!", 
                "Just 3 more quests and I think Robo Bear might just recover!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "The Joy Of Buying", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 50000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Items", 
                    Item = "MoonCharm", 
                    Amount = 1
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Snowflake", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Items", 
                    Item = "GingerbreadBear", 
                    Amount = 3
                }, 
                {
                    Type = "Give Presents", 
                    Amount = 1
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 2
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 75000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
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
                    Type = "RedExtract", 
                    Amount = 1, 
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
                    Type = "GingerbreadBear", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "The joy of bees is free! But the items in my Catalog are not.", 
                "No no, ho ho. That's just part of the festive fun!", 
                "If you want that Robo Bear to come back to life, I suggest you take a look at my generous offerings.", 
                "You might just find something extra magical!", 
                "My deals will bring your bees endless joy, guaranteed.", 
                "Trust me! I'm Bee Bear! I know what bees like best because I'm one too.", 
                "And I also know that Puppy Bee's gotta eat. And he can't eat if I'm not getting paid!", 
                "I may be magic but I'm not made of money. Ho ho ho!", 
                "So go gather some [Gingerbread Bears] and some [Snowflakes]!", 
                "Those are the most magical currencies imagineable! And the only ones I accept.", 
                "Don't worry though little one, hunting for those is a cherished Beesmas tradition!"
            }
        }, 
        Ongoing = {
            Say = {
                "Puppy Bee eats 1 in every 3 [Gingerbread Bears] we earn through our Catalog sales.", 
                "It's a miracle he hasn't become Gifted yet! A Beesmas Miracle!", 
                "Yes, it's just magic that Puppy Bee refuses to gain a Gifted Hive Bonus.", 
                "I sure love spending an unreasonable amount on [Treats] just to level my bees because you refuse to change color.", 
                "Thanks Puppy Bee!", 
                "Anyways, remember: You can access my Catalog at any time by pressing the [Ginberbread Bear] clock icon.", 
                "You can't miss it. It's conveniently located on the right of your screen at all times."
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 Oh the Catalogs so delightful \240\159\142\181", 
                "\240\159\142\181 But inflations gotten frightful \240\159\142\181", 
                "\240\159\142\181 So if Beesmas is to undergooo \240\159\142\181", 
                "\240\159\142\181 Spend that dough, spend that dough, spend that dough! \240\159\142\181", 
                "Gingerbread dough, preferably. Ho ho ho!", 
                "Fantastic job! You and your bees are such jolly little helpers.", 
                "And quite eager spenders as well! Now that's what I call a Beesmas miracle!", 
                "Oh, and the Beesmas Tree is beginning to fill out with delightful [Ornaments]!", 
                "Beesmas has truly begun!", 
                "Complete 1 more quest and I'll have another [Present] ready for you to deliver.", 
                "And complete just 2 more quests, and I think Robo Bear might just start to feel the magic!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {};
    local v20 = {
        DisplayName = "The Gift of Gifts"
    };
    local v21 = {};
    local v22 = {
        Type = "Convert Pollen", 
        AtHive = true, 
        Amount = 150000
    };
    local v23 = {
        Type = "Collect Items", 
        Item = "MoonCharm", 
        Amount = 10, 
        DisplayAsFrom = true
    };
    local v24 = {
        Type = "Collect Tokens", 
        Tag = "Sprout", 
        Amount = 25, 
        DisplayAsFrom = true
    };
    local v25 = {
        Type = "Use Items", 
        Item = "Blueberry", 
        Amount = 25
    };
    local v26 = {
        Type = "Use Items", 
        Item = "SunflowerSeed", 
        Amount = 25
    };
    local v27 = {
        Type = "Use Toy", 
        Toy = "Gingerbread House", 
        Amount = 1, 
        DescriptionOverride = "Check Mother Bear's Gingerbread House."
    };
    local v28 = "Gift Box" .. "es";
    local v29 = {
        Type = "Have Items", 
        Amount = 2, 
        Item = "Xmas2022GiftBox", 
        DescriptionOverride = "Open " .. 2 .. " " .. v28 .. " around the map."
    };
    v6(v21, 1, v22, v23, v24, v25, v26, v27, v29);
    v20.Tasks = v21;
    v20.Rewards = {
        {
            Category = "Honey", 
            Amount = 300000
        }, 
        {
            Category = "Eggs", 
            Type = "Glitter", 
            Amount = 1, 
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
            Type = "Present", 
            Amount = 1, 
            IgnoreCap = true
        }
    };
    v19.Quest = v20;
    v19.Start = {
        Say = {
            "Have you happened to notice something else around the map?", 
            "Something a little less coggy than that broken ol' Robo Bear?", 
            "Something a little more jolly... a little more boxxy... A little bit GIFT boxxy?", 
            "Surprise!! I brought those gift boxes specifically for you and your bees!", 
            "But hold your horses: You can't open them just yet!", 
            "That's not how Beesmas works, silly! Oh ho hoo, not at all.", 
            "You'll need to help even more bears decorate the map first!", 
            "They're sealed shut by a seal that can only be broken with Beesmas magic.", 
            "Just like the Robo Bear. Only a sufficiently joyous aura can activate them!", 
            "But I feel it in my heart: we're nearly there!", 
            "Go spread that Beesmas magic!"
        }
    };
    v19.Ongoing = {
        Say = {
            "Gifts don't come for free! That's one of the rules of Beesmas.", 
            "For example, my gift of allowing Robo Bear to hitch a ride to this mountain", 
            "Was EARNED when it gave me it's oh so delightful [Drives].", 
            "The joy of earning your way in life, without expecting handouts...", 
            "That's what Beesmas is all about! Ho ho!"
        }
    };
    v19.Finish = {
        Say = {
            "By golly you've done it! You EARNED those gift boxes!", 
            "And you've earned this [Present] too! They're different things, I realize the names are similar.", 
            "But you haven't earned my most special present just yet...", 
            "There's one more quest to go. And it just may bee too merry for you to handle.", 
            "Ho ho! We'll see! I hope not! Beesmas itself depends on you!"
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Decorating For Drives", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 300000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Spider Field", 
                    Amount = 300000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 300000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Haste", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stocking", 
                    Amount = 3, 
                    DisplayAsFrom = "Brown Bear's Stockings"
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 2
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 4
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 750000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1, 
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
                    Type = "GlitchedDrive", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }
        }, 
        Start = {
            Say = {
                "That poor Robo Bear looks all beat up!", 
                "Run down! Broken! Ready to be scrapped for parts!", 
                "Oooh, you'd think saving it would be impossible.", 
                "But anything is possible, as long as you bee-lieve...", 
                "I have a feeling if you and your bees complete 1 more quest", 
                "Robo Bear can be saved. Saved by the magic of Beesmas.", 
                "By the joy of collecting pollen! The joy of making honey!", 
                "The joy of Tokens! And the joy of whatever other random stuff we do during this most merry time of year.", 
                "You see - I've got a magical little device in my pocket!", 
                "It fizzles and rizzles, it shines and spin-dizzles!", 
                "It glows with all the colors of the Beesmas lights!", 
                "And it sells for a considerable price on certain unregulated markets!", 
                "It's the [Glitched Drive]! Ho ho!", 
                "This thing has brought me and my jolly crew so much joy.", 
                "Festive Bee uses it as a paperweight when wrapping gifts.", 
                "Cub Buddy and Puppy Bee throw it around and play a little fetch.", 
                "And I, well, I plan on using it to reward a very special beekeeper.", 
                "Spread just a bit more Honeyday happiness, and that beekeeper might just be you!"
            }
        }, 
        Ongoing = {
            Say = {
                "Yes, that [Glitched Drive] and much more fits right in my magical pocket.", 
                "Where are my pockets? That's a Bee Bear's secret!"
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 You better watch out \240\159\142\181", 
                "\240\159\142\181 It's coming for war \240\159\142\181", 
                "\240\159\142\181 You better level up your bees some more \240\159\142\181", 
                "\240\159\142\181 Robo Bear is coming, to tooooooown \240\159\142\181", 
                "Ho ho hoo! You've done it!", 
                "You've done just enough to make this place recognizably festive!", 
                "The teamwork between you and your bees is truly magical.", 
                "Soo magical, that I think the Robo Bear might just have a chance!", 
                "What's this? The [Glitched Drive]... it's spinning at full speed!", 
                "It must have felt the magic too!", 
                "Ho ho! Oh yes, and now that it's spinning this much I can finally give it to you!", 
                "Couldn't have otherwise. That wouldn't have been very merry now would it.", 
                "Take this [Glitched Drive], and seek out the remaining [Drives]!", 
                "If you haven't already, maybe take another peek in my Catalog...", 
                "And when you've found them all, repair the Robo Bear!", 
                "But beware - that bear is unlike the others.", 
                "How do I know? Because I'm a magical bear that can see everything.", 
                "Ho ho ho! Well, that was fun. But we're not done yet.", 
                "Come back soon and I'll have many more merry quests for you."
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Commence The Wrapping", 
            Tasks = {
                {
                    Type = "Make Honey", 
                    Farmed = true, 
                    Amount = 500000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Blue", 
                    Amount = 250000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Honey", 
                    Amount = 500
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Blueberry", 
                    Amount = 100
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Blue Boost", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 25
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Honey Wreath", 
                    Amount = 2, 
                    DescriptionOverride = "Admire Black Bear's Honey Wreath 2 times."
                }, 
                {
                    Type = "Give Presents", 
                    Amount = 2
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 500000
                }, 
                {
                    Category = "Eggs", 
                    Type = "CloudVial", 
                    Amount = 3, 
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
                    Type = "Honeysuckle", 
                    Amount = 25, 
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
                    Type = "Glitter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 2
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }
        }, 
        Start = {
            Say = {
                "Robo Bear may be saved, but Beesmas is still in jeopardy!", 
                "We've got so much more joy left to spread.", 
                "If you complete 5 more of my quests, I've got a special gift for you...", 
                "A [Festive Planter], and more!", 
                "[Festive Planters] are packed full of all sorts of jolly junk. They're fantastic!", 
                "If you want to experience all that junk for yourself, you better get to work! Ho ho ho!"
            }
        }, 
        Ongoing = {
            Say = {
                "Regular Planters are such a bore.", 
                "[Festive Planters] bring joys galore!", 
                "Complete 5 of my quests, and you'll see for yourself!"
            }
        }, 
        Finish = {
            Say = {
                "Splendid! Ho hooooo!", 
                "Things are much merrier now that those naughty Rhino Beetles have been put in their place.", 
                "And for that, you've earned yourself another [Present]!", 
                "While you were doing that quest, Festive Bee's been wrapping and stuffing stuff with gifts.", 
                "Just 4 more quests and that [Festive Planter] should be ready!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Shiverin' In The Snow", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Color = "White", 
                    Amount = 750000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pineapple Patch", 
                    Amount = 500000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "White", 
                    Amount = 50000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter", 
                    Amount = 15, 
                    DisplayAsFrom = "Planters"
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Pineapple", 
                    Amount = 150
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 4
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 3
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
                    Amount = 1, 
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
                    Type = "MagicBean", 
                    Amount = 1, 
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
                    Type = "SoftWax", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 2
                }
            }
        }, 
        Start = {
            Say = {
                "Ho ho ho hoo! Don't you just love all this snow???", 
                "The mountain is sooo much merrier decked out in white.", 
                "[Snowflakes] and blizzards - winter's most wonderful delight!", 
                "Yes, bees love nothing more than being chilled to their core.", 
                "They don't mind the cold at all! They enjoy shivering away in snow covered flowers!", 
                "Isn't that right Festive Bee?", 
                "(She can't talk but I know she agrees)", 
                "So go frolic for a bit and have some freezing fun!"
            }
        }, 
        Ongoing = {
            Say = {
                "Spiders... yuck! What's with all those legs?", 
                "Anything with that many legs goes straight on the naughty list.", 
                "Go shoo them off! Go! There's no room for them in a winter wonderland."
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 I'mm dreaming ~ \240\159\142\181", 
                "\240\159\142\181 Of a Whiiiite, Beesmas... \240\159\142\181", 
                "\240\159\142\181 Where flowers wilt beneath the snoooow \240\159\142\181", 
                "\240\159\142\181 Where the spiders wither \240\159\142\181", 
                "\240\159\142\181 While the bears all shiver \240\159\142\181", 
                "\240\159\142\181 And the honey meters overfloow \240\159\142\181", 
                "Ho ho ho! Feeling a little TOO cold?", 
                "Don't worry little one! We'll warm you and your bees up with the next quest.", 
                "For now, take these gifts!", 
                "But if you want that [Festive Planter], you've got 3 more quests to go. Ho ho."
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Holly Jolly Gingerbread", 
            Tasks = {
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 1000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Color = "Red", 
                    Amount = 750000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 500000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Type = "Match Pairs", 
                    Amount = 5
                }, 
                {
                    Type = "Spawn Flames", 
                    Amount = 25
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
                }, 
                {
                    Type = "Give Presents", 
                    Amount = 3
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 2000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "RoyalJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Whirligig", 
                    Amount = 10, 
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
                    Type = "Glue", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 2
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }
        }, 
        Start = {
            Say = {
                "Regular [Treats], they're fine and all...", 
                "But [Gingerbread Bears] are truly magic!", 
                "Feeding one to any of your bees has a chance to turn them Gifted!", 
                "Gifted Bees have increased powers. That's because they're smarter!", 
                "Not everybody is born gifted - that's a sad fact of life. Ho ho ho!", 
                "But they can be made gifted. Through [Gingerbread Bears]!!!", 
                "How does that work? They're spiked with the magic of Beesmas!", 
                "So go give some gifts and gather some [Gingerbread Bears].", 
                "Beesmas can't be saved without them!"
            }
        }, 
        Ongoing = {
            Say = {
                "Cub Buddies can't enjoy [Gingerbread Bears]. They're stricktly for the bees.", 
                "Unfortunately that means the Cub Buddies will remain ungifted forever.", 
                "That's ok though. They've got other stuff going for them.", 
                "It doesn't take a gifted intellect to collect tokens. Oh no, ho ho!"
            }
        }, 
        Finish = {
            Say = {
                "Look at all those jolly [Gingerbread Bears]! Lookin' so scrumptious!", 
                "But think twice before taking a bite. They're too special for beekeepers!", 
                "They're only for the bees. No exceptions.", 
                "Except for 1 very important exception:", 
                "Spending them in my ridiculously reasonably priced Catalog!", 
                "Now deliver this [Present] and let us continue the festivities. There's so much more to do!", 
                "Just 2 more quests, and I've got a special [Festive Planter] just for you!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {};
    v20 = {
        DisplayName = "A Special Gift For Snowbear"
    };
    v21 = {};
    v22 = {
        Type = "Collect Pollen", 
        Color = "White", 
        Amount = 2500000
    };
    v23 = {
        Type = "Collect Nectar", 
        Amount = 10800
    };
    v24 = {
        Type = "Collect Items", 
        Item = "SunflowerSeed", 
        Amount = 200
    };
    v25 = {
        Type = "Collect Items", 
        Item = "Bitterberry", 
        Amount = 10
    };
    v26 = {
        Type = "Collect Items", 
        Item = "Oil", 
        Amount = 1
    };
    v27 = {
        Type = "Collect Tokens", 
        Tag = "Sparkles", 
        Amount = 25, 
        DisplayAsFrom = true
    };
    v29 = {
        Type = "Collect Tokens", 
        Tag = "Stocking", 
        Amount = 9, 
        DisplayAsFrom = "Brown Bear's Stockings"
    };
    v28 = {
        Type = "Collect Tokens", 
        Tag = "Snowbear", 
        Amount = 25, 
        DisplayAsFrom = true
    };
    local v30 = {
        Type = "Defeat Snowbear", 
        Amount = 5
    };
    local v31 = "Gift Box" .. "es";
    local v32 = {
        Type = "Have Items", 
        Amount = 4, 
        Item = "Xmas2022GiftBox", 
        DescriptionOverride = "Open " .. 4 .. " " .. v31 .. " around the map."
    };
    v6(v21, 1, v22, v23, v24, v25, v26, v27, v29, v28, v30, v32);
    v20.Tasks = v21;
    v20.Rewards = {
        {
            Category = "Honey", 
            Amount = 4000000
        }, 
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 2
        }, 
        {
            Category = "Eggs", 
            Type = "PurplePotion", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "Box-O-Frogs", 
            Amount = 1, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "JellyBeans", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Stinger", 
            Amount = 5, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "GingerbreadBear", 
            Amount = 2
        }
    };
    v19.Quest = v20;
    v19.Start = {
        Say = {
            "All year long, every little thing you do...", 
            "Every step you take. Every move you make.", 
            "Someone's watching you. Ho ho ho, it's weird but true!", 
            "There's someone in the sky, way way up high", 
            "Keeping a list of whose been naughty and whose been nice.", 
            "But I can tell you right now, there are some who are ALWAYS naughty.", 
            "For example, that Snowbear! That awful awful grinch!", 
            "Each year I celebrate when it melts away, and I cry when Panda Bear brings it back.", 
            "There's nothing nice about throwing snowballs at poor little innocent beekeepers!", 
            "I don't care how much loot it gives! You can't bribe your way onto the nice list.", 
            "So why don't you and your bees go teach it a lesson?", 
            "Let's deliver to Snowbear the only gift it deserves", 
            "Have your bees beat it up for the sake of Beesmas!"
        }
    };
    v19.Ongoing = {
        Say = {
            "Having trouble collecting the items for my quest?", 
            "I can't help you. I'm sorry. I don't come up with those tasks.", 
            "Festive Bee's the one who makes the [Festive Gifts].", 
            "She insists these items are necessary.", 
            "If you have any complaints, you'll need to write her a letter.", 
            "But do keep in mind that bees probably don't know how to read."
        }
    };
    v19.Finish = {
        Say = {
            "\240\159\142\181 Rockin' around, the Spider Field \240\159\142\181", 
            "\240\159\142\181 While the Snowbear's snowflakes drop \240\159\142\181", 
            "\240\159\142\181 We'll be dodging snowballs until it yeilds \240\159\142\181", 
            "\240\159\142\181 And it's reign of terror stops! \240\159\142\181", 
            "Ho hoo! Your bees really dug into that thing.", 
            "It deserved it though!", 
            "Now that it's gone, we can go back to spreading joy without fear! At least for 2 hours.", 
            "Just 1 more quest, and I'll spread the joy of a [Festive Planter] into your inventory."
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Finishing The Festive Planter", 
            Xmas = true, 
            Tasks = {
                {
                    Type = "Make Honey", 
                    Farmed = true, 
                    Amount = 8000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Pine Tree Forest", 
                    Amount = 4000000
                }, 
                {
                    Type = "Share Jelly Beans", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "MoonCharm", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "RoyalJelly", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Pineapple", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Snowflake", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SoftWax", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "CloudVial", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "MagicBean", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Strawberry", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "GingerbreadBear", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Stinger", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SunflowerSeed", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Gumdrops", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Treat", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Ticket", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "FieldDice", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Blueberry", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Micro-Converter", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Honeysuckle", 
                    Amount = 10
                }, 
                {
                    Type = "Give Presents", 
                    Amount = 5
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Gingerbread House", 
                    Amount = 2, 
                    DescriptionOverride = "Check Mother Bear's Gingerbread House 2 times."
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Honey Wreath", 
                    Amount = 2, 
                    DescriptionOverride = "Admire Black Bear's Honey Wreath 2 times."
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Samovar", 
                    Amount = 2, 
                    DescriptionOverride = "Use Dapper Bear's Samovar 2 times."
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Whirligig", 
                    Amount = 10, 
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
                    Type = "LoadedDice", 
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
                    Type = "SuperSmoothie", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "FestivePlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "The magic of Beesmas is truly beginning now!", 
                "And it's all thanks to you and your adorable little bee helpers.", 
                "While you've been hard at work, Festive Bee's been working even harder!", 
                "And your [Festive Planter] is nearly done!", 
                "We've made so much progress, in fact, that I've even had some spare time to whip up some [Super Smoothies]!", 
                "[Super Smoothies] are super sweet and splendid. And very very expensive!", 
                "But if you complete this quest, I'll give you some along with your [Festive Planter]!", 
                "A little bonus for being sooo nice this year.", 
                "Now, we've collected most of the items needed already, but there's a few more on the list.", 
                "Not much, ho ho oh no. Just a few stragglers.", 
                "You round those up, and we'll make it worth your while!"
            }
        }, 
        Ongoing = {
            Say = {
                "Just a few little knick knacks left to collect. Nothing major.", 
                "But before you know it it'll be done!", 
                "Just remember, collecting is all part of the magically merry fun!"
            }
        }, 
        Finish = {
            Say = {
                "Whats this? Could it be...", 
                "You've collected it all! How merrilly marvelous!", 
                "I was lying when I said it wasn't very much. I expected it to take much longer.", 
                "But you completed it sooo fast that the [Super Smoothies] haven't even melted at all!", 
                "See how fast we can get things done when we just believe in ourselves?", 
                "When we believe in our bees? When we bee-lieve in the magic of Beesmas!", 
                "And for that, you've earned this: the [Festive Planter]!", 
                "And 3 [Super Smoothies]!", 
                "And 1 [Loaded Dice]! And 1 [Red Balloon]! And 1 [Robo Pass]! And 1 [Present]!", 
                "Go celebrate and cherish those rewards, maybe do a boost or two!", 
                "But don't celebrate TOO long. Ho ho ho. That's right...", 
                "There will be even more quests very soon.", 
                "Quests to earn yourself a [Cub Buddy]! Or a [Star Treat], if you already have one.", 
                "Two of the most magically merry gifts I can possibly fathom.", 
                "So check back in with me soon. But for now, enjoy! Ho ho ho ho ho!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Merry Mechsquitos", 
            Xmas = true, 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 10000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Rose Field", 
                    Amount = 5000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Bomb", 
                    Amount = 1000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter", 
                    Amount = 30, 
                    DisplayAsFrom = "Planters"
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mechsquito", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Cog", 
                    Amount = 25
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Beesmas Feast", 
                    Amount = 3, 
                    DescriptionOverride = "Dig in to Polar Bear's Beesmas Feast 3 times."
                }, 
                {
                    Type = "Give Presents", 
                    Amount = 6
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 5
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "JellyBeans", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "FieldDice", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Neonberry", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Enzymes", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 3
                }
            }
        }, 
        Start = {
            Say = {
                "If you complete 5 more of my quests, you'll earn yourself a little robot bear of your own:", 
                "A [Cub Buddy]! A magical little automaton, animated by pure joy and Honeyday cheer.", 
                "They collect Tokens and look cute doing it!", 
                "Just check out the one to my left, toddling around on that box. Adorable! Ho hooo!", 
                "(If you already have a Cub Buddy, I'll give you a [Star Treat] instead! Pretty much the same.)", 
                "Now, hows about we check in with that Robo Bear now that it's had time to rev up.", 
                "We brought it to life with Beesmas magic. Let's find out if that was a mistake!"
            }
        }, 
        Ongoing = {
            Say = {
                "The Robo Bear was super heavy. Reindeer Puppy Bee had to put it some real sweat to haul that thing.", 
                "If I would have known it would be that heavy, I would have asked for more [Drives]!"
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 Jingle cog, Jingle cog, Jingle cog rock \240\159\142\181", 
                "\240\159\142\181 Jingle cogs clang and Jingle cogs cling \240\159\142\181", 
                "\240\159\142\181 Sounds real neat-o as you bash those Mechsquitos \240\159\142\181", 
                "\240\159\142\181 That's the jingle cog roooock ~ \240\159\142\181", 
                "Hooo ho ho! It was snowing Mechsquito parts all over the place!", 
                "Guess it might not have been a good idea to repair that Robo Bear after all.", 
                "Oh well! Ho ho! It's too strong to stop it now and Beesmas must go on.", 
                "Just 4 more quests and that [Cub Buddy] (or [Star Treat]) is yours!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {};
    v20 = {
        DisplayName = "Courtesies For A Cousin"
    };
    v21 = {};
    v22 = {
        Type = "Complete Quests", 
        Pool = "Polar Bear", 
        Amount = 8
    };
    v23 = {
        Type = "Collect Pollen", 
        Color = "White", 
        Amount = 15000000
    };
    v24 = {
        Type = "Collect Items", 
        Item = "Pineapple", 
        Amount = 300
    };
    v25 = {
        Type = "Collect Items", 
        Item = "SunflowerSeed", 
        Amount = 300
    };
    v26 = {
        Type = "Collect Tokens", 
        Tag = "Mondo Chick", 
        Amount = 100, 
        DisplayAsFrom = true
    };
    v29 = "Gift Box" .. "es";
    v27 = {
        Type = "Have Items", 
        Amount = 5, 
        Item = "Xmas2022GiftBox", 
        DescriptionOverride = "Open " .. 5 .. " " .. v29 .. " around the map."
    };
    v6(v21, 1, v22, v23, v24, v25, v26, v27);
    v20.Tasks = v21;
    v20.Rewards = {
        {
            Category = "Honey", 
            Amount = 20000000
        }, 
        {
            Category = "Eggs", 
            Type = "RoyalJelly", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Micro-Converter", 
            Amount = 10, 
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
            Type = "RedBalloon", 
            Amount = 3, 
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
            Type = "GingerbreadBear", 
            Amount = 3
        }, 
        {
            Category = "Eggs", 
            Type = "Present", 
            Amount = 1
        }
    };
    v19.Quest = v20;
    v19.Start = {
        Say = {
            "Every bee is special, each and every one!", 
            "Beesmas is all about remembering that.", 
            "But just like the bees, every bear is special, too! Except for Snowbear. And Robo Bear I guess.", 
            "But there's one bear who's super extra special, especially to little ol' Bee Bear.", 
            "Take a guess...", 
            "It's Polar Bear! My culinarily gifted cousin!", 
            "Oooh ho ho, him and I are as close as cousins can be without it getting weird.", 
            "That's why I want to make his Beesmas extra magical.", 
            "Why not check in with my dear cousin? I think he could use your help.", 
            "I can't finish your [Cub Buddy] (or [Star Treat]) until I know his Beesmas has been made."
        }
    };
    v19.Ongoing = {
        Say = {
            "The Mondo Chick is not seasonally appropriate for Beesmas.", 
            "There's a whole other Honeyday for chicks and eggs and bunnies and other lame things.", 
            "Beesmas is about gifts and trees and lights and bees!", 
            "So go get rid of that Mondo Chick. Maybe have Polar Bear cook it up! Ho ho!"
        }
    };
    v19.Finish = {
        Say = {
            "Wonderful! My cousin's Beesmas has been saved!", 
            "And that means my Beesmas has been saved too!", 
            "...", 
            "Hmm... no, no somethings still not right.", 
            "It doesn't feel festive enough just yet.", 
            "Go deliver this [Present] and return for more quests!", 
            "Your [Cub Buddy] / [Star Treat] is waiting for you after 3 more."
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Upgrading The Honeydays", 
            Tasks = {
                {
                    Type = "Convert Pollen", 
                    AtHive = true, 
                    Amount = 25000000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Bitterberry", 
                    Amount = 50
                }, 
                {
                    Type = "Use Items", 
                    Item = "SoftWax", 
                    Amount = 5
                }, 
                {
                    Type = "Match Pairs", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Bean Bug", 
                    Amount = 25, 
                    DisplayAsFrom = "Bean Bugs"
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "NumBeeMutations", 
                    Amount = 1, 
                    Description = "Give a Bee a Mutation 1 Time."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCUpgradesPurchased", 
                    Amount = 10, 
                    Description = "Purchase 10 Upgrades in Robo Bear's Challenge."
                }, 
                {
                    Type = "Catch Falling Beesmas Lights", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Snowbear", 
                    Amount = 6
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 30000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 100
                }, 
                {
                    Category = "Eggs", 
                    Type = "MoonCharm", 
                    Amount = 25
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedExtract", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlueExtract", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "SoftWax", 
                    Amount = 10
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
                    Amount = 3
                }
            }
        }, 
        Start = {
            Say = {
                "Festive Bee and I have been brainstorming.", 
                "We've come up with a plan to put that Robo Bear to some Beesmas use.", 
                "We might be able to use its Upgrades to enhance our magical gift-making powers!", 
                "Ho ho ho! Maybe. Why don't you go test it out for us?", 
                "And while you're at it, we've written down a few other ideas."
            }
        }, 
        Ongoing = {
            Say = {
                "Mutating bees is truly magical!", 
                "Stuff them up with a [Neonberry] and they start to glow!", 
                "Feed them [Bitterberries] after that, and, what do you know!", 
                "Their DNA gets all festively funky! Ho ho!"
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 We wish to extend our Beesmas \240\159\142\181", 
                "\240\159\142\181 Could upgrades prolong our Beesmas \240\159\142\181", 
                "\240\159\142\181 Mutate to draw out our Beesmas \240\159\142\181", 
                "\240\159\142\181 Through the rest of the year! \240\159\142\181", 
                "Ho ho! It might just work!", 
                "We'll find out in March.", 
                "Good work little one! Your Bee Bear's #1 helper!", 
                "Just 2 more quests to go before you get a little [Cub Buddy] helper of your own!", 
                "(Or [Star Treat])"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Red And Blue Beesmas", 
            Tasks = {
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
                    Type = "Collect Goo", 
                    Amount = 5000000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Refreshing", 
                    Amount = 18000
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Strawberry", 
                    Amount = 400
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Blueberry", 
                    Amount = 400
                }, 
                {
                    Type = "Collect Items", 
                    Item = "RedExtract", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "BlueExtract", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Fireflies", 
                    Amount = 50, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ladybug", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Amount = 5
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Gingerbread House", 
                    Amount = 3, 
                    DescriptionOverride = "Check Mother Bear's Gingerbread House 3 times."
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 7
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 75000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gold", 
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
                    Type = "PurplePotion", 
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
                    Type = "TicketPlanter", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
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
                    Type = "Present", 
                    Amount = 1
                }
            }
        }, 
        Start = {
            Say = {
                "My Festive Bees are hard at work on your [Cub Buddy] back at my workshop.", 
                "It's nearly ready. But we've still got some Beesmas cheer to spread first!", 
                "We'll need to gather some pollen, both red and blue", 
                "And of course, we can't forget that Beesmas goo!", 
                "And while we're at it, some additional funding through my Catalog would be splendid.", 
                "So go complete this quest with haste! Work as hard as a Festive Bee would!", 
                "It takes a little bit of magic and a LOT of hard work to make the Honeydays happen."
            }
        }, 
        Ongoing = {
            Say = {
                "Every year on Beesmas night...", 
                "Me and my magical bees take flight...", 
                "We visit every bear and bee, placing gifts beneath their trees...", 
                "We ask a certain man up in the sky, if they've been good, or a little too sly...", 
                "The good ones get some splendid toys! But we've only got coal for naughty boys. And girls."
            }
        }, 
        Finish = {
            Say = {
                "Jolly! Jolly! Jolly!", 
                "There's nothing you and your bees can't do!", 
                "You're making everybodys Beesmas wishes come true!", 
                "And for that, I've got another [Present] for you.", 
                "Just 1 more quest, and I've got something even better. Ho ho!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {};
    v20 = {
        DisplayName = "Cogs For The Cub Buddy"
    };
    v21 = {};
    v22 = {
        Type = "Collect Pollen", 
        Amount = 100000000
    };
    v23 = {
        Type = "Collect Tokens", 
        Tag = "Snowflake", 
        Amount = 1000
    };
    v24 = {
        Type = "Collect Items", 
        Item = "Cog", 
        Amount = 500
    };
    v25 = {
        Type = "Collect Items", 
        Item = "RedDrive", 
        Amount = 1
    };
    v26 = {
        Type = "Collect Items", 
        Item = "WhiteDrive", 
        Amount = 1
    };
    v27 = {
        Type = "Collect Items", 
        Item = "BlueDrive", 
        Amount = 1
    };
    v29 = {
        Type = "Collect Items", 
        Item = "GingerbreadBear", 
        Amount = 25
    };
    v28 = {
        Type = "Use Items", 
        Item = "HardWax", 
        Amount = 5
    };
    v30 = {
        Type = "Use Toy", 
        Toy = "Samovar", 
        Amount = 3, 
        DescriptionOverride = "Use Dapper Bear's Samovar 3 times."
    };
    v32 = {
        Type = "Collect Tokens", 
        Tag = "Snowbear", 
        Amount = 250, 
        DisplayAsFrom = true
    };
    v31 = {
        Type = "Defeat Snowbear", 
        Amount = 9
    };
    local v33 = "Gift Box" .. "es";
    local v34 = {
        Type = "Have Items", 
        Amount = 6, 
        Item = "Xmas2022GiftBox", 
        DescriptionOverride = "Open " .. 6 .. " " .. v33 .. " around the map."
    };
    v6(v21, 1, v22, v23, v24, v25, v26, v27, v29, v28, v30, v32, v31, v34);
    v20.Tasks = v21;
    v20.Rewards = function(v35) --[[ Line: 1309 ]] --[[ Name: Rewards ]]
        local v36 = {
            {
                Category = "Honey", 
                Amount = 100000000
            }, 
            {
                Category = "Eggs", 
                Type = "Whirligig", 
                Amount = 25, 
                IgnoreCap = true
            }, 
            {
                Category = "Eggs", 
                Type = "SmoothDice", 
                Amount = 10, 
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
                Type = "CausticWax", 
                Amount = 1, 
                IgnoreCap = true
            }, 
            {
                Category = "Eggs", 
                Type = "GingerbreadBear", 
                Amount = 5
            }
        };
        local v37 = {
            Category = "CubBuddy", 
            Type = "Black"
        };
        if require(game.ReplicatedStorage.ItemPackages).PlayerHas(v37, v35) then
            table.insert(v36, {
                Category = "Eggs", 
                Type = "StarTreat", 
                Amount = 1
            });
            return v36;
        else
            table.insert(v36, {
                Category = "CubBuddy", 
                Type = "Black", 
                Amount = 1
            });
            return v36;
        end;
    end;
    v20.Expiration = l_Value_0;
    v19.Quest = v20;
    v19.Start = {
        Say = {
            "Just look at all the wonderful work you've done!", 
            "This place is all decked out! Overflowing with Honeyday joy!", 
            "You've delivered so many [Presents], put up so many decorations...", 
            "I'd say you've single-handedly saved Beesmas!!!", 
            "And a Beesmas hero deserves the best gift of all.", 
            "The love and companionship of a [Cub Buddy]!", 
            "(Or the high monetary value of a [Star Treat])", 
            "But we'll need a few more things to bring that [Cub Buddy] to life.", 
            "A bunch of cogs for all its joints...", 
            "A couple [Drives] for it's brain...", 
            "And the soul of a level 9 Snow Bear!", 
            "So go, ho ho! The work'll be done before you know!"
        }
    };
    v19.Ongoing = {
        Say = {
            "What's that? You're wondering something?", 
            "If Robo Bear has so many [Drives] to sell in it's shop, how did it break in the first place?", 
            "Why didn't Bee Bear just take some of the [Drives] from the shop?", 
            "Why did he need the ones essential to Robo Bear's operation??", 
            "Ho ho ho. Because I wanted those one, silly.", 
            "They were shinier, and I could tell they were Robo Bear's favorite.", 
            "Favorite things are always more magical."
        }
    };
    v19.Finish = {
        Say = {
            "\240\159\142\181 Joy to the bees \240\159\142\181", 
            "\240\159\142\181 The work is done \240\159\142\181", 
            "\240\159\142\181 Let you, receive, your thinnngs! \240\159\142\181", 
            "\240\159\142\181 A [Cub Buddy] for youuu \240\159\142\181", 
            "\240\159\142\181 A [Star Treat] is fine tooo \240\159\142\181", 
            "\240\159\142\181 And a couple of other things \240\159\142\181", 
            "\240\159\142\181 Some super super festive things \240\159\142\181", 
            "\240\159\142\181 A couple of extra useful things \240\159\142\181", 
            "Ho ho ho ho ho ho!", 
            "By golly you've done it! You and your bees!", 
            "You've made this Beesmas the most merry one yet!", 
            "And for that, you've earned this:", 
            "Your [Cub Buddy] / [Star Treat] if you already have one!", 
            "Either one will fill a void in your heart you didn't even know you had.", 
            "Cherish that gift! And let it bring you Beesmas joy for the rest of the year!", 
            "Show it off to all your friends!", 
            "And then come back when they're no longer impressed.", 
            "Because I have something even more impressive for you to earn..."
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Peppermint Preparation (1/5)", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Spider Field", 
                    Amount = 250000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Rose Field", 
                    Amount = 250000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Red", 
                    Amount = 25000000
                }, 
                {
                    Type = "Collect Nectar", 
                    NectarType = "Satisfying", 
                    Amount = 43200
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Sparkles", 
                    Amount = 100, 
                    DisplayAsFrom = true
                }, 
                {
                    Type = "Collect Items", 
                    Item = "MoonCharm", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Items", 
                    Item = "RedExtract", 
                    Amount = 25
                }, 
                {
                    Type = "Use Items", 
                    Item = "MoonCharm", 
                    Amount = 50
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Cub Buddy", 
                    Amount = 100, 
                    DisplayAsFrom = "Cub Buddy"
                }, 
                {
                    Type = "Catch Falling Beesmas Lights", 
                    Amount = 100
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Mechsquito", 
                    Amount = 25
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Spider", 
                    Amount = 5
                }, 
                {
                    Type = "Give Presents", 
                    Amount = 9
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 500000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Gumdrops", 
                    Amount = 25, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Whirligig", 
                    Amount = 25, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "RedBalloon", 
                    Amount = 3, 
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
                    Type = "RoboPass", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "Your Cub Buddy sure is sweet, ain't it?", 
                "But it could be sweeter...", 
                "Sweet as candy, like Peppermint Robo Cub Buddy!", 
                "Ho ho! This adorable automaton is the newest Cub Buddy model in town.", 
                "It's made of candy-coated cogs, and charged with 100 jollywats of Beesmas cheer!", 
                "Jealous? You should be. But you don't have to be for long...", 
                "Because if you complete these 5 exceptionally challenging quests", 
                "I'll construct a [Peppermint Robo Cub Buddy Skin] just for you! Ho ho!", 
                "Have you been working on your Robo Party Cake? I sure hope so!", 
                "We'll need to collect a whole plethora of parts", 
                "And we'll be repurposing some Party Robot components.", 
                "Help others defeat the Party Robots summoned by their Robo Party Cakes.", 
                "If you just wait around for your Robo Party to be off cooldown, this'll take forever.", 
                "And we don't have forever! Beesmas is approaching its untimely end.", 
                "So go, make haste! Don't let this super sweet opportunity go to waste!"
            }
        }, 
        Ongoing = {
            Say = {
                "Peppermint Robo Cub is super smart! Just like Robo Bear I guess.", 
                "You know what it told me earlier?", 
                "It said if you defeat ANY Party Mechsquito, even ones others have spawned,", 
                "It counts for your quests! Such approriate advice! Ho ho hoo!"
            }
        }, 
        Finish = {
            Say = {
                "Ho hoo! Great work! You bashed those Party Mechsquitos to smithereens.", 
                "And while you did, Festive Bee and I were running around collecting their parts.", 
                "Now we're getting ready to dip them into molten hot melted peppermints!", 
                "It's quite messy, and dangerous, but that's the only way we'll be able to make your Peppermint Cub.", 
                "We wouldn't do this for just anybody! Heck no.", 
                "But you spread so much Beesmas joy this year that it's the least we can do to give back.", 
                "Complete 4 more quests, and the [Peppermint Cub Buddy Skin] will be complete!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Peppermint Preparation (2/5)", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Zone = "Stump Field", 
                    Amount = 750000000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Mountain Top Field", 
                    Amount = 750000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Blue", 
                    Amount = 50000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Planter In Bamboo Field", 
                    Amount = 50, 
                    DisplayAsFrom = "Planters in the Bamboo Field"
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SoftWax", 
                    Amount = 30
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Honeysuckle", 
                    Amount = 20
                }, 
                {
                    Type = "Collect Items", 
                    Item = "GingerbreadBear", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Melody", 
                    Amount = 200
                }, 
                {
                    Type = "Use Items", 
                    Item = "Snowflake", 
                    Amount = 100
                }, 
                {
                    Type = "Use Items", 
                    Item = "Micro-Converter", 
                    Amount = 20
                }, 
                {
                    Type = "Complete RBC Quests", 
                    Tag = "Collect Blue Pollen", 
                    Amount = 5
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Robo Party Blessing BuffStacks", 
                    Amount = 100, 
                    Description = "Collect 100 Stacks of Robo Party Blessing."
                }, 
                {
                    Type = "Complete Robo Party Rank", 
                    Amount = 10
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Beesmas Feast", 
                    Amount = 3, 
                    DescriptionOverride = "Dig in to Polar Bear's Beesmas Feast 3 times."
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 10
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 1500000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "SoftWax", 
                    Amount = 10, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "MagicBean", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 3, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "MotivatingVial", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "ComfortingVial", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "Ho ho ho ho! Lo and behold: Bee Swarm Simulator is 5 years old!", 
                "And although Robo Bear just got here, it's the only one that seems to be celebrating.", 
                "That's because it's Beesmas, and Beesmas is more important. The veteran bears know that.", 
                "There's no room for anniversary celebrations when we're still busy with our festivities.", 
                "That's why I'm appropriating the Robo Party Cake into Beesmas! To make it acceptible.", 
                "For this next quest, you'll need to collect 100 stacks of Robo Party Blessing.", 
                "Every time you defeat a Party Robot, you have a chance of obtaining a stack.", 
                "The higher the robots level, the higher the chance.", 
                "And when a Robo Party is completed, everyone in the server receives some stacks!", 
                "(The person who started the party receives more than the others)", 
                "The higher the party's rank, the more stacks you'll receive!", 
                "So be sure to help as many others as possible with their Robo Party Cakes.", 
                "Think of it as a gift you're giving to others. Except it's really for yourself."
            }
        }, 
        Ongoing = {
            Say = {
                "Every time you defeat a Party Robot...", 
                "You've got a chance to obtain a stack of Robo Party Blessing!", 
                "And every time anyone in your server completes a Robo Party, you all get stacks!", 
                "Ho ho! And thank goodness for that!", 
                "This quest would take forever if you could only get Robo Party Blessing from your own cake.", 
                "Robo Party Blessing is splendid! At 100 stacks (the max stacks), it grants...", 
                "+100,000 Capacity", 
                "+50% Critical Power", 
                "And +50% Red, White, and Blue Pollen!", 
                "Why not +50% Pollen? Why have all 3 colors listed?", 
                "That's a Bee Bear's secret!", 
                "...", 
                "Actually, it's not really a secret.", 
                "It has to do with how additive buffs work in this game.", 
                "+50% Pollen would be way more powerful than +50% of each color separately.", 
                "Maths. Soooo boooring."
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 It's the most wonderful time of the yeearr  \240\159\142\181", 
                "\240\159\142\181 Robo Parties we're hosting \240\159\142\181", 
                "\240\159\142\181 Get Party Bots roasting \240\159\142\181", 
                "\240\159\142\181 And buff us with cheeeeer! \240\159\142\181", 
                "\240\159\142\181 It's the most, wonderful time... \240\159\142\181", 
                "\240\159\142\181 OF THE YEEEAARRRRRRRRR!! ~ \240\159\142\181", 
                "Ho hoo! That was a lot of work.", 
                "And Peppermint Cub Buddy seems very impressed!", 
                "Which is impressive itself, since it's a robot without any feelings.", 
                "What's that? Pepper Cub Buddy is asking to go with you!", 
                "Sorry Peppermint Cub Buddy. You're mine forever.", 
                "I need you here to persuade beekeepers into doing quests.", 
                "But soon, we'll finish up work on a second Peppermint Cub Buddy.", 
                "And that one WILL get to go have fun with the beekeeper!", 
                "Just 3 more quests to go! Ho!"
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {};
    v20 = {
        DisplayName = "Peppermint Preparation (3/5)"
    };
    v21 = {
        {
            Type = "Collect Pollen", 
            Zone = "Pepper Patch", 
            Amount = 2500000000
        }, 
        {
            Type = "Collect Pollen", 
            Zone = "Pumpkin Patch", 
            Amount = 2500000000
        }, 
        {
            Type = "Collect Goo", 
            Color = "White", 
            Amount = 100000000
        }, 
        {
            Type = "Collect Tokens", 
            Tag = "Red Clay Planter", 
            Amount = 75, 
            DisplayAsFrom = "Red Clay Planters"
        }, 
        {
            Type = "Collect Items", 
            Item = "Stinger", 
            Amount = 100
        }, 
        {
            Type = "Collect Items", 
            Item = "TropicalDrink", 
            Amount = 5
        }, 
        {
            Type = "Use Items", 
            Item = "FieldDice", 
            Amount = 20
        }, 
        {
            Type = "Use Items", 
            Item = "BlueDrive", 
            Amount = 3
        }, 
        {
            Type = "Use Items", 
            Item = "SwirledWax", 
            Amount = 1
        }, 
        {
            Type = "Complete RBC Quests", 
            Tag = "Collect Red Pollen", 
            Amount = 5
        }, 
        {
            Type = "Collect Tokens", 
            Tag = "Fireflies", 
            Amount = 75, 
            DisplayAsFrom = true
        }, 
        {
            Type = "Catch Mythic Meteors", 
            Amount = 50
        }, 
        {
            Type = "Defeat Monsters", 
            MonsterType = "Party Cogmower", 
            Amount = 50
        }, 
        {
            Type = "Have Total", 
            Temporary = true, 
            Tag = "RoboPartiesCompleted", 
            Amount = 50, 
            Description = "Help Complete 50 Robo Parties."
        }, 
        {
            Type = "Use Toy", 
            Toy = "Honey Wreath", 
            Amount = 5, 
            DescriptionOverride = "Admire Black Bear's Honey Wreath 5 times."
        }, 
        {
            Type = "Use Toy", 
            Toy = "Snow Machine", 
            Amount = 4, 
            DescriptionOverride = "Use Bucko Bee's Snow Machine 4 times."
        }
    };
    local v38 = "Gift Box" .. "es";
    v22 = {
        Type = "Have Items", 
        Amount = 8, 
        Item = "Xmas2022GiftBox", 
        DescriptionOverride = "Open " .. 8 .. " " .. v38 .. " around the map."
    };
    v6(v21, 17, v22);
    v20.Tasks = v21;
    v20.Rewards = {
        {
            Category = "Honey", 
            Amount = 5000000000
        }, 
        {
            Category = "Eggs", 
            Type = "TicketPlanter", 
            Amount = 1
        }, 
        {
            Category = "Eggs", 
            Type = "JellyBeans", 
            Amount = 50, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Honeysuckle", 
            Amount = 50, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Stinger", 
            Amount = 25, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "HardWax", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Enzymes", 
            Amount = 10, 
            IgnoreCap = true
        }, 
        {
            Category = "Eggs", 
            Type = "Glue", 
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
            Type = "Present", 
            Amount = 1
        }
    };
    v20.Expiration = l_Value_0;
    v19.Quest = v20;
    v19.Start = {
        Say = {
            "Every year, when the snow begins to melt", 
            "My Festive Bees begin to fade... lose their lust for life...", 
            "During Beesmas they're so chipper and magical. And EXTREMELY productive.", 
            "But during the rest of the year, they barely want to leave their hive slots!", 
            "I have to use shock collars under their [Festive Wreaths] to keep them motivated.", 
            "And oooh ho ho how it hurts me so, to resort to such nasty measures.", 
            "But this year, thanks to your hard work, we've managed to extend Beesmas longer than ever!", 
            "My Festive Bees are ecstatic knowing they won't have to endure any shocks until May!", 
            "Let's keep up the jubilation so that they keep constructing your [Cub Buddy Skin].", 
            "It's almost done! Sort of!"
        }
    };
    v19.Ongoing = {
        Say = {
            "Peppermint is super exotic and hard to make!", 
            "It's distilled from the essence of a bunch of rare stuff.", 
            "Like Cogmower gears, and Festive Nymph tears...", 
            "Things that can't be gotten through magic, unfortunately.", 
            "You'll have to earn that peppermint the hard way. Sorrrrry!"
        }
    };
    v19.Finish = {
        Say = {
            "Hoo ho ho ho ho! Now that was NICE!", 
            "Watching you do all that stuff really got my Festive Bees going!", 
            "They've gotten back to work big time.", 
            "I'd say your [Peppermint Robo Cub Skin] went from like, 10% complete, to basically 95%!", 
            "That's a jollily gigantic amount of progress!", 
            "But unfortunately, the last 5% to go is the hardest 5% of all.", 
            "There's probably 80% of the work left in that 5%.", 
            "But at least it's split up between 2 quests", 
            "And that's only, like, 2.5% to go per quest. 2.5% is basically nothing!", 
            "Except when it's 2.5% of 80%, which is, what? 40%? 50?", 
            "...", 
            "I may not be very good at math, but who needs math when you're MAGIC!", 
            "Anyways, just 2 more quests to go!"
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Peppermint Preparation (4/5)", 
            Tasks = {
                {
                    Type = "Collect Goo", 
                    Amount = 500000000
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Pine Tree Forest", 
                    Amount = 150000000
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Clover Field", 
                    Amount = 150000000
                }, 
                {
                    Type = "Use Items", 
                    Item = "Glitter", 
                    Amount = 5
                }, 
                {
                    Type = "Use Items", 
                    Item = "RedDrive", 
                    Amount = 4
                }, 
                {
                    Type = "Use Items", 
                    Item = "LoadedDice", 
                    Amount = 1
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Snowflake", 
                    Amount = 600
                }, 
                {
                    Type = "Collect Items", 
                    Item = "HardWax", 
                    Amount = 30
                }, 
                {
                    Type = "Collect Items", 
                    Item = "CausticWax", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Sprout", 
                    Amount = 1000, 
                    DisplayAsFrom = "Sprouts"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Defense Totem", 
                    Amount = 250, 
                    DisplayAsFrom = "Stick Bug Defense Totems"
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Festive Nymph", 
                    Amount = 100, 
                    DisplayAsFrom = "Festive Nymphs"
                }, 
                {
                    Type = "Defeat Puffshrooms", 
                    Rarity = "Rare", 
                    Zone = "Cactus Field", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Mechsquito", 
                    Amount = 250
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Cogturret", 
                    Amount = 50
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Gingerbread House", 
                    Amount = 4, 
                    DescriptionOverride = "Check Mother Bear's Gingerbread House 4 times."
                }, 
                {
                    Type = "Use Toy", 
                    Toy = "Honeyday Candles", 
                    Amount = 4, 
                    DescriptionOverride = "Admire Riley Bee's Honeyday Candles 4 times."
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 10000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "SwirledWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "CausticWax", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "AtomicTreat", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "MagicBean", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "PurplePotion", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 3
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "The designs for Peppermint Robo Cub came to me in a dream...", 
                "A dream I had after I got Bubble Bee Man to spy on Robo Bear", 
                "Who was in the process of designing the regular [Robo Cub Skin].", 
                "B.B.M. told me all the deets. Then I had a cool dream and the [Peppermint Robo Cub Skin] was born!", 
                "My version is soo much more festive and fun!", 
                "And much MUCH easier to earn, if you can believe it.", 
                "To obtain the regular [Robo Cub Skin], you need to collect 250,000 [Cogs]!", 
                "Who has time for that? Ho ho! Barely anyone.", 
                "And you thought my quests were hard. Well, maybe they still are...", 
                "I admit I've asked a lot of you and your bees this year.", 
                "But you haven't missed a beat, and you've spread copious amounts of cheer!", 
                "The map is sooo beautifully decorated! Everyones happy!", 
                "All thanks to you! Why stop now?"
            }
        }, 
        Ongoing = {
            Say = {
                "Bee Bear has a secret to tell you:", 
                "Party Cogturrets only spawn through Robo Party Cakes rank 5 and up!", 
                "The higher the rank, the more Party Cogturrets will spawn.", 
                "You should for strong beekeepers and work together to spawn those things."
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 Here comes Peppermint \240\159\142\181", 
                "\240\159\142\181 Here comes Peppermint ~ \240\159\142\181", 
                "\240\159\142\181 Right down Peppermint lane \240\159\142\181", 
                "\240\159\142\181 Watch it prance and watch it dance \240\159\142\181", 
                "\240\159\142\181 Like a funky little candy caaane! \240\159\142\181", 
                "\240\159\142\181 [Cogs] are clinking,\nbuttons blinking \240\159\142\181", 
                "\240\159\142\181 All is merry and briiight ~ \240\159\142\181", 
                "\240\159\142\181 So try your best to finish these quests \240\159\142\181", 
                "\240\159\142\181 Cause Peppermint comes toniiighttt! \240\159\142\181", 
                "Ho hoo! That is, if you finish this next quest tonight.", 
                "That's right little one! Just one more quest to go!", 
                "Then you'll get a funky little Peppermint pal to call your own."
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v19 = {
        Quest = {
            DisplayName = "Peppermint Preparation (5/5)", 
            Tasks = {
                {
                    Type = "Collect Pollen", 
                    Amount = 75000000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "Red", 
                    Amount = 1500000000
                }, 
                {
                    Type = "Collect Goo", 
                    Color = "White", 
                    Amount = 1500000000
                }, 
                {
                    Type = "Collect Goo", 
                    Zone = "Mountain Top Field", 
                    Amount = 500000000
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Candy Planter", 
                    Amount = 150, 
                    DisplayAsFrom = "Candy Planters"
                }, 
                {
                    Type = "Collect Items", 
                    Item = "Cog", 
                    Amount = 750
                }, 
                {
                    Type = "Collect Items", 
                    Item = "GingerbreadBear", 
                    Amount = 25
                }, 
                {
                    Type = "Collect Items", 
                    Item = "StarJelly", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "RoboPass", 
                    Amount = 10
                }, 
                {
                    Type = "Collect Items", 
                    Item = "LoadedDice", 
                    Amount = 3
                }, 
                {
                    Type = "Collect Items", 
                    Item = "SuperSmoothie", 
                    Amount = 3
                }, 
                {
                    Type = "Use Items", 
                    Item = "WhiteDrive", 
                    Amount = 5
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RBCEpicUpgradesPurchased", 
                    Amount = 25, 
                    Description = "Purchase 25 Epic Upgrades in Robo Bear's Challenge."
                }, 
                {
                    Type = "Purchase Bee Bear's Catalog Items", 
                    Amount = 16
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Cogmower", 
                    Amount = 250
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Party Mega Mechsquito", 
                    Amount = 25
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "RoboPartiesCompleted", 
                    Amount = 100, 
                    Description = "Help Complete 100 Robo Parties."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "Robo Party Blessing BuffStacks", 
                    Amount = 500, 
                    Description = "Collect 500 Stacks of Robo Party Blessing."
                }, 
                {
                    Type = "Complete Robo Party Rank", 
                    Amount = 20
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 100000000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "FestivePlanter", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "SuperSmoothie", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Glitter", 
                    Amount = 10
                }, 
                {
                    Category = "Eggs", 
                    Type = "Stinger", 
                    Amount = 100
                }, 
                {
                    Category = "Eggs", 
                    Type = "SatisfyingVial", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlackBalloon", 
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Beequip", 
                    Type = "Beesmas Tree Hat", 
                    Amount = 1, 
                    Quality = 0.8
                }, 
                {
                    Category = "Eggs", 
                    Type = "GingerbreadBear", 
                    Amount = 5
                }, 
                {
                    Category = "Eggs", 
                    Type = "Present", 
                    Amount = 1
                }, 
                {
                    Category = "CubBuddy", 
                    Type = "Peppermint Robo", 
                    Amount = 1
                }
            }, 
            Expiration = l_Value_0
        }, 
        Start = {
            Say = {
                "If it were up to me, Beesmas would last forever!", 
                "We're doing 4 months this year, and it's STILL not enough...", 
                "Bees are sooo special, they should be celebrated year round!", 
                "Alas, it can't be... because I have to get back to my workshop.", 
                "Gotta prep next year's [Presents], ho ho ho...", 
                "But before I go, we simply must finish your [Peppermint Robo Cub Buddy]!", 
                "We're so very close!", 
                "We've collected tons of gizmos and gadgets from Party Robots", 
                "And there are only a few more parts left to go!", 
                "So do your best to complete this last quest, take your time.", 
                "But don't take too long, because when that timer runs out, I'll be gone!", 
                "For real this time! Ho hoo! Chop chop!"
            }
        }, 
        Ongoing = {
            Say = {
                "The Robo Party Cakes just keep ranking up!", 
                "It's a Beesmas miracle!!", 
                "Every time they rank up, they spawn higher level enemies!", 
                "And higher level enemies have a higher chance of granting rewards!", 
                "It's a never ending ladder of goodies!"
            }
        }, 
        Finish = {
            Say = {
                "\240\159\142\181 Ro-botic Niiight ~ \240\159\142\181", 
                "\240\159\142\181 The [Drives] and [Cogs] are shiiiiiNing.. \240\159\142\181", 
                "\240\159\142\181 It is the niight, of your cub skin's birthhh!!!!! \240\159\142\181", 
                "That's right! It's done!!", 
                "Progress on your [Peppermint Cub Buddy] is 100% complete!", 
                "And Beesmas is truly saved!", 
                "You delieved those gifts! You purchased those bundles!", 
                "You demolished those Party Bots! You've done it all!!!", 
                "And that means, until next year, I've got no more quests for you...", 
                "I'll be off soon. But don't be sad! Just remember:", 
                "I'll be with you, always", 
                "As long as you keep the spirit of Beesmas alive in your heart!", 
                "So never stop beelieving ~", 
                "And if that's not enough, there are still a few more Gift Boxes to open.", 
                "Maybe check in with a certain man in the sky...", 
                "But for now, goodbye!!", 
                "So long!! Farewellllll! Merrrrry Beeesmas!!!! "
            }
        }
    };
    if v19.Quest then
        v16 = v16 + 1;
        v19.Quest.Name = "BeeBear22_" .. v16;
        v19.Quest.Expiration = l_Value_0;
        v19.Quest.Theme = "Xmas";
    end;
    v14:AddEvent(v19);
    v14:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "Festive Bee and I can move so fast, that it appears like we're still standing here when we're actually not.", 
                "We're just popping in every other millisecond to keep things looking festive!", 
                "Ho ho ho! I'm delivering thousands of gifts as we speak.", 
                "That's the power of Beesmas! As long as you beelieve."
            }
        }
    });
end;