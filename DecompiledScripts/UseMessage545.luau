return function() --[[ Line: 2 ]] --[[ Name: getMsg ]]
    local v0 = require(game.ReplicatedStorage.ClientStatCache):Get();
    local v1 = v0.Totals.ToyUses[script.Parent.Name];
    local v2 = nil;
    v2 = if script.Parent:FindFirstChild("DisplayName") then script.Parent.DisplayName.Value else script.Parent.Name;
    if v1 and v1 > 0 then
        return "You Already Opened the " .. v2, "Red", true, true;
    else
        local v3 = v0.Eggs.Xmas2025Tracker or 0;
        local l_Value_0 = script.Parent.DecoCount.Value;
        local v5 = "Open the " .. v2;
        if l_Value_0 <= v3 then
            return v5;
        else
            local v6 = "Help " .. tostring(l_Value_0) .. " Character";
            if l_Value_0 > 1 then
                v6 = v6 .. "s";
            end;
            return v6 .. " Prepare for Beesmas to " .. v5 .. " (" .. v3 .. "/" .. l_Value_0 .. ")", "Red", true, true;
        end;
    end;
end;