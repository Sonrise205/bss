return function() --[[ Line: 3 ]]
    if not game:GetService("Players").LocalPlayer then
        return;
    else
        local v0 = require(game.ReplicatedStorage.LocalCameraTools);
        local v1 = v0.GetActiveCamState();
        local v2 = require(game.ReplicatedStorage.Activatables);
        if v1 ~= "XmasTree" then
            v0.SetActiveCamState("XmasTree");
            v2.SetTargetOverride(script.Parent, "Toys");
            return;
        else
            v0.SetActiveCamState("Default");
            v2.SetTargetOverride(nil);
            return;
        end;
    end;
end;