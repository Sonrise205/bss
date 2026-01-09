return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return v0.Type == "Summon Frog";
    end, 
    Sound = function(_) --[[ Line: 10 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, _) --[[ Line: 16 ]] --[[ Name: Effect ]]
        if not v2.Bee or not v2.Bee.File then
            return;
        else
            local l_Bee_0 = v2.Bee;
            local l_Lvl_0 = l_Bee_0.File.Lvl;
            require(game.ReplicatedStorage.GameEffects).Run({
                Type = "Inferno", 
                Player = l_Bee_0.Owner, 
                Lvl = l_Lvl_0, 
                Pos = v2.Pos, 
                BeeFile = l_Bee_0.File, 
                DupedAbility = v2.DupedAbility
            });
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 35 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 41 ]] --[[ Name: Visuals ]]
        return Color3.fromRGB(183, 42, 24), script.Icon.Texture, script.Icon.Color3;
    end
};