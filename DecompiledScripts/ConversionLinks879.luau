return {
    Base = function(_) --[[ Line: 3 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, v2) --[[ Line: 5 ]] --[[ Name: Description ]]
        local v3 = math.floor(v1.Value);
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. v3;
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. v3;
        end;
        if v2 and v2.Color then
            v4 = v4 .. " " .. v2.Color;
        end;
        return v4 .. " Conversion Links";
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 28 ]] --[[ Name: Effect ]]

    end
};