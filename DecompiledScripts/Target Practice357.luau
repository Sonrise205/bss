return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return v0.Type == "Target Practice";
    end, 
    Sound = function(_) --[[ Line: 9 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, v3) --[[ Line: 15 ]] --[[ Name: Effect ]]
        if not v2.Bee or not v2.Bee.File then
            return;
        else
            local l_Bee_0 = v2.Bee;
            require(game.ReplicatedStorage.GameEffects).Run({
                Type = "TargetPracticeBeeAbility", 
                Bee = l_Bee_0, 
                Pos = v2.Pos, 
                Player = v3.Player, 
                DupedAbility = v2.DupedAbility
            });
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 28 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 34 ]] --[[ Name: Visuals ]]
        return Color3.fromRGB(123, 61, 159), script.Icon.Texture, Color3.fromRGB(255, 255, 255);
    end
};