return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return v0.Type == "Mark Surge";
    end, 
    Sound = function(_) --[[ Line: 10 ]] --[[ Name: Sound ]]
        return script.SurgeSound:Clone();
    end, 
    Effect = function(v2, v3) --[[ Line: 16 ]] --[[ Name: Effect ]]
        if not v2.Bee or not v2.Bee.File then
            return;
        else
            local l_Bee_0 = v2.Bee;
            local _ = v3.Player;
            local _ = require(game.ServerStorage.GameEffectsServer);
            require(game.ReplicatedStorage.GameEffects).Run({
                Type = "MarkSurge", 
                Bee = l_Bee_0, 
                Player = v3.Player, 
                DupedAbility = v2.DupedAbility
            });
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 39 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 45 ]] --[[ Name: Visuals ]]
        return Color3.fromRGB(145, 149, 159), script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};