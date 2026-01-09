local l_Players_0 = game:GetService("Players");
local l_VRService_0 = game:GetService("VRService");
local v2 = require(script.Parent);
local l_new_0 = CFrame.new;
local l_new_1 = Vector2.new;
local _ = Vector3.new;
local l_min_0 = math.min;
local _ = math.max;
local l_atan2_0 = math.atan2;
local l_rad_0 = math.rad;
local l_abs_0 = math.abs;
local l_Climbing_0 = Enum.HumanoidStateType.Climbing;
local v12 = Vector2.new(0, 0);
local function _(v13, v14, v15) --[[ Line: 22 ]] --[[ Name: clamp ]]
    return v14 < v15 and v14 or v15 < v13 and v13 or v15;
end;
local function _(v17) --[[ Line: 26 ]] --[[ Name: IsFinite ]]
    local v18 = false;
    if v17 == v17 then
        v18 = false;
        if v17 ~= 1e999 then
            v18 = v17 ~= -1e999;
        end;
    end;
    return v18;
end;
local function _(v20) --[[ Line: 30 ]] --[[ Name: IsFiniteVector3 ]]
    local l_x_0 = v20.x;
    local v22 = false;
    if l_x_0 == l_x_0 then
        v22 = false;
        if l_x_0 ~= 1e999 then
            v22 = l_x_0 ~= -1e999;
        end;
    end;
    if v22 then
        l_x_0 = v20.y;
        v22 = false;
        if l_x_0 == l_x_0 then
            v22 = false;
            if l_x_0 ~= 1e999 then
                v22 = l_x_0 ~= -1e999;
            end;
        end;
        if v22 then
            l_x_0 = v20.z;
            v22 = false;
            if l_x_0 == l_x_0 then
                v22 = false;
                if l_x_0 ~= 1e999 then
                    v22 = l_x_0 ~= -1e999;
                end;
            end;
        end;
    end;
    return v22;
end;
local function _(v24, v25) --[[ Line: 35 ]] --[[ Name: findAngleBetweenXZVectors ]]
    -- upvalues: l_atan2_0 (copy)
    return (l_atan2_0(v25.X * v24.Z - v25.Z * v24.X, v25.X * v24.X + v25.Z * v24.Z));
end;
return function() --[[ Line: 40 ]] --[[ Name: CreateFollowCamera ]]
    -- upvalues: v2 (copy), l_Players_0 (copy), l_Climbing_0 (copy), l_min_0 (copy), l_new_1 (copy), l_rad_0 (copy), l_atan2_0 (copy), l_abs_0 (copy), l_VRService_0 (copy), v12 (copy), l_new_0 (copy)
    local v27 = v2();
    local v28 = 0;
    local v29 = tick();
    v27.LastUserPanCamera = tick();
    v27.Update = function(v30) --[[ Line: 50 ]] --[[ Name: Update ]]
        -- upvalues: v27 (copy), v29 (ref), l_Players_0 (ref), l_Climbing_0 (ref), l_min_0 (ref), l_new_1 (ref), l_rad_0 (ref), v28 (ref), l_atan2_0 (ref), l_abs_0 (ref), l_VRService_0 (ref), v12 (ref), l_new_0 (ref)
        v27:ProcessTweens();
        local v31 = tick();
        local v32 = v31 - v29;
        local v33 = v30.UserPanningTheCamera == true;
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
        local l_v30_Humanoid_0 = v30:GetHumanoid();
        local v37 = l_CurrentCamera_0 and l_CurrentCamera_0.CameraSubject;
        local v38 = l_v30_Humanoid_0 and l_v30_Humanoid_0:GetState() == l_Climbing_0;
        local v39 = v37 and v37:IsA("VehicleSeat");
        local v40 = v37 and v37:IsA("SkateboardPlatform");
        if v29 == nil or v31 - v29 > 1 then
            v27:ResetCameraLook();
            v30.LastCameraTransform = nil;
        end;
        if v29 then
            if v30:ShouldUseVRRotation() then
                v30.RotateInput = v30.RotateInput + v30:GetVRRotationInput();
            else
                local v41 = l_min_0(0.1, v31 - v29);
                local v42 = 0;
                if not v39 and not v40 then
                    v42 = v42 + (v30.TurningLeft and -120 or 0) + (v30.TurningRight and 120 or 0);
                end;
                local v43 = v30:UpdateGamepad();
                if v43 ~= Vector2.new(0, 0) then
                    v33 = true;
                    v30.RotateInput = v30.RotateInput + v43 * v41;
                end;
                if v42 ~= 0 then
                    v33 = true;
                    v30.RotateInput = v30.RotateInput + l_new_1(l_rad_0(v42 * v41), 0);
                end;
            end;
        end;
        if v33 then
            v28 = 0;
            v27.LastUserPanCamera = tick();
        end;
        local v44 = v31 - v27.LastUserPanCamera < 2;
        local l_v30_SubjectPosition_0 = v30:GetSubjectPosition();
        if l_v30_SubjectPosition_0 and l_LocalPlayer_0 and l_CurrentCamera_0 then
            local l_v30_CameraZoom_0 = v30:GetCameraZoom();
            if l_v30_CameraZoom_0 < 0.5 then
                l_v30_CameraZoom_0 = 0.5;
            end;
            if v30:GetShiftLock() and not v30:IsInFirstPerson() then
                local v47 = (v30:RotateCamera(v30:GetCameraLook(), v30.RotateInput) * Vector3.new(1, 0, 1, 0)):Cross((Vector3.new(0, 1, 0, 0))).unit * 1.75;
                local l_x_1 = v47.x;
                local v49 = false;
                if l_x_1 == l_x_1 then
                    v49 = false;
                    if l_x_1 ~= 1e999 then
                        v49 = l_x_1 ~= -1e999;
                    end;
                end;
                if v49 then
                    l_x_1 = v47.y;
                    v49 = false;
                    if l_x_1 == l_x_1 then
                        v49 = false;
                        if l_x_1 ~= 1e999 then
                            v49 = l_x_1 ~= -1e999;
                        end;
                    end;
                    if v49 then
                        l_x_1 = v47.z;
                        v49 = false;
                        if l_x_1 == l_x_1 then
                            v49 = false;
                            if l_x_1 ~= 1e999 then
                                v49 = l_x_1 ~= -1e999;
                            end;
                        end;
                    end;
                end;
                if v49 then
                    l_v30_SubjectPosition_0 = l_v30_SubjectPosition_0 + v47;
                end;
            elseif v30.LastCameraTransform and not v33 then
                local v50 = v30:IsInFirstPerson();
                if (v38 or v39 or v40) and v29 and l_v30_Humanoid_0 and l_v30_Humanoid_0.Torso then
                    if v50 then
                        if v30.LastSubjectCFrame and (v39 or v40) and v37:IsA("BasePart") then
                            local l_lookVector_0 = v30.LastSubjectCFrame.lookVector;
                            local l_lookVector_1 = v37.CFrame.lookVector;
                            local v53 = -l_atan2_0(l_lookVector_1.X * l_lookVector_0.Z - l_lookVector_1.Z * l_lookVector_0.X, l_lookVector_1.X * l_lookVector_0.X + l_lookVector_1.Z * l_lookVector_0.Z);
                            local v54 = false;
                            if v53 == v53 then
                                v54 = false;
                                if v53 ~= 1e999 then
                                    v54 = v53 ~= -1e999;
                                end;
                            end;
                            if v54 then
                                v30.RotateInput = v30.RotateInput + Vector2.new(v53, 0);
                            end;
                            v28 = 0;
                        end;
                    elseif not v44 then
                        local l_lookVector_2 = l_v30_Humanoid_0.Torso.CFrame.lookVector;
                        if v40 then
                            l_lookVector_2 = v37.CFrame.lookVector;
                        end;
                        local v56 = v28 + 3.839724354387525 * v32;
                        v28 = v56 > 4.363323129985824 and 4.363323129985824 or v56 < 0 and 0 or v56;
                        v56 = v28 * v32;
                        local v57 = v56 > 1 and 1 or v56 < 0 and 0 or v56;
                        if not v38 and v30:IsInFirstPerson() then
                            v57 = 1;
                        end;
                        local l_l_lookVector_2_0 = l_lookVector_2;
                        local l_v30_CameraLook_0 = v30:GetCameraLook();
                        v56 = l_atan2_0(l_v30_CameraLook_0.X * l_l_lookVector_2_0.Z - l_v30_CameraLook_0.Z * l_l_lookVector_2_0.X, l_v30_CameraLook_0.X * l_l_lookVector_2_0.X + l_v30_CameraLook_0.Z * l_l_lookVector_2_0.Z);
                        l_l_lookVector_2_0 = false;
                        if v56 == v56 then
                            l_l_lookVector_2_0 = false;
                            if v56 ~= 1e999 then
                                l_l_lookVector_2_0 = v56 ~= -1e999;
                            end;
                        end;
                        if l_l_lookVector_2_0 and l_abs_0(v56) > 1.0E-4 then
                            v30.RotateInput = v30.RotateInput + Vector2.new(v56 * v57, 0);
                        end;
                    end;
                elseif not v50 and not v44 and not l_VRService_0.VREnabled then
                    local v60 = -(v30.LastCameraTransform.p - l_v30_SubjectPosition_0);
                    local l_v30_CameraLook_1 = v30:GetCameraLook();
                    local v62 = l_atan2_0(l_v30_CameraLook_1.X * v60.Z - l_v30_CameraLook_1.Z * v60.X, l_v30_CameraLook_1.X * v60.X + l_v30_CameraLook_1.Z * v60.Z);
                    l_v30_CameraLook_1 = false;
                    if v62 == v62 then
                        l_v30_CameraLook_1 = false;
                        if v62 ~= 1e999 then
                            l_v30_CameraLook_1 = v62 ~= -1e999;
                        end;
                    end;
                    if l_v30_CameraLook_1 and math.abs(v62) > 1.0E-4 and l_abs_0(v62) > 0.4 * v32 then
                        v30.RotateInput = v30.RotateInput + Vector2.new(v62, 0);
                    end;
                end;
            end;
            local v63 = v30:RotateCamera(v30:GetCameraLook(), v30.RotateInput);
            v30.RotateInput = v12;
            if l_VRService_0.VREnabled then
                l_CurrentCamera_0.Focus = v30:GetVRFocus(l_v30_SubjectPosition_0, v32);
            elseif v30:IsPortraitMode() then
                l_CurrentCamera_0.Focus = l_new_0(l_v30_SubjectPosition_0 + Vector3.new(0, -3, 0, 0));
            else
                l_CurrentCamera_0.Focus = l_new_0(l_v30_SubjectPosition_0);
            end;
            l_CurrentCamera_0.CFrame = l_new_0(l_CurrentCamera_0.Focus.p - l_v30_CameraZoom_0 * v63, l_CurrentCamera_0.Focus.p) + Vector3.new(0, v30:GetCameraHeight(), 0);
            v30.LastCameraTransform = l_CurrentCamera_0.CFrame;
            v30.LastCameraFocus = l_CurrentCamera_0.Focus;
            if v39 or v40 and v37:IsA("BasePart") then
                v30.LastSubjectCFrame = v37.CFrame;
            else
                v30.LastSubjectCFrame = nil;
            end;
        end;
        v29 = v31;
    end;
    return v27;
end;