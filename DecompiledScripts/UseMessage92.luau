local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
local v1 = (require(game.ReplicatedStorage.NumberCommas)(l_Value_0) .. " Honey") .. " to Play " .. script.Parent.Name;
local v2 = "Spend " .. v1;
local v3 = "You need " .. v1;
return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    -- upvalues: l_Value_0 (copy), v2 (copy), v3 (copy)
    local v4 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v4 then
        return "";
    elseif v4.Honey >= l_Value_0 then
        return v2, nil, false;
    else
        return v3, "Red", true;
    end;
end;