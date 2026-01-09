return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local v1 = "Make " .. tostring(v0.Amount) .. " Ornament";
        if v0.Amount > 1 then
            v1 = v1 .. "s";
        end;
        return v1;
    end, 
    Check = function(v2, v3) --[[ Line: 18 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.XmasTreeTools).CountStatsOrnaments(v3) >= v2.Amount;
    end
};