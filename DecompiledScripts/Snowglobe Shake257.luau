return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return v0.Type == "Snowglobe Shake";
    end, 
    Sound = function(_) --[[ Line: 11 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, v3) --[[ Line: 22 ]] --[[ Name: Effect ]]
        if not v2.Bee or not v2.Bee.File then
            return;
        else
            local l_Player_0 = v3.Player;
            require(game.ReplicatedStorage.GameEffects).Run({
                Type = "SnowflakeBreeze", 
                Player = l_Player_0, 
                Snowglobe = true, 
                Amount = 2, 
                Pos = v2.Pos
            });
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 43 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 49 ]] --[[ Name: Visuals ]]
        local v7 = require(game.ReplicatedStorage.Beequips.BeequipTypes).Get("Snowglobe");
        return Color3.fromRGB(248, 249, 249), v7.Icon, Color3.fromRGB(255, 255, 255), false;
    end
};