local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
local _ = require(game.ReplicatedStorage.NumberCommas);
local v2 = "Spend " .. "100 Snowflakes" .. " to Play " .. script.Parent.Name;
return function() --[[ Line: 11 ]] --[[ Name: getMsg ]]
    -- upvalues: l_Value_0 (copy), v2 (copy)
    local v3 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v3 then
        return "";
    else
        local v4 = require(game.ReplicatedStorage.ClientStatTools);
        local v5 = {
            {
                Type = "Completed Quests", 
                Quests = {
                    "SpiritBearXmas25"
                }
            }
        };
        if not v4.CheckReqs(v5) then
            return "Looks like you need a membership of some sort to play Winter Memory Match...", "Red", true, true;
        elseif (v3.Eggs.Snowflake or 0) >= l_Value_0 then
            return v2, nil, false;
        else
            return "You need 100 Snowflakes to Play Winter Memory Match", "Red", true;
        end;
    end;
end;