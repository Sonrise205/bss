return {
    Validate = function(v0) --[[ Line: 8 ]] --[[ Name: Validate ]]
        return v0.Type == "Test Station";
    end, 
    Sound = function(_) --[[ Line: 14 ]] --[[ Name: Sound ]]
        return nil;
    end, 
    Effect = function(v2, _) --[[ Line: 26 ]] --[[ Name: Effect ]]
        local v4 = require(game.ServerStorage.FlowerTools):Fetch(v2.Pos, "Circle10", nil, nil, nil, 4);
        if not v4 or #v4 <= 0 then
            return;
        else
            local v5 = v4[math.random(#v4)];
            require(game.ServerStorage.StationsManager).CreateFlowerSign(v5, "Honeycomb", 20, 1, nil, 8);
            return;
        end;
    end, 
    Description = function(_) --[[ Line: 66 ]] --[[ Name: Description ]]
        return "";
    end, 
    Visuals = function(_) --[[ Line: 72 ]] --[[ Name: Visuals ]]

    end
};