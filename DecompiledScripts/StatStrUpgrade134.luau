return function(v0, v1) --[[ Line: 1 ]] --[[ Name: append ]]
    if v1.FromUpgrade and v1.FromUpgrade > 0 then
        local v2 = v1.Value - v1.FromUpgrade;
        local l_FromUpgrade_0 = v1.FromUpgrade;
        if v1.Op == "Add" then
            local v4 = math.floor(v2 * 100 + 0.5);
            local v5 = math.floor(l_FromUpgrade_0 * 100 + 0.5);
            local v6 = require(game.ReplicatedStorage.NumberCommas);
            return v0 .. " (" .. v6(v4) .. "+" .. v6(v5) .. ")";
        elseif v1.Op == "Mul" then
            v0 = v0 .. " (" .. v2 .. "+" .. l_FromUpgrade_0 .. ")";
        end;
    end;
    return v0;
end;