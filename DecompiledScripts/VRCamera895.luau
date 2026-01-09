local l_Players_0 = game:GetService("Players");
local _ = game:GetService("UserInputService");
local l_VRService_0 = game:GetService("VRService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v5 = require(script.Parent);
local v6 = Vector2.new(0, 0);
return function() --[[ Line: 19 ]] --[[ Name: CreateVRCamera ]]
    -- upvalues: v5 (copy), l_VRService_0 (copy), l_ContextActionService_0 (copy), l_LocalPlayer_0 (copy), l_Players_0 (copy), v6 (copy)
    local v7 = v5();
    v7.AllowOcclusion = false;
    local v8 = tick();
    local v9 = true;
    local v10 = nil;
    local v11 = Vector3.new(0, 0, -1, 0);
    local v12 = nil;
    local v13 = 0;
    local v14 = false;
    local l_p_0 = l_VRService_0:GetUserCFrame(Enum.UserCFrame.Head).p;
    local v16 = false;
    local v17 = false;
    local v18 = false;
    local v19 = nil;
    local function _(v20) --[[ Line: 41 ]] --[[ Name: forceSnapTo ]]
        -- upvalues: v9 (ref), v10 (ref), v13 (ref), v14 (ref)
        v9 = true;
        v10 = v20;
        v13 = v13 + 1;
        v14 = false;
    end;
    local function v27(v22, v23, v24) --[[ Line: 48 ]] --[[ Name: onMovementUpdateEvent ]]
        -- upvalues: v19 (ref), v14 (ref), v13 (ref), v9 (ref), v10 (ref), v18 (ref), v17 (ref), v16 (ref)
        if v22 == "targetPoint" then
            v19 = v23;
        end;
        if v22 == "timing" then
            if v14 and 1e999 < v23 then
                v14 = false;
                v13 = v13 + 1;
            end;
            if v23 < 5 and v23 > 0.5 then
                v14 = true;
                v13 = v13 + 1;
                local l_v13_0 = v13;
                local v26 = v23 - 0.5;
                coroutine.wrap(function() --[[ Line: 68 ]]
                    -- upvalues: v26 (copy), v14 (ref), v13 (ref), l_v13_0 (copy), v9 (ref), v10 (ref), v24 (copy)
                    wait(v26);
                    if v14 and v13 == l_v13_0 then
                        v14 = false;
                        v9 = true;
                        v10 = v24;
                    end;
                end)();
                return;
            end;
        elseif v22 == "shortPath" or v22 == "pathFailure" or v22 == "offtrack" and not v18 then
            if v17 then
                v16 = true;
                return;
            else
                v9 = true;
                v10 = v23;
                v13 = v13 + 1;
                v14 = false;
                return;
            end;
        elseif v22 == "force" then
            v16 = false;
            v17 = false;
            v9 = true;
            v10 = nil;
            v13 = v13 + 1;
            v14 = false;
        end;
    end;
    local function v31(_, v29, _) --[[ Line: 91 ]] --[[ Name: onResetCameraAction ]]
        -- upvalues: v18 (ref), v27 (copy)
        if v29 == Enum.UserInputState.Begin then
            v18 = true;
            v27("force", nil, nil);
            return;
        else
            v18 = false;
            return;
        end;
    end;
    local function _(v32) --[[ Line: 100 ]] --[[ Name: bindActions ]]
        -- upvalues: l_ContextActionService_0 (ref), v31 (copy), v18 (ref)
        if v32 then
            l_ContextActionService_0:BindActionAtPriority("ResetCameraVR", v31, false, Enum.ContextActionPriority.Low.Value, Enum.KeyCode.ButtonL2);
            return;
        else
            v18 = false;
            l_ContextActionService_0:UnbindAction("ResetCameraVR");
            return;
        end;
    end;
    local v34 = Vector3.new();
    local function v44(v35) --[[ Line: 110 ]] --[[ Name: onCharacterAdded ]]
        -- upvalues: l_VRService_0 (ref), v17 (ref), v16 (ref), v9 (ref), v10 (ref), v13 (ref), v14 (ref), v34 (ref)
        local l_Humanoid_0 = v35:WaitForChild("Humanoid");
        l_Humanoid_0.StateChanged:connect(function(_, v38) --[[ Line: 113 ]]
            -- upvalues: l_Humanoid_0 (copy), l_VRService_0 (ref), v17 (ref), v16 (ref), v9 (ref), v10 (ref), v13 (ref), v14 (ref)
            local l_CurrentCamera_0 = workspace.CurrentCamera;
            if not l_CurrentCamera_0 or l_CurrentCamera_0.CameraSubject ~= l_Humanoid_0 or not l_VRService_0.VREnabled then
                return;
            elseif v38 == Enum.HumanoidStateType.Jumping then
                v17 = true;
                return;
            elseif v38 == Enum.HumanoidStateType.Landed then
                if v16 then
                    v9 = true;
                    v10 = nil;
                    v13 = v13 + 1;
                    v14 = false;
                    v16 = false;
                end;
                v17 = false;
                return;
            elseif v38 == Enum.HumanoidStateType.Dead then
                v9 = true;
                v10 = nil;
                v13 = v13 + 1;
                v14 = false;
                return;
            else
                if v38 == Enum.HumanoidStateType.Swimming then
                    if v17 and v16 then
                        v9 = true;
                        v10 = nil;
                        v13 = v13 + 1;
                        v14 = false;
                        v16 = false;
                    end;
                    v17 = false;
                end;
                return;
            end;
        end);
        local l_Torso_0 = l_Humanoid_0.Torso;
        l_Torso_0.Changed:connect(function(v41) --[[ Line: 139 ]]
            -- upvalues: l_Humanoid_0 (copy), l_Torso_0 (copy), v34 (ref), v9 (ref), v10 (ref), v13 (ref), v14 (ref)
            local l_CurrentCamera_1 = workspace.CurrentCamera;
            local l_CameraSubject_0 = l_CurrentCamera_1.CameraSubject;
            if (l_CurrentCamera_1 and l_CameraSubject_0 == l_Humanoid_0 and v41 == "CFrame" or v41 == "Position") and (l_Torso_0.Position - v34).magnitude > 5 then
                v9 = true;
                v10 = nil;
                v13 = v13 + 1;
                v14 = false;
            end;
        end);
    end;
    if l_LocalPlayer_0.Character then
        v44(l_LocalPlayer_0.Character);
    end;
    l_LocalPlayer_0.CharacterAdded:connect(v44);
    spawn(function() --[[ Line: 155 ]]
        -- upvalues: v12 (ref), v27 (copy)
        local l_Parent_0 = script.Parent;
        if not l_Parent_0 then
            return;
        else
            local l_Parent_1 = l_Parent_0.Parent;
            if not l_Parent_1 then
                return;
            else
                local l_Parent_2 = l_Parent_1.Parent;
                if not l_Parent_2 then
                    return;
                else
                    v12 = l_Parent_2:WaitForChild("ControlScript"):WaitForChild("MasterControl"):WaitForChild("VRNavigation"):WaitForChild("MovementUpdate").Event:connect(v27);
                    return;
                end;
            end;
        end;
    end);
    local v48 = nil;
    local function v50() --[[ Line: 174 ]] --[[ Name: onCameraSubjectChanged ]]
        -- upvalues: v9 (ref)
        local l_CurrentCamera_2 = workspace.CurrentCamera;
        if l_CurrentCamera_2 and l_CurrentCamera_2.CameraSubject then
            delay(1, function() --[[ Line: 177 ]]
                -- upvalues: v9 (ref)
                v9 = true;
            end);
        end;
    end;
    local function v52() --[[ Line: 181 ]] --[[ Name: onCurrentCameraChanged ]]
        -- upvalues: v48 (ref), v50 (copy), v9 (ref)
        if v48 then
            v48:disconnect();
            v48 = nil;
        end;
        if workspace.CurrentCamera then
            v48 = workspace.CurrentCamera:GetPropertyChangedSignal("CameraSubject"):connect(v50);
            local l_CurrentCamera_3 = workspace.CurrentCamera;
            if l_CurrentCamera_3 and l_CurrentCamera_3.CameraSubject then
                delay(1, function() --[[ Line: 177 ]]
                    -- upvalues: v9 (ref)
                    v9 = true;
                end);
            end;
        end;
    end;
    workspace:GetPropertyChangedSignal("CurrentCamera"):connect(v52);
    if v48 then
        v48:disconnect();
        v48 = nil;
    end;
    if workspace.CurrentCamera then
        v48 = workspace.CurrentCamera:GetPropertyChangedSignal("CameraSubject"):connect(v50);
        local l_CurrentCamera_4 = workspace.CurrentCamera;
        if l_CurrentCamera_4 and l_CurrentCamera_4.CameraSubject then
            delay(1, function() --[[ Line: 177 ]]
                -- upvalues: v9 (ref)
                v9 = true;
            end);
        end;
    end;
    local function v54() --[[ Line: 194 ]] --[[ Name: onVREnabled ]]
        -- upvalues: l_VRService_0 (ref), l_ContextActionService_0 (ref), v31 (copy), v18 (ref)
        if l_VRService_0.VREnabled then
            l_ContextActionService_0:BindActionAtPriority("ResetCameraVR", v31, false, Enum.ContextActionPriority.Low.Value, Enum.KeyCode.ButtonL2);
            return;
        else
            v18 = false;
            l_ContextActionService_0:UnbindAction("ResetCameraVR");
            return;
        end;
    end;
    l_VRService_0:GetPropertyChangedSignal("VREnabled"):connect(v54);
    v7.Update = function(v55) --[[ Line: 199 ]] --[[ Name: Update ]]
        -- upvalues: v8 (ref), l_Players_0 (ref), v19 (ref), v9 (ref), v10 (ref), v34 (ref), v11 (ref), l_p_0 (ref), l_VRService_0 (ref), v6 (ref)
        local v56 = tick();
        local _ = v56 - v8;
        local l_CurrentCamera_5 = workspace.CurrentCamera;
        local v59 = l_CurrentCamera_5 and l_CurrentCamera_5.CameraSubject;
        local l_LocalPlayer_1 = l_Players_0.LocalPlayer;
        local _ = v55:GetSubjectPosition();
        local _ = v55:GetCameraZoom();
        local l_v55_SubjectPosition_1 = v55:GetSubjectPosition();
        local _ = v55:UpdateGamepad();
        if l_v55_SubjectPosition_1 and v19 and (v19 - l_v55_SubjectPosition_1).magnitude < 10 then
            v9 = true;
            v10 = v19;
            v19 = nil;
        end;
        if v59 and v59:IsA("Humanoid") then
            local l_RootPart_0 = v59.RootPart;
            if l_RootPart_0 then
                v34 = l_RootPart_0.Position;
            end;
        end;
        local l_v11_0 = v11;
        if l_v55_SubjectPosition_1 and v9 then
            v9 = false;
            local l_l_v55_SubjectPosition_1_0 = l_v55_SubjectPosition_1;
            if v10 then
                l_l_v55_SubjectPosition_1_0 = Vector3.new(v10.X, l_v55_SubjectPosition_1.Y, v10.Z);
            end;
            l_CurrentCamera_5.Focus = CFrame.new(l_l_v55_SubjectPosition_1_0);
            v10 = nil;
            l_v11_0 = l_CurrentCamera_5:GetRenderCFrame().lookVector;
            l_p_0 = l_VRService_0:GetUserCFrame(Enum.UserCFrame.Head).p;
        end;
        if l_v55_SubjectPosition_1 and l_LocalPlayer_1 and l_CurrentCamera_5 then
            local l_p_1 = l_CurrentCamera_5.Focus.p;
            v55.RotateInput = v6;
            l_v11_0 = (l_v11_0 * Vector3.new(1, 0, 1, 0)).unit;
            l_CurrentCamera_5.CFrame = CFrame.new(l_p_1 - 4 * l_v11_0) + Vector3.new(0, 3, 0, 0) - l_p_0;
            v55.LastCameraTransform = l_CurrentCamera_5.CFrame;
            v55.LastCameraFocus = l_CurrentCamera_5.Focus;
        end;
        v11 = l_v11_0;
        v8 = v56;
    end;
    return v7;
end;