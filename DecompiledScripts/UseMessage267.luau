return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v0 then
        return "";
    else
        local v1 = require(game.ReplicatedStorage.StatReqs);
        local v2 = {
            Type = "Equip Collector", 
            Collectors = {
                "Clippers", 
                "Scissors", 
                "Scythe"
            }
        };
        if not v1.Check(v0, v2) then
            return "Your equipped tool can't cut Vines", "Red", true, true;
        else
            return "Cut the Vines", nil, false, true;
        end;
    end;
end;