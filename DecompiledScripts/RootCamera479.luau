local l_Players_0 = game:GetService("Players");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_StarterGui_0 = game:GetService("StarterGui");
local l_GuiService_0 = game:GetService("GuiService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_VRService_0 = game:GetService("VRService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v7 = nil;
if l_LocalPlayer_0 then
    v7 = l_Players_0.LocalPlayer:WaitForChild("PlayerGui");
end;
local v8 = false;
local l_Parent_0 = script.Parent;
local l_ShiftLockController_0 = require(l_Parent_0:WaitForChild("ShiftLockController"));
local l_GameSettings_0 = UserSettings().GameSettings;
local function _(v12, v13, v14) --[[ Line: 23 ]] --[[ Name: clamp ]]
    return v13 < v14 and v13 or v14 < v12 and v12 or v14;
end;
local l_atan2_0 = math.atan2;
local function _(v17, v18) --[[ Line: 28 ]] --[[ Name: findAngleBetweenXZVectors ]]
    -- upvalues: l_atan2_0 (copy)
    return (l_atan2_0(v18.X * v17.Z - v18.Z * v17.X, v18.X * v17.X + v18.Z * v17.Z));
end;
local function _(v20) --[[ Line: 32 ]] --[[ Name: IsFinite ]]
    local v21 = false;
    if v20 == v20 then
        v21 = false;
        if v20 ~= 1e999 then
            v21 = v20 ~= -1e999;
        end;
    end;
    return v21;
end;
local v23 = {};
local function v28(v24) --[[ Line: 42 ]] --[[ Name: findPlayerHumanoid ]]
    -- upvalues: v23 (copy)
    local v25 = v24 and v24.Character;
    if v25 then
        local v26 = v23[v24];
        if v26 and v26.Parent == v25 then
            return v26;
        else
            v23[v24] = nil;
            local l_Humanoid_0 = v25:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_0 then
                v23[v24] = l_Humanoid_0;
            end;
            return l_Humanoid_0;
        end;
    else
        return;
    end;
end;
local v29 = Vector2.new(0.2617993877991494, 0);
local v30 = Vector2.new(0.7853981633974483, 0);
local v31 = Vector2.new(0, 0);
local v32 = Vector2.new(7.0685834705770345, 6.283185307179586);
local v33 = Vector2.new(12.566370614359172, 5.969026041820607);
local v34 = true;
local v35 = false;
local v36 = nil;
local v37 = false;
local function v39(v38) --[[ Line: 95 ]] --[[ Name: layoutGestureArea ]]
    -- upvalues: v36 (ref), v37 (ref)
    if v36 and not v37 then
        if v38 then
            v36.Size = UDim2.new(1, 0, 0.6, 0);
            v36.Position = UDim2.new(0, 0, 0, 0);
            return;
        else
            v36.Size = UDim2.new(1, 0, 0.5, -18);
            v36.Position = UDim2.new(0, 0, 0, 0);
        end;
    end;
end;
local function v47(v40) --[[ Line: 108 ]] --[[ Name: OnCharacterAdded ]]
    -- upvalues: l_UserInputService_0 (copy), l_LocalPlayer_0 (copy), v7 (ref), v36 (ref), v37 (ref), v39 (copy), v8 (ref)
    if l_UserInputService_0.TouchEnabled then
        for _, v42 in ipairs(l_LocalPlayer_0.Character:GetChildren()) do
            if v42:IsA("Tool") then
                IsAToolEquipped = true;
            end;
        end;
        v40.ChildAdded:Connect(function(v43) --[[ Line: 115 ]]
            if v43:IsA("Tool") then
                IsAToolEquipped = true;
            end;
        end);
        v40.ChildRemoved:Connect(function(v44) --[[ Line: 120 ]]
            if v44:IsA("Tool") then
                IsAToolEquipped = false;
            end;
        end);
        if v7 then
            local l_TouchGui_0 = v7:FindFirstChild("TouchGui");
            if l_TouchGui_0 and l_TouchGui_0:WaitForChild("GestureArea", 0.5) then
                v36 = l_TouchGui_0.GestureArea;
                v37 = true;
                return;
            else
                v37 = false;
                local l_ScreenGui_0 = Instance.new("ScreenGui");
                l_ScreenGui_0.Name = "GestureArea";
                l_ScreenGui_0.Parent = v7;
                v36 = Instance.new("Frame");
                v36.BackgroundTransparency = 1;
                v36.Visible = true;
                v36.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
                v39(v8);
                v36.Parent = l_ScreenGui_0;
            end;
        end;
    end;
end;
if l_LocalPlayer_0 then
    if l_LocalPlayer_0.Character ~= nil then
        v47(l_LocalPlayer_0.Character);
    end;
    l_LocalPlayer_0.CharacterAdded:connect(function(v48) --[[ Line: 152 ]]
        -- upvalues: v47 (copy)
        v47(v48);
    end);
end;
local function _(v49, v50) --[[ Line: 158 ]] --[[ Name: positionIntersectsGuiObject ]]
    if v49.X < v50.AbsolutePosition.X + v50.AbsoluteSize.X and v49.X > v50.AbsolutePosition.X and v49.Y < v50.AbsolutePosition.Y + v50.AbsoluteSize.Y and v49.Y > v50.AbsolutePosition.Y then
        return true;
    else
        return false;
    end;
end;
local function _(v52) --[[ Line: 168 ]] --[[ Name: GetRenderCFrame ]]
    return v52:GetRenderCFrame();
end;
return function() --[[ Line: 172 ]] --[[ Name: CreateCamera ]]
    -- upvalues: v8 (ref), l_StarterGui_0 (copy), v29 (copy), v30 (copy), v31 (copy), v7 (ref), l_UserInputService_0 (copy), v39 (copy), l_ShiftLockController_0 (copy), l_Players_0 (copy), v28 (copy), l_VRService_0 (copy), l_GameSettings_0 (copy), l_Parent_0 (copy), v32 (copy), l_atan2_0 (copy), v35 (ref), v33 (copy), l_ContextActionService_0 (copy), l_GuiService_0 (copy), v23 (copy), v34 (ref), l_LocalPlayer_0 (copy)
    local v54 = {};
    local v55 = Vector3.new(0, 2, 0, 0);
    v54.GetActivateValue = function(_) --[[ Line: 175 ]] --[[ Name: GetActivateValue ]]
        return 0.7;
    end;
    v54.IsPortraitMode = function(_) --[[ Line: 179 ]] --[[ Name: IsPortraitMode ]]
        -- upvalues: v8 (ref)
        return v8;
    end;
    v54.GetRotateAmountValue = function(_, v59) --[[ Line: 183 ]] --[[ Name: GetRotateAmountValue ]]
        -- upvalues: l_StarterGui_0 (ref), v29 (ref), v30 (ref), v31 (ref)
        v59 = v59 or l_StarterGui_0:GetCore("VRRotationIntensity");
        if v59 then
            if v59 == "Low" then
                return v29;
            elseif v59 == "High" then
                return v30;
            end;
        end;
        return v31;
    end;
    v54.GetRepeatDelayValue = function(_, v61) --[[ Line: 194 ]] --[[ Name: GetRepeatDelayValue ]]
        -- upvalues: l_StarterGui_0 (ref)
        v61 = v61 or l_StarterGui_0:GetCore("VRRotationIntensity");
        if v61 then
            if v61 == "Low" then
                return 0.1;
            elseif v61 == "High" then
                return 0.4;
            end;
        end;
        return 0;
    end;
    v54.ShiftLock = false;
    v54.Enabled = false;
    local v62 = false;
    local v63 = false;
    local v64 = false;
    v54.RotateInput = v31;
    v54.DefaultZoom = 12.5;
    v54.activeGamepad = nil;
    local v65 = {};
    v54.lastSubject = nil;
    v54.lastSubjectPosition = Vector3.new(0, 5, 0, 0);
    local v66 = 0;
    local v67 = {};
    local v68 = false;
    local v69 = nil;
    local function _() --[[ Line: 226 ]] --[[ Name: getDynamicThumbstickFrame ]]
        -- upvalues: v69 (ref), v7 (ref)
        if v69 and v69:IsDescendantOf(game) then
            return v69;
        else
            local l_TouchGui_1 = v7:FindFirstChild("TouchGui");
            if not l_TouchGui_1 then
                return nil;
            else
                local l_TouchControlFrame_0 = l_TouchGui_1:FindFirstChild("TouchControlFrame");
                if not l_TouchControlFrame_0 then
                    return nil;
                else
                    v69 = l_TouchControlFrame_0:FindFirstChild("DynamicThumbstickFrame");
                    return v69;
                end;
            end;
        end;
    end;
    local v73 = nil;
    local v74 = nil;
    local function v78() --[[ Line: 244 ]] --[[ Name: onWorkspaceCameraChanged ]]
        -- upvalues: l_UserInputService_0 (ref), v73 (ref), v8 (ref), v39 (ref)
        if l_UserInputService_0.TouchEnabled then
            if v73 then
                v73:Disconnect();
                v73 = nil;
            end;
            local l_CurrentCamera_0 = workspace.CurrentCamera;
            if l_CurrentCamera_0 then
                local l_ViewportSize_0 = l_CurrentCamera_0.ViewportSize;
                v8 = l_ViewportSize_0.X < l_ViewportSize_0.Y;
                v39(v8);
                DefaultZoom = v8 and 25 or 12.5;
                do
                    local l_l_ViewportSize_0_0 = l_ViewportSize_0;
                    v73 = l_CurrentCamera_0:GetPropertyChangedSignal("ViewportSize"):Connect(function() --[[ Line: 256 ]]
                        -- upvalues: l_l_ViewportSize_0_0 (ref), l_CurrentCamera_0 (copy), v8 (ref), v39 (ref)
                        l_l_ViewportSize_0_0 = l_CurrentCamera_0.ViewportSize;
                        v8 = l_l_ViewportSize_0_0.X < l_l_ViewportSize_0_0.Y;
                        v39(v8);
                        DefaultZoom = v8 and 25 or 12.5;
                    end);
                end;
            end;
        end;
    end;
    v74 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(v78);
    if workspace.CurrentCamera then
        v78();
    end;
    v54.GetShiftLock = function(_) --[[ Line: 271 ]] --[[ Name: GetShiftLock ]]
        -- upvalues: l_ShiftLockController_0 (ref)
        return l_ShiftLockController_0:IsShiftLocked();
    end;
    v54.GetHumanoid = function(_) --[[ Line: 275 ]] --[[ Name: GetHumanoid ]]
        -- upvalues: l_Players_0 (ref), v28 (ref)
        local l_LocalPlayer_1 = l_Players_0.LocalPlayer;
        return v28(l_LocalPlayer_1);
    end;
    v54.GetHumanoidRootPart = function(_) --[[ Line: 280 ]] --[[ Name: GetHumanoidRootPart ]]
        -- upvalues: v54 (copy)
        local l_v54_Humanoid_0 = v54:GetHumanoid();
        return l_v54_Humanoid_0 and l_v54_Humanoid_0.Torso;
    end;
    v54.GetRenderCFrame = function(_, v85) --[[ Line: 285 ]] --[[ Name: GetRenderCFrame ]]
        local _ = v85:GetRenderCFrame();
    end;
    local l_Dead_0 = Enum.HumanoidStateType.Dead;
    local function _(v88, v89) --[[ Line: 292 ]] --[[ Name: getHumanoidPartToFollow ]]
        -- upvalues: l_Dead_0 (copy)
        if v89 == l_Dead_0 then
            local l_Parent_1 = v88.Parent;
            if l_Parent_1 then
                return l_Parent_1:FindFirstChild("Head") or v88.Torso;
            else
                return v88.Torso;
            end;
        else
            return v88.Torso;
        end;
    end;
    local _ = Enum.HumanoidStateType.Dead;
    v54.GetSubjectPosition = function(_) --[[ Line: 307 ]] --[[ Name: GetSubjectPosition ]]
        -- upvalues: l_VRService_0 (ref), l_Dead_0 (copy), v54 (copy), v55 (ref), v8 (ref)
        local v94 = nil;
        local l_CurrentCamera_1 = workspace.CurrentCamera;
        local v96 = l_CurrentCamera_1 and l_CurrentCamera_1.CameraSubject;
        if v96 then
            if v96:IsA("Humanoid") then
                local l_v96_State_0 = v96:GetState();
                if l_VRService_0.VREnabled and l_v96_State_0 == l_Dead_0 and v96 == v54.lastSubject then
                    v94 = v54.lastSubjectPosition;
                else
                    local v98;
                    if l_v96_State_0 == l_Dead_0 then
                        local l_Parent_2 = v96.Parent;
                        v98 = if l_Parent_2 then l_Parent_2:FindFirstChild("Head") or v96.Torso else v96.Torso;
                    else
                        v98 = v96.Torso;
                    end;
                    if v98 and v98:IsA("BasePart") then
                        local l_v98_RenderCFrame_0 = v98:GetRenderCFrame();
                        local v101 = Vector3.new(0, 0, 0, 0);
                        if l_v96_State_0 ~= l_Dead_0 then
                            v101 = v96.RigType == Enum.HumanoidRigType.R15 and v55 or Vector3.new(0, 1.5, 0, 0);
                        end;
                        if v8 then
                            v101 = v101 + Vector3.new(0, 2, 0, 0);
                        end;
                        v94 = l_v98_RenderCFrame_0.p + l_v98_RenderCFrame_0:vectorToWorldSpace(v101 + v96.CameraOffset);
                    end;
                end;
            elseif v96:IsA("VehicleSeat") then
                local l_v96_RenderCFrame_0 = v96:GetRenderCFrame();
                local v103 = Vector3.new(0, 5, 0, 0);
                if l_VRService_0.VREnabled then
                    v103 = Vector3.new(0, 4, 0, 0);
                end;
                v94 = l_v96_RenderCFrame_0.p + l_v96_RenderCFrame_0:vectorToWorldSpace(v103);
            elseif v96:IsA("SkateboardPlatform") then
                v94 = v96:GetRenderCFrame().p + Vector3.new(0, 5, 0, 0);
            elseif v96:IsA("BasePart") then
                v94 = v96:GetRenderCFrame().p;
            elseif v96:IsA("Model") then
                v94 = v96:GetModelCFrame().p;
            end;
        end;
        v54.lastSubject = v96;
        v54.lastSubjectPosition = v94;
        return v94;
    end;
    v54.ResetCameraLook = function(_) --[[ Line: 355 ]] --[[ Name: ResetCameraLook ]]

    end;
    v54.GetCameraLook = function(_) --[[ Line: 358 ]] --[[ Name: GetCameraLook ]]
        return workspace.CurrentCamera and workspace.CurrentCamera.CoordinateFrame.lookVector or Vector3.new(0, 0, 1, 0);
    end;
    v54.GetCameraZoom = function(_) --[[ Line: 362 ]] --[[ Name: GetCameraZoom ]]
        -- upvalues: v54 (copy), l_Players_0 (ref)
        local v107 = false;
        if v54.currentZoom == nil then
            local l_LocalPlayer_2 = l_Players_0.LocalPlayer;
            local l_v54_0 = v54;
            local v110;
            if l_LocalPlayer_2 then
                local l_CameraMinZoomDistance_0 = l_LocalPlayer_2.CameraMinZoomDistance;
                local l_CameraMaxZoomDistance_0 = l_LocalPlayer_2.CameraMaxZoomDistance;
                local l_DefaultZoom_0 = v54.DefaultZoom;
                v110 = l_CameraMaxZoomDistance_0 < l_DefaultZoom_0 and l_CameraMaxZoomDistance_0 or l_DefaultZoom_0 < l_CameraMinZoomDistance_0 and l_CameraMinZoomDistance_0 or l_DefaultZoom_0;
                v107 = v110;
            end;
            if not v107 then
                v110 = v54.DefaultZoom;
            end;
            v107 = false;
            l_v54_0.currentZoom = v110;
        end;
        return v54.currentZoom;
    end;
    v54.GetCameraActualZoom = function(_) --[[ Line: 370 ]] --[[ Name: GetCameraActualZoom ]]
        local l_CurrentCamera_2 = workspace.CurrentCamera;
        if l_CurrentCamera_2 then
            return (l_CurrentCamera_2.CoordinateFrame.p - l_CurrentCamera_2.Focus.p).magnitude;
        else
            return;
        end;
    end;
    v54.GetCameraHeight = function(_) --[[ Line: 377 ]] --[[ Name: GetCameraHeight ]]
        -- upvalues: l_VRService_0 (ref), v54 (copy)
        if l_VRService_0.VREnabled and not v54:IsInFirstPerson() then
            return 0.25881904510252074 * v54:GetCameraZoom();
        else
            return 0;
        end;
    end;
    v54.ViewSizeX = function(_) --[[ Line: 385 ]] --[[ Name: ViewSizeX ]]
        local v118 = 1024;
        local l_CurrentCamera_3 = workspace.CurrentCamera;
        if l_CurrentCamera_3 then
            v118 = l_CurrentCamera_3.ViewportSize.X;
        end;
        return v118;
    end;
    v54.ViewSizeY = function(_) --[[ Line: 394 ]] --[[ Name: ViewSizeY ]]
        local v121 = 768;
        local l_CurrentCamera_4 = workspace.CurrentCamera;
        if l_CurrentCamera_4 then
            v121 = l_CurrentCamera_4.ViewportSize.Y;
        end;
        return v121;
    end;
    local l_asin_0 = math.asin;
    local l_atan2_1 = math.atan2;
    local l_floor_0 = math.floor;
    local l_max_0 = math.max;
    local l_new_0 = Vector2.new;
    local l_new_1 = Vector3.new;
    local l_Angles_0 = CFrame.Angles;
    local l_new_2 = CFrame.new;
    v54.ScreenTranslationToAngle = function(_, v132) --[[ Line: 414 ]] --[[ Name: ScreenTranslationToAngle ]]
        -- upvalues: v54 (copy), l_new_0 (copy)
        local v133 = v54:ViewSizeX();
        local v134 = v54:ViewSizeY();
        local v135 = v132.x / v133;
        local v136 = v132.y / v134;
        return l_new_0(v135, v136);
    end;
    v54.MouseTranslationToAngle = function(_, v138) --[[ Line: 422 ]] --[[ Name: MouseTranslationToAngle ]]
        -- upvalues: l_new_0 (copy)
        local v139 = v138.x / 1920;
        local v140 = v138.y / 1200;
        return l_new_0(v139, v140);
    end;
    v54.RotateVector = function(_, v142, v143) --[[ Line: 428 ]] --[[ Name: RotateVector ]]
        -- upvalues: l_new_2 (copy), l_Angles_0 (copy), l_new_0 (copy)
        local v144 = l_new_2(Vector3.new(0, 0, 0, 0), v142);
        return (l_Angles_0(0, -v143.x, 0) * v144 * l_Angles_0(-v143.y, 0, 0)).lookVector, l_new_0(v143.x, v143.y);
    end;
    v54.RotateCamera = function(v145, v146, v147) --[[ Line: 434 ]] --[[ Name: RotateCamera ]]
        -- upvalues: l_VRService_0 (ref), l_new_1 (copy), l_asin_0 (copy), l_new_0 (copy)
        if l_VRService_0.VREnabled then
            local v148, v149 = v145:RotateVector(v146, Vector2.new(v147.x, 0));
            return l_new_1(v148.x, 0, v148.z).unit, v149;
        else
            local v150 = l_asin_0(v146.y);
            local v151 = v150 + -1.3962634015954636;
            local v152 = v150 + 1.3962634015954636;
            local l_y_0 = v147.y;
            local v154 = v152 < l_y_0 and v152 or l_y_0 < v151 and v151 or l_y_0;
            return v145:RotateVector(v146, l_new_0(v147.x, v154));
        end;
    end;
    v54.IsInFirstPerson = function(_) --[[ Line: 445 ]] --[[ Name: IsInFirstPerson ]]
        -- upvalues: v62 (ref)
        return v62;
    end;
    v54.UpdateMouseBehavior = function(v156) --[[ Line: 450 ]] --[[ Name: UpdateMouseBehavior ]]
        -- upvalues: l_UserInputService_0 (ref), v62 (ref), l_GameSettings_0 (ref), v63 (ref), v64 (ref)
        if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
            return;
        else
            if l_UserInputService_0.TouchEnabled then

            end;
            if v62 or v156:GetShiftLock() then
                pcall(function() --[[ Line: 475 ]]
                    -- upvalues: l_GameSettings_0 (ref)
                    l_GameSettings_0.RotationType = Enum.RotationType.CameraRelative;
                end);
                if l_UserInputService_0.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
                    l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.LockCenter;
                    return;
                end;
            else
                pcall(function() --[[ Line: 480 ]]
                    -- upvalues: l_GameSettings_0 (ref)
                    l_GameSettings_0.RotationType = Enum.RotationType.MovementRelative;
                end);
                if v63 or v64 then
                    l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;
                    return;
                else
                    l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.Default;
                end;
            end;
            return;
        end;
    end;
    v54.ZoomCamera = function(v157, v158) --[[ Line: 489 ]] --[[ Name: ZoomCamera ]]
        -- upvalues: l_Players_0 (ref), v54 (copy), v62 (ref), l_ShiftLockController_0 (ref)
        local l_LocalPlayer_3 = l_Players_0.LocalPlayer;
        if l_LocalPlayer_3 then
            if l_LocalPlayer_3.CameraMode == Enum.CameraMode.LockFirstPerson then
                v54.currentZoom = 0;
            else
                local l_v54_1 = v54;
                local l_CameraMinZoomDistance_1 = l_LocalPlayer_3.CameraMinZoomDistance;
                local l_CameraMaxZoomDistance_1 = l_LocalPlayer_3.CameraMaxZoomDistance;
                l_v54_1.currentZoom = l_CameraMaxZoomDistance_1 < v158 and l_CameraMaxZoomDistance_1 or v158 < l_CameraMinZoomDistance_1 and l_CameraMinZoomDistance_1 or v158;
            end;
        end;
        v62 = v157:GetCameraZoom() < 2;
        l_ShiftLockController_0:SetIsInFirstPerson(v62);
        v157:UpdateMouseBehavior();
        return v157:GetCameraZoom();
    end;
    v54.rk4Integrator = function(_, v164, v165, v166) --[[ Line: 509 ]] --[[ Name: rk4Integrator ]]
        -- upvalues: l_max_0 (copy)
        local v167 = v165 < 0 and -1 or 1;
        local _ = function(v168, _) --[[ Line: 511 ]] --[[ Name: acceleration ]]
            -- upvalues: v167 (copy), l_max_0 (ref)
            return v167 * l_max_0(1, v168 / 3.3 + 0.5);
        end;
        local v171 = v167 * l_max_0(1, v164 / 3.3 + 0.5);
        local v172 = v164 + v165 * (v166 / 2);
        local v173 = v165 + v171 * (v166 / 2);
        local v174 = v167 * l_max_0(1, v172 / 3.3 + 0.5);
        local v175 = v164 + v173 * (v166 / 2);
        local v176 = v165 + v174 * (v166 / 2);
        local v177 = v167 * l_max_0(1, v175 / 3.3 + 0.5);
        local v178 = v164 + v176 * v166;
        local v179 = v165 + v177 * v166;
        local v180 = v167 * l_max_0(1, v178 / 3.3 + 0.5);
        return v164 + (v165 + 2 * v173 + 2 * v176 + v179) * (v166 / 6), v165 + (v171 + 2 * v174 + 2 * v177 + v180) * (v166 / 6);
    end;
    v54.ZoomCameraBy = function(v181, v182) --[[ Line: 534 ]] --[[ Name: ZoomCameraBy ]]
        -- upvalues: v54 (copy)
        local l_v54_CameraActualZoom_0 = v54:GetCameraActualZoom();
        if l_v54_CameraActualZoom_0 then
            v181:ZoomCamera((v181:rk4Integrator(l_v54_CameraActualZoom_0, v182, 1)));
        end;
        return v181:GetCameraZoom();
    end;
    v54.ZoomCameraFixedBy = function(v184, v185) --[[ Line: 545 ]] --[[ Name: ZoomCameraFixedBy ]]
        return v184:ZoomCamera(v184:GetCameraZoom() + v185);
    end;
    v54.Update = function(_) --[[ Line: 549 ]] --[[ Name: Update ]]

    end;
    v54.ApplyVRTransform = function(_) --[[ Line: 554 ]] --[[ Name: ApplyVRTransform ]]
        -- upvalues: l_VRService_0 (ref), l_Players_0 (ref), v54 (copy)
        if not l_VRService_0.VREnabled then
            return;
        else
            local l_LocalPlayer_4 = l_Players_0.LocalPlayer;
            if not l_LocalPlayer_4 or not l_LocalPlayer_4.Character or not l_LocalPlayer_4.Character:FindFirstChild("HumanoidRootPart") or not l_LocalPlayer_4.Character.HumanoidRootPart:FindFirstChild("RootJoint") then
                return;
            else
                local l_CameraSubject_0 = workspace.CurrentCamera.CameraSubject;
                local v190 = l_CameraSubject_0 and l_CameraSubject_0:IsA("VehicleSeat");
                if v54:IsInFirstPerson() and not v190 then
                    local l_l_VRService_0_UserCFrame_0 = l_VRService_0:GetUserCFrame(Enum.UserCFrame.Head);
                    local v192 = l_l_VRService_0_UserCFrame_0 - l_l_VRService_0_UserCFrame_0.p;
                    l_LocalPlayer_4.Character.HumanoidRootPart.RootJoint.C0 = CFrame.new(v192:vectorToObjectSpace(l_l_VRService_0_UserCFrame_0.p)) * CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0);
                    return;
                else
                    l_LocalPlayer_4.Character.HumanoidRootPart.RootJoint.C0 = CFrame.new(0, 0, 0, -1, 0, 0, 0, 0, 1, 0, 1, 0);
                    return;
                end;
            end;
        end;
    end;
    local v193 = true;
    local v194 = 0;
    v54.ShouldUseVRRotation = function(_) --[[ Line: 583 ]] --[[ Name: ShouldUseVRRotation ]]
        -- upvalues: l_VRService_0 (ref), v193 (ref), v194 (ref), l_StarterGui_0 (ref)
        if not l_VRService_0.VREnabled then
            return false;
        elseif not v193 and tick() - v194 < 1 then
            return false;
        else
            local l_status_0, l_result_0 = pcall(function() --[[ Line: 589 ]]
                -- upvalues: l_StarterGui_0 (ref)
                return l_StarterGui_0:GetCore("VRRotationIntensity");
            end);
            v193 = l_status_0 and l_result_0 ~= nil;
            v194 = tick();
            return l_status_0 and l_result_0 ~= nil and l_result_0 ~= "Smooth";
        end;
    end;
    v54.GetVRRotationInput = function(v198) --[[ Line: 596 ]] --[[ Name: GetVRRotationInput ]]
        -- upvalues: v31 (ref), l_StarterGui_0 (ref), v66 (ref), v67 (copy)
        local l_v31_0 = v31;
        local l_l_StarterGui_0_Core_0 = l_StarterGui_0:GetCore("VRRotationIntensity");
        local v201 = v198.GamepadPanningCamera or v31;
        local v202 = tick() - v66 >= v198:GetRepeatDelayValue(l_l_StarterGui_0_Core_0);
        if math.abs(v201.x) >= v198:GetActivateValue() then
            if v202 or not v67[Enum.KeyCode.Thumbstick2] then
                local v203 = 1;
                if v201.x < 0 then
                    v203 = -1;
                end;
                l_v31_0 = l_v31_0 + v198:GetRotateAmountValue(l_l_StarterGui_0_Core_0) * v203;
                v67[Enum.KeyCode.Thumbstick2] = true;
            end;
        elseif math.abs(v201.x) < v198:GetActivateValue() - 0.1 then
            v67[Enum.KeyCode.Thumbstick2] = nil;
        end;
        if v198.TurningLeft then
            if v202 or not v67[Enum.KeyCode.Left] then
                l_v31_0 = l_v31_0 - v198:GetRotateAmountValue(l_l_StarterGui_0_Core_0);
                v67[Enum.KeyCode.Left] = true;
            end;
        else
            v67[Enum.KeyCode.Left] = nil;
        end;
        if v198.TurningRight then
            if v202 or not v67[Enum.KeyCode.Right] then
                l_v31_0 = l_v31_0 + v198:GetRotateAmountValue(l_l_StarterGui_0_Core_0);
                v67[Enum.KeyCode.Right] = true;
            end;
        else
            v67[Enum.KeyCode.Right] = nil;
        end;
        if l_v31_0 ~= v31 then
            v66 = tick();
        end;
        return l_v31_0;
    end;
    local v204 = Vector3.new(1, 1, 1, 0);
    local v205 = nil;
    local v206 = nil;
    local v207 = false;
    local v208 = nil;
    local v209 = nil;
    local v210 = nil;
    local v211 = nil;
    local v212 = nil;
    local function _(v213) --[[ Line: 650 ]] --[[ Name: cancelCameraFreeze ]]
        -- upvalues: v204 (ref), v207 (ref), v206 (ref)
        if not v213 then
            v204 = Vector3.new(v204.x, 1, v204.z);
        end;
        if v207 then
            v206 = nil;
            v207 = false;
        end;
    end;
    local function _(v215, v216) --[[ Line: 660 ]] --[[ Name: startCameraFreeze ]]
        -- upvalues: v207 (ref), v205 (ref), v206 (ref), v204 (ref)
        if not v207 then
            v205 = v215;
            v206 = v216;
            v204 = Vector3.new(v204.x, 0, v204.z);
            v207 = true;
        end;
    end;
    local function v219(v218) --[[ Line: 669 ]] --[[ Name: rescaleCameraOffset ]]
        -- upvalues: v55 (ref)
        v55 = Vector3.new(0, 2, 0, 0) * v218;
    end;
    local function v222(v220) --[[ Line: 673 ]] --[[ Name: onHumanoidSubjectChildAdded ]]
        -- upvalues: v219 (copy), v55 (ref)
        if v220.Name == "BodyHeightScale" and v220:IsA("NumberValue") then
            if heightScaleChangedConn then
                heightScaleChangedConn:disconnect();
            end;
            heightScaleChangedConn = v220.Changed:connect(v219);
            local l_Value_0 = v220.Value;
            v55 = Vector3.new(0, 2, 0, 0) * l_Value_0;
        end;
    end;
    local function v224(v223) --[[ Line: 683 ]] --[[ Name: onHumanoidSubjectChildRemoved ]]
        -- upvalues: v55 (ref)
        if v223.Name == "BodyHeightScale" then
            v55 = Vector3.new(0, 2, 0, 0);
            if heightScaleChangedConn then
                heightScaleChangedConn:disconnect();
                heightScaleChangedConn = nil;
            end;
        end;
    end;
    local function v233() --[[ Line: 693 ]] --[[ Name: onNewCameraSubject ]]
        -- upvalues: v208 (ref), v211 (ref), v212 (ref), v206 (ref), v204 (ref), v207 (ref), v222 (copy), v224 (copy), v219 (copy), v55 (ref), l_VRService_0 (ref), v54 (copy), v205 (ref)
        if v208 then
            v208:disconnect();
            v208 = nil;
        end;
        if v211 then
            v211:disconnect();
            v211 = nil;
        end;
        if v212 then
            v212:disconnect();
            v212 = nil;
        end;
        if heightScaleChangedConn then
            heightScaleChangedConn:disconnect();
            heightScaleChangedConn = nil;
        end;
        local v225 = workspace.CurrentCamera and workspace.CurrentCamera.CameraSubject;
        if v206 ~= v225 then
            v204 = Vector3.new(v204.x, 1, v204.z);
            if v207 then
                v206 = nil;
                v207 = false;
            end;
        end;
        if v225 and v225:IsA("Humanoid") then
            v211 = v225.ChildAdded:connect(v222);
            v212 = v225.ChildRemoved:connect(v224);
            for _, v227 in pairs(v225:GetChildren()) do
                if v227.Name == "BodyHeightScale" and v227:IsA("NumberValue") then
                    if heightScaleChangedConn then
                        heightScaleChangedConn:disconnect();
                    end;
                    heightScaleChangedConn = v227.Changed:connect(v219);
                    local l_Value_1 = v227.Value;
                    v55 = Vector3.new(0, 2, 0, 0) * l_Value_1;
                end;
            end;
            v208 = v225.StateChanged:connect(function(_, v230) --[[ Line: 722 ]]
                -- upvalues: l_VRService_0 (ref), v54 (ref), v225 (copy), v207 (ref), v205 (ref), v206 (ref), v204 (ref)
                if l_VRService_0.VREnabled and v230 == Enum.HumanoidStateType.Jumping and not v54:IsInFirstPerson() then
                    local l_v54_SubjectPosition_0 = v54:GetSubjectPosition();
                    local l_v225_0 = v225;
                    if not v207 then
                        v205 = l_v54_SubjectPosition_0;
                        v206 = l_v225_0;
                        v204 = Vector3.new(v204.x, 0, v204.z);
                        v207 = true;
                        return;
                    end;
                elseif v230 ~= Enum.HumanoidStateType.Jumping and v230 ~= Enum.HumanoidStateType.Freefall and v207 then
                    v206 = nil;
                    v207 = false;
                end;
            end);
        end;
    end;
    local function v235() --[[ Line: 732 ]] --[[ Name: onCurrentCameraChanged ]]
        -- upvalues: v209 (ref), v233 (copy)
        if v209 then
            v209:disconnect();
            v209 = nil;
        end;
        local l_CurrentCamera_5 = workspace.CurrentCamera;
        if l_CurrentCamera_5 then
            v209 = l_CurrentCamera_5:GetPropertyChangedSignal("CameraSubject"):connect(v233);
            v233();
        end;
    end;
    v54.GetVRFocus = function(v236, v237, v238) --[[ Line: 744 ]] --[[ Name: GetVRFocus ]]
        -- upvalues: v207 (ref), v204 (ref), v205 (ref), v206 (ref)
        local v239 = nil;
        local _ = workspace.CurrentCamera;
        local v241 = v236.LastCameraFocus or v237;
        if not v207 then
            v204 = Vector3.new(v204.x, math.min(1, v204.y + 0.42 * v238), v204.z);
        end;
        v239 = if v207 and v205 and v205.y > v241.y then CFrame.new((Vector3.new(v237.x, math.min(v205.y, v241.y + 5 * v238), v237.z))) else CFrame.new(Vector3.new(v237.x, v241.y, v237.z):lerp(v237, v204.y));
        if v207 then
            if v236:IsInFirstPerson() then
                v204 = Vector3.new(v204.x, 1, v204.z);
                if v207 then
                    v206 = nil;
                    v207 = false;
                end;
            end;
            if v205 and v237.y < v205.y - 0.5 then
                v204 = Vector3.new(v204.x, 1, v204.z);
                if v207 then
                    v206 = nil;
                    v207 = false;
                end;
            end;
        end;
        return v239;
    end;
    local v242 = nil;
    local v243 = nil;
    local v244 = nil;
    local v245 = {};
    local v246 = 0;
    local v247 = {};
    local v248 = {};
    local v249 = nil;
    local v250 = nil;
    v54.ZoomEnabled = true;
    v54.PanEnabled = true;
    v54.KeyPanEnabled = true;
    local function v263(v251, v252) --[[ Line: 794 ]] --[[ Name: OnTouchBegan ]]
        -- upvalues: v69 (ref), v7 (ref), v68 (ref), l_Parent_0 (ref), v245 (ref), v247 (copy), v248 (copy), v246 (ref)
        if v69 and v69:IsDescendantOf(game) then
            local _ = v69;
        else
            local l_TouchGui_2 = v7:FindFirstChild("TouchGui");
            if not l_TouchGui_2 then
                local _ = nil;
            else
                local l_TouchControlFrame_1 = l_TouchGui_2:FindFirstChild("TouchControlFrame");
                if not l_TouchControlFrame_1 then
                    local _ = nil;
                else
                    v69 = l_TouchControlFrame_1:FindFirstChild("DynamicThumbstickFrame");
                    local _ = v69;
                end;
            end;
        end;
        local v259 = false;
        if v68 then
            local l_ControlScript_0 = l_Parent_0.Parent:FindFirstChild("ControlScript");
            if l_ControlScript_0 then
                local l_MasterControl_0 = l_ControlScript_0:FindFirstChild("MasterControl");
                if l_MasterControl_0 then
                    local l_DynamicThumbstick_0 = l_MasterControl_0:FindFirstChild("DynamicThumbstick");
                    if l_DynamicThumbstick_0 then
                        v259 = require(l_DynamicThumbstick_0):GetInputObject() == v251;
                    end;
                end;
            end;
        end;
        if not v259 then
            v245[v251] = v252;
            if not v252 then
                v247[v251] = v251.Position;
                v248[v251] = tick();
                v246 = v246 + 1;
            end;
        end;
    end;
    local function v274(v264, v265) --[[ Line: 825 ]] --[[ Name: OnTouchChanged ]]
        -- upvalues: v245 (ref), v68 (ref), v246 (ref), v244 (ref), v54 (copy), v242 (ref), v243 (ref), l_GameSettings_0 (ref), v32 (ref), v249 (ref), v250 (ref), l_max_0 (copy)
        if v245[v264] == nil then
            if v68 then
                return;
            else
                v245[v264] = v265;
                if not v265 then
                    v246 = v246 + 1;
                end;
            end;
        end;
        if v246 == 1 then
            if v245[v264] == false then
                v244 = v244 or v54:GetCameraLook();
                v242 = v242 or v264.Position;
                v243 = v243 or v242;
                v54.UserPanningTheCamera = true;
                local v266 = v264.Position - v243;
                v266 = Vector2.new(v266.X, v266.Y * l_GameSettings_0:GetCameraYInvertValue());
                if v54.PanEnabled then
                    local v267 = v54:ScreenTranslationToAngle(v266) * v32;
                    v54.RotateInput = v54.RotateInput + v267;
                end;
                v243 = v264.Position;
            end;
        else
            v244 = nil;
            v242 = nil;
            v243 = nil;
            v54.UserPanningTheCamera = false;
        end;
        if v246 == 2 then
            local v268 = {};
            for v269, v270 in pairs(v245) do
                if not v270 then
                    table.insert(v268, v269);
                end;
            end;
            if #v268 == 2 then
                local l_magnitude_0 = (v268[1].Position - v268[2].Position).magnitude;
                if v249 and v250 then
                    local v272 = l_magnitude_0 / l_max_0(0.01, v249);
                    local v273 = v272 > 10 and 10 or v272 < 0.1 and 0.1 or v272;
                    if v54.ZoomEnabled then
                        v54:ZoomCamera(v250 / v273);
                        return;
                    end;
                else
                    v249 = l_magnitude_0;
                    v250 = v54:GetCameraActualZoom();
                    return;
                end;
            end;
        else
            v249 = nil;
            v250 = nil;
        end;
    end;
    local function _(v275) --[[ Line: 887 ]] --[[ Name: calcLookBehindRotateInput ]]
        -- upvalues: v54 (copy), l_atan2_0 (ref)
        if v275 then
            local l_unit_0 = (v275.CFrame.lookVector - Vector3.new(0, (math.sin(0.4363323129985824, 0)))).unit;
            local l_v54_CameraLook_0 = v54:GetCameraLook();
            local v278 = l_atan2_0(l_v54_CameraLook_0.X * l_unit_0.Z - l_v54_CameraLook_0.Z * l_unit_0.X, l_v54_CameraLook_0.X * l_unit_0.X + l_v54_CameraLook_0.Z * l_unit_0.Z);
            l_v54_CameraLook_0 = math.asin(v54:GetCameraLook().y) - math.asin(l_unit_0.y);
            local l_v278_0 = v278;
            local v280 = false;
            if l_v278_0 == l_v278_0 then
                v280 = false;
                if l_v278_0 ~= 1e999 then
                    v280 = l_v278_0 ~= -1e999;
                end;
            end;
            if not v280 then
                v278 = 0;
            end;
            l_v278_0 = l_v54_CameraLook_0;
            v280 = false;
            if l_v278_0 == l_v278_0 then
                v280 = false;
                if l_v278_0 ~= 1e999 then
                    v280 = l_v278_0 ~= -1e999;
                end;
            end;
            if not v280 then
                l_v54_CameraLook_0 = 0;
            end;
            return Vector2.new(v278, l_v54_CameraLook_0);
        else
            return nil;
        end;
    end;
    local function _(v282) --[[ Line: 904 ]] --[[ Name: IsTouchTap ]]
        -- upvalues: v247 (copy), v248 (copy)
        if v247[v282] and (v247[v282] - v282.Position).magnitude < 15 and v248[v282] - tick() < 0.75 then
            return true;
        else
            return false;
        end;
    end;
    local _ = function(v284, _) --[[ Line: 919 ]] --[[ Name: OnTouchEnded ]]
        -- upvalues: v245 (ref), v246 (ref), v244 (ref), v242 (ref), v243 (ref), v54 (copy), v249 (ref), v250 (ref), v247 (copy), v248 (copy)
        if v245[v284] == false then
            if v246 == 1 then
                v244 = nil;
                v242 = nil;
                v243 = nil;
                v54.UserPanningTheCamera = false;
            elseif v246 == 2 then
                v249 = nil;
                v250 = nil;
            end;
        end;
        if v245[v284] ~= nil and v245[v284] == false then
            v246 = v246 - 1;
        end;
        v245[v284] = nil;
        v247[v284] = nil;
        v248[v284] = nil;
    end;
    local function _(v287, v288) --[[ Line: 940 ]] --[[ Name: OnMousePanButtonPressed ]]
        -- upvalues: v54 (copy), v244 (ref), v242 (ref), v243 (ref)
        if v288 then
            return;
        else
            v54:UpdateMouseBehavior();
            v244 = v244 or v54:GetCameraLook();
            v242 = v242 or v287.Position;
            v243 = v243 or v242;
            v54.UserPanningTheCamera = true;
            return;
        end;
    end;
    local _ = function(_, _) --[[ Line: 949 ]] --[[ Name: OnMousePanButtonReleased ]]
        -- upvalues: v54 (copy), v63 (ref), v64 (ref), v244 (ref), v242 (ref), v243 (ref)
        v54:UpdateMouseBehavior();
        if not v63 and not v64 then
            v244 = nil;
            v242 = nil;
            v243 = nil;
            v54.UserPanningTheCamera = false;
        end;
    end;
    local function _(v293, v294) --[[ Line: 959 ]] --[[ Name: OnMouse2Down ]]
        -- upvalues: v63 (ref), v54 (copy), v244 (ref), v242 (ref), v243 (ref)
        if v294 then
            return;
        else
            v63 = true;
            if v294 then
                return;
            else
                v54:UpdateMouseBehavior();
                v244 = v244 or v54:GetCameraLook();
                v242 = v242 or v293.Position;
                v243 = v243 or v242;
                v54.UserPanningTheCamera = true;
                return;
            end;
        end;
    end;
    local _ = function(_, _) --[[ Line: 966 ]] --[[ Name: OnMouse2Up ]]
        -- upvalues: v63 (ref), v54 (copy), v64 (ref), v244 (ref), v242 (ref), v243 (ref)
        v63 = false;
        v54:UpdateMouseBehavior();
        if not v63 and not v64 then
            v244 = nil;
            v242 = nil;
            v243 = nil;
            v54.UserPanningTheCamera = false;
        end;
    end;
    local function _(v299, v300) --[[ Line: 971 ]] --[[ Name: OnMouse3Down ]]
        -- upvalues: v64 (ref), v54 (copy), v244 (ref), v242 (ref), v243 (ref)
        if v300 then
            return;
        else
            v64 = true;
            if v300 then
                return;
            else
                v54:UpdateMouseBehavior();
                v244 = v244 or v54:GetCameraLook();
                v242 = v242 or v299.Position;
                v243 = v243 or v242;
                v54.UserPanningTheCamera = true;
                return;
            end;
        end;
    end;
    local _ = function(_, _) --[[ Line: 978 ]] --[[ Name: OnMouse3Up ]]
        -- upvalues: v64 (ref), v54 (copy), v63 (ref), v244 (ref), v242 (ref), v243 (ref)
        v64 = false;
        v54:UpdateMouseBehavior();
        if not v63 and not v64 then
            v244 = nil;
            v242 = nil;
            v243 = nil;
            v54.UserPanningTheCamera = false;
        end;
    end;
    local function v312(v305, _) --[[ Line: 983 ]] --[[ Name: OnMouseMoved ]]
        -- upvalues: v35 (ref), l_VRService_0 (ref), l_GameSettings_0 (ref), v242 (ref), v243 (ref), v244 (ref), v54 (copy), v33 (ref)
        if not v35 and l_VRService_0.VREnabled then
            return;
        else
            local l_Delta_0 = v305.Delta;
            l_Delta_0 = Vector2.new(l_Delta_0.X, l_Delta_0.Y * l_GameSettings_0:GetCameraYInvertValue());
            if v242 and v243 and v244 then
                local v308 = v243 + v305.Delta;
                local _ = v308 - v242;
                if v54.PanEnabled then
                    local v310 = v54:MouseTranslationToAngle(l_Delta_0) * v33;
                    v54.RotateInput = v54.RotateInput + v310;
                end;
                v243 = v308;
                return;
            else
                if (v54:IsInFirstPerson() or v54:GetShiftLock()) and v54.PanEnabled then
                    local v311 = v54:MouseTranslationToAngle(l_Delta_0) * v33;
                    v54.RotateInput = v54.RotateInput + v311;
                end;
                return;
            end;
        end;
    end;
    local function _(v313, v314) --[[ Line: 1007 ]] --[[ Name: OnMouseWheel ]]
        -- upvalues: v35 (ref), l_VRService_0 (ref), v54 (copy)
        if not v35 and l_VRService_0.VREnabled then
            return;
        else
            if not v314 and v54.ZoomEnabled then
                local l_v54_2 = v54;
                local v316 = -v313.Position.Z;
                l_v54_2:ZoomCameraBy((v316 > 1 and 1 or v316 < -1 and -1 or v316) * 1.4);
            end;
            return;
        end;
    end;
    local function _(v318) --[[ Line: 1018 ]] --[[ Name: round ]]
        -- upvalues: l_floor_0 (copy)
        return (l_floor_0(v318 + 0.5));
    end;
    local function _(v320, v321, v322) --[[ Line: 1024 ]] --[[ Name: rotateVectorByAngleAndRound ]]
        -- upvalues: l_atan2_1 (copy), l_floor_0 (copy)
        if v320 ~= Vector3.new(0, 0, 0, 0) then
            v320 = v320.unit;
            local v323 = l_atan2_1(v320.z, v320.x);
            return l_floor_0((l_atan2_1(v320.z, v320.x) + v321) / v322 + 0.5) * v322 - v323;
        else
            return 0;
        end;
    end;
    local function v333(v325, v326) --[[ Line: 1034 ]] --[[ Name: OnKeyDown ]]
        -- upvalues: v35 (ref), l_VRService_0 (ref), v54 (copy), v244 (ref), l_atan2_1 (copy), l_floor_0 (copy)
        if not v35 and l_VRService_0.VREnabled then
            return;
        elseif v326 then
            return;
        else
            if v54.ZoomEnabled then
                if v325.KeyCode == Enum.KeyCode.I then
                    v54:ZoomCameraBy(-5);
                elseif v325.KeyCode == Enum.KeyCode.O then
                    v54:ZoomCameraBy(5);
                end;
            end;
            if v244 == nil and v54.KeyPanEnabled then
                if v325.KeyCode == Enum.KeyCode.Left then
                    v54.TurningLeft = true;
                    return;
                elseif v325.KeyCode == Enum.KeyCode.Right then
                    v54.TurningRight = true;
                    return;
                elseif v325.KeyCode == Enum.KeyCode.Comma then
                    local v327 = v54:GetCameraLook() * Vector3.new(1, 0, 1, 0);
                    local v328;
                    if v327 ~= Vector3.new(0, 0, 0, 0) then
                        v327 = v327.unit;
                        local v329 = l_atan2_1(v327.z, v327.x);
                        v328 = l_floor_0((l_atan2_1(v327.z, v327.x) + -0.5890486225480862) / 0.7853981633974483 + 0.5) * 0.7853981633974483 - v329;
                    else
                        v328 = 0;
                    end;
                    if v328 ~= 0 then
                        v54.RotateInput = v54.RotateInput + Vector2.new(v328, 0);
                        v54.LastUserPanCamera = tick();
                        v54.LastCameraTransform = nil;
                        return;
                    end;
                elseif v325.KeyCode == Enum.KeyCode.Period then
                    local v330 = v54:GetCameraLook() * Vector3.new(1, 0, 1, 0);
                    local v331;
                    if v330 ~= Vector3.new(0, 0, 0, 0) then
                        v330 = v330.unit;
                        local v332 = l_atan2_1(v330.z, v330.x);
                        v331 = l_floor_0((l_atan2_1(v330.z, v330.x) + 0.5890486225480862) / 0.7853981633974483 + 0.5) * 0.7853981633974483 - v332;
                    else
                        v331 = 0;
                    end;
                    if v331 ~= 0 then
                        v54.RotateInput = v54.RotateInput + Vector2.new(v331, 0);
                        v54.LastUserPanCamera = tick();
                        v54.LastCameraTransform = nil;
                        return;
                    end;
                elseif v325.KeyCode == Enum.KeyCode.PageUp then
                    v54.RotateInput = v54.RotateInput + Vector2.new(0, 0.2617993877991494);
                    v54.LastCameraTransform = nil;
                    return;
                elseif v325.KeyCode == Enum.KeyCode.PageDown then
                    v54.RotateInput = v54.RotateInput + Vector2.new(0, -0.2617993877991494);
                    v54.LastCameraTransform = nil;
                end;
            end;
            return;
        end;
    end;
    local _ = function(v334, _) --[[ Line: 1077 ]] --[[ Name: OnKeyUp ]]
        -- upvalues: v54 (copy)
        if v334.KeyCode == Enum.KeyCode.Left then
            v54.TurningLeft = false;
            return;
        else
            if v334.KeyCode == Enum.KeyCode.Right then
                v54.TurningRight = false;
            end;
            return;
        end;
    end;
    local function v337() --[[ Line: 1085 ]] --[[ Name: onWindowFocusReleased ]]
        -- upvalues: v54 (copy)
        v54:ResetInputStates();
    end;
    local v338 = nil;
    local v339 = 0;
    local v340 = Vector2.new(0, 0);
    local v341 = nil;
    local function _(v342) --[[ Line: 1102 ]] --[[ Name: SCurveTranform ]]
        local l_v342_0 = v342;
        v342 = l_v342_0 > 1 and 1 or l_v342_0 < -1 and -1 or l_v342_0;
        if v342 >= 0 then
            return 0.35 * v342 / (0.35 - v342 + 1);
        else
            return -(0.8 * -v342 / (0.8 + v342 + 1));
        end;
    end;
    local function _(v345) --[[ Line: 1112 ]] --[[ Name: toSCurveSpace ]]
        return (math.abs(v345) * 2 - 1) * 1.1 - 0.1;
    end;
    local function _(v347) --[[ Line: 1116 ]] --[[ Name: fromSCurveSpace ]]
        return v347 / 2 + 0.5;
    end;
    local function _(v349) --[[ Line: 1120 ]] --[[ Name: gamepadLinearToCurve ]]
        -- upvalues: l_new_0 (copy)
        local function _(v350) --[[ Line: 1121 ]] --[[ Name: onAxis ]]
            local v351 = 1;
            if v350 < 0 then
                v351 = -1;
            end;
            local v352 = (math.abs((math.abs(v350))) * 2 - 1) * 1.1 - 0.1;
            local v353 = v352 > 1 and 1 or v352 < -1 and -1 or v352;
            v353 = ((if v353 >= 0 then 0.35 * v353 / (0.35 - v353 + 1) else -(0.8 * -v353 / (0.8 + v353 + 1))) / 2 + 0.5) * v351;
            if v353 > 1 then
                return 1;
            elseif v353 < -1 then
                return -1;
            else
                return v353;
            end;
        end;
        local l_l_new_0_0 = l_new_0;
        local l_x_0 = v349.x;
        local v357 = 1;
        if l_x_0 < 0 then
            v357 = -1;
        end;
        local v358 = (math.abs((math.abs(l_x_0))) * 2 - 1) * 1.1 - 0.1;
        local v359 = v358 > 1 and 1 or v358 < -1 and -1 or v358;
        local v360 = ((if v359 >= 0 then 0.35 * v359 / (0.35 - v359 + 1) else -(0.8 * -v359 / (0.8 + v359 + 1))) / 2 + 0.5) * v357;
        local v361 = v360 > 1 and 1 or v360 < -1 and -1 or v360;
        v357 = v349.y;
        local v362 = 1;
        if v357 < 0 then
            v362 = -1;
        end;
        local v363 = (math.abs((math.abs(v357))) * 2 - 1) * 1.1 - 0.1;
        v358 = v363 > 1 and 1 or v363 < -1 and -1 or v363;
        v359 = ((if v358 >= 0 then 0.35 * v358 / (0.35 - v358 + 1) else -(0.8 * -v358 / (0.8 + v358 + 1))) / 2 + 0.5) * v362;
        return l_l_new_0_0(v361, v359 > 1 and 1 or v359 < -1 and -1 or v359);
    end;
    v54.UpdateGamepad = function(_) --[[ Line: 1133 ]] --[[ Name: UpdateGamepad ]]
        -- upvalues: v54 (copy), v35 (ref), l_VRService_0 (ref), l_new_0 (copy), v31 (ref), v338 (ref), v340 (ref), v339 (ref), v341 (ref), l_GameSettings_0 (ref)
        local l_GamepadPanningCamera_0 = v54.GamepadPanningCamera;
        if l_GamepadPanningCamera_0 and (v35 or not l_VRService_0.VREnabled) then
            local l_l_GamepadPanningCamera_0_0 = l_GamepadPanningCamera_0;
            local function v372(v368) --[[ Line: 1121 ]] --[[ Name: onAxis ]]
                local v369 = 1;
                if v368 < 0 then
                    v369 = -1;
                end;
                local v370 = (math.abs((math.abs(v368))) * 2 - 1) * 1.1 - 0.1;
                local v371 = v370 > 1 and 1 or v370 < -1 and -1 or v370;
                v371 = ((if v371 >= 0 then 0.35 * v371 / (0.35 - v371 + 1) else -(0.8 * -v371 / (0.8 + v371 + 1))) / 2 + 0.5) * v369;
                if v371 > 1 then
                    return 1;
                elseif v371 < -1 then
                    return -1;
                else
                    return v371;
                end;
            end;
            local l_l_new_0_1 = l_new_0;
            local l_x_1 = l_l_GamepadPanningCamera_0_0.x;
            local v375 = 1;
            if l_x_1 < 0 then
                v375 = -1;
            end;
            local v376 = (math.abs((math.abs(l_x_1))) * 2 - 1) * 1.1 - 0.1;
            local v377 = v376 > 1 and 1 or v376 < -1 and -1 or v376;
            local v378 = ((if v377 >= 0 then 0.35 * v377 / (0.35 - v377 + 1) else -(0.8 * -v377 / (0.8 + v377 + 1))) / 2 + 0.5) * v375;
            local v379 = v378 > 1 and 1 or v378 < -1 and -1 or v378;
            v375 = l_l_GamepadPanningCamera_0_0.y;
            local v380 = 1;
            if v375 < 0 then
                v380 = -1;
            end;
            local v381 = (math.abs((math.abs(v375))) * 2 - 1) * 1.1 - 0.1;
            v376 = v381 > 1 and 1 or v381 < -1 and -1 or v381;
            v377 = ((if v376 >= 0 then 0.35 * v376 / (0.35 - v376 + 1) else -(0.8 * -v376 / (0.8 + v376 + 1))) / 2 + 0.5) * v380;
            l_GamepadPanningCamera_0 = l_l_new_0_1(v379, v377 > 1 and 1 or v377 < -1 and -1 or v377);
            l_l_GamepadPanningCamera_0_0 = tick();
            if l_GamepadPanningCamera_0.X ~= 0 or l_GamepadPanningCamera_0.Y ~= 0 then
                v54.userPanningTheCamera = true;
            elseif l_GamepadPanningCamera_0 == v31 then
                v338 = nil;
                if v340 == v31 then
                    v339 = 0;
                end;
            end;
            v372 = 0;
            if v338 then
                if l_VRService_0.VREnabled then
                    v339 = 4;
                else
                    l_l_new_0_1 = (l_l_GamepadPanningCamera_0_0 - v338) * 10;
                    v339 = v339 + 6 * (l_l_new_0_1 * l_l_new_0_1 / 0.7);
                    if v339 > 6 then
                        v339 = 6;
                    end;
                    if v341 then
                        l_x_1 = ((l_GamepadPanningCamera_0 - v340) / (l_l_GamepadPanningCamera_0_0 - v338) - v341).magnitude;
                        if l_x_1 > 12 then
                            v339 = v339 * (20 / l_x_1);
                            if v339 > 6 then
                                v339 = 6;
                            end;
                        end;
                    end;
                end;
                l_l_new_0_1, v379 = pcall(function() --[[ Line: 1169 ]]
                    -- upvalues: l_GameSettings_0 (ref)
                    return l_GameSettings_0.GamepadCameraSensitivity;
                end);
                v372 = l_l_new_0_1 and v379 * v339 or v339;
                v341 = (l_GamepadPanningCamera_0 - v340) / (l_l_GamepadPanningCamera_0_0 - v338);
            end;
            v340 = l_GamepadPanningCamera_0;
            v338 = l_l_GamepadPanningCamera_0_0;
            return l_new_0(l_GamepadPanningCamera_0.X * v372, l_GamepadPanningCamera_0.Y * v372 * 0.65 * l_GameSettings_0:GetCameraYInvertValue());
        else
            return v31;
        end;
    end;
    local v382 = nil;
    local v383 = nil;
    local v384 = nil;
    local v385 = nil;
    local v386 = nil;
    local v387 = nil;
    local v388 = nil;
    local v389 = nil;
    local v390 = nil;
    v54.DisconnectInputEvents = function(v391) --[[ Line: 1185 ]] --[[ Name: DisconnectInputEvents ]]
        -- upvalues: v382 (ref), v383 (ref), v384 (ref), v385 (ref), v386 (ref), v387 (ref), v388 (ref), v389 (ref), v208 (ref), v210 (ref), v390 (ref), v54 (copy), v242 (ref), v243 (ref), v244 (ref), v63 (ref), v64 (ref), v245 (ref), v246 (ref), v249 (ref), v250 (ref), l_UserInputService_0 (ref)
        if v382 then
            v382:disconnect();
            v382 = nil;
        end;
        if v383 then
            v383:disconnect();
            v383 = nil;
        end;
        if v384 then
            v384:disconnect();
            v384 = nil;
        end;
        if v385 then
            v385:disconnect();
            v385 = nil;
        end;
        if v386 then
            v386:disconnect();
            v386 = nil;
        end;
        if v387 then
            v387:disconnect();
            v387 = nil;
        end;
        if v388 then
            v388:disconnect();
            v388 = nil;
        end;
        if v389 then
            v389:disconnect();
            v389 = nil;
        end;
        if v208 then
            v208:disconnect();
            v208 = nil;
        end;
        if v210 then
            v210:disconnect();
            v210 = nil;
        end;
        if v390 then
            v390:disconnect();
            v390 = nil;
        end;
        v54.TurningLeft = false;
        v54.TurningRight = false;
        v54.LastCameraTransform = nil;
        v391.LastSubjectCFrame = nil;
        v54.UserPanningTheCamera = false;
        v54.RotateInput = Vector2.new();
        v54.GamepadPanningCamera = Vector2.new(0, 0);
        v242 = nil;
        v243 = nil;
        v244 = nil;
        v63 = false;
        v64 = false;
        v245 = {};
        v246 = 0;
        v249 = nil;
        v250 = nil;
        if l_UserInputService_0.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
            l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.Default;
        end;
    end;
    v54.ResetInputStates = function(_) --[[ Line: 1258 ]] --[[ Name: ResetInputStates ]]
        -- upvalues: v63 (ref), v64 (ref), v54 (copy), v244 (ref), v242 (ref), v243 (ref), l_UserInputService_0 (ref), v245 (ref), v249 (ref), v250 (ref), v246 (ref)
        v63 = false;
        v64 = false;
        v54.TurningRight = false;
        v54.TurningLeft = false;
        v54:UpdateMouseBehavior();
        if not v63 and not v64 then
            v244 = nil;
            v242 = nil;
            v243 = nil;
            v54.UserPanningTheCamera = false;
        end;
        if l_UserInputService_0.TouchEnabled then
            for v393, _ in pairs(v245) do
                v245[v393] = nil;
            end;
            v244 = nil;
            v242 = nil;
            v243 = nil;
            v54.UserPanningTheCamera = false;
            v249 = nil;
            v250 = nil;
            v246 = 0;
        end;
    end;
    v54.getGamepadPan = function(_, v396, v397) --[[ Line: 1282 ]] --[[ Name: getGamepadPan ]]
        -- upvalues: v54 (copy), v31 (ref), l_new_0 (copy)
        if v396 == Enum.UserInputState.Cancel then
            v54.GamepadPanningCamera = v31;
            return;
        else
            if v397.UserInputType == v54.activeGamepad and v397.KeyCode == Enum.KeyCode.Thumbstick2 then
                if Vector2.new(v397.Position.X, -v397.Position.Y).magnitude > 0.2 then
                    v54.GamepadPanningCamera = l_new_0(v397.Position.X, -v397.Position.Y);
                    return;
                else
                    v54.GamepadPanningCamera = v31;
                end;
            end;
            return;
        end;
    end;
    local v398 = {
        0, 
        60, 
        50, 
        40, 
        30, 
        20
    };
    local v399 = 1;
    v54.doGamepadZoom = function(_, v401, v402) --[[ Line: 1303 ]] --[[ Name: doGamepadZoom ]]
        -- upvalues: v54 (copy), v399 (ref), v398 (copy)
        if v402.UserInputType == v54.activeGamepad and v402.KeyCode == Enum.KeyCode.ButtonR3 and v401 == Enum.UserInputState.Begin and v54.ZoomEnabled then
            v399 = v399 + 1;
            if v399 > #v398 then
                v399 = 1;
            end;
            v54:ZoomCamera(v398[v399]);
        end;
    end;
    v54.BindGamepadInputActions = function(_) --[[ Line: 1332 ]] --[[ Name: BindGamepadInputActions ]]
        -- upvalues: l_ContextActionService_0 (ref), v54 (copy)
        l_ContextActionService_0:BindAction("RootCamGamepadPan", v54.getGamepadPan, false, Enum.KeyCode.Thumbstick2);
        l_ContextActionService_0:BindAction("RootCamGamepadZoom", v54.doGamepadZoom, false, Enum.KeyCode.ButtonR3);
    end;
    v54.ConnectInputEvents = function(v404) --[[ Line: 1337 ]] --[[ Name: ConnectInputEvents ]]
        -- upvalues: v382 (ref), l_UserInputService_0 (ref), v263 (copy), v63 (ref), v54 (copy), v244 (ref), v242 (ref), v243 (ref), v64 (ref), v333 (copy), v383 (ref), v274 (copy), v312 (copy), v35 (ref), l_VRService_0 (ref), v384 (ref), v245 (ref), v246 (ref), v249 (ref), v250 (ref), v247 (copy), v248 (copy), v385 (ref), v337 (copy), v386 (ref), l_GuiService_0 (ref), v210 (ref), v235 (copy), v209 (ref), v233 (copy), v387 (ref), l_ShiftLockController_0 (ref), v388 (ref), v389 (ref)
        v382 = l_UserInputService_0.InputBegan:connect(function(v405, v406) --[[ Line: 1338 ]]
            -- upvalues: v263 (ref), v63 (ref), v54 (ref), v244 (ref), v242 (ref), v243 (ref), v64 (ref), v333 (ref)
            if v405.UserInputType == Enum.UserInputType.Touch then
                v263(v405, v406);
            elseif v405.UserInputType == Enum.UserInputType.MouseButton2 then
                if not v406 then
                    v63 = true;
                    if not v406 then
                        v54:UpdateMouseBehavior();
                        v244 = v244 or v54:GetCameraLook();
                        v242 = v242 or v405.Position;
                        v243 = v243 or v242;
                        v54.UserPanningTheCamera = true;
                    end;
                end;
            elseif v405.UserInputType == Enum.UserInputType.MouseButton3 and not v406 then
                v64 = true;
                if not v406 then
                    v54:UpdateMouseBehavior();
                    v244 = v244 or v54:GetCameraLook();
                    v242 = v242 or v405.Position;
                    v243 = v243 or v242;
                    v54.UserPanningTheCamera = true;
                end;
            end;
            if v405.UserInputType == Enum.UserInputType.Keyboard then
                v333(v405, v406);
            end;
        end);
        v383 = l_UserInputService_0.InputChanged:connect(function(v407, v408) --[[ Line: 1352 ]]
            -- upvalues: v274 (ref), v312 (ref), v35 (ref), l_VRService_0 (ref), v54 (ref)
            if v407.UserInputType == Enum.UserInputType.Touch then
                v274(v407, v408);
                return;
            elseif v407.UserInputType == Enum.UserInputType.MouseMovement then
                v312(v407, v408);
                return;
            else
                if v407.UserInputType == Enum.UserInputType.MouseWheel then
                    if not v35 and l_VRService_0.VREnabled then
                        return;
                    elseif not v408 and v54.ZoomEnabled then
                        local l_v54_3 = v54;
                        local v410 = -v407.Position.Z;
                        l_v54_3:ZoomCameraBy((v410 > 1 and 1 or v410 < -1 and -1 or v410) * 1.4);
                    end;
                end;
                return;
            end;
        end);
        v384 = l_UserInputService_0.InputEnded:connect(function(v411, _) --[[ Line: 1362 ]]
            -- upvalues: v245 (ref), v246 (ref), v244 (ref), v242 (ref), v243 (ref), v54 (ref), v249 (ref), v250 (ref), v247 (ref), v248 (ref), v63 (ref), v64 (ref)
            if v411.UserInputType == Enum.UserInputType.Touch then
                if v245[v411] == false then
                    if v246 == 1 then
                        v244 = nil;
                        v242 = nil;
                        v243 = nil;
                        v54.UserPanningTheCamera = false;
                    elseif v246 == 2 then
                        v249 = nil;
                        v250 = nil;
                    end;
                end;
                if v245[v411] ~= nil and v245[v411] == false then
                    v246 = v246 - 1;
                end;
                v245[v411] = nil;
                v247[v411] = nil;
                v248[v411] = nil;
            elseif v411.UserInputType == Enum.UserInputType.MouseButton2 then
                v63 = false;
                v54:UpdateMouseBehavior();
                if not v63 and not v64 then
                    v244 = nil;
                    v242 = nil;
                    v243 = nil;
                    v54.UserPanningTheCamera = false;
                end;
            elseif v411.UserInputType == Enum.UserInputType.MouseButton3 then
                v64 = false;
                v54:UpdateMouseBehavior();
                if not v63 and not v64 then
                    v244 = nil;
                    v242 = nil;
                    v243 = nil;
                    v54.UserPanningTheCamera = false;
                end;
            end;
            if v411.UserInputType == Enum.UserInputType.Keyboard then
                if v411.KeyCode == Enum.KeyCode.Left then
                    v54.TurningLeft = false;
                    return;
                elseif v411.KeyCode == Enum.KeyCode.Right then
                    v54.TurningRight = false;
                end;
            end;
        end);
        v385 = l_UserInputService_0.WindowFocusReleased:connect(v337);
        v386 = l_GuiService_0.MenuOpened:connect(function() --[[ Line: 1378 ]]
            -- upvalues: v54 (ref)
            v54:ResetInputStates();
        end);
        v210 = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(v235);
        if workspace.CurrentCamera then
            if v209 then
                v209:disconnect();
                v209 = nil;
            end;
            local l_CurrentCamera_7 = workspace.CurrentCamera;
            if l_CurrentCamera_7 then
                v209 = l_CurrentCamera_7:GetPropertyChangedSignal("CameraSubject"):connect(v233);
                v233();
            end;
        end;
        v387 = l_ShiftLockController_0.OnShiftLockToggled.Event:connect(function() --[[ Line: 1387 ]]
            -- upvalues: v54 (ref)
            v54:UpdateMouseBehavior();
        end);
        v54.RotateInput = Vector2.new();
        v54.activeGamepad = nil;
        local function v416() --[[ Line: 1420 ]] --[[ Name: assignActivateGamepad ]]
            -- upvalues: l_UserInputService_0 (ref), v54 (ref)
            local l_l_UserInputService_0_ConnectedGamepads_0 = l_UserInputService_0:GetConnectedGamepads();
            if #l_l_UserInputService_0_ConnectedGamepads_0 > 0 then
                for v415 = 1, #l_l_UserInputService_0_ConnectedGamepads_0 do
                    if v54.activeGamepad == nil then
                        v54.activeGamepad = l_l_UserInputService_0_ConnectedGamepads_0[v415];
                    elseif l_l_UserInputService_0_ConnectedGamepads_0[v415].Value < v54.activeGamepad.Value then
                        v54.activeGamepad = l_l_UserInputService_0_ConnectedGamepads_0[v415];
                    end;
                end;
            end;
            if v54.activeGamepad == nil then
                v54.activeGamepad = Enum.UserInputType.Gamepad1;
            end;
        end;
        v388 = l_UserInputService_0.GamepadDisconnected:connect(function(v417) --[[ Line: 1437 ]]
            -- upvalues: v54 (ref), v416 (copy)
            if v54.activeGamepad ~= v417 then
                return;
            else
                v54.activeGamepad = nil;
                v416();
                return;
            end;
        end);
        v389 = l_UserInputService_0.GamepadConnected:connect(function(_) --[[ Line: 1443 ]]
            -- upvalues: v54 (ref), v416 (copy)
            if v54.activeGamepad == nil then
                v416();
            end;
        end);
        v404:BindGamepadInputActions();
        v416();
        v404:UpdateMouseBehavior();
    end;
    v54.ProcessTweens = function(_) --[[ Line: 1459 ]] --[[ Name: ProcessTweens ]]
        -- upvalues: v65 (copy)
        for v420, v421 in pairs(v65) do
            local v422 = math.min(1, (tick() - v421.start) / v421.duration);
            v421.to = v421.func(v421.from, v421.to, v422);
            if math.abs(1 - v422) < 1.0E-4 then
                v65[v420] = nil;
            end;
        end;
    end;
    v54.SetEnabled = function(v423, v424) --[[ Line: 1469 ]] --[[ Name: SetEnabled ]]
        if v424 ~= v423.Enabled then
            v423.Enabled = v424;
            if v423.Enabled then
                v423:ConnectInputEvents();
                v423.cframe = workspace.CurrentCamera.CFrame;
                return;
            else
                v423:DisconnectInputEvents();
            end;
        end;
    end;
    local function v442(v425) --[[ Line: 1481 ]] --[[ Name: OnPlayerAdded ]]
        -- upvalues: v54 (copy), v23 (ref), l_atan2_0 (ref), v34 (ref)
        v425.Changed:connect(function(v426) --[[ Line: 1482 ]]
            -- upvalues: v54 (ref)
            if v54.Enabled and (v426 == "CameraMode" or v426 == "CameraMaxZoomDistance" or v426 == "CameraMinZoomDistance") then
                v54:ZoomCameraFixedBy(0);
            end;
        end);
        local function v440(v427) --[[ Line: 1490 ]] --[[ Name: OnCharacterAdded ]]
            -- upvalues: v425 (copy), v23 (ref), v54 (ref), l_atan2_0 (ref)
            local l_v425_0 = v425;
            local v429 = l_v425_0 and l_v425_0.Character;
            local v430;
            if v429 then
                local v431 = v23[l_v425_0];
                if v431 and v431.Parent == v429 then
                    v430 = v431;
                else
                    v23[l_v425_0] = nil;
                    local l_Humanoid_1 = v429:FindFirstChildOfClass("Humanoid");
                    if l_Humanoid_1 then
                        v23[l_v425_0] = l_Humanoid_1;
                    end;
                    v430 = l_Humanoid_1;
                end;
            else
                v430 = nil;
            end;
            l_v425_0 = tick();
            while tick() - l_v425_0 < 0.3 and (v430 == nil or v430.Torso == nil) do
                wait();
                v429 = v425;
                local v433 = v429 and v429.Character;
                if v433 then
                    local v434 = v23[v429];
                    if v434 and v434.Parent == v433 then
                        v430 = v434;
                    else
                        v23[v429] = nil;
                        local l_Humanoid_2 = v433:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_2 then
                            v23[v429] = l_Humanoid_2;
                        end;
                        v430 = l_Humanoid_2;
                    end;
                else
                    v430 = nil;
                end;
            end;
            if v430 and v430.Torso and v425.Character == v427 then
                v429 = (v430.Torso.CFrame.lookVector - Vector3.new(0, 0.4226182699203491, 0, 0)).unit;
                local l_v54_CameraLook_1 = v54:GetCameraLook();
                local v437 = l_atan2_0(l_v54_CameraLook_1.X * v429.Z - l_v54_CameraLook_1.Z * v429.X, l_v54_CameraLook_1.X * v429.X + l_v54_CameraLook_1.Z * v429.Z);
                l_v54_CameraLook_1 = math.asin(v54:GetCameraLook().y) - math.asin(v429.y);
                local l_v437_0 = v437;
                local v439 = false;
                if l_v437_0 == l_v437_0 then
                    v439 = false;
                    if l_v437_0 ~= 1e999 then
                        v439 = l_v437_0 ~= -1e999;
                    end;
                end;
                if not v439 then
                    v437 = 0;
                end;
                l_v437_0 = l_v54_CameraLook_1;
                v439 = false;
                if l_v437_0 == l_v437_0 then
                    v439 = false;
                    if l_v437_0 ~= 1e999 then
                        v439 = l_v437_0 ~= -1e999;
                    end;
                end;
                if not v439 then
                    l_v54_CameraLook_1 = 0;
                end;
                v54.RotateInput = Vector2.new(v437, l_v54_CameraLook_1);
                v54.LastCameraTransform = nil;
            end;
            wait();
            v54:ZoomCamera(v54.DefaultZoom);
        end;
        v425.CharacterAdded:connect(function(v441) --[[ Line: 1521 ]]
            -- upvalues: v54 (ref), v34 (ref), v440 (copy)
            if v54.Enabled or v34 then
                v440(v441);
                v34 = false;
            end;
        end);
        if v425.Character then
            spawn(function() --[[ Line: 1528 ]]
                -- upvalues: v440 (copy), v425 (copy)
                v440(v425.Character);
            end);
        end;
    end;
    if l_Players_0.LocalPlayer then
        v442(l_Players_0.LocalPlayer);
    end;
    l_Players_0.ChildAdded:connect(function(v443) --[[ Line: 1534 ]]
        -- upvalues: l_Players_0 (ref), v442 (copy)
        if v443 and l_Players_0.LocalPlayer == v443 then
            v442(l_Players_0.LocalPlayer);
        end;
    end);
    local function _() --[[ Line: 1540 ]] --[[ Name: OnGameLoaded ]]
        -- upvalues: v35 (ref)
        v35 = true;
    end;
    spawn(function() --[[ Line: 1544 ]]
        -- upvalues: v35 (ref)
        if game:IsLoaded() then
            v35 = true;
            return;
        else
            game.Loaded:wait();
            v35 = true;
            return;
        end;
    end);
    local function _() --[[ Line: 1553 ]] --[[ Name: OnDynamicThumbstickEnabled ]]
        -- upvalues: l_UserInputService_0 (ref), v68 (ref)
        if l_UserInputService_0.TouchEnabled then
            v68 = true;
        end;
    end;
    local function _() --[[ Line: 1559 ]] --[[ Name: OnDynamicThumbstickDisabled ]]
        -- upvalues: v68 (ref)
        v68 = false;
    end;
    local function _() --[[ Line: 1563 ]] --[[ Name: OnGameSettingsTouchMovementModeChanged ]]
        -- upvalues: l_LocalPlayer_0 (ref), l_GameSettings_0 (ref), l_UserInputService_0 (ref), v68 (ref)
        if l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
            if l_GameSettings_0.TouchMovementMode.Name == "DynamicThumbstick" then
                if l_UserInputService_0.TouchEnabled then
                    v68 = true;
                    return;
                end;
            else
                v68 = false;
            end;
        end;
    end;
    local function _() --[[ Line: 1573 ]] --[[ Name: OnDevTouchMovementModeChanged ]]
        -- upvalues: l_LocalPlayer_0 (ref), l_UserInputService_0 (ref), v68 (ref), l_GameSettings_0 (ref)
        if l_LocalPlayer_0.DevTouchMovementMode.Name == "DynamicThumbstick" then
            if l_UserInputService_0.TouchEnabled then
                v68 = true;
                return;
            end;
        elseif l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
            if l_GameSettings_0.TouchMovementMode.Name == "DynamicThumbstick" then
                if l_UserInputService_0.TouchEnabled then
                    v68 = true;
                    return;
                end;
            else
                v68 = false;
            end;
        end;
    end;
    if l_Players_0.LocalPlayer then
        l_Players_0.LocalPlayer.Changed:Connect(function(v449) --[[ Line: 1582 ]]
            -- upvalues: l_LocalPlayer_0 (ref), l_UserInputService_0 (ref), v68 (ref), l_GameSettings_0 (ref)
            if v449 == "DevTouchMovementMode" then
                if l_LocalPlayer_0.DevTouchMovementMode.Name == "DynamicThumbstick" then
                    if l_UserInputService_0.TouchEnabled then
                        v68 = true;
                        return;
                    end;
                elseif l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
                    if l_GameSettings_0.TouchMovementMode.Name == "DynamicThumbstick" then
                        if l_UserInputService_0.TouchEnabled then
                            v68 = true;
                            return;
                        end;
                    else
                        v68 = false;
                    end;
                end;
            end;
        end);
        if l_LocalPlayer_0.DevTouchMovementMode.Name == "DynamicThumbstick" then
            if l_UserInputService_0.TouchEnabled then
                v68 = true;
            end;
        elseif l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
            if l_GameSettings_0.TouchMovementMode.Name == "DynamicThumbstick" then
                if l_UserInputService_0.TouchEnabled then
                    v68 = true;
                end;
            else
                v68 = false;
            end;
        end;
    end;
    l_GameSettings_0.Changed:Connect(function(v450) --[[ Line: 1590 ]]
        -- upvalues: l_LocalPlayer_0 (ref), l_GameSettings_0 (ref), l_UserInputService_0 (ref), v68 (ref)
        if v450 == "TouchMovementMode" and l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
            if l_GameSettings_0.TouchMovementMode.Name == "DynamicThumbstick" then
                if l_UserInputService_0.TouchEnabled then
                    v68 = true;
                    return;
                end;
            else
                v68 = false;
            end;
        end;
    end);
    if l_LocalPlayer_0.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
        if l_GameSettings_0.TouchMovementMode.Name == "DynamicThumbstick" then
            if l_UserInputService_0.TouchEnabled then
                v68 = true;
            end;
        else
            v68 = false;
        end;
    end;
    l_GameSettings_0:SetCameraYInvertVisible();
    pcall(function() --[[ Line: 1597 ]]
        -- upvalues: l_GameSettings_0 (ref)
        l_GameSettings_0:SetGamepadCameraSensitivityVisible();
    end);
    return v54;
end;