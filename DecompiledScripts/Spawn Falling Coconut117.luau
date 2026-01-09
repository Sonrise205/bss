return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        if not v0.Amount then
            return false, "no amount specified for catch falling coconuts";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 15 ]] --[[ Name: UnitName ]]
        return "Coconuts";
    end, 
    Description = function(v2, v3) --[[ Line: 21 ]] --[[ Name: Description ]]
        local l_Amount_0 = v2.Amount;
        local _ = nil;
        local v6 = (if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v3)) .. " Falling Coconut";
        if l_Amount_0 > 1 then
            v6 = v6 .. "s";
        end;
        return "Catch " .. v6 .. ".";
    end, 
    GetStat = function(_, v8) --[[ Line: 39 ]] --[[ Name: GetStat ]]
        return v8.Totals.CoconutsCaught or 0;
    end, 
    Fulfill = function(v9, v10) --[[ Line: 50 ]] --[[ Name: Fulfill ]]
        local v11 = require(game.ServerStorage.PlayerStatManager).GetStats(v10);
        if not v11 then
            return;
        else
            local v12 = (v11.Totals.CoconutsCaught or 0) + v9.Amount;
            v11.Totals.CoconutsCaught = v12;
            return;
        end;
    end
};