return function(v0) --[[ Line: 2 ]] --[[ Name: init ]]
    v0:AddEvent({
        Type = "Options", 
        StartReqs = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "Beating Beetles on Beesmas"
                }
            }
        }, 
        FinishReqs = {
            {
                Type = "Have Flags", 
                Flags = {
                    "BeelieveInBBM"
                }
            }
        }, 
        Start = {
            Say = {
                "Psst... hey, you.", 
                "Do you believe in me?"
            }
        }, 
        Unready = {
            Say = {
                "Uhh...", 
                "..ummm...."
            }
        }, 
        Options = {
            {
                Text = "Yes", 
                ActionTag = "TellBubbleBeeManYouBelieve", 
                Action = function(v1) --[[ Line: 50 ]] --[[ Name: Action ]]
                    require(game.ServerStorage.PlayerTools).SetFlag(v1, "BeelieveInBBM");
                    print("set the flag");
                end, 
                Response = {
                    Say = {
                        "Thanks... I appreciate it...", 
                        "Hope, uh, hoping you have a..", 
                        "I'm wishing you.. like..", 
                        "You know what I'm trying to say..", 
                        "A Merry Beesmas to you and your bees.", 
                        "Yeah..", 
                        "Ok... Well I guess I'll talk to you later."
                    }
                }
            }, 
            {
                Text = "No", 
                Response = {
                    Say = {
                        "Uh... OK, wow..."
                    }
                }
            }
        }
    });
    v0:AddEvent({
        Quest = {
            Name = "Helping B.B.M.", 
            Requirements = {
                {
                    Type = "Completed Quests", 
                    Quests = {
                        "BEElieve"
                    }
                }
            }, 
            Tasks = {
                {
                    Type = "Deliver Presents", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Mantis", 
                    Amount = 1
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Ladybug", 
                    Amount = 5
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Rhino Beetle", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Sunflower Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Dandelion Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Mushroom Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Blue Flower Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Clover Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Strawberry Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Spider Field", 
                    Amount = 25000
                }, 
                {
                    Type = "Collect Pollen", 
                    Zone = "Bamboo Field", 
                    Amount = 25000
                }
            }, 
            Rewards = {
                {
                    Category = "Accessory", 
                    Type = "B.B.M. Mask", 
                    Amount = 1
                }, 
                {
                    Category = "Accessory", 
                    Type = "BubbleBeeJelly", 
                    Amount = 1
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 100
                }, 
                {
                    Category = "Honey", 
                    Amount = 100000
                }
            }, 
            OnComplete = function(v2) --[[ Line: 138 ]] --[[ Name: OnComplete ]]
                local v3 = require(game.ServerStorage.PlayerTools);
                if require(game.ReplicatedStorage.OsTime)() < 1546300800 then
                    game:GetService("BadgeService"):AwardBadge(v2.userId, 2124445842);
                    v3.Alert(v2, "\240\159\142\132 You earned the Beesmas Overachiever badge! \240\159\142\132", "Festive");
                    return;
                else
                    v3.Alert(v2, "\240\159\142\132 You helped Bubble Bee Man! Good Job! \240\159\142\132", "Festive");
                    return;
                end;
            end, 
            Expiration = 1549000800
        }, 
        Unready = {
            Say = {
                "Uhh...", 
                "..ummm....", 
                "Come back when you've made a present with Bear B-", 
                "Bee Bear..."
            }
        }, 
        Start = {
            Say = {
                "\240\159\142\181 It's the.. most wonderful.. \240\159\142\181", 
                "\240\159\142\181 The.. \240\159\142\181", 
                "\240\159\142\181 With the.. mistletow blowing and.. \240\159\142\181", 
                "\240\159\142\181 It's uh.. ah snowing.. \240\159\142\181", 
                "\240\159\142\181 And happy and cheeeeeeer... \240\159\142\181", 
                "\240\159\142\181 It's the most, the most wonderful time... \240\159\142\181", 
                "No. Not so fast.", 
                "It's not the most wonderful time of the year yet.", 
                "That's right it's me, Bubble Bee Man, the Beesmas man.", 
                "If you complete these... the whole list of these items I'm", 
                "About to give", 
                "To you...", 
                "Then it will actually be the most wonderful time of the year.", 
                "Help me, uh, save Beesmas.", 
                "I'll just write what I need down in your Quest Menu...", 
                "Yeah..."
            }
        }, 
        Ongoing = {
            Say = {
                "Hey... sorry don't really want to talk right now...", 
                "...", 
                "No it's not like - that came out ruder than I meant...", 
                "I'm just sort of doing something, it's not you...", 
                "...", 
                "Well anyways don't you have a quest? Or I gave you a quest, right?"
            }
        }, 
        Finish = {
            Say = {
                "Nice. Ok well now it's the most wonderful time of the year.", 
                "I got you a little something...", 
                "It's a, uh, thing you wear on your head and you'll look like me...", 
                "A mask that's supposed to look like my face.", 
                "If you ever want to put the mask back on, just come talk to me again.", 
                "Soooo... now you oughta play the other Beesmas games...", 
                "Can get some cool prizes in each of them.", 
                "Beesmas 2018. Look up, uh, the First Church of Bubbleism", 
                "Databrawl", 
                "Egg Hunt 2018", 
                "Diceboy", 
                "Lumber Tycoon 2", 
                "Grab The Child", 
                "sno day", 
                "After The Flash", 
                "Steamed Hams", 
                "A bunch of fine games."
            }
        }
    });
    v0:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "If you.. when you, like, believe in me in a spiritual way...", 
                "Well I don't know exactly what happens but..", 
                "Like, it can make you happier around this time of the year.", 
                "So, have yourself a very merry Beesmas...", 
                "That's pretty much it."
            }, 
            ActionTag = "EquipBBMMask", 
            Action = function(v4) --[[ Line: 252 ]] --[[ Name: Action ]]
                local v5 = require(game.ServerStorage.PlayerTools).GetStats(v4);
                if not v5 then
                    return;
                else
                    local v6 = require(game.ReplicatedStorage.ItemPackages);
                    local v7 = {
                        Category = "Accessory", 
                        Type = "B.B.M. Mask"
                    };
                    v6.Equip(v7, v5, v4);
                    return;
                end;
            end
        }
    });
end;