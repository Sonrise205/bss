return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        return v0.Type == "Surprise Party";
    end, 
    Sound = function(_, _) --[[ Line: 10 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v3, _) --[[ Line: 16 ]] --[[ Name: Effect ]]
        if not v3.Bee or not v3.Bee.File then
            return;
        else
            local l_Bee_0 = v3.Bee;
            require(game.ReplicatedStorage.GameEffects).Run({
                Type = "SurpriseParty", 
                Player = l_Bee_0.Owner, 
                Bee = l_Bee_0, 
                Pos = v3.Pos
            });
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 46 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 52 ]] --[[ Name: Visuals ]]
        return Color3.fromRGB(250, 253, 56), script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};