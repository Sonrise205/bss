return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local v1 = "Discover " .. v0.Amount .. " Gifted Bee Type";
        if v0.Amount > 1 then
            v1 = v1 .. "s";
        end;
        return v1;
    end, 
    Check = function(v2, v3) --[[ Line: 28 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(v3) >= v2.Amount;
    end
};