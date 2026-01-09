return {
    New = function(v0, v1) --[[ Line: 5 ]] --[[ Name: New ]]
        local v2 = require(game.ReplicatedStorage.OsTime);
        return {
            Name = "Buddy", 
            Type = v0 or "Basic", 
            Skin = v1 or "Black", 
            BirthTime = v2(), 
            BirthPlaytime = nil, 
            EquippedPlaytime = 0, 
            Age = 0, 
            Lvl = 1, 
            LastGiftTime = nil, 
            GiftTimes = {}
        };
    end
};