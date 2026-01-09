return function() --[[ Line: 3 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.LocalNectarCondenser);
    local v1, v2 = require(game.ReplicatedStorage.ClientStatTools).CheckCooldown("NectarCondenser", v0.USE_COOLDOWN);
    if not v1 then
        local v3 = require(game.ReplicatedStorage.OsTime)() - v2;
        local v4 = v0.USE_COOLDOWN - v3;
        return "Inspect the Nectar Condenser (" .. require(game.ReplicatedStorage.TimeString)((math.ceil(v4))) .. ")", "Red", true, true;
    else
        return "Inspect the Nectar Condenser", "Blue", false;
    end;
end;