return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        return v0.Type == "Mind Hack";
    end, 
    Sound = function(_, _) --[[ Line: 10 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v3, v4) --[[ Line: 16 ]] --[[ Name: Effect ]]
        if not v4 or not v3.Bee or not v3.Bee.File then
            return;
        else
            require(game.ServerStorage.DigitalBeeUtils).MindHackAbility(v4.Player, v3.Bee);
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 27 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 33 ]] --[[ Name: Visuals ]]
        return Color3.fromRGB(0, 0, 0), script.Icon.Texture, Color3.fromRGB(255, 0, 0), true;
    end
};