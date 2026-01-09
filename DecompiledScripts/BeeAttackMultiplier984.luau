return {
    Base = function(_) --[[ Line: 4 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, v2) --[[ Line: 6 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = nil;
        if v1.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = "x" .. l_Value_0;
        end;
        if v2 and v2.Color then
            v4 = v4 .. " " .. v2.Color;
        end;
        if v2 and v2.Tag then
            v4 = v4 .. " " .. v2.Tag;
        end;
        v4 = v4 .. " Bee Attack";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1));
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 37 ]] --[[ Name: Effect ]]

    end
};