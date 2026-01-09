return function(v0) --[[ Line: 2 ]] --[[ Name: init ]]
    v0.DisplayName = "Bubble Bee Man";
    v0:AddEvent({
        Quest = {
            Name = "B.B.M. Mission", 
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
                            Type = "Xmas2021Tracker", 
                            Amount = 13
                        }
                    }
                }, 
                {
                    Type = "Before Deadline", 
                    Deadline = 0
                }
            }, 
            Tasks = {
                {
                    Type = "Deliver Presents", 
                    Amount = 10
                }, 
                {
                    Type = "Complete Quests", 
                    Pool = "Riley Bee", 
                    Amount = 5
                }, 
                {
                    Type = "Complete Quests", 
                    Pool = "Bucko Bee", 
                    Amount = 5
                }, 
                {
                    Type = "Collect Tokens", 
                    Tag = "Stick Bug", 
                    Amount = 250, 
                    DisplayAsFrom = "Stick Bug"
                }, 
                {
                    Type = "Defeat Monsters", 
                    MonsterType = "Stump Snail", 
                    Amount = 1
                }
            }, 
            Rewards = {
                {
                    Category = "Honey", 
                    Amount = 14
                }
            }, 
            OnComplete = function(v1) --[[ Line: 61 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerTools).Alert(v1, "\240\159\142\132 Nice! You saved Beesmas! \240\159\142\132", "Festive");
            end, 
            Expiration = 1549000800
        }, 
        Unready = {
            Say = {
                "Uhh...", 
                "..ummm...."
            }
        }, 
        Start = {
            Say = {
                "Hey... hey you...", 
                "Yeah you, hey, it's me again.", 
                "It's me, Bubble Bee Man, here again in your darkest hour.", 
                "In your darkest hour it's me, Bubble Bee Man.", 
                "I'm here to give you your... the last Beesmas Quest...", 
                "The ultimate Beesmas Quest...", 
                "In Bee Swarm Simulator at least, maybe not the other games.", 
                "Anyways, finish this one, and you'll get something nice..", 
                "It's a surprise.. a big surprise. That was a hint..", 
                "Well, uh. It's in your quest menu. Goodluck?"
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
                "Nice. You did it, nice. That was sorta hard...", 
                "Well... uhh...", 
                "Ok I guess this is it.", 
                "Merry Beesmas thanks for believing in me.", 
                "Gonna put this really big mask on you now...", 
                "Come talk to me again whenever you want to put it back on.", 
                "It's not, like, super powerful...", 
                "But it's the novelty of it, right.", 
                "It shows that you did the hardest Beesmas stuff in 2018.", 
                "Yeah I know you get it but whatever take a bunch of other stuff as well."
            }
        }
    });
    v0:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "It's dark in this... cave? Tent?", 
                "Like, what even is this place.", 
                "Big... bear gate pit... Onett's large floating disk hut...", 
                "I've been watching him, like, all Beesmas...", 
                "He doesn't do anything in here...", 
                "Anyways, Merry Beesmas.", 
                "You should check out those other Beesmas games."
            }, 
            ActionTag = "EquipMondoBBMMask", 
            Action = function(v2) --[[ Line: 153 ]] --[[ Name: Action ]]
                local v3 = require(game.ServerStorage.PlayerTools);
                local v4 = v3.GetStats(v2);
                if not v4 then
                    return;
                else
                    local v5 = require(game.ReplicatedStorage.ItemPackages);
                    local v6 = {
                        Category = "Accessory", 
                        Type = "Mondo B.B.M. Mask"
                    };
                    v5.Equip(v6, v4, v2);
                    local v7 = require(game.ReplicatedStorage.StatTools);
                    if not v7.HasFlag(v4, "BBMGaveBells2") then
                        v7.SetFlag(v4, "BBMGaveBells2");
                        v3.Alert(v2, "Bubble Bee Man: \"Wait... take these. Some secret bells I had behind me.\"");
                        local v8 = {
                            Category = "Eggs", 
                            Type = "NightBell", 
                            Amount = 3
                        };
                        v5.Give(v8, v4, v2);
                    end;
                    return;
                end;
            end
        }
    });
end;