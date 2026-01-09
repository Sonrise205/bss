local v0 = require(game.ReplicatedStorage.CameraTools);
local l_Init_0 = script:WaitForChild("Init");
local l_Update_0 = script:WaitForChild("Update");
l_Init_0.OnInvoke = function(_, _) --[[ Line: 6 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v0 (copy)
    v0.CameraType = "Custom";
end;
l_Update_0.OnInvoke = function(v5, v6) --[[ Line: 11 ]] --[[ Name: OnInvoke ]]
    if v5.Character then
        local l_Humanoid_0 = v5.Character:FindFirstChild("Humanoid");
        if l_Humanoid_0 ~= nil then
            v6.CameraSubject = l_Humanoid_0;
        end;
        return;
    elseif script.Parent.Shop.ActiveShop.Value ~= nil then
        return "Shop";
    else
        return;
    end;
end;