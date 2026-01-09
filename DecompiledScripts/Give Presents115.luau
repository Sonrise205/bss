return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local v1 = "Give " .. tostring(v0.Amount) .. " Presents";
        if v0.Amount > 1 then
            v1 = v1 .. "s";
        end;
        return v1;
    end, 
    Check = function(v2, v3) --[[ Line: 18 ]] --[[ Name: Check ]]
        local v4 = require(game.ReplicatedStorage.XmasTreeTools).CountStatsOrnaments(v3) or 0;
        print("presents given: " .. v4);
        return v2.Amount <= v4;
    end
};