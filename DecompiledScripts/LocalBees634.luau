local v0 = {
    GetHideBeesSetting = function() --[[ Line: 5 ]] --[[ Name: GetHideBeesSetting ]]
        return (require(game.ReplicatedStorage.ClientStatCache):Get({
            "Settings", 
            "HideOtherBees"
        }));
    end
};
v0.Init = function() --[[ Line: 13 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    local l_UserId_0 = game:GetService("Players").LocalPlayer.UserId;
    local l_Bees_0 = workspace:FindFirstChild("Bees");
    l_Bees_0.ChildAdded:Connect(function(v3) --[[ Line: 21 ]]
        -- upvalues: v0 (ref), l_Bees_0 (copy), l_UserId_0 (copy)
        if v0.GetHideBeesSetting() then
            wait(0.1);
            if v3.Parent == l_Bees_0 then
                local l_OwnerId_0 = v3:FindFirstChild("OwnerId");
                if l_OwnerId_0 and l_OwnerId_0.Value ~= l_UserId_0 then
                    v3.Parent = game.ReplicatedStorage.LocalBeePartContainer;
                end;
            end;
        end;
    end);
    if v0.GetHideBeesSetting() then
        v0.HideOtherPlayersBees();
    end;
end;
v0.HideOtherPlayersBees = function() --[[ Line: 52 ]] --[[ Name: HideOtherPlayersBees ]]
    local l_UserId_1 = game:GetService("Players").LocalPlayer.UserId;
    local v6 = require(game.ReplicatedStorage.LocalAnimation.LocalBees).GetOwnerBeeArrays();
    for v7, v8 in pairs(v6) do
        if v7 ~= l_UserId_1 then
            for _, v10 in ipairs(v8) do
                if v10.FlyingEntity then
                    v10.FlyingEntity:Destroy();
                end;
            end;
        end;
    end;
end;
v0.RevealOtherPlayersBees = function() --[[ Line: 93 ]] --[[ Name: RevealOtherPlayersBees ]]

end;
return v0;