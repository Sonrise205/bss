local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
local l_Capacity_0 = require(game.ReplicatedStorage.EggTypes).Get("AntPass").Capacity;
return {
    {
        Type = "Have Items", 
        Items = {
            {
                Category = "Eggs", 
                Type = "Ticket", 
                Amount = l_Value_0
            }
        }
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