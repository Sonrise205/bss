return {
    Base = function(_) --[[ Line: 6 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, _) --[[ Line: 10 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(l_Value_0);
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        local l_v4_0 = v4;
        return ((l_v4_0 .. " Tabby Bee Gather Amount") .. "\n" .. l_v4_0 .. " Tabby Bee Conversion Amount") .. "\n" .. l_v4_0 .. " Pollen From \"Scratch\"";
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 36 ]] --[[ Name: Effect ]]

    end
};