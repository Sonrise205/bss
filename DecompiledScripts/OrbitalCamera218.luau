local v0 = {
    InitialDistance = 25, 
    MinDistance = 10, 
    MaxDistance = 100, 
    InitialElevation = 35, 
    MinElevation = 35, 
    MaxElevation = 35, 
    ReferenceAzimuth = -45, 
    CWAzimuthTravel = 90, 
    CCWAzimuthTravel = 90, 
    UseAzimuthLimits = false
};
local v1 = nil;
local v2 = nil;
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = nil;
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = nil;
local v11 = {};
local l_Players_0 = game:GetService("Players");
local l_VRService_0 = game:GetService("VRService");
local v14 = require(script.Parent);
local v15 = Vector2.new(0, 0);
local l_new_0 = Vector3.new;
local l_new_1 = CFrame.new;
local l_min_0 = math.min;
local _ = math.max;
local l_atan2_0 = math.atan2;
local l_rad_0 = math.rad;
local l_abs_0 = math.abs;
local v23 = false;
local v24 = false;
local v25 = 1;
local function _(v26, v27, v28) --[[ Line: 73 ]] --[[ Name: clamp ]]
    if v28 < v27 then
        v28 = v27;
    end;
    return (math.clamp(v26, v27, v28));
end;
local function _(v30) --[[ Line: 80 ]] --[[ Name: IsFinite ]]
    local v31 = false;
    if v30 == v30 then
        v31 = false;
        if v30 ~= 1e999 then
            v31 = v30 ~= -1e999;
        end;
    end;
    return v31;
end;
local function _(v33) --[[ Line: 84 ]] --[[ Name: IsFiniteVector3 ]]
    local l_x_0 = v33.x;
    local v35 = false;
    if l_x_0 == l_x_0 then
        v35 = false;
        if l_x_0 ~= 1e999 then
            v35 = l_x_0 ~= -1e999;
        end;
    end;
    if v35 then
        l_x_0 = v33.y;
        v35 = false;
        if l_x_0 == l_x_0 then
            v35 = false;
            if l_x_0 ~= 1e999 then
                v35 = l_x_0 ~= -1e999;
            end;
        end;
        if v35 then
            l_x_0 = v33.z;
            v35 = false;
            if l_x_0 == l_x_0 then
                v35 = false;
                if l_x_0 ~= 1e999 then
                    v35 = l_x_0 ~= -1e999;
                end;
            end;
        end;
    end;
    return v35;
end;
local function _(v37, v38) --[[ Line: 90 ]] --[[ Name: findAngleBetweenXZVectors ]]
    -- upvalues: l_atan2_0 (copy)
    return (l_atan2_0(v38.X * v37.Z - v38.Z * v37.X, v38.X * v37.X + v38.Z * v37.Z));
end;
local function _(v40, v41) --[[ Line: 94 ]] --[[ Name: GetValueObject ]]
    local l_script_FirstChild_0 = script:FindFirstChild(v40);
    if l_script_FirstChild_0 then
        return l_script_FirstChild_0.Value;
    else
        return v41;
    end;
end;
local function v49(v44, v45, v46) --[[ Line: 102 ]] --[[ Name: LoadOrCreateNumberValueParameter ]]
    -- upvalues: v0 (copy), v11 (copy)
    local l_script_FirstChild_1 = script:FindFirstChild(v44);
    if l_script_FirstChild_1 and l_script_FirstChild_1:isA(v45) then
        v0[v44] = l_script_FirstChild_1.Value;
    elseif v0[v44] ~= nil then
        l_script_FirstChild_1 = Instance.new(v45);
        l_script_FirstChild_1.Name = v44;
        l_script_FirstChild_1.Parent = script;
        l_script_FirstChild_1.Value = v0[v44];
    else
        print("externalProperties table has no entry for ", v44);
        return;
    end;
    if v46 then
        if v11[v44] then
            v11[v44]:disconnect();
        end;
        v11[v44] = l_script_FirstChild_1.Changed:connect(function(v48) --[[ Line: 123 ]]
            -- upvalues: v0 (ref), v44 (copy), v46 (copy)
            v0[v44] = v48;
            v46();
        end);
    end;
end;
local function v50() --[[ Line: 130 ]] --[[ Name: SetAndBoundsCheckAzimuthValues ]]
    -- upvalues: v2 (ref), v0 (copy), v3 (ref), v4 (ref), v1 (ref)
    v2 = math.rad(v0.ReferenceAzimuth) - math.abs((math.rad(v0.CWAzimuthTravel)));
    v3 = math.rad(v0.ReferenceAzimuth) + math.abs((math.rad(v0.CCWAzimuthTravel)));
    v4 = v0.UseAzimuthLimits;
    if v4 then
        v1 = math.max(v1, v2);
        v1 = math.min(v1, v3);
    end;
end;
local function v53() --[[ Line: 140 ]] --[[ Name: SetAndBoundsCheckElevationValues ]]
    -- upvalues: v0 (copy), v6 (ref), v7 (ref), v5 (ref)
    local v51 = math.max(v0.MinElevation, -80);
    local v52 = math.min(v0.MaxElevation, 80);
    v6 = math.rad((math.min(v51, v52)));
    v7 = math.rad((math.max(v51, v52)));
    v5 = math.max(v5, v6);
    v5 = math.min(v5, v7);
end;
local function v54() --[[ Line: 156 ]] --[[ Name: SetAndBoundsCheckDistanceValues ]]
    -- upvalues: v9 (ref), v0 (copy), v10 (ref), v8 (ref)
    v9 = v0.MinDistance;
    v10 = v0.MaxDistance;
    v8 = math.max(v8, v9);
    v8 = math.min(v8, v10);
end;
local function v57() --[[ Line: 164 ]] --[[ Name: LoadNumberValueParameters ]]
    -- upvalues: v49 (copy), v50 (copy), v53 (copy), v54 (copy), v1 (ref), v0 (copy), v5 (ref), v8 (ref), v2 (ref), v3 (ref), v4 (ref), v6 (ref), v7 (ref), v9 (ref), v10 (ref)
    v49("InitialElevation", "NumberValue", nil);
    v49("InitialDistance", "NumberValue", nil);
    v49("ReferenceAzimuth", "NumberValue", v50);
    v49("CWAzimuthTravel", "NumberValue", v50);
    v49("CCWAzimuthTravel", "NumberValue", v50);
    v49("MinElevation", "NumberValue", v53);
    v49("MaxElevation", "NumberValue", v53);
    v49("MinDistance", "NumberValue", v54);
    v49("MaxDistance", "NumberValue", v54);
    v49("UseAzimuthLimits", "BoolValue", v50);
    v1 = math.rad(v0.ReferenceAzimuth);
    v5 = math.rad(v0.InitialElevation);
    v8 = v0.InitialDistance;
    v2 = math.rad(v0.ReferenceAzimuth) - math.abs((math.rad(v0.CWAzimuthTravel)));
    v3 = math.rad(v0.ReferenceAzimuth) + math.abs((math.rad(v0.CCWAzimuthTravel)));
    v4 = v0.UseAzimuthLimits;
    if v4 then
        v1 = math.max(v1, v2);
        v1 = math.min(v1, v3);
    end;
    local v55 = math.max(v0.MinElevation, -80);
    local v56 = math.min(v0.MaxElevation, 80);
    v6 = math.rad((math.min(v55, v56)));
    v7 = math.rad((math.max(v55, v56)));
    v5 = math.max(v5, v6);
    v5 = math.min(v5, v7);
    v9 = v0.MinDistance;
    v10 = v0.MaxDistance;
    v8 = math.max(v8, v9);
    v8 = math.min(v8, v10);
end;
return function() --[[ Line: 189 ]] --[[ Name: CreateOrbitalCamera ]]
    -- upvalues: v14 (copy), v57 (copy), v8 (ref), l_Players_0 (copy), l_min_0 (copy), v15 (copy), l_rad_0 (copy), v25 (ref), l_atan2_0 (copy), l_abs_0 (copy), l_VRService_0 (copy), l_new_1 (copy), l_new_0 (copy), v1 (ref), v4 (ref), v2 (ref), v3 (ref), v9 (ref), v10 (ref), v5 (ref), v6 (ref), v7 (ref), v23 (ref), v24 (ref)
    local v58 = v14();
    v57();
    v58.DefaultZoom = v8;
    local v59 = 0;
    local v60 = tick();
    v58.LastUserPanCamera = tick();
    v58.Update = function(v61) --[[ Line: 204 ]] --[[ Name: Update ]]
        -- upvalues: v58 (copy), v60 (ref), l_Players_0 (ref), l_min_0 (ref), v15 (ref), l_rad_0 (ref), v59 (ref), v8 (ref), v25 (ref), l_atan2_0 (ref), l_abs_0 (ref), l_VRService_0 (ref), l_new_1 (ref), l_new_0 (ref), v1 (ref), v4 (ref), v2 (ref), v3 (ref), v9 (ref), v10 (ref), v5 (ref), v6 (ref), v7 (ref)
        v58:ProcessTweens();
        local v62 = tick();
        local v63 = v62 - v60;
        local v64 = v61.UserPanningTheCamera == true;
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
        local l_v61_Humanoid_0 = v61:GetHumanoid();
        local v68 = l_CurrentCamera_0 and l_CurrentCamera_0.CameraSubject;
        local v69 = v68 and v68:IsA("VehicleSeat");
        local v70 = v68 and v68:IsA("SkateboardPlatform");
        if v60 == nil or v62 - v60 > 1 then
            v58:ResetCameraLook();
            v61.LastCameraTransform = nil;
        end;
        if v60 then
            local v71 = v61:UpdateGamepad();
            if v61:ShouldUseVRRotation() then
                v61.RotateInput = v61.RotateInput + v61:GetVRRotationInput();
            else
                local v72 = l_min_0(0.1, v62 - v60);
                if v71 ~= v15 then
                    v64 = true;
                    v61.RotateInput = v61.RotateInput + v71 * v72;
                end;
                local v73 = 0;
                if not v69 and not v70 then
                    v73 = v73 + (v61.TurningLeft and -120 or 0) + (v61.TurningRight and 120 or 0);
                end;
                if v73 ~= 0 then
                    v61.RotateInput = v61.RotateInput + Vector2.new(l_rad_0(v73 * v72), 0);
                    v64 = true;
                end;
            end;
        end;
        if v64 then
            v59 = 0;
            v58.LastUserPanCamera = tick();
        end;
        local v74 = v62 - v58.LastUserPanCamera < 2;
        local l_v61_SubjectPosition_0 = v61:GetSubjectPosition();
        if l_v61_SubjectPosition_0 and l_LocalPlayer_0 and l_CurrentCamera_0 then
            local v76 = v61:ZoomCamera(v8 * v25);
            if not v64 and v61.LastCameraTransform then
                local v77 = v61:IsInFirstPerson();
                if (v69 or v70) and v60 and l_v61_Humanoid_0 and l_v61_Humanoid_0.Torso then
                    if v77 then
                        if v61.LastSubjectCFrame and (v69 or v70) and v68:IsA("BasePart") then
                            local l_lookVector_0 = v61.LastSubjectCFrame.lookVector;
                            local l_lookVector_1 = v68.CFrame.lookVector;
                            local v80 = -l_atan2_0(l_lookVector_1.X * l_lookVector_0.Z - l_lookVector_1.Z * l_lookVector_0.X, l_lookVector_1.X * l_lookVector_0.X + l_lookVector_1.Z * l_lookVector_0.Z);
                            local v81 = false;
                            if v80 == v80 then
                                v81 = false;
                                if v80 ~= 1e999 then
                                    v81 = v80 ~= -1e999;
                                end;
                            end;
                            if v81 then
                                v61.RotateInput = v61.RotateInput + Vector2.new(v80, 0);
                            end;
                            v59 = 0;
                        end;
                    elseif not v74 then
                        local l_lookVector_2 = l_v61_Humanoid_0.Torso.CFrame.lookVector;
                        if v70 then
                            l_lookVector_2 = v68.CFrame.lookVector;
                        end;
                        local v83 = v59 + 3.839724354387525 * v63;
                        if v83 < 4.363323129985824 then
                            v83 = 4.363323129985824;
                        end;
                        v59 = math.clamp(0, 4.363323129985824, v83);
                        v83 = v59 * v63;
                        if v83 < 1 then
                            v83 = 1;
                        end;
                        local v84 = math.clamp(0, 1, v83);
                        if v61:IsInFirstPerson() then
                            v84 = 1;
                        end;
                        local l_l_lookVector_2_0 = l_lookVector_2;
                        local l_v61_CameraLook_0 = v61:GetCameraLook();
                        v83 = l_atan2_0(l_v61_CameraLook_0.X * l_l_lookVector_2_0.Z - l_v61_CameraLook_0.Z * l_l_lookVector_2_0.X, l_v61_CameraLook_0.X * l_l_lookVector_2_0.X + l_v61_CameraLook_0.Z * l_l_lookVector_2_0.Z);
                        l_l_lookVector_2_0 = false;
                        if v83 == v83 then
                            l_l_lookVector_2_0 = false;
                            if v83 ~= 1e999 then
                                l_l_lookVector_2_0 = v83 ~= -1e999;
                            end;
                        end;
                        if l_l_lookVector_2_0 and l_abs_0(v83) > 1.0E-4 then
                            v61.RotateInput = v61.RotateInput + Vector2.new(v83 * v84, 0);
                        end;
                    end;
                end;
            end;
            local l_VREnabled_0 = l_VRService_0.VREnabled;
            l_CurrentCamera_0.Focus = l_VREnabled_0 and v61:GetVRFocus(l_v61_SubjectPosition_0, v63) or l_new_1(l_v61_SubjectPosition_0);
            local l_p_0 = l_CurrentCamera_0.Focus.p;
            if l_VREnabled_0 and not v61:IsInFirstPerson() then
                local l_v61_CameraHeight_0 = v61:GetCameraHeight();
                local v90 = l_v61_SubjectPosition_0 - l_CurrentCamera_0.CFrame.p;
                local l_magnitude_0 = v90.magnitude;
                if v76 < l_magnitude_0 or v61.RotateInput.x ~= 0 then
                    local v92 = l_min_0(l_magnitude_0, v76);
                    v90 = v61:RotateCamera(v90.unit * Vector3.new(1, 0, 1, 0), Vector2.new(v61.RotateInput.x, 0)) * v92;
                    local v93 = l_p_0 - v90;
                    local l_lookVector_3 = l_CurrentCamera_0.CFrame.lookVector;
                    if v61.RotateInput.x ~= 0 then
                        l_lookVector_3 = v90;
                    end;
                    local v95 = Vector3.new(v93.x + l_lookVector_3.x, v93.y, v93.z + l_lookVector_3.z);
                    v61.RotateInput = v15;
                    l_CurrentCamera_0.CFrame = l_new_1(v93, v95) + l_new_0(0, l_v61_CameraHeight_0, 0);
                end;
            else
                v1 = v1 - v61.RotateInput.x;
                if v4 then
                    local l_v1_0 = v1;
                    local l_v2_0 = v2;
                    local l_v3_0 = v3;
                    if l_v3_0 < l_v2_0 then
                        l_v3_0 = l_v2_0;
                    end;
                    v1 = math.clamp(l_v1_0, l_v2_0, l_v3_0);
                else
                    v1 = v1 ~= 0 and math.sign(v1) * (math.abs(v1) % 6.283185307179586) or 0;
                end;
                local l_v9_0 = v9;
                local l_v10_0 = v10;
                if l_v10_0 < l_v9_0 then
                    l_v10_0 = l_v9_0;
                end;
                v8 = math.clamp(v76, l_v9_0, l_v10_0);
                l_v9_0 = v5 + v61.RotateInput.y;
                l_v10_0 = v6;
                local l_v7_0 = v7;
                if l_v7_0 < l_v10_0 then
                    l_v7_0 = l_v10_0;
                end;
                v5 = math.clamp(l_v9_0, l_v10_0, l_v7_0);
                l_v9_0 = l_v61_SubjectPosition_0 + v8 * (CFrame.fromEulerAnglesYXZ(-v5, v1, 0) * Vector3.new(0, 0, 1, 0));
                l_CurrentCamera_0.CFrame = CFrame.new(l_v9_0, l_v61_SubjectPosition_0);
                v61.RotateInput = v15;
            end;
            v61.LastCameraTransform = l_CurrentCamera_0.CFrame;
            v61.LastCameraFocus = l_CurrentCamera_0.Focus;
            if (v69 or v70) and v68:IsA("BasePart") then
                v61.LastSubjectCFrame = v68.CFrame;
            else
                v61.LastSubjectCFrame = nil;
            end;
        end;
        v60 = v62;
    end;
    v58.GetCameraZoom = function(_) --[[ Line: 352 ]] --[[ Name: GetCameraZoom ]]
        -- upvalues: v8 (ref)
        return v8;
    end;
    v58.ZoomCamera = function(v103, v104) --[[ Line: 356 ]] --[[ Name: ZoomCamera ]]
        -- upvalues: l_Players_0 (ref), v8 (ref), v9 (ref), v10 (ref)
        if l_Players_0.LocalPlayer then
            local l_v9_1 = v9;
            local l_v10_1 = v10;
            if l_v10_1 < l_v9_1 then
                l_v10_1 = l_v9_1;
            end;
            v8 = math.clamp(v104, l_v9_1, l_v10_1);
        end;
        local _ = v103:GetCameraZoom() < 2;
        v103:UpdateMouseBehavior();
        return v103:GetCameraZoom();
    end;
    v58.ZoomCameraBy = function(v108, v109) --[[ Line: 370 ]] --[[ Name: ZoomCameraBy ]]
        -- upvalues: v8 (ref)
        local _ = v8;
        v108:ZoomCamera((v108:rk4Integrator(v8, v109, 1)));
        return v108:GetCameraZoom();
    end;
    v58.ZoomCameraFixedBy = function(v111, v112) --[[ Line: 378 ]] --[[ Name: ZoomCameraFixedBy ]]
        return v111:ZoomCamera(v111:GetCameraZoom() + v112);
    end;
    v58.SetInitialOrientation = function(v113, v114) --[[ Line: 382 ]] --[[ Name: SetInitialOrientation ]]
        -- upvalues: l_atan2_0 (ref)
        local l_unit_0 = (v114.Torso.CFrame.lookVector - Vector3.new(0, 0.23000000417232513, 0, 0)).unit;
        local l_v113_CameraLook_0 = v113:GetCameraLook();
        local v117 = l_atan2_0(l_v113_CameraLook_0.X * l_unit_0.Z - l_v113_CameraLook_0.Z * l_unit_0.X, l_v113_CameraLook_0.X * l_unit_0.X + l_v113_CameraLook_0.Z * l_unit_0.Z);
        l_v113_CameraLook_0 = math.asin(v113:GetCameraLook().y) - math.asin(l_unit_0.y);
        local l_v117_0 = v117;
        local v119 = false;
        if l_v117_0 == l_v117_0 then
            v119 = false;
            if l_v117_0 ~= 1e999 then
                v119 = l_v117_0 ~= -1e999;
            end;
        end;
        if not v119 then
            v117 = 0;
        end;
        l_v117_0 = l_v113_CameraLook_0;
        v119 = false;
        if l_v117_0 == l_v117_0 then
            v119 = false;
            if l_v117_0 ~= 1e999 then
                v119 = l_v117_0 ~= -1e999;
            end;
        end;
        if not v119 then
            l_v113_CameraLook_0 = 0;
        end;
        v113.RotateInput = Vector2.new(v117, l_v113_CameraLook_0);
    end;
    v58.getGamepadPan = function(_, v121, v122) --[[ Line: 395 ]] --[[ Name: getGamepadPan ]]
        -- upvalues: v58 (copy), v23 (ref), v24 (ref), v25 (ref), v15 (ref)
        if v122.UserInputType == v58.activeGamepad and v122.KeyCode == Enum.KeyCode.Thumbstick2 then
            if v23 or v24 then
                if v122.Position.Y > 0.2 then
                    v25 = 0.96;
                    return;
                elseif v122.Position.Y < -0.2 then
                    v25 = 1.04;
                    return;
                else
                    v25 = 1;
                    return;
                end;
            elseif v121 == Enum.UserInputState.Cancel then
                v58.GamepadPanningCamera = v15;
                return;
            elseif Vector2.new(v122.Position.X, -v122.Position.Y).magnitude > 0.2 then
                v58.GamepadPanningCamera = Vector2.new(v122.Position.X, -v122.Position.Y);
                return;
            else
                v58.GamepadPanningCamera = v15;
            end;
        end;
    end;
    v58.doGamepadZoom = function(_, v124, v125) --[[ Line: 422 ]] --[[ Name: doGamepadZoom ]]
        -- upvalues: v58 (copy), v23 (ref), v24 (ref), v25 (ref)
        if v125.UserInputType == v58.activeGamepad and (v125.KeyCode == Enum.KeyCode.ButtonR3 or v125.KeyCode == Enum.KeyCode.ButtonL3) then
            if v124 == Enum.UserInputState.Begin then
                v23 = v125.KeyCode == Enum.KeyCode.ButtonR3;
                v24 = v125.KeyCode == Enum.KeyCode.ButtonL3;
                return;
            elseif v124 == Enum.UserInputState.End then
                if v125.KeyCode == Enum.KeyCode.ButtonR3 then
                    v23 = false;
                elseif v125.KeyCode == Enum.KeyCode.ButtonL3 then
                    v24 = false;
                end;
                if not v23 and not v24 then
                    v25 = 1;
                end;
            end;
        end;
    end;
    v58.BindGamepadInputActions = function(_) --[[ Line: 440 ]] --[[ Name: BindGamepadInputActions ]]
        -- upvalues: v58 (copy)
        local l_ContextActionService_0 = game:GetService("ContextActionService");
        l_ContextActionService_0:BindAction("OrbitalCamGamepadPan", v58.getGamepadPan, false, Enum.KeyCode.Thumbstick2);
        l_ContextActionService_0:BindAction("OrbitalCamGamepadZoom", v58.doGamepadZoom, false, Enum.KeyCode.ButtonR3);
        l_ContextActionService_0:BindAction("OrbitalCamGamepadZoomAlt", v58.doGamepadZoom, false, Enum.KeyCode.ButtonL3);
    end;
    return v58;
end;