return function(v0) --[[ Line: 3 ]]
    spawn(function() --[[ Line: 5 ]]
        -- upvalues: v0 (copy)
        wait(0.5);
        local v1 = require(game.ServerStorage.PlayerTools);
        if not v1.GetStats(v0) then
            return;
        else
            local v2 = {
                Fire = 12, 
                Demon = 4, 
                Spicy = 1
            };
            local v3 = require(game.ServerStorage.GameEffectsServer);
            local v4 = require(game.ReplicatedStorage.RandomPools:Clone());
            for v5 = 1, 3 do
                local l_WorldPosition_0 = script.Parent.Platform:FindFirstChild("SpawnPos" .. v5).WorldPosition;
                local v7 = v4.SelectFromMap(v2);
                v3.Run({
                    Type = "SummonBee", 
                    Player = v0, 
                    Pos = l_WorldPosition_0, 
                    BeeType = v7, 
                    BeeLvl = 10, 
                    Lifespan = 1800
                });
                v1.Alert(v0, "Summoned " .. v7 .. " Bee (Lvl 10)");
                wait(0.5);
                if not v1.IsActive(v0) then
                    return;
                end;
            end;
            wait(0.25);
            if not v1.IsActive(v0) then
                return;
            else
                local v8 = {
                    Caustic = 0.05, 
                    Swirled = 0.1, 
                    Hard = 1, 
                    Soft = 5
                };
                local _ = require(game.ReplicatedStorage.RandomPools);
                local v10 = v4.SelectFromMap(v8);
                local v11 = {
                    Category = "Eggs", 
                    Type = v10 .. "Wax", 
                    Amount = 3, 
                    IgnoreCap = true
                };
                require(game.ReplicatedStorage.Collectibles).Make({
                    Pos = script.Parent.Platform.WaxPosition.WorldPosition, 
                    Item = v11, 
                    Targets = {
                        v0
                    }, 
                    Dur = 120, 
                    Tags = {
                        "Honeyday Candles"
                    }
                });
                return;
            end;
        end;
    end);
end;