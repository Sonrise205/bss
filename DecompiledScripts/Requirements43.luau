local l_Value_0 = script.Parent:WaitForChild("CostType").Value;
local l_Value_1 = script.Parent:WaitForChild("CostCategory").Value;
local l_Value_2 = script.Parent:WaitForChild("CostAmount").Value;
return {
    {
        Type = "Have Items", 
        Items = {
            {
                Category = l_Value_1, 
                Type = l_Value_0, 
                Amount = l_Value_2
            }
        }
    }, 
    {
        Negate = true, 
        Type = "Have Items", 
        Items = {
            {
                Category = "Eggs", 
                Type = "ViciousBee", 
                Amount = 1
            }
        }
    }, 
    {
        Negate = true, 
        Type = "Have Items", 
        Items = {
            {
                Category = "Eggs", 
                Type = "ViciousBeeJelly", 
                Amount = 1
            }
        }
    }
};