return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local v1 = v0.Amount or 1;
        local v2 = "Use " .. v0.Toy .. " " .. tostring(v1) .. " Time";
        if v1 > 1 then
            v2 = v2 .. "s";
        end;
        return v2;
    end, 
    Check = function(v3, v4) --[[ Line: 20 ]] --[[ Name: Check ]]
        local v5 = v3.Amount or 1;
        local v6 = v4.Totals.ToyUses[v3.Toy];
        return v6 and v5 <= v6;
    end
};