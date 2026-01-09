return function(v0) --[[ Line: 2 ]] --[[ Name: init ]]
    local l_Value_0 = game.ReplicatedStorage.EggHunt2020Deadline.Value;
    v0.DisplayName = "Sun Bear";
    v0.Expiration = l_Value_0;
    v0:AddEvent({
        Quest = {
            Name = "Egg Hunt: Chick Invasion", 
            Tasks = {
                {
                    Type = "Have Total", 
                    Tag = "ChickQuests", 
                    Amount = 3, 
                    Description = "Help 3 Bears capture Chicks.", 
                    UnitName = "Chicks"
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
                    Amount = 5, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "StarJelly", 
                    Amount = 1, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "Treat", 
                    Amount = 25, 
                    IgnoreCap = true
                }, 
                {
                    Category = "Eggs", 
                    Type = "MarshmallowBee", 
                    Amount = 1, 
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
                    Type = "Micro-Converter", 
                    Amount = 3, 
                    IgnoreCap = true
                }
            }, 
            Theme = "EggHunt", 
            GiveOnStart = {
                {
                    Category = "Honey", 
                    Amount = 2500, 
                    Alert = true, 
                    Logged = true, 
                    VisibleSource = "Sun Bear"
                }
            }, 
            Expiration = l_Value_0, 
            OnComplete = function(v2) --[[ Line: 42 ]] --[[ Name: OnComplete ]]
                require(game.ServerStorage.PlayerTools).Alert(v2, "\240\159\165\154 You captured the Chicks \240\159\144\163! \240\159\165\154", "TaDah");
            end
        }, 
        Start = {
            Say = {
                "(Sigh) That's right, it's me. Sun Bear.", 
                "Stopped by in my RV to check out this years Egg Hunt. Thought it'd be quaint.", 
                "Told the bears here if they'd invite me, I'd provide some exotic eggs for the occasion.", 
                "Well, I did just that. Rounded up eggs from all over the country and hid them around the map.", 
                "Only problem now is... they've hatched!", 
                "Now invasive Chicks \240\159\144\163 are roaming all over, and I'm getting a lot of heat from the locals.", 
                "Look - they never told me the eggs couldn't be live chicken eggs! What did they expect?", 
                "Anyways, the other bears won't let me leave until I clean up this mess... I need to capture these Chicks \240\159\144\163.", 
                "But there's no way I can do it alone. Lucky for you, I've got something special if you'll help out:", 
                "A [Star Jelly]! These babies always transform a bee into a Gifted Bee!", 
                "What do you say? Help me and the bears capture the Chicks \240\159\144\163 and it's yours.", 
                "As you can see, I've caught some of them already. Don't worry, these ones are well behaved.", 
                "But I'm not sure where the other Chicks \240\159\144\163 ran off too...", 
                "If you talk to the other bears, they'll probably have leads.", 
                "Help 3 other bears capture Chicks \240\159\144\163, then report back for your [Star Jelly]!", 
                "Here, I'll even pay you some honey up front to get you motivated."
            }
        }, 
        Ongoing = {
            Say = {
                "I didn't see where the rest of the Chicks \240\159\144\163 went. My sunglasses are a little foggy...", 
                "Try talking to the other bears, I think they'll know where to look.", 
                "Black Bear, Mother Bear, and Brown Bear all look like they could use help.", 
                "Give them a hand and then report back to me."
            }
        }, 
        Finish = {
            Say = {
                "You already helped 3 bears catch Chicks \240\159\144\163? Right on!", 
                "You've earned yourself one of these bad boys:", 
                "A [Star Jelly]! [Star Jellies] always transform a bee into a Gifted bee, with boosted stats!", 
                "Anyways, I don't think your lazy mayor Onett's ever going to add the rest of the Chick \240\159\144\163 quests.", 
                "But if you want some more Chick  \240\159\144\163 challenges, why not continue capturing Commando Chick?", 
                "At 50 captures, it'll give you a [Mythic Egg], and at 100 it'll give you a [Star Treat].", 
                "It won't be easy though, that thing gets tougher every time."
            }
        }
    });
    v0:AddEvent({
        Type = "Repeat Dialogue", 
        Ongoing = {
            Say = {
                "I've got a feeling we haven't caught all of the Chicks \240\159\144\163 just yet...", 
                "But Onett hasn't added the other quests...", 
                "Doesn't look like he's planning to either.", 
                "Hey, don't blame me - I tried to help!", 
                "Guess there's nothing we can do then, the Chicks \240\159\144\163 win.", 
                "So I'll just hang out over here a while and enjoy the view before I go."
            }
        }
    });
end;