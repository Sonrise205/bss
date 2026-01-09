return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local v1 = "Have " .. v0.Amount .. " ";
        if v0.Color then
            v1 = v1 .. v0.Color .. " ";
        end;
        if v0.BeeType then
            v1 = v1 .. v0.BeeType .. " ";
        end;
        v1 = v1 .. "Bee";
        if v0.Amount > 1 then
            v1 = v1 .. "s";
        end;
        return v1;
    end, 
    Check = function(v2, v3) --[[ Line: 26 ]] --[[ Name: Check ]]
        return require(game.ReplicatedStorage.HoneycombFileTools).Count(v3.Honeycomb, v2) >= v2.Amount;
    end
};