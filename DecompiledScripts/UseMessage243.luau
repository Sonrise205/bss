local l_Value_0 = script.Parent:WaitForChild("GiftedReq").Value;
local l_Value_1 = script.Parent:WaitForChild("CostAmount").Value;
local v2 = " to Generate a " .. script.Parent:WaitForChild("AmuletType").Value .. ".";
local v3 = (require(game.ReplicatedStorage.NumberCommas)(l_Value_1) .. " Honey") .. v2;
local v4 = "Spend " .. v3;
local v5 = "Discover " .. l_Value_0 .. " Gifted Bee Types" .. v2;
local v6 = "You need " .. v3;
return function() --[[ Line: 18 ]] --[[ Name: getMsg ]]
    -- upvalues: l_Value_0 (copy), v5 (copy), l_Value_1 (copy), v6 (copy), v4 (copy)
    local v7 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v7 then
        return "";
    else
        local v8 = require(game.ReplicatedStorage.StatTools).GetDiscoveredGiftedTypesCount(v7);
        if v8 < l_Value_0 then
            return v5 .. " (" .. v8 .. "/" .. l_Value_0 .. ")", "Red", true, true;
        elseif v7.Honey < l_Value_1 then
            return v6, "Red", true, true;
        else
            return v4, nil, false;
        end;
    end;
end;