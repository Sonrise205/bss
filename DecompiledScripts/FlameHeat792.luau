return {
    Base = function(_) --[[ Line: 14 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(_, _) --[[ Line: 16 ]] --[[ Name: Description ]]
        return nil;
    end, 
    Effect = function(_, _, v5, v6, v7) --[[ Line: 22 ]] --[[ Name: Effect ]]
        if not v6.Transient then
            v6.Transient = {};
        end;
        if math.abs(v7 - (v6.Transient.FlameHeat or 0)) < 0.2 then
            return;
        else
            v6.Transient.FlameHeat = v7;
            if v5 then
                local v8 = require(game.ServerStorage.PlayerTools).GetBeesOfType(v5, "Spicy");
                if not v8 or #v8 <= 0 then
                    return;
                else
                    local v9 = 0.25 + 24.75 * v7 * v7 * v7;
                    require(game.ReplicatedStorage.Events).ServerCallToAll("BeeFlameHeatParticles", v5.UserId, v9);
                end;
            end;
            return;
        end;
    end
};