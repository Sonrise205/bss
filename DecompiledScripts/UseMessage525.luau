local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
return function() --[[ Line: 5 ]] --[[ Name: getMsg ]]
    -- upvalues: l_Value_0 (copy)
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v1 then
        return "";
    else
        local v2 = v1.Eggs.MoonCharm or 0;
        if v2 < l_Value_0 then
            return "You need " .. l_Value_0 .. " Moon Charms to Generate a Moon Amulet (" .. v2 .. "/" .. l_Value_0 .. ").", "Red", true, true;
        else
            return "Spend " .. l_Value_0 .. " Moon Charms to Generate a Moon Amulet", nil, false;
        end;
    end;
end;