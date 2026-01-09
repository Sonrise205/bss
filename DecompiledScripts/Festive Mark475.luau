return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        return v0.Type == "Festive Mark";
    end, 
    Sound = function(_) --[[ Line: 12 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, v3) --[[ Line: 23 ]] --[[ Name: Effect ]]
        local l_Bee_0 = v2.Bee;
        local l_Player_0 = v3.Player;
        require(game.ServerStorage.GameEffectsServer).Run({
            Type = "FestiveMark", 
            Bee = l_Bee_0, 
            Pos = v2.Pos, 
            Player = l_Player_0
        });
    end, 
    Description = function(_) --[[ Line: 41 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 47 ]] --[[ Name: Visuals ]]
        local v8 = require(game.ReplicatedStorage.Beequips.BeequipTypes).Get("Festive Wreath");
        return Color3.fromRGB(232, 68, 71), v8.Icon, Color3.fromRGB(255, 255, 255), false;
    end
};