return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, _) --[[ Line: 10 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        elseif v1.Op == "Set" then
            v4 = v4 .. l_Value_0;
        end;
        v4 = v4 .. " Defense";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1));
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 35 ]] --[[ Name: Effect ]]

    end
};