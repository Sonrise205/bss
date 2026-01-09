return {
    Validate = function(v0) --[[ Line: 8 ]] --[[ Name: Validate ]]
        return v0.Type == "Summon Frog";
    end, 
    Sound = function(_) --[[ Line: 13 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, _) --[[ Line: 19 ]] --[[ Name: Effect ]]
        if not v2.Bee or not v2.Bee.File then
            return;
        else
            local l_Bee_0 = v2.Bee;
            local v5 = 20 + 2 * (l_Bee_0.File.Lvl - 1);
            require(game.ReplicatedStorage.GameEffects).Run({
                Type = "SpawnFrog", 
                Owner = l_Bee_0.Owner, 
                Bee = l_Bee_0, 
                Lifespan = v5, 
                Pos = v2.Pos, 
                Duped = v2.DupedAbility
            });
            spawn(function() --[[ Line: 41 ]]
                -- upvalues: v2 (copy)
                wait(0.15);
                require(game.ReplicatedStorage.SoundTools).Play(script.Sound:Clone(), v2.Pos);
            end);
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 50 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 56 ]] --[[ Name: Visuals ]]
        return Color3.fromRGB(79, 217, 168), script.Icon.Texture, Color3.fromRGB(61, 110, 63);
    end
};