return {
    Base = function(_) --[[ Line: 4 ]] --[[ Name: Base ]]
        return 1;
    end, 
    Description = function(v1, v2) --[[ Line: 6 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. math.floor(l_Value_0 * 100) .. "%";
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        v4 = if v2 and v2.Color then v4 .. " " .. v2.Color .. " Pollen From Bubbles" else v4 .. " Pollen From Bubbles";
        return (require(game.ReplicatedStorage.Utils.StatStrUpgrade)(v4, v1));
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 30 ]] --[[ Name: Effect ]]

    end
};