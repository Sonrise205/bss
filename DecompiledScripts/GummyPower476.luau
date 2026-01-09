return {
    Base = function(_) --[[ Line: 6 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, _) --[[ Line: 10 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        return ((v4 .. " Gummy Bee Speed") .. "\n" .. math.floor(l_Value_0 * 5 * 100 + 0.5) .. "% Gummy Bee Gather Amount") .. "\n+" .. math.floor(l_Value_0 / 2 * 300 + 0.5) .. " Gummy Bee Attack";
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 43 ]] --[[ Name: Effect ]]

    end
};