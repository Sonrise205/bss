local _ = require(game.ReplicatedStorage.EggTypes);
local v1 = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 8 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for activate honeysuckles task";
        else
            return true;
        end;
    end, 
    UnitName = function(v3) --[[ Line: 17 ]] --[[ Name: UnitName ]]
        return v3.Item .. " Uses";
    end, 
    Description = function(v4, v5) --[[ Line: 25 ]] --[[ Name: Description ]]
        -- upvalues: v1 (copy)
        local v6 = "Use ";
        local l_Amount_0 = v4.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v5);
        end;
        v6 = v6 .. v1(l_Amount_0) .. " Honeysuckle";
        if l_Amount_0 > 1 then
            v6 = v6 .. "s";
        end;
        return v6 .. ".";
    end, 
    GetStat = function(_, v9) --[[ Line: 52 ]] --[[ Name: GetStat ]]
        return v9.Totals.HoneysuckleUses or 0;
    end, 
    Fulfill = function(v10, v11) --[[ Line: 59 ]] --[[ Name: Fulfill ]]
        if not require(game.ServerStorage.PlayerStatManager).GetStats(v11) then
            return;
        else
            local l_Amount_1 = v10.Amount;
            if type(l_Amount_1) ~= "number" then
                l_Amount_1 = l_Amount_1(require(game.ServerStorage.PlayerTools).GetStats(v11));
            end;
            require(game.ServerStorage.PlayerTools).IncrementTotal(v11, "HoneysuckleUses", l_Amount_1, true);
            return;
        end;
    end
};