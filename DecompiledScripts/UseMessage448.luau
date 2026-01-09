return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        local v1 = nil;
        local l_QuestPoolCounts_0 = v0.Totals.QuestPoolCounts;
        if l_QuestPoolCounts_0 then
            v1 = l_QuestPoolCounts_0["Bucko Bee"];
        end;
        if not v1 then
            v1 = 0;
        end;
        return "You've completed " .. require(game.ReplicatedStorage.NumberCommas)(v1) .. " Bucko Bee Quests", nil, true;
    end;
end;