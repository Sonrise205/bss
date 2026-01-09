local v0 = require(game.ReplicatedStorage.ReadableTimeString);
local v1 = require(game.ReplicatedStorage.TimeString);
local _ = nil;
return {
    Validate = function(v3) --[[ Line: 12 ]] --[[ Name: Validate ]]
        if not v3.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(_) --[[ Line: 27 ]] --[[ Name: UnitName ]]
        return "Nectar";
    end, 
    Description = function(v5, v6) --[[ Line: 32 ]] --[[ Name: Description ]]
        -- upvalues: v0 (copy)
        local v7 = "Collect ";
        local l_Amount_0 = v5.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v6);
        end;
        v7 = v7 .. v0(l_Amount_0, true) .. " of ";
        local l_NectarType_0 = v5.NectarType;
        if l_NectarType_0 then
            v7 = v7 .. l_NectarType_0 .. " ";
        end;
        return v7 .. "Nectar.";
    end, 
    ProgressDescription = function(v10, v11) --[[ Line: 57 ]] --[[ Name: ProgressDescription ]]
        -- upvalues: v1 (copy)
        local v12 = math.floor(math.clamp(v10 / v11, 0, 1) * 10000 / 100);
        return v1(v10, true) .. " (" .. v12 .. "%)";
    end, 
    GetStat = function(v13, v14) --[[ Line: 73 ]] --[[ Name: GetStat ]]
        local l_Nectar_0 = v14.Totals.Nectar;
        if not l_Nectar_0 then
            return 0;
        elseif v13.NectarType then
            return l_Nectar_0[v13.NectarType] or 0;
        else
            return l_Nectar_0.All;
        end;
    end, 
    GetServerStat = function(_) --[[ Line: 89 ]] --[[ Name: GetServerStat ]]

    end, 
    GetGroupStat = function(_, _) --[[ Line: 93 ]] --[[ Name: GetGroupStat ]]

    end, 
    Fulfill = function(v19, v20) --[[ Line: 97 ]] --[[ Name: Fulfill ]]
        local v21 = v19.NectarType or "Satisfying";
        require(game.ServerStorage.PlayerTools).GiveNectar(v20, v21, v19.Amount, (Vector3.new()));
    end
};