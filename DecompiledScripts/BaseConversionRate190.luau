return {
    Base = function(_) --[[ Line: 12 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, v2) --[[ Line: 16 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. l_Value_0;
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        v4 = v4 .. " Convert Amount";
        if v2 and v2.Color then
            v4 = v4 .. " (" .. v2.Color .. " Bees)";
        end;
        return v4;
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 42 ]] --[[ Name: Effect ]]

    end
};