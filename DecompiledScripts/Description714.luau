return function(v0) --[[ Line: 1 ]] --[[ Name: getDesc ]]
    local _ = require(game.ReplicatedStorage.StatTools);
    local l_Parent_0 = script.Parent;
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    local v4 = nil;
    local l_Children_0 = l_Parent_0.Buyers:GetChildren();
    for _, v7 in ipairs(l_Children_0) do
        if v7.Value == l_LocalPlayer_0 then
            v4 = true;
            break;
        end;
    end;
    if v4 then
        return l_Parent_0.Name .. " (Already Owned)";
    elseif l_Parent_0:FindFirstChild("OnePerServer") and l_Parent_0:FindFirstChild("BuyerName") then
        local l_Value_0 = l_Parent_0.BuyerName.Value;
        return l_Parent_0.Name .. " (Bought By " .. l_Value_0 .. ")";
    else
        local v9 = require(l_Parent_0.Cost)(v0);
        local v10 = require(game.ReplicatedStorage.NumberCommas);
        return l_Parent_0.Name .. " (" .. v10(v9.Amount) .. " Bricks \240\159\167\177)";
    end;
end;