local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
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
        Type = "Have Pollen"
    }
};