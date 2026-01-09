return function(v0) --[[ Line: 4 ]]
    local v1 = require(game.ReplicatedStorage.XmasTreeTools);
    local v2 = require(game.ServerStorage.PlayerTools);
    local v3 = v2.GetStats(v0);
    v1.GiveStatsOrnament(v3, "Snowman");
    v1.GiveStatsOrnament(v3, "Honey Jar");
    v1.GiveStatsOrnament(v3, "Boxing Glove");
    v2.CacheReset(v0);
end;