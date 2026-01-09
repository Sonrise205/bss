return function(v0) --[[ Line: 3 ]]
    local v1 = {
        {
            Type = "Blue Flower Field", 
            Amount = 3
        }, 
        {
            Type = "Bamboo Field", 
            Amount = 1
        }, 
        {
            Type = "Pine Tree Forest", 
            Amount = 1
        }
    };
    if require(game.ServerStorage.PlayerTools).CheckReqs(v0, {
        Type = "Spawner Cooldown", 
        Spawner = "StumpSnail"
    }) then
        table.insert(v1, {
            Type = "Stump Field", 
            Amount = 1
        });
    end;
    require(game.ServerStorage.ToyUtils.FieldBoosterUtil).Run(script.Parent, v1, v0);
end;