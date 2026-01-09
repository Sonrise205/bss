return function() --[[ Line: 3 ]]
    local v0 = require(game.ReplicatedStorage.OsTime)() - 18000;
    local v1 = math.floor(v0 / 86400);
    return v1, 86400 - (v0 - v1 * 86400);
end;