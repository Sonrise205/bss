local l_Players_0 = game:GetService("Players");
local l_VRService_0 = game:GetService("VRService");
local v2 = require(script.Parent);
local v3 = Vector2.new(0, 0);
local l_new_0 = Vector3.new;
local l_new_1 = CFrame.new;
local l_min_0 = math.min;
local _ = math.max;
local l_atan2_0 = math.atan2;
local l_rad_0 = math.rad;
local l_abs_0 = math.abs;
local function _(v11, v12, v13) --[[ Line: 21 ]] --[[ Name: clamp ]]
    return v12 < v13 and v12 or v13 < v11 and v11 or v13;
end;
local function _(v15) --[[ Line: 25 ]] --[[ Name: IsFinite ]]
    local v16 = false;
    if v15 == v15 then
        v16 = false;
        if v15 ~= 1e999 then
            v16 = v15 ~= -1e999;
        end;
    end;
    return v16;
end;
local function _(v18) --[[ Line: 29 ]] --[[ Name: IsFiniteVector3 ]]
    local l_x_0 = v18.x;
    local v20 = false;
    if l_x_0 == l_x_0 then
        v20 = false;
        if l_x_0 ~= 1e999 then
            v20 = l_x_0 ~= -1e999;
        end;
    end;
    if v20 then
        l_x_0 = v18.y;
        v20 = false;
        if l_x_0 == l_x_0 then
            v20 = false;
            if l_x_0 ~= 1e999 then
                v20 = l_x_0 ~= -1e999;
            end;
        end;
        if v20 then
            l_x_0 = v18.z;
            v20 = false;
            if l_x_0 == l_x_0 then
                v20 = false;
                if l_x_0 ~= 1e999 then
                    v20 = l_x_0 ~= -1e999;
                end;
            end;
        end;
    end;
    return v20;
end;
local function _(v22, v23) --[[ Line: 35 ]] --[[ Name: findAngleBetweenXZVectors ]]
    -- upvalues: l_atan2_0 (copy)
    return (l_atan2_0(v23.X * v22.Z - v23.Z * v22.X, v23.X * v22.X + v23.Z * v22.Z));
end;
return function() --[[ Line: 39 ]] --[[ Name: CreateClassicCamera ]]
    -- upvalues: v2 (copy), l_Players_0 (copy), l_min_0 (copy), v3 (copy), l_rad_0 (copy), l_atan2_0 (copy), l_abs_0 (copy), l_VRService_0 (copy), l_new_1 (copy), l_new_0 (copy)
    local v25 = v2();
    local v26 = 0;
    local v27 = tick();
    v25.LastUserPanCamera = tick();
    v25.Update = function(v28) --[[ Line: 49 ]] --[[ Name: Update ]]
        -- upvalues: v25 (copy), v27 (ref), l_Players_0 (ref), l_min_0 (ref), v3 (ref), l_rad_0 (ref), v26 (ref), l_atan2_0 (ref), l_abs_0 (ref), l_VRService_0 (ref), l_new_1 (ref), l_new_0 (ref)
        v25:ProcessTweens();
        local v29 = tick();
        local v30 = v29 - v27;
        local v31 = v28.UserPanningTheCamera == true;
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
        local l_v28_Humanoid_0 = v28:GetHumanoid();
        local v35 = l_CurrentCamera_0 and l_CurrentCamera_0.CameraSubject;
        local v36 = v35 and v35:IsA("VehicleSeat");
        local v37 = v35 and v35:IsA("SkateboardPlatform");
        if v27 == nil or v29 - v27 > 1 then
            v25:ResetCameraLook();
            v28.LastCameraTransform = nil;
        end;
        if v27 then
            local v38 = v28:UpdateGamepad();
            if v28:ShouldUseVRRotation() then
                v28.RotateInput = v28.RotateInput + v28:GetVRRotationInput();
            else
                local v39 = l_min_0(0.1, v29 - v27);
                if v38 ~= v3 then
                    v31 = true;
                    v28.RotateInput = v28.RotateInput + v38 * v39;
                end;
                local v40 = 0;
                if not v36 and not v37 then
                    v40 = v40 + (v28.TurningLeft and -120 or 0) + (v28.TurningRight and 120 or 0);
                end;
                if v40 ~= 0 then
                    v28.RotateInput = v28.RotateInput + Vector2.new(l_rad_0(v40 * v39), 0);
                    v31 = true;
                end;
            end;
        end;
        if v31 then
            v26 = 0;
            v25.LastUserPanCamera = tick();
        end;
        local v41 = v29 - v25.LastUserPanCamera < 2;
        local l_v28_SubjectPosition_0 = v28:GetSubjectPosition();
        if l_v28_SubjectPosition_0 and l_LocalPlayer_0 and l_CurrentCamera_0 then
            local l_v28_CameraZoom_0 = v28:GetCameraZoom();
            if l_v28_CameraZoom_0 < 0.5 then
                l_v28_CameraZoom_0 = 0.5;
            end;
            if v28:GetShiftLock() and not v28:IsInFirstPerson() then
                local v44 = (v28:RotateCamera(v28:GetCameraLook(), v28.RotateInput) * Vector3.new(1, 0, 1, 0)):Cross((Vector3.new(0, 1, 0, 0))).unit * 1.75;
                local l_x_1 = v44.x;
                local v46 = false;
                if l_x_1 == l_x_1 then
                    v46 = false;
                    if l_x_1 ~= 1e999 then
                        v46 = l_x_1 ~= -1e999;
                    end;
                end;
                if v46 then
                    l_x_1 = v44.y;
                    v46 = false;
                    if l_x_1 == l_x_1 then
                        v46 = false;
                        if l_x_1 ~= 1e999 then
                            v46 = l_x_1 ~= -1e999;
                        end;
                    end;
                    if v46 then
                        l_x_1 = v44.z;
                        v46 = false;
                        if l_x_1 == l_x_1 then
                            v46 = false;
                            if l_x_1 ~= 1e999 then
                                v46 = l_x_1 ~= -1e999;
                            end;
                        end;
                    end;
                end;
                if v46 then
                    l_v28_SubjectPosition_0 = l_v28_SubjectPosition_0 + v44;
                end;
            elseif not v31 and v28.LastCameraTransform then
                local v47 = v28:IsInFirstPerson();
                if (v36 or v37) and v27 and l_v28_Humanoid_0 and l_v28_Humanoid_0.Torso then
                    if v47 then
                        if v28.LastSubjectCFrame and (v36 or v37) and v35:IsA("BasePart") then
                            local l_lookVector_0 = v28.LastSubjectCFrame.lookVector;
                            local l_lookVector_1 = v35.CFrame.lookVector;
                            local v50 = -l_atan2_0(l_lookVector_1.X * l_lookVector_0.Z - l_lookVector_1.Z * l_lookVector_0.X, l_lookVector_1.X * l_lookVector_0.X + l_lookVector_1.Z * l_lookVector_0.Z);
                            local v51 = false;
                            if v50 == v50 then
                                v51 = false;
                                if v50 ~= 1e999 then
                                    v51 = v50 ~= -1e999;
                                end;
                            end;
                            if v51 then
                                v28.RotateInput = v28.RotateInput + Vector2.new(v50, 0);
                            end;
                            v26 = 0;
                        end;
                    elseif not v41 then
                        local l_lookVector_2 = l_v28_Humanoid_0.Torso.CFrame.lookVector;
                        if v37 then
                            l_lookVector_2 = v35.CFrame.lookVector;
                        end;
                        local v53 = v26 + 3.839724354387525 * v30;
                        v26 = v53 > 4.363323129985824 and 4.363323129985824 or v53 < 0 and 0 or v53;
                        v53 = v26 * v30;
                        local v54 = v53 > 1 and 1 or v53 < 0 and 0 or v53;
                        if v28:IsInFirstPerson() then
                            v54 = 1;
                        end;
                        local l_l_lookVector_2_0 = l_lookVector_2;
                        local l_v28_CameraLook_0 = v28:GetCameraLook();
                        v53 = l_atan2_0(l_v28_CameraLook_0.X * l_l_lookVector_2_0.Z - l_v28_CameraLook_0.Z * l_l_lookVector_2_0.X, l_v28_CameraLook_0.X * l_l_lookVector_2_0.X + l_v28_CameraLook_0.Z * l_l_lookVector_2_0.Z);
                        l_l_lookVector_2_0 = false;
                        if v53 == v53 then
                            l_l_lookVector_2_0 = false;
                            if v53 ~= 1e999 then
                                l_l_lookVector_2_0 = v53 ~= -1e999;
                            end;
                        end;
                        if l_l_lookVector_2_0 and l_abs_0(v53) > 1.0E-4 then
                            v28.RotateInput = v28.RotateInput + Vector2.new(v53 * v54, 0);
                        end;
                    end;
                end;
            end;
            local l_VREnabled_0 = l_VRService_0.VREnabled;
            l_CurrentCamera_0.Focus = l_VREnabled_0 and v28:GetVRFocus(l_v28_SubjectPosition_0, v30) or l_new_1(l_v28_SubjectPosition_0);
            local l_p_0 = l_CurrentCamera_0.Focus.p;
            if l_VREnabled_0 and not v28:IsInFirstPerson() then
                local l_v28_CameraHeight_0 = v28:GetCameraHeight();
                local v60 = l_v28_SubjectPosition_0 - l_CurrentCamera_0.CFrame.p;
                local l_magnitude_0 = v60.magnitude;
                if l_v28_CameraZoom_0 < l_magnitude_0 or v28.RotateInput.x ~= 0 then
                    local v62 = l_min_0(l_magnitude_0, l_v28_CameraZoom_0);
                    v60 = v28:RotateCamera(v60.unit * Vector3.new(1, 0, 1, 0), Vector2.new(v28.RotateInput.x, 0)) * v62;
                    local v63 = l_p_0 - v60;
                    local l_lookVector_3 = l_CurrentCamera_0.CFrame.lookVector;
                    if v28.RotateInput.x ~= 0 then
                        l_lookVector_3 = v60;
                    end;
                    local v65 = Vector3.new(v63.x + l_lookVector_3.x, v63.y, v63.z + l_lookVector_3.z);
                    v28.RotateInput = v3;
                    l_CurrentCamera_0.CFrame = l_new_1(v63, v65) + l_new_0(0, l_v28_CameraHeight_0, 0);
                end;
            else
                local v66 = v28:RotateCamera(v28:GetCameraLook(), v28.RotateInput);
                v28.RotateInput = v3;
                l_CurrentCamera_0.CFrame = l_new_1(l_p_0 - l_v28_CameraZoom_0 * v66, l_p_0);
            end;
            v28.LastCameraTransform = l_CurrentCamera_0.CFrame;
            v28.LastCameraFocus = l_CurrentCamera_0.Focus;
            if (v36 or v37) and v35:IsA("BasePart") then
                v28.LastSubjectCFrame = v35.CFrame;
            else
                v28.LastSubjectCFrame = nil;
            end;
        end;
        v27 = v29;
    end;
    return v25;
end;