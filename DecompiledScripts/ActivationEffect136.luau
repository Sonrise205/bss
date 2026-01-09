return function(v0) --[[ Line: 1 ]]
    local v1 = require(game.ServerStorage.PlayerTools);
    local l_Parent_0 = script.Parent;
    local l_Value_0 = l_Parent_0.BuffType.Value;
    v1.GiveItem(v0, {
        Category = "Buff", 
        Type = l_Value_0, 
        Amount = 1, 
        Alert = true, 
        OpenMenu = true
    });
    v1.AlertAll(v0.Name .. " drank Bloxy Cola!");
    task.spawn(function() --[[ Line: 7 ]]
        -- upvalues: l_Parent_0 (copy)
        wait(0.1);
        l_Parent_0.Button.OpenSound:Play();
        wait(0.3);
        l_Parent_0.Button.DrinkSound:Play();
    end);
end;