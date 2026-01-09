local l_Value_0 = script.Parent:WaitForChild("CostCategory").Value;
local l_Value_1 = script.Parent:WaitForChild("CostAmount").Value;
local l_Value_2 = script.Parent:WaitForChild("GiftedReq").Value;
return {
    {
        Type = "Have Items", 
        Items = {
            {
                Category = l_Value_0, 
                Amount = l_Value_1
            }
        }
    }, 
    {
        Type = "Discover Gifted Types", 
        Amount = l_Value_2
    }
};