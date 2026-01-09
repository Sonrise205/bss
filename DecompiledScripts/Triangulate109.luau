return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return v0.Type == "Triangulate";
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
                Type = "Triangulate", 
                Bee = l_Bee_0, 
                Pos = v2.Pos, 
                DupedAbility = v2.DupedAbility
            });
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 33 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 39 ]] --[[ Name: Visuals ]]
        return Color3.fromRGB(183, 188, 200), script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};