return {
    Base = function(_) --[[ Line: 3 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, v2) --[[ Line: 5 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = v4 .. "+" .. l_Value_0;
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        v4 = v4 .. " Max";
        return (if v2.Buff then v4 .. " " .. v2.Type else v4 .. " Combo") .. " Stacks";
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 31 ]] --[[ Name: Effect ]]

    end
};