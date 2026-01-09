local _ = require(game.ReplicatedStorage.MonsterTypes);
return {
    Validate = function(v1) --[[ Line: 7 ]] --[[ Name: Validate ]]
        if not v1.Amount then
            return false, "no amount specified for use toy task";
        else
            return true;
        end;
    end, 
    UnitName = function(v2) --[[ Line: 16 ]] --[[ Name: UnitName ]]
        return v2.Toy .. " Uses";
    end, 
    Description = function(v3) --[[ Line: 24 ]] --[[ Name: Description ]]
        if v3.DescriptionOverride then
            return v3.DescriptionOverride;
        else
            local l_Amount_0 = v3.Amount;
            local v5 = "Use the " .. v3.Toy .. " " .. l_Amount_0 .. " Time";
            if l_Amount_0 > 1 then
                v5 = v5 .. "s";
            end;
            return v5 .. ".";
        end;
    end, 
    GetStat = function(v6, v7) --[[ Line: 43 ]] --[[ Name: GetStat ]]
        return v7.Totals.ToyUses[v6.Toy] or 0;
    end, 
    Fulfill = function(v8, v9) --[[ Line: 52 ]] --[[ Name: Fulfill ]]
        local v10 = require(game.ServerStorage.PlayerStatManager).GetStats(v9);
        if not v10 then
            return;
        else
            local v11 = (v10.Totals.ToyUses[v8.Toy] or 0) + v8.Amount;
            v10.Totals.ToyUses[v8.Toy] = v11;
            return;
        end;
    end
};