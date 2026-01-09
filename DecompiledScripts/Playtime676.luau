local v0 = require(game.ReplicatedStorage.TimeString);
return {
    Validate = function(v1) --[[ Line: 7 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 13 ]] --[[ Name: UnitName ]]
        return "Playtime";
    end, 
    Description = function(v3) --[[ Line: 19 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy)
        local l_Amount_0 = v3.Amount;
        return "Play for " .. v0(l_Amount_0) .. ".";
    end, 
    GetStat = function(_, v6) --[[ Line: 25 ]] --[[ Name: GetStat ]]
        local v7 = v6.PlaytimeAtLoad or 0;
        local v8 = v6.LoadTime or 0;
        return v7 + ((require(game.ReplicatedStorage.OsTime)() or 0) - v8);
    end, 
    Fulfill = function(v9, v10) --[[ Line: 41 ]] --[[ Name: Fulfill ]]
        local v11 = require(game.ServerStorage.PlayerTools).GetStats(v10);
        if not v11 then
            return;
        else
            if v11.PlayTime < v9.Amount then
                v11.PlayTime = v9.Amount;
            end;
            return;
        end;
    end
};