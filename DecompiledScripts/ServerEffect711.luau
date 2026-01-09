return function(v0) --[[ Line: 2 ]]
    local v1 = require(game.ServerStorage.PlayerStatManager).GetStats(v0);
    if not v1 then
        return false;
    else
        local v2 = {
            Category = "Eggs", 
            Type = "RoboPass", 
            Amount = 1
        };
        require(game.ReplicatedStorage.ItemPackages).Give(v2, v1, v0);
        script.Parent.DispenserModel.Screen.Sound:Play();
        return;
    end;
end;