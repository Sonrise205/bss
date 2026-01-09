return function(v0) --[[ Line: 6 ]]
    local v1 = {
        {
            Type = "Mushroom Field", 
            Amount = 3
        }, 
        {
            Type = "Strawberry Field", 
            Amount = 1
        }, 
        {
            Type = "Rose Field", 
            Amount = 1
        }
    };
    if require(game.ServerStorage.PlayerTools).CountBees(v0) >= 35 then
        table.insert(v1, {
            Type = "Pepper Patch", 
            Amount = 1
        });
    end;
    require(game.ServerStorage.ToyUtils.FieldBoosterUtil).Run(script.Parent, v1, v0);
end;