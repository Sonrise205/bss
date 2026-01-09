return {
    Base = function(_) --[[ Line: 5 ]] --[[ Name: Base ]]
        return 0;
    end, 
    Description = function(v1, v2) --[[ Line: 7 ]] --[[ Name: Description ]]
        local l_Value_0 = v1.Value;
        local v4 = "";
        if v1.Op == "Add" then
            v4 = if l_Value_0 < 0 then v4 .. "-" .. math.abs(l_Value_0) else v4 .. "+" .. l_Value_0;
        elseif v1.Op == "Mul" then
            v4 = v4 .. "x" .. l_Value_0;
        end;
        if v2 then
            if v2.Color then
                v4 = v4 .. " " .. v2.Color;
            end;
            if v2.Rarity then
                v4 = v4 .. " " .. v2.Rarity;
            end;
        end;
        v4 = v4 .. " Bee Attack";
        if v1.FromUpgrade and v1.FromUpgrade > 0 then
            local l_Value_1 = v1.Value;
            local l_FromUpgrade_0 = v1.FromUpgrade;
            if v1.Op == "Add" then
                if l_FromUpgrade_0 < 0 then
                    return v4 .. " (" .. l_Value_1 .. " - " .. math.abs(l_FromUpgrade_0) .. ")";
                else
                    return v4 .. " (" .. l_Value_1 .. " + " .. l_FromUpgrade_0 .. ")";
                end;
            elseif v1.Op == "Mul" then
                v4 = v4 .. " (" .. l_Value_1 .. " + " .. l_FromUpgrade_0 .. ")";
            end;
        end;
        return v4;
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 69 ]] --[[ Name: Effect ]]

    end
};