local _ = require(game.ReplicatedStorage.EggTypes);
return {
    Validate = function(_) --[[ Line: 5 ]] --[[ Name: Validate ]]
        return true;
    end, 
    UnitName = function(_) --[[ Line: 12 ]] --[[ Name: UnitName ]]
        return "Presents";
    end, 
    Description = function(v3, _) --[[ Line: 18 ]] --[[ Name: Description ]]
        local v5 = "Deliver " .. v3.Amount .. " Present";
        if v3.Amount > 1 then
            v5 = v5 .. "s";
        end;
        return v5 .. ".";
    end, 
    GetStat = function(_, v7, v8) --[[ Line: 28 ]] --[[ Name: GetStat ]]
        if v8 then
            return 0;
        else
            return v7.Totals.PresentsGiven or 0;
        end;
    end, 
    Fulfill = function(v9, v10) --[[ Line: 40 ]] --[[ Name: Fulfill ]]
        require(game.ServerStorage.PlayerTools).SetFlag(v10, "BeelieveInBBM");
        local v11 = require(game.ServerStorage.PlayerStatManager).GetStats(v10);
        if not v11 then
            return;
        else
            local v12 = v11.Totals.PresentsGiven or 0;
            v11.Totals.PresentsGiven = math.max(v12, v9.Amount);
            return;
        end;
    end
};