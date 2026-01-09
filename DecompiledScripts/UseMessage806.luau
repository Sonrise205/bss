local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
local v1 = l_Value_0 .. " Ticket";
if l_Value_0 > 1 then
    v1 = v1 .. "s";
end;
v1 = v1 .. " to Use the " .. script.Parent.Name;
local v2 = "Spend " .. v1;
local v3 = "You need " .. v1;
local l_Capacity_0 = require(game.ReplicatedStorage.EggTypes).Get("RoboPass").Capacity;
return function() --[[ Line: 16 ]] --[[ Name: getMsg ]]
    -- upvalues: l_Capacity_0 (copy), l_Value_0 (copy), v2 (copy), v3 (copy)
    local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v5 then
        return "";
    elseif v5.Eggs.RoboPass and v5.Eggs.RoboPass >= l_Capacity_0 then
        return "You Already Have " .. l_Capacity_0 .. " or More Robo Passes", "Red", true, true;
    else
        local l_Ticket_0 = v5.Eggs.Ticket;
        if l_Ticket_0 == nil then
            l_Ticket_0 = 0;
        end;
        if l_Value_0 <= l_Ticket_0 then
            return v2, nil, false;
        else
            return v3, "Red", true;
        end;
    end;
end;