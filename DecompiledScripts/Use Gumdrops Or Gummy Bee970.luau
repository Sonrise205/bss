return {
    Validate = function(v0) --[[ Line: 5 ]] --[[ Name: Validate ]]
        if not v0.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 11 ]] --[[ Name: UnitName ]]
        return "Gumdrops";
    end, 
    Description = function(v2, _) --[[ Line: 17 ]] --[[ Name: Description ]]
        if v2.Amount == 1 then
            return "Use 1 Gumdrop";
        else
            return "Use " .. v2.Amount .. " Gumdrops";
        end;
    end, 
    GetStat = function(v4, v5) --[[ Line: 26 ]] --[[ Name: GetStat ]]
        return (require(script.Parent["Use Gumdrops"]).GetStat(v4, v5) or 0) + (require(script.Parent["Collect Tokens"]).GetStat({
            Tag = "Gummy Ability"
        }, v5) or 0) * 3;
    end, 
    Fulfill = function(v6, v7) --[[ Line: 35 ]] --[[ Name: Fulfill ]]
        local v8 = require(game.ServerStorage.PlayerStatManager).GetStats(v7);
        local v9 = v8.Totals.EggUses.Gumdrops or 0;
        v8.Totals.EggUses.Gumdrops = v9 + v6.Amount * 2;
    end
};