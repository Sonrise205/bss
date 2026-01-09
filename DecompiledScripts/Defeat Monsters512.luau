local v0 = require(game.ReplicatedStorage.MonsterTypes);
local v1 = {
    Werewolf = "Werewolves", 
    Mantis = "Mantises"
};
local v2 = nil;
v2 = {
    Validate = function(v3) --[[ Line: 14 ]] --[[ Name: Validate ]]
        -- upvalues: v0 (copy)
        if not v3.MonsterType then
            return false, "No monster type";
        elseif not v0.Get(v3.MonsterType) then
            return false, "Invalid monster type " .. v3.MonsterType;
        elseif not v3.Amount then
            return false, "No amount";
        else
            return true;
        end;
    end, 
    UnitName = function(v4) --[[ Line: 27 ]] --[[ Name: UnitName ]]
        return v4.MonsterType .. "s";
    end, 
    Description = function(v5, v6) --[[ Line: 31 ]] --[[ Name: Description ]]
        -- upvalues: v1 (copy)
        local l_Amount_0 = v5.Amount;
        if type(l_Amount_0) ~= "number" then
            l_Amount_0 = l_Amount_0(v6);
        end;
        local l_MonsterType_0 = v5.MonsterType;
        local v9 = nil;
        if l_Amount_0 > 1 then
            l_Amount_0 = require(game.ReplicatedStorage.NumberCommas)(l_Amount_0);
            v9 = v1[l_MonsterType_0] or l_MonsterType_0 .. "s";
        else
            v9 = l_MonsterType_0;
        end;
        local _ = nil;
        local v11 = (if v5.ActionName then v5.ActionName .. " " else "Defeat ") .. l_Amount_0 .. " " .. v9;
        if v5.Zone then
            v11 = v11 .. " in the " .. v5.Zone;
        end;
        if v5.AppendDescription then
            v11 = v11 .. " " .. v5.AppendDescription;
        end;
        return v11 .. ".";
    end, 
    GetStat = function(v12, v13) --[[ Line: 85 ]] --[[ Name: GetStat ]]
        if v12.MonsterTypes then
            local v14 = 0;
            for _, v16 in ipairs(v12.MonsterTypes) do
                v14 = v14 + (v13.Totals.Kills[v16] or 0);
            end;
            return v14;
        else
            local l_MonsterType_1 = v12.MonsterType;
            local v18 = v13.Totals.Kills[l_MonsterType_1];
            if v18 == nil then
                v18 = 0;
            end;
            return v18;
        end;
    end, 
    GetServerStat = function(v19) --[[ Line: 106 ]] --[[ Name: GetServerStat ]]
        return require(game.ServerStorage.MonsterManager).GetServerMonsterKillCount(v19.MonsterType);
    end, 
    GetGroupStat = function(v20, _) --[[ Line: 115 ]] --[[ Name: GetGroupStat ]]
        -- upvalues: v2 (ref)
        return v2.GetServerStat(v20);
    end, 
    Fulfill = function(v22, v23) --[[ Line: 123 ]] --[[ Name: Fulfill ]]
        local v24 = require(game.ServerStorage.MonsterManager);
        local l_Amount_1 = v22.Amount;
        if type(l_Amount_1) ~= "number" then
            l_Amount_1 = l_Amount_1(require(game.ServerStorage.PlayerTools).GetStats(v23));
        end;
        v24.IncreaseKillCount(v23, v22.MonsterType, l_Amount_1);
    end
};
return v2;