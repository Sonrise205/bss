local l_Capacity_0 = require(game.ReplicatedStorage.EggTypes).Get("AntPass").Capacity;
return {
    {
        Type = "Have Bees", 
        Amount = 20
    }, 
    {
        Type = "Have Items", 
        Items = {
            {
                Category = "Eggs", 
                Type = "AntPass", 
                Amount = l_Capacity_0
            }
        }, 
        Negate = true
    }
};