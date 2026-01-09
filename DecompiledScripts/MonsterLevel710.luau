return function(v0) --[[ Line: 2 ]]
    local v1 = require(game.ServerStorage.PlayerTools);
    local v2 = v1.ModelToPlayer(v0);
    local v3 = v1.GetStats(v2).Totals.Kills["Commando Chick"] or 0;
    if v3 < 2 then
        return 3;
    else
        local v4 = 3;
        local v5 = 1;
        while v3 > 0 do
            v3 = v3 - v5;
            if v3 >= 0 then
                v4 = v4 + 1;
                v5 = v5 + 0.75;
            else
                break;
            end;
        end;
        return (math.clamp(v4, 1, 25));
    end;
end;