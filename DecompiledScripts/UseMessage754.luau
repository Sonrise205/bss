local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
return function() --[[ Line: 5 ]] --[[ Name: getMsg ]]
    -- upvalues: l_Value_0 (copy)
    local v1 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v1 then
        return "";
    else
        local v2 = v1.Eggs.Stinger or 0;
        if require(game.ReplicatedStorage.StatTools).HasEventBee(v1, "Vicious") then
            return "You've Already Claimed a Vicious Bee", "Red", true, true;
        elseif v2 < l_Value_0 then
            return "Turn in " .. l_Value_0 .. " Stingers to Claim a Vicious Bee (" .. v2 .. "/" .. l_Value_0 .. ")", "Red", true, true;
        else
            return "Turn in " .. l_Value_0 .. " Stingers to Claim a Vicious Bee", nil, false;
        end;
    end;
end;