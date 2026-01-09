return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local v1 = "Have " .. v0.Amount .. " Gifted Bee";
        if v0.Amount > 1 then
            v1 = v1 .. "s";
        end;
        return v1;
    end, 
    Check = function(v2, v3) --[[ Line: 16 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.HoneycombFileTools).CountUniqueGifteds(v3.Honeycomb, v2) >= v2.Amount;
    end
};