return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, _) --[[ Line: 12 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        elseif v1.Op == "Set" then
            v4 = v4 .. l_Value_0;
        end;
        v4 = v4 .. " Bee Movespeed";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1));
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 62 ]] --[[ Name: Effect ]]

    end
};