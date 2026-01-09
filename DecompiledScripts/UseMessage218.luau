local l_Value_0 = script.Parent:WaitForChild("CostAmount").Value;
local l_Value_1 = script.Parent:WaitForChild("CostType").Value;
local v2 = l_Value_0 .. " Ant Pass";
if l_Value_0 > 1 then
    v2 = v2 .. "s";
end;
v2 = v2 .. " to Play the " .. script.Parent.Name;
local v3 = "Spend " .. v2;
local v4 = "You need " .. v2;
return function() --[[ Line: 14 ]] --[[ Name: getMsg ]]
    -- upvalues: l_Value_1 (copy), l_Value_0 (copy), v3 (copy), v4 (copy)
    if require(game.ReplicatedStorage.ClientStatTools).CheckIfRoboBearChallengeRoundIsRunning() then
        return "You Can't Use This During a Robo Bear Challenge Round", "Red", true, true;
    else
        local v5 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v5 then
            return "";
        else
            local v6 = v5.Eggs[l_Value_1];
            if v6 == nil then
                v6 = 0;
            end;
            if l_Value_0 <= v6 then
                return v3, nil, false;
            else
                return v4, "Red", true;
            end;
        end;
    end;
end;