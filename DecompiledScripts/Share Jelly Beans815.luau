return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        if not v0.Amount then
            return false, "no amount specified for share jelly beans task";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 15 ]] --[[ Name: UnitName ]]
        return "Jelly Bean Tokens";
    end, 
    Description = function(v2) --[[ Line: 21 ]] --[[ Name: Description ]]
        local l_Amount_0 = v2.Amount;
        local v4 = l_Amount_0 .. " Jelly Bean Token";
        if l_Amount_0 > 1 then
            v4 = v4 .. "s";
        end;
        return "Share " .. v4 .. ".";
    end, 
    GetStat = function(_, v6) --[[ Line: 32 ]] --[[ Name: GetStat ]]
        return v6.Totals.SharedJellyBeans or 0;
    end, 
    Fulfill = function(v7, v8) --[[ Line: 38 ]] --[[ Name: Fulfill ]]
        local v9 = require(game.ServerStorage.PlayerStatManager).GetStats(v8);
        if not v9 then
            return;
        else
            local v10 = (v9.Totals.SharedJellyBeans or 0) + v7.Amount;
            v9.Totals.SharedJellyBeans = v10;
            return;
        end;
    end
};