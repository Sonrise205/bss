local l_Value_0 = script.Parent.DecoCount.Value;
return {
    {
        Type = "Have Items", 
        Items = {
            {
                Category = "Eggs", 
                Type = "Xmas2025Tracker", 
                Amount = l_Value_0
            }
        }, 
        Amount = l_Value_0, 
        DescriptionOverride = "Help " .. l_Value_0 .. " Characters Decorate for Beesmas.\n"
    }, 
    {
        Type = "Use Toy", 
        Toy = script.Parent.Name, 
        Amount = 1, 
        Negate = true
    }
};