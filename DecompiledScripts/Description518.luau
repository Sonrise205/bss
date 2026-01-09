return function(v0) --[[ Line: 1 ]] --[[ Name: getDesc ]]
    local v1 = require(game.ReplicatedStorage.StatTools);
    local l_Parent_0 = script.Parent;
    if not v1.CheckReqs(v0, require(script.Parent.Requirements)) then
        return l_Parent_0.Name .. " (Already Owned)";
    elseif l_Parent_0:FindFirstChild("BuyerName") then
        local l_Value_0 = l_Parent_0.BuyerName.Value;
        return l_Parent_0.Name .. " (Bought By " .. l_Value_0 .. ")";
    else
        local v4 = require(l_Parent_0.Cost)(v0);
        local v5 = require(game.ReplicatedStorage.NumberCommas);
        return l_Parent_0.Name .. " (" .. v5(v4.Amount) .. " Bricks \240\159\167\177)";
    end;
end;