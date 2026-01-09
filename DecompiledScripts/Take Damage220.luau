return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        if not v0.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 11 ]] --[[ Name: UnitName ]]
        return "Damage";
    end, 
    Description = function(v2, v3) --[[ Line: 17 ]] --[[ Name: Description ]]
        local l_Amount_0 = v2.Amount;
        l_Amount_0 = "" .. if type(l_Amount_0) == "number" then "" .. l_Amount_0 else "" .. l_Amount_0(v3);
        return "Take " .. require(game.ReplicatedStorage.NumberCommas)(l_Amount_0) .. " Damage.";
    end, 
    GetStat = function(_, v6) --[[ Line: 36 ]] --[[ Name: GetStat ]]
        return v6.Totals.DamageTaken or 0;
    end, 
    Fulfill = function(v7, v8) --[[ Line: 48 ]] --[[ Name: Fulfill ]]
        local l_Amount_1 = v7.Amount;
        if type(l_Amount_1) ~= "number" then
            l_Amount_1 = l_Amount_1(require(game.ServerStorage.PlayerTools).GetStats(v8));
        end;
        local v10 = require(game.ServerStorage.PlayerStatManager).GetStats(v8);
        local v11 = v10.Totals.DamageTaken or 0;
        v10.Totals.DamageTaken = v11 + l_Amount_1;
    end
};