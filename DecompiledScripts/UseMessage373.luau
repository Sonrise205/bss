return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    if not game:GetService("Players").LocalPlayer then
        return "Error";
    else
        local v0 = require(game.ReplicatedStorage.ClientStatCache);
        local v1 = require(game.ReplicatedStorage.MonsterTypes);
        local v2 = v0:Get();
        if not v2 then
            return "";
        else
            local v3 = v1.CalculateBattlePoints(v2);
            if not v3 then
                return "";
            else
                v3 = "" .. v3;
                return "You have " .. require(game.ReplicatedStorage.NumberCommas)(v3) .. " Battle Points", nil, true;
            end;
        end;
    end;
end;