local v0 = require(game.ReplicatedStorage.EggTypes);
local v1 = require(game.ReplicatedStorage.NumberCommas);
return {
    Validate = function(v2) --[[ Line: 8 ]] --[[ Name: Validate ]]
        if not v2.Amount then
            return false, "no amount specified for use item task";
        elseif not v2.Item then
            return false, "no item specified for use item task";
        else
            return true;
        end;
    end, 
    UnitName = function(v3) --[[ Line: 18 ]] --[[ Name: UnitName ]]
        return v3.Item .. " Uses";
    end, 
    Description = function(v4, v5) --[[ Line: 26 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy), v1 (copy)
        local v6 = v0.Get(v4.Item);
        local l_Amount_0 = v4.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v5);
        end;
        local v8 = v1("" .. l_Amount_0);
        if v6.TreatValue then
            local v9 = "Feed";
            return (if l_Amount_0 == 1 then v9 .. " 1 " .. v6.DisplayName else v9 .. " " .. v8 .. " " .. v6.PluralDisplayName) .. " to your Bees.";
        else
            local v10 = "Use";
            return (if l_Amount_0 == 1 then v10 .. " 1 " .. v6.DisplayName else v10 .. " " .. v8 .. " " .. v6.PluralDisplayName) .. ".";
        end;
    end, 
    GetStat = function(v11, v12) --[[ Line: 71 ]] --[[ Name: GetStat ]]
        return v12.Totals.EggUses[v11.Item] or 0;
    end, 
    Fulfill = function(v13, v14) --[[ Line: 80 ]] --[[ Name: Fulfill ]]
        local v15 = require(game.ServerStorage.PlayerStatManager).GetStats(v14);
        if not v15 then
            return;
        else
            local v16 = v15.Totals.EggUses[v13.Item] or 0;
            local l_Amount_1 = v13.Amount;
            if type(l_Amount_1) ~= "number" then
                l_Amount_1 = l_Amount_1(require(game.ServerStorage.PlayerTools).GetStats(v14));
            end;
            v16 = v16 + l_Amount_1;
            v15.Totals.EggUses[v13.Item] = v16;
            return;
        end;
    end
};