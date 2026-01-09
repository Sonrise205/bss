local v0 = require(game.ReplicatedStorage.MonsterTypes);
local v1 = {};
local _ = nil;
return {
    Validate = function(v3) --[[ Line: 12 ]] --[[ Name: Validate ]]
        -- upvalues: v0 (copy)
        if not v3.MonsterType then
            return false, "No chick monster type";
        elseif not v0.Get(v3.MonsterType) then
            return false, "Invalid chick monster type " .. v3.MonsterType;
        elseif not v3.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(v4) --[[ Line: 26 ]] --[[ Name: UnitName ]]
        return v4.MonsterType .. "s";
    end, 
    Description = function(v5, v6) --[[ Line: 30 ]] --[[ Name: Description ]]
        -- upvalues: v1 (copy)
        local l_Amount_0 = v5.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v6);
        end;
        local l_MonsterType_0 = v5.MonsterType;
        local _ = nil;
        local v10 = "Capture " .. l_Amount_0 .. " " .. if l_Amount_0 > 1 then v1[l_MonsterType_0] or l_MonsterType_0 .. "s" else l_MonsterType_0;
        if v5.Zone then
            v10 = v10 .. " from the " .. v5.Zone;
        end;
        return v10 .. ".";
    end, 
    GetStat = function(v11, v12) --[[ Line: 66 ]] --[[ Name: GetStat ]]
        local v13 = "Caught" .. v11.MonsterType;
        if v11.Zone then
            v13 = v13 .. v11.Zone;
        end;
        return v12.Totals[v13] or 0;
    end, 
    GetServerStat = function(_) --[[ Line: 77 ]] --[[ Name: GetServerStat ]]
        return 0;
    end, 
    GetGroupStat = function(_, _) --[[ Line: 84 ]] --[[ Name: GetGroupStat ]]
        return 0;
    end, 
    Fulfill = function(v17, v18) --[[ Line: 90 ]] --[[ Name: Fulfill ]]
        local v19 = require(game.ServerStorage.Utils.ChickUtils);
        local v20 = {
            Type = v17.MonsterType, 
            Zone = v17.Zone
        };
        for _ = 1, v17.Amount do
            v19.RegisterCapture(v18, v20);
        end;
    end
};