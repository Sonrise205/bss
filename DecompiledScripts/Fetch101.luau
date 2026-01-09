local _ = require(game.ReplicatedStorage.BeeTypes);
return {
    Validate = function(v1) --[[ Line: 13 ]] --[[ Name: Validate ]]
        return v1.Type == "Fetch";
    end, 
    Sound = function(_) --[[ Line: 19 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v3, v4) --[[ Line: 35 ]] --[[ Name: Effect ]]
        require(game.ServerStorage.FetchCollectibleEffect).Run(v3, v4);
    end, 
    Description = function(_) --[[ Line: 44 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 50 ]] --[[ Name: Visuals ]]
        local l_Icon_0 = script.Icon;
        return Color3.fromRGB(250, 255, 250), l_Icon_0.Texture, l_Icon_0.Color3;
    end
};