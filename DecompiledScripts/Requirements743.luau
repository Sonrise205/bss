local l_Capacity_0 = require(game.ReplicatedStorage.EggTypes).Get("AntPass").Capacity;
return {
    {
        Type = "Have Bees", 
        Amount = 30
    }, 
    {
        Type = "Have Items", 
        Items = {
            {
                Category = "Eggs", 
                Type = "RoboPass", 
                Amount = l_Capacity_0
            }
        }, 
        Negate = true
    }
};