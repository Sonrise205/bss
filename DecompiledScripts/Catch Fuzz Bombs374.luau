local v0 = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v1) --[[ Line: 9 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "no amount specified for Catch Fuzz Bombs";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 18 ]] --[[ Name: UnitName ]]
        return "Fuzz Bombs";
    end, 
    Description = function(v3, v4) --[[ Line: 24 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy)
        local l_Amount_0 = v3.Amount;
        local v6 = nil;
        v6 = if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v4);
        local v7 = v0(v6) .. " Fuzz Bombs";
        if l_Amount_0 > 1 then
            v7 = v7 .. "s";
        end;
        return "Catch " .. v7 .. ".";
    end, 
    GetStat = function(_, v9) --[[ Line: 47 ]] --[[ Name: GetStat ]]
        return v9.Totals.Happenings.PoppedDustBunnies or 0;
    end, 
    Fulfill = function(v10, v11) --[[ Line: 53 ]] --[[ Name: Fulfill ]]
        local v12 = require(game.ServerStorage.PlayerStatManager).GetStats(v11);
        if not v12 then
            return;
        else
            local v13 = (v12.Totals.Happenings.PoppedDustBunnies or 0) + v10.Amount;
            v12.Totals.Happenings.PoppedDustBunnies = v13;
            return;
        end;
    end
};