return {
    Description = function(v0) --[[ Line: 6 ]] --[[ Name: Description ]]
        local v1 = "Badge";
        if v0.Tier then
            v1 = require(game.ReplicatedStorage.Badges).GetTierNames()[v0.Tier + 1] .. " " .. v1;
        end;
        local v2 = v0.Amount or 1;
        local v3 = nil;
        v3 = if v0.Set then "Earn " .. v2 .. " " .. v0.Set .. " " .. v1 else "Earn " .. v2 .. " " .. v1;
        if v2 > 1 then
            v3 = v3 .. "s";
        end;
        return v3;
    end, 
    UnitName = function(v4) --[[ Line: 38 ]] --[[ Name: UnitName ]]
        local v5 = "Badge";
        if v4.Tier then
            v5 = require(game.ReplicatedStorage.Badges).GetTierNames()[v4.Tier + 1] .. " " .. v5;
        end;
        local l_v5_0 = v5;
        if v4.Set then
            l_v5_0 = v4.Set .. " " .. l_v5_0;
        end;
        return l_v5_0;
    end, 
    Check = function(v7, v8) --[[ Line: 64 ]] --[[ Name: Check ]]
        return (v7.Amount or 1) <= require(game.ReplicatedStorage.Badges).Count(v8, v7.Tier, v7.Set);
    end, 
    ProgressDescription = function(v9, v10) --[[ Line: 75 ]] --[[ Name: ProgressDescription ]]
        return "(" .. require(game.ReplicatedStorage.Badges).Count(v10, v9.Tier, v9.Set) .. "/" .. (v9.Amount or 1) .. ")";
    end
};