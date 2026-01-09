return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return v0.Type == "Pollen Haze";
    end, 
    Sound = function(_) --[[ Line: 10 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, _) --[[ Line: 16 ]] --[[ Name: Effect ]]
        if not v2.Bee or not v2.Bee.File then
            return;
        else
            local l_Bee_0 = v2.Bee;
            require(game.ReplicatedStorage.GameEffects).Run({
                Type = "PollenHaze", 
                Bee = l_Bee_0, 
                Pos = v2.Pos
            });
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 29 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 35 ]] --[[ Name: Visuals ]]
        return script.Icon.Color3, script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};