return function(v0) --[[ Line: 3 ]]
    local v1 = require(game.ServerStorage.PlayerTools);
    local v2 = v1.CheckStatReqs(v0, {
        {
            Type = "Completed Quests", 
            Quests = {
                "HoneyBeeXmas25"
            }
        }
    });
    local v3 = require(game.ServerStorage.GameEffectsServer);
    local v4 = 1;
    if v2 then
        v4 = 2;
        local l_Position_0 = game.Workspace.Toys["Honey Bee Wreath"].CameraTarget.Position;
        local _ = v3.Run({
            Type = "SummonBee", 
            Player = v0, 
            Pos = l_Position_0, 
            BeeType = "Honey", 
            BeeLvl = 20, 
            Lifespan = 1800
        });
        v1.Alert(v0, "Summoned Honey Bee (Lvl 20)");
    end;
    task.spawn(function() --[[ Line: 30 ]]
        -- upvalues: v1 (copy), v0 (copy), v4 (ref)
        wait(1.8);
        local v7 = v1.GetStats(v0);
        if not v7 then
            return;
        else
            local v8 = script.Parent.Platform.Position + Vector3.new(0, 4, 0, 0);
            require(game.ServerStorage.PollenTools).ConvertToHoneyTokens(v0, v7.Pollen, 8, v8, 0.03333333333333333, "Honey Wreath", nil, nil, 100, 60, v4);
            return;
        end;
    end);
end;