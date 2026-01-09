return {
    Description = function(_) --[[ Line: 7 ]] --[[ Name: Description ]]
        return "n/a";
    end, 
    ProgressDescription = function(_, _) --[[ Line: 14 ]] --[[ Name: ProgressDescription ]]
        return "n/a";
    end, 
    Check = function(v3, v4) --[[ Line: 21 ]] --[[ Name: Check ]]
        local v5 = v3.Quest or v3.Name;
        local v6 = require(game.ReplicatedStorage.Quests);
        local v7 = v6:Get(v5);
        if not v7 then
            return false;
        elseif v6:FlaggedComplete(v7, v4) then
            return false;
        elseif v6:CanComplete(v5, v4) then
            return false;
        else
            for _, v9 in ipairs(v4.Quests.Active) do
                if v9.Name == v5 then
                    return true;
                end;
            end;
            return false;
        end;
    end
};