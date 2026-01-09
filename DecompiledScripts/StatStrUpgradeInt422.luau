return function(v0, v1) --[[ Line: 1 ]] --[[ Name: append ]]
    if v1.FromUpgrade and v1.FromUpgrade > 0 then
        local v2 = v1.Value - v1.FromUpgrade;
        local l_FromUpgrade_0 = v1.FromUpgrade;
        local v4 = math.floor(v2);
        local v5 = math.floor(l_FromUpgrade_0);
        local v6 = require(game.ReplicatedStorage.NumberCommas);
        v0 = v0 .. " (" .. v6(v4) .. "+" .. v6(v5) .. ")";
    end;
    return v0;
end;