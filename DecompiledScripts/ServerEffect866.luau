return function(v0) --[[ Line: 5 ]]
    local v1 = require(game.ServerStorage.PlayerStatManager).GetStats(v0);
    if not v1 then
        return false;
    else
        require(game.ServerStorage.PlayerTools).AlertAll("\240\159\142\137 " .. v0.Name .. " has tamed a Vicious Bee \240\159\142\137", "Gold");
        local v2 = {
            Category = "Eggs", 
            Type = "ViciousBee", 
            Amount = 1
        };
        require(game.ReplicatedStorage.ItemPackages).Give(v2, v1, v0);
        script.Parent.Platform.OutroSound:Play();
        return;
    end;
end;