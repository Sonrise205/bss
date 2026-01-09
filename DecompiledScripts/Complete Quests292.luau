return {
    Validate = function(v0) --[[ Line: 6 ]] --[[ Name: Validate ]]
        local v1 = true;
        if v0.Amount == nil then
            v1 = true;
            if v0.Name == nil then
                v1 = v0.Pool ~= nil;
            end;
        end;
        return v1;
    end, 
    UnitName = function(v2) --[[ Line: 10 ]] --[[ Name: UnitName ]]
        if v2.Name then
            return "\"" .. v2.Name .. "\"";
        else
            local v3 = "";
            if v2.Pool then
                v3 = v2.Pool .. " ";
            end;
            return v3 .. "Quests";
        end;
    end, 
    Description = function(v4) --[[ Line: 27 ]] --[[ Name: Description ]]
        if v4.Name then
            return "Complete \"" .. v4.Name .. "\".";
        else
            local v5 = v4.Amount or 1;
            local v6 = "Complete " .. require(game.ReplicatedStorage.NumberCommas)(v5) .. " ";
            if v4.Pool then
                v6 = v6 .. v4.Pool .. " ";
            end;
            v6 = v6 .. "Quest";
            if v5 > 1 then
                v6 = v6 .. "s";
            end;
            return v6 .. ".";
        end;
    end, 
    GetStat = function(v7, v8) --[[ Line: 59 ]] --[[ Name: GetStat ]]
        if v7.Name then
            if require(game.ReplicatedStorage.Quests):FlaggedComplete(v7.Name, v8) then
                return 1;
            else
                return 0;
            end;
        else
            local l_QuestPoolCounts_0 = v8.Totals.QuestPoolCounts;
            if not l_QuestPoolCounts_0 then
                l_QuestPoolCounts_0 = {};
                v8.Totals.QuestPoolCount = l_QuestPoolCounts_0;
            end;
            if v7.Pool then
                return l_QuestPoolCounts_0[v7.Pool] or 0;
            else
                local v10 = #v8.Quests.Completed;
                for _, v12 in pairs(l_QuestPoolCounts_0) do
                    v10 = v10 + v12;
                end;
                return v10;
            end;
        end;
    end, 
    Fulfill = function(v13, v14) --[[ Line: 99 ]] --[[ Name: Fulfill ]]
        local v15 = require(game.ServerStorage.PlayerStatManager).GetStats(v14);
        if not v15 then
            return;
        else
            local v16 = v13.Pool or v13.Name or "Brown Bear";
            if v16 then
                local l_QuestPoolCounts_1 = v15.Totals.QuestPoolCounts;
                if not l_QuestPoolCounts_1 then
                    l_QuestPoolCounts_1 = {};
                    v15.Totals.QuestPoolCounts = l_QuestPoolCounts_1;
                end;
                l_QuestPoolCounts_1[v16] = (l_QuestPoolCounts_1[v16] or 1) + v13.Amount;
            end;
            require(game.ServerStorage.PlayerTools).CacheReset(v14, v15);
            return;
        end;
    end
};