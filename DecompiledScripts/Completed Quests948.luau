return {
    Description = function(v0) --[[ Line: 7 ]] --[[ Name: Description ]]
        if v0.Name then
            local v1 = require(game.ReplicatedStorage.Quests):Get(v0.Name);
            if not v1 then
                return "error: no quest named " .. tostring(v0.Name);
            else
                return "Complete \"" .. (v1.DisplayName or v0.Name) .. "\"";
            end;
        else
            local v2 = v0.Amount or 1;
            local v3 = "Complete " .. require(game.ReplicatedStorage.NumberCommas)(v2) .. " ";
            if v0.Pool then
                v3 = v3 .. v0.Pool .. " ";
            elseif v0.TotalTag then
                v3 = if v0.VisiblePoolName then v3 .. v0.VisiblePoolName .. " " else v3 .. v0.TotalTag .. " ";
            end;
            v3 = v3 .. "Quest";
            if v2 > 1 then
                v3 = v3 .. "s";
            end;
            return v3;
        end;
    end, 
    ProgressDescription = function(v4, v5) --[[ Line: 46 ]] --[[ Name: ProgressDescription ]]
        if v4.Name then
            return "";
        else
            local v6 = v4.Amount or 1;
            local _ = require(game.ReplicatedStorage.NumberCommas);
            local v8 = nil;
            if v4.TotalTag then
                v8 = require(game.ReplicatedStorage.StatTools).GetTotal(v5, v4.TotalTag);
            else
                local l_QuestPoolCounts_0 = v5.Totals.QuestPoolCounts;
                if not l_QuestPoolCounts_0 then
                    l_QuestPoolCounts_0 = {};
                    v5.Totals.QuestPoolCount = l_QuestPoolCounts_0;
                end;
                v8 = l_QuestPoolCounts_0[v4.Pool] or 0;
            end;
            return "(" .. v8 .. "/" .. v6 .. ")";
        end;
    end, 
    Check = function(v10, v11) --[[ Line: 84 ]] --[[ Name: Check ]]
        local v12 = v10.Quests or v10.Name and {
            v10.Name
        };
        if v12 then
            for _, v14 in ipairs(v12) do
                if not require(game.ReplicatedStorage.Quests):FlaggedComplete(v14, v11) then
                    return false;
                end;
            end;
            return true;
        else
            local v15 = 0;
            if v10.Pool then
                local l_QuestPoolCounts_1 = v11.Totals.QuestPoolCounts;
                if not l_QuestPoolCounts_1 then
                    l_QuestPoolCounts_1 = {};
                    v11.Totals.QuestPoolCount = l_QuestPoolCounts_1;
                end;
                v15 = l_QuestPoolCounts_1[v10.Pool] or 0;
            elseif v10.TotalTag then
                v15 = require(game.ReplicatedStorage.StatTools).GetTotal(v11, v10.TotalTag);
            end;
            return (v10.Amount or 1) <= v15;
        end;
    end
};