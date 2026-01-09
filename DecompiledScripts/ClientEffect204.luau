return function(_) --[[ Line: 3 ]] --[[ Name: effect ]]
    local v1 = require(game.ReplicatedStorage.LocalNectarCondenser);
    local v2, _ = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("NectarCondenser", v1.USE_COOLDOWN);
    if not v2 then
        return;
    else
        spawn(function() --[[ Line: 12 ]]
            require(game.ReplicatedStorage.LocalNectarCondenser).ToggleGui();
        end);
        return;
    end;
end;