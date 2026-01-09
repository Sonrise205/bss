local v0 = {};
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v5 = l_LocalPlayer_0.Character or l_LocalPlayer_0.CharacterAdded:Wait();
local l_HumanoidRootPart_0 = v5:WaitForChild("HumanoidRootPart");
local l_Humanoid_0 = v5.Humanoid;
local l_CurrentCamera_0 = workspace.CurrentCamera;
local l_Parent_0 = script.Parent;
uis = game:GetService("UserInputService");
ismobile = uis.TouchEnabled;
l_Parent_0.Visible = ismobile;
local v10 = {
    OFF = "rbxasset://textures/ui/mouseLock_off@2x.png", 
    ON = "rbxasset://textures/ui/mouseLock_on@2x.png"
};
local v11 = false;
local v12 = CFrame.new(1.7, 0, 0);
local v13 = CFrame.new(-1.7, 0, 0);
local function _(v14) --[[ Line: 27 ]] --[[ Name: UpdateImage ]]
    -- upvalues: l_Parent_0 (copy), v10 (copy)
    l_Parent_0.Image = v10[v14];
end;
local function _(v16) --[[ Line: 30 ]] --[[ Name: UpdateAutoRotate ]]
    -- upvalues: l_Humanoid_0 (copy)
    l_Humanoid_0.AutoRotate = v16;
end;
local _ = function(_, v19) --[[ Line: 33 ]] --[[ Name: GetUpdatedCameraCFrame ]]
    -- upvalues: l_HumanoidRootPart_0 (copy)
    return CFrame.new(l_HumanoidRootPart_0.Position, (Vector3.new(v19.CFrame.LookVector.X * 900000, l_HumanoidRootPart_0.Position.Y, v19.CFrame.LookVector.Z * 900000)));
end;
local _ = function() --[[ Line: 37 ]] --[[ Name: EnableShiftlock ]]
    -- upvalues: l_Humanoid_0 (copy), l_Parent_0 (copy), v10 (copy), l_HumanoidRootPart_0 (copy), l_CurrentCamera_0 (copy), v12 (copy)
    l_Humanoid_0.AutoRotate = false;
    l_Parent_0.Image = v10.ON;
    local l_l_HumanoidRootPart_0_0 = l_HumanoidRootPart_0;
    local _ = l_HumanoidRootPart_0;
    local l_l_CurrentCamera_0_0 = l_CurrentCamera_0;
    l_l_HumanoidRootPart_0_0.CFrame = CFrame.new(l_HumanoidRootPart_0.Position, (Vector3.new(l_l_CurrentCamera_0_0.CFrame.LookVector.X * 900000, l_HumanoidRootPart_0.Position.Y, l_l_CurrentCamera_0_0.CFrame.LookVector.Z * 900000)));
    l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v12;
end;
local function _() --[[ Line: 43 ]] --[[ Name: DisableShiftlock ]]
    -- upvalues: l_Humanoid_0 (copy), l_Parent_0 (copy), v10 (copy), l_CurrentCamera_0 (copy), v13 (copy), v11 (ref)
    l_Humanoid_0.AutoRotate = true;
    l_Parent_0.Image = v10.OFF;
    l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v13;
    pcall(function() --[[ Line: 47 ]]
        -- upvalues: v11 (ref)
        v11:Disconnect();
        v11 = nil;
    end);
end;
l_Parent_0.Image = v10.OFF;
v11 = false;
ShiftLock = function() --[[ Line: 54 ]] --[[ Name: ShiftLock ]]
    -- upvalues: v11 (ref), l_RunService_0 (copy), l_Humanoid_0 (copy), l_Parent_0 (copy), v10 (copy), l_HumanoidRootPart_0 (copy), l_CurrentCamera_0 (copy), v12 (copy), v13 (copy)
    if not v11 then
        v11 = l_RunService_0.RenderStepped:Connect(function() --[[ Line: 56 ]]
            -- upvalues: l_Humanoid_0 (ref), l_Parent_0 (ref), v10 (ref), l_HumanoidRootPart_0 (ref), l_CurrentCamera_0 (ref), v12 (ref)
            l_Humanoid_0.AutoRotate = false;
            l_Parent_0.Image = v10.ON;
            local l_l_HumanoidRootPart_0_2 = l_HumanoidRootPart_0;
            local _ = l_HumanoidRootPart_0;
            local l_l_CurrentCamera_0_1 = l_CurrentCamera_0;
            l_l_HumanoidRootPart_0_2.CFrame = CFrame.new(l_HumanoidRootPart_0.Position, (Vector3.new(l_l_CurrentCamera_0_1.CFrame.LookVector.X * 900000, l_HumanoidRootPart_0.Position.Y, l_l_CurrentCamera_0_1.CFrame.LookVector.Z * 900000)));
            l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v12;
        end);
        return;
    else
        l_Humanoid_0.AutoRotate = true;
        l_Parent_0.Image = v10.OFF;
        l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v13;
        pcall(function() --[[ Line: 47 ]]
            -- upvalues: v11 (ref)
            v11:Disconnect();
            v11 = nil;
        end);
        return;
    end;
end;
local _ = l_ContextActionService_0:BindAction("ShiftLOCK", ShiftLock, false, "On");
l_ContextActionService_0:SetPosition("ShiftLOCK", UDim2.new(0.8, 0, 0.8, 0));
l_Parent_0.MouseButton1Click:Connect(function() --[[ Line: 65 ]]
    -- upvalues: v11 (ref), l_RunService_0 (copy), l_Humanoid_0 (copy), l_Parent_0 (copy), v10 (copy), l_HumanoidRootPart_0 (copy), l_CurrentCamera_0 (copy), v12 (copy), v13 (copy)
    if not v11 then
        v11 = l_RunService_0.RenderStepped:Connect(function() --[[ Line: 67 ]]
            -- upvalues: l_Humanoid_0 (ref), l_Parent_0 (ref), v10 (ref), l_HumanoidRootPart_0 (ref), l_CurrentCamera_0 (ref), v12 (ref)
            l_Humanoid_0.AutoRotate = false;
            l_Parent_0.Image = v10.ON;
            local l_l_HumanoidRootPart_0_4 = l_HumanoidRootPart_0;
            local _ = l_HumanoidRootPart_0;
            local l_l_CurrentCamera_0_2 = l_CurrentCamera_0;
            l_l_HumanoidRootPart_0_4.CFrame = CFrame.new(l_HumanoidRootPart_0.Position, (Vector3.new(l_l_CurrentCamera_0_2.CFrame.LookVector.X * 900000, l_HumanoidRootPart_0.Position.Y, l_l_CurrentCamera_0_2.CFrame.LookVector.Z * 900000)));
            l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v12;
        end);
        return;
    else
        l_Humanoid_0.AutoRotate = true;
        l_Parent_0.Image = v10.OFF;
        l_CurrentCamera_0.CFrame = l_CurrentCamera_0.CFrame * v13;
        pcall(function() --[[ Line: 47 ]]
            -- upvalues: v11 (ref)
            v11:Disconnect();
            v11 = nil;
        end);
        return;
    end;
end);
return v0;