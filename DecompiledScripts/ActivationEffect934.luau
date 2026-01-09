return function(v0) --[[ Line: 1 ]]
    local v1 = require(game.ServerStorage.PlayerTools);
    v1.GiveItem(v0, {
        Category = "Eggs", 
        Type = "ClassicRocketLauncher", 
        Amount = 1, 
        Alert = true, 
        OpenMenu = true
    });
    v1.AlertAll(v0.Name .. " bought the Rocket Launcher!");
end;