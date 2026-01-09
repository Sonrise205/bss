return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        if not v0.Amount then
            return false, "no amount specified for match cards task";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 14 ]] --[[ Name: UnitName ]]
        return "Pairs";
    end, 
    Description = function(v2) --[[ Line: 20 ]] --[[ Name: Description ]]
        local l_Amount_0 = v2.Amount;
        local v4 = l_Amount_0 .. " Pair";
        if l_Amount_0 > 1 then
            v4 = v4 .. "s";
        end;
        return "Match " .. v4 .. " in Memory Match Games.";
    end, 
    GetStat = function(_, v6) --[[ Line: 31 ]] --[[ Name: GetStat ]]
        return v6.Totals.MemoryMatchPairs or 0;
    end, 
    Fulfill = function(v7, v8) --[[ Line: 37 ]] --[[ Name: Fulfill ]]
        require(game.ServerStorage.PlayerTools).IncrementTotal(v8, "MemoryMatchPairs", v7.Amount, true);
    end
};