return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, v2) --[[ Line: 7 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        v4 = if v2 and v2.Color then v4 .. " Instant " .. v2.Color .. " Conversion" else if v2 and v2.Zone then v4 .. " Instant " .. v2.Zone .. " Conversion" else if v2 and v2.Tag then v4 .. " Instant " .. v2.Tag .. " Conversion" else v4 .. " Instant Conversion";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1));
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 46 ]] --[[ Name: Effect ]]

    end, 
    Min = 0, 
    Max = 1
};