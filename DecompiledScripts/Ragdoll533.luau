local v0 = {};
local _ = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local _ = game:GetService("CollectionService");
local _ = game:GetService("StarterGui");
local _ = require(script:WaitForChild("RigTypes"));
if l_RunService_0:IsServer() then
    return;
else
    script:WaitForChild("Event").OnClientEvent:Connect(function(v6, v7, v8) --[[ Line: 159 ]]
        if v6 then
            local l_Head_0 = v7:FindFirstChild("Head");
            if l_Head_0 then
                workspace.CurrentCamera.CameraSubject = l_Head_0;
            end;
        end;
        v8:ChangeState(Enum.HumanoidStateType.Physics);
    end);
    v0.Activate = function(_) --[[ Line: 172 ]] --[[ Name: Activate ]]
        error("Ragdoll::Activate cannot be used from the client", 2);
    end;
    v0.SetPlayerDefault = function(_) --[[ Line: 176 ]] --[[ Name: SetPlayerDefault ]]
        error("Ragdoll::SetPlayerDefault cannot be used from the client", 2);
    end;
    return v0;
end;