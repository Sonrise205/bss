return function() --[[ Line: 6 ]] --[[ Name: getMsg ]]
    local v0 = "Complete " .. 100 .. " Riley Bee Quests to Enter (";
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v1 then
        return "";
    else
        return v0 .. require(game.ReplicatedStorage.Quests.TaskTypes["Complete Quests"]).GetStat({
            Pool = "Riley Bee"
        }, v1) .. "/" .. 100 .. ")", nil, true;
    end;
end;