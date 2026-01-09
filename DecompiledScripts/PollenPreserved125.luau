return {
    Base = function(_) --[[ Line: 6 ]] --[[ Name: Base ]]
        return 1;
    end, 
    NegativeIsGood = true, 
    Description = function(v1, v2) --[[ Line: 10 ]] --[[ Name: Description ]]
        local v3 = 1 - v1.Value;
        local v4 = "";
        if v1.Op == "Mul" then
            v4 = require(game.ReplicatedStorage.Utils.AdditivePercentString)(v3);
        else
            warn("invalid operator for PollenPreserved");
        end;
        if v2 then
            v4 = v4 .. " Unique";
            v4 = if v2.Color then v4 .. " Instant " .. v2.Color .. " Conversion" else if v2.Zone then v4 .. " Instant " .. v2.Zone .. " Conversion" else if v2.Tag then v4 .. " Instant " .. v2.Tag .. " Conversion" else v4 .. " Instant Conversion";
        else
            v4 = v4 .. " Unique Instant Conversion";
        end;
        if v1.FromUpgrade and v1.FromUpgrade ~= 0 then
            local v5 = 1 - v1.Value / v1.FromUpgrade;
            local v6 = 1 - v1.FromUpgrade;
            local v7 = math.floor(v5 * 100 + 0.5);
            local v8 = math.floor(v6 * 100 + 0.5);
            local v9 = require(game.ReplicatedStorage.NumberCommas);
            v4 = v4 .. " (" .. v9(v7) .. "+" .. v9(v8) .. ")";
        end;
        return v4;
    end, 
    Effect = function(_, _, _, _, _) --[[ Line: 88 ]] --[[ Name: Effect ]]

    end, 
    Min = 0, 
    Max = 1
};