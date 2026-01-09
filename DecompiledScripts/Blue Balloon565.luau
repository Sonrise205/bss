return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        return v0.Type == "Blue Balloon";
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
                Type = "SpawnBlueBalloon", 
                Player = l_Bee_0.Owner, 
                Bee = l_Bee_0, 
                Pos = v2.Pos
            });
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 41 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 47 ]] --[[ Name: Visuals ]]
        return Color3.fromRGB(250, 253, 56), script.Icon.Texture, Color3.fromRGB(35, 75, 255);
    end
};