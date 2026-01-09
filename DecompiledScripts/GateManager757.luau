local v0 = {};
local l_Children_0 = game:GetService("Workspace"):WaitForChild("Gates"):GetChildren();
v0.UpdateGateColors = function() --[[ Line: 9 ]] --[[ Name: UpdateGateColors ]]
    -- upvalues: l_Children_0 (copy)
    local v2 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v2 then
        return;
    else
        local v3 = require(game.ReplicatedStorage.StatReqs);
        for _, v5 in ipairs(l_Children_0) do
            local l_Requirements_0 = require(v5:FindFirstChild("Requirements"));
            local v7 = v3.Check(v2, l_Requirements_0);
            if v5:FindFirstChild("Door") then
                local l_Door_0 = v5.Door;
                l_Door_0.CanCollide = not v7;
                if not l_Door_0:FindFirstChild("DefaultTransparency") then
                    if v7 then
                        l_Door_0.Color = Color3.fromRGB(0, 255, 0);
                        l_Door_0.Transparency = 0.5;
                    else
                        l_Door_0.Color = Color3.fromRGB(255, 0, 0);
                        l_Door_0.Transparency = 0.1;
                    end;
                end;
            end;
            local l_LockDisplay_0 = v5:FindFirstChild("LockDisplay");
            if l_LockDisplay_0 then
                if v7 then
                    l_LockDisplay_0.Decal.Transparency = 1;
                else
                    l_LockDisplay_0.Decal.Transparency = 0;
                end;
            end;
        end;
        return;
    end;
end;
return v0;