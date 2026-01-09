return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, v2) --[[ Line: 7 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        local v5 = nil;
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. math.floor(l_Value_0 * 100) .. "%";
            v5 = l_Value_0 < 0;
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
            v5 = l_Value_0 < 1;
        end;
        v4 = if v2 and v2.Color then v4 .. " " .. v2.Color .. " Bomb Pollen" else v4 .. " Bomb Pollen";
        return require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1), v5;
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 43 ]] --[[ Name: Effect ]]

    end
};