local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
return function() --[[ Line: 5 ]] --[[ Name: getMsg ]]
    -- upvalues: l_Value_0 (copy)
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v1 then
        return "";
    else
        local v2 = v1.Eggs.Gumdrops or 0;
        if require(game.ReplicatedStorage.StatTools).HasEventBee(v1, "Gummy") then
            return "You Already Own a Gummy Bee", "Red", true, true;
        elseif v2 < l_Value_0 then
            return "Combine " .. l_Value_0 .. " Gumdrops into a Gummy Bee (" .. v2 .. "/" .. l_Value_0 .. ")", "Red", true, true;
        else
            return "Combine " .. l_Value_0 .. " Gumdrops into a Gummy Bee", nil, false;
        end;
    end;
end;