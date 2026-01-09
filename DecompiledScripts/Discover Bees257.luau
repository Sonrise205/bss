return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local v1 = "Discover ";
        v1 = if v0.AmountAll then v1 .. "All " else v1 .. v0.Amount .. " ";
        if v0.Color then
            v1 = v1 .. v0.Color .. " ";
        end;
        if v0.Rarity then
            v1 = v1 .. v0.Rarity .. " ";
        end;
        v1 = v1 .. "Bee Type";
        if v0.Amount > 1 then
            v1 = v1 .. "s";
        end;
        return v1;
    end, 
    Check = function(v2, v3) --[[ Line: 32 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.StatTools).DiscoveredBeeCount(v3, v2.Color, v2.Rarity) >= v2.Amount;
    end
};