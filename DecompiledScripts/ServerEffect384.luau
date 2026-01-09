return function(v0) --[[ Line: 6 ]]
    local v1 = {
        {
            Type = "Sunflower Field", 
            Amount = 3
        }, 
        {
            Type = "Dandelion Field", 
            Amount = 3
        }, 
        {
            Type = "Clover Field", 
            Amount = 2
        }, 
        {
            Type = "Spider Field", 
            Amount = 2
        }, 
        {
            Type = "Pineapple Patch", 
            Amount = 2
        }, 
        {
            Type = "Pumpkin Patch", 
            Amount = 2
        }, 
        {
            Type = "Cactus Field", 
            Amount = 1
        }
    };
    require(game.ServerStorage.ToyUtils.FieldBoosterUtil).Run(script.Parent, v1, v0);
end;