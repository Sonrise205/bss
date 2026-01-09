return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        if not v0.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 12 ]] --[[ Name: UnitName ]]
        return "Battle Points";
    end, 
    Description = function(v2) --[[ Line: 16 ]] --[[ Name: Description ]]
        local v3 = "" .. v2.Amount;
        return "Earn " .. require(game.ReplicatedStorage.NumberCommas)(v3) .. " Battle Points.";
    end, 
    GetStat = function(_, v5) --[[ Line: 28 ]] --[[ Name: GetStat ]]
        return require(game.ReplicatedStorage.MonsterTypes).CalculateBattlePoints(v5);
    end, 
    Fulfill = function(v6, v7) --[[ Line: 36 ]] --[[ Name: Fulfill ]]
        local v8 = require(game.ServerStorage.PlayerStatManager).GetStats(v7);
        if not v8 then
            return;
        else
            local v9 = v8.Totals.Kills.Ladybug or 0;
            v8.Totals.Kills.Ladybug = v9 + v6.Amount;
            return;
        end;
    end
};