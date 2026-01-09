return {
    Base = function(_) --[[ Line: 3 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(_, v2) --[[ Line: 5 ]] --[[ Name: Description ]]
        if v2.Color == "Blue" then
            return "\226\128\162 Allows Blue Bombs to collect from White flowers.\nIf Red Bomb Sync is active, applies to Red flowers as well.";
        elseif v2.Color == "Red" then
            return "\226\128\162 Allows Red Bombs to collect from White flowers.\nIf Blue Bomb Sync is active, applies to Blue flowers as well.";
        else
            return;
        end;
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 19 ]] --[[ Name: Effect ]]

    end
};