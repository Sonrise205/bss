local function v26(v0) --[[ Line: 7 ]] --[[ Name: pushQuests ]]
    local v1 = require(game.ReplicatedStorage.IsServer);
    local v2 = 0;
    local function v18(v3) --[[ Line: 13 ]] --[[ Name: pushQuest ]]
        -- upvalues: v0 (copy), v2 (ref), v1 (copy)
        local l_Quest_0 = v3.Quest;
        if not l_Quest_0 then
            v0:AddEvent(v3);
            return;
        else
            local v5 = v2 + 1;
            v2 = v5;
            l_Quest_0.Name = "DBQuest" .. v5;
            if v1 then
                if v2 % 2 == 0 then
                    local v6 = math.floor(v2 / 2 + 0.5) + 5;
                    local l_Rewards_0 = l_Quest_0.Rewards;
                    local l_l_Rewards_0_0 = l_Rewards_0 --[[ copy: 4 -> 6 ]];
                    local l_v6_0 = v6 --[[ copy: 3 -> 7 ]];
                    l_Quest_0.Rewards = function(v10) --[[ Line: 44 ]]
                        -- upvalues: l_l_Rewards_0_0 (copy), l_v6_0 (copy)
                        if not v10 then
                            return l_l_Rewards_0_0;
                        elseif v10.Beequips.CaseSize < l_v6_0 then
                            return l_l_Rewards_0_0;
                        else
                            local v11 = {
                                l_l_Rewards_0_0[1], 
                                {
                                    Category = "Eggs", 
                                    Type = "TicketPlanter", 
                                    Amount = 1, 
                                    IgnoreCap = true
                                }
                            };
                            for v12 = 3, #l_l_Rewards_0_0 do
                                table.insert(v11, l_l_Rewards_0_0[v12]);
                            end;
                            return v11;
                        end;
                    end;
                end;
                local function v14(v13) --[[ Line: 95 ]]
                    require(game.ServerStorage.PlayerTools).IncrementTotal(v13, "DBQuests", 1, true);
                end;
                if l_Quest_0.OnComplete then
                    local l_v14_0 = v14;
                    local l_OnComplete_0 = l_Quest_0.OnComplete;
                    v14 = function(v17) --[[ Line: 105 ]]
                        -- upvalues: l_v14_0 (copy), l_OnComplete_0 (copy)
                        l_v14_0(v17);
                        l_OnComplete_0(v17);
                    end;
                end;
                l_Quest_0.OnComplete = v14;
            end;
            v0:AddEvent(v3);
            return;
        end;
    end;
    local l_Quests_0 = script.Quests;
    local v20 = {};
    local v21 = 0;
    for _, v23 in ipairs(l_Quests_0:GetChildren()) do
        local v24 = require(v23);
        v20[v23.Name] = v24;
        v21 = v21 + 1;
    end;
    for v25 = 1, 15 do
        v18(v20["DapperQuest" .. v25]());
    end;
end;
return function(v27) --[[ Line: 151 ]] --[[ Name: init ]]
    -- upvalues: v26 (copy)
    v27.DisplayName = "Dapper Bear";
    require(game.ReplicatedStorage.Quests.Beesmas2025Quests).InitDapperBear(v27);
    v27:AddOverrideEvent({
        Type = "Dialogue", 
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "MetDapper"
                }, 
                Negate = true
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "MetDapper"
                }
            }
        }, 
        Start = {
            Say = function() --[[ Line: 171 ]] --[[ Name: Say ]]
                local v28 = require(game.ReplicatedStorage.ClientStatCache):Get();
                if not v28 then
                    return "nil";
                else
                    local v29 = {};
                    local _ = function(v30) --[[ Line: 178 ]] --[[ Name: pushTxt ]]
                        -- upvalues: v29 (copy)
                        if type(v30) == "string" then
                            table.insert(v29, v30);
                            return;
                        else
                            for _, v32 in ipairs(v30) do
                                table.insert(v29, v32);
                            end;
                            return;
                        end;
                    end;
                    local v34 = {
                        "Hi, I like your hat, and your boots too.", 
                        "I guess you could call me snooty, but that's the only reason you got in.", 
                        "Appearances are everything, and our attire is more than skin deep.", 
                        "I take pride in how I present myself and my shop, in my own way.", 
                        "So much pride that you could call me Dapper Bear.", 
                        "I've set up shop here in hopes of meeting creative bears, beekeepers, and bees", 
                        "Who aren't afraid to be a little bold, in a subtle sort of way...", 
                        "Tending towards an aesthetic sense to unlock our, hm, unique potentials.", 
                        "The mission is a little vague, but it should come together in time."
                    };
                    if type(v34) == "string" then
                        table.insert(v29, v34);
                    else
                        for _, v36 in ipairs(v34) do
                            table.insert(v29, v36);
                        end;
                    end;
                    if not v28.Beequips or v28.Beequips.CaseSize <= 0 then
                        v34 = {
                            "For now, take this:", 
                            "A [Beequip Case]. With this, you can equip Beequips to your bees.", 
                            "Beequips are accessories your bees can wear to improve their stats, and even teach them new abilities.", 
                            "Every bee no matter how small or unassuming has the potential to stand out with the right Beequip.", 
                            "But I'll teach you all about that later."
                        };
                        if type(v34) == "string" then
                            table.insert(v29, v34);
                        else
                            for _, v38 in ipairs(v34) do
                                table.insert(v29, v38);
                            end;
                        end;
                    else
                        v34 = {
                            "I see you've already got a [Beequip Case]. Aren't you lucky!", 
                            "Well then you'll definitely be ready for my quests.", 
                            "I believe that every bee no matter how small or unassuming has the potential to stand out with the right Beequip.", 
                            "But I'll explain more later."
                        };
                        if type(v34) == "string" then
                            table.insert(v29, v34);
                        else
                            for _, v40 in ipairs(v34) do
                                table.insert(v29, v40);
                            end;
                        end;
                    end;
                    v34 = {
                        "For now, I need to finish setting things up.", 
                        "Feel free to take a look at my Planters, I'll teach you more about those later as well.", 
                        "Just know that the gist is, they're as helpful as they are neat looking.", 
                        "Sort of like me, and I'm guessing sort of like you.", 
                        "Place Planters on flower fields and they'll automatically grow over playtime.", 
                        "If you leave the game, the Planter will pause growing, but it will stay on the field and still be there when you return.", 
                        "As Planters grow, they store Pollen, prizes like Treats and crafting materials like Waxes,", 
                        "And of course, Nectar. Nectar is a special substance that grants temporary boosts to the honeymaking of your hive.", 
                        "By standing on a field with a Planter, your bees can visit it to sip Nectar.", 
                        "When they do, they gather a little bit of Nectar and help speed up the growth of the Planter.", 
                        "Placing Planters on different fields is essential to gathering materials and Nectar.", 
                        "But I'll have many quests to help explain it more in depth.", 
                        "For now, I'll also give you some [Ticket Planters] for you to test this out.", 
                        "Some Planters, like those [Ticket Planters] can only be harvested once", 
                        "But all the Planters for sale in my shop can be reused endlessly.", 
                        "Now if you'll excuse me, I've got to keep prepping.", 
                        "Check in with you soon."
                    };
                    if type(v34) == "string" then
                        table.insert(v29, v34);
                        return v29;
                    else
                        for _, v42 in ipairs(v34) do
                            table.insert(v29, v42);
                        end;
                        return v29;
                    end;
                end;
            end, 
            Requirements = {
                {
                    Type = "Have Flags", 
                    Flags = {
                        "MetDapper"
                    }, 
                    Negate = true
                }
            }, 
            ActionTag = "MeetDapper", 
            Action = function(v43) --[[ Line: 259 ]] --[[ Name: Action ]]
                local v44 = require(game.ServerStorage.PlayerTools);
                local v45 = v44.GetStats(v43);
                if not v45 then
                    return;
                else
                    local v46 = require(game.ReplicatedStorage.StatTools);
                    if v46.HasFlag(v45, "MetDapper") then
                        return;
                    else
                        v46.SetFlag(v45, "MetDapper");
                        local v47 = {};
                        if not v45.Beequips or v45.Beequips.CaseSize <= 0 then
                            table.insert(v47, {
                                Category = "Eggs", 
                                Type = "BeequipCase", 
                                Amount = 1
                            });
                        end;
                        table.insert(v47, {
                            Category = "Eggs", 
                            Type = "TicketPlanter", 
                            Amount = 3, 
                            IgnoreCap = true
                        });
                        v44.GiveItems(v43, v47);
                        v44.CacheReset(v43, v45);
                        return;
                    end;
                end;
            end
        }
    });
    v27:AddOverrideEvent({
        StartReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "MetDapper"
                }
            }, 
            {
                Type = "Completed Quests", 
                Quests = {
                    "GetWhiteDrive"
                }
            }
        }, 
        Quest = {
            Name = "GetBlueDrive", 
            DisplayName = "Barter For The Blue Drive", 
            Tasks = {
                {
                    Type = "Have Total", 
                    Tag = {
                        "Pollen", 
                        "Colors", 
                        "Blue"
                    }, 
                    Amount = 500000000, 
                    Description = "Reach 500,000,000 Total Blue Pollen Collected."
                }, 
                {
                    Type = "Have Total", 
                    Tag = {
                        "Pollen", 
                        "ByTag", 
                        "Planter"
                    }, 
                    Temporary = true, 
                    Amount = 25000000, 
                    Description = "Collect 25,000,000 Pollen with Planters."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "DBPurchases", 
                    Amount = 5, 
                    Description = "Purchase 5 Beequips from Dapper Bear's Shop."
                }, 
                {
                    Type = "Have Total", 
                    Temporary = true, 
                    Tag = "DamageToPuffshrooms", 
                    Amount = 5000000, 
                    Description = "Deal 5,000,000 Damage to Puffshrooms."
                }, 
                {
                    Type = "Deal Damage To A Single Puffshroom", 
                    Amount = 1000000
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 50000000
                }, 
                {
                    Category = "Eggs", 
                    Type = "TicketPlanter", 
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
                    Type = "ComfortingVial", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "BlueDrive", 
                    Amount = 1, 
                    IgnoreCap = true
                }
            }
        }, 
        Start = {
            Say = {
                "Hey there. What's that?", 
                "Oh, a [White Drive]? What a coincidence. I've got a [Blue Drive] just like it.", 
                "Picked it up at an electronics shop in Akihabara a few years back.", 
                "I suppose I could give it to you... if you're willing to give a little back.", 
                "I'm a business man after all, and that [Blue Drive] wasn't cheap.", 
                "So why not partake in some of my Beequips?", 
                "And while you're at it, help me harvest some Puffshrooms.", 
                "That is, only if you reallly want this [Blue Drive].", 
                "Cause I'll be honest, from the rumors I've heard...", 
                "I'm not so sure you're ready for it any how."
            }
        }, 
        Ongoing = nil, 
        Finish = {
            Say = {
                "Well if it isn't my most loyal customer. Heh.", 
                "As a token of appreciation for your recent purchases...", 
                "The [Blue Drive] is all yours!", 
                "When I bought this thing, the shopkeep tried to tell me something.", 
                "My Japanese isn't great, but I think it was, hm, a warning or something.", 
                "Basically, the Robot Bear is only for the most advanced beekeepers.", 
                "So even if you manage to repair it, you might not get much out of it. At least not for a while.", 
                "But it can't hurt to try, right?"
            }
        }
    });
    v26(v27);
    v27:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "I'm still setting up shop, but I'll have a lot more I want to talk with you about soon.", 
                "For now, getting yourself aquainted with Beequips and Planters ought to be helpful.", 
                "Here are a few pointers that ought to get you started:", 
                "\226\128\162 Each Planter type is likely to give you a special reward the first time you harvest it, every once in a while", 
                "\226\128\162 If you use [Glitter] on a field with a Planter, the Planter will grow 25% faster until you harvest it", 
                "This lasts even after the field boost wears off.", 
                "\226\128\162 Different types of Planters may give different rewards based on the Field you place them on.", 
                "Feel free to browse my selection of Planters.", 
                "I'll check in with you soon."
            }
        }
    });
end;