local _ = game:GetService("Players");
local v1 = require(script.Parent);
local v2 = Vector2.new(0, 0);
local l_new_0 = Vector2.new;
local l_new_1 = CFrame.new;
local l_atan2_0 = math.atan2;
local l_min_0 = math.min;
local function _(v7) --[[ Line: 12 ]] --[[ Name: IsFinite ]]
    local v8 = false;
    if v7 == v7 then
        v8 = false;
        if v7 ~= 1e999 then
            v8 = v7 ~= -1e999;
        end;
    end;
    return v8;
end;
local function _(v10, v11) --[[ Line: 18 ]] --[[ Name: findAngleBetweenXZVectors ]]
    -- upvalues: l_atan2_0 (copy)
    return (l_atan2_0(v11.X * v10.Z - v11.Z * v10.X, v11.X * v10.X + v11.Z * v10.Z));
end;
return function() --[[ Line: 22 ]] --[[ Name: CreateAttachCamera ]]
    -- upvalues: v1 (copy), l_min_0 (copy), l_atan2_0 (copy), l_new_0 (copy), v2 (copy), l_new_1 (copy)
    local v13 = v1();
    local v14 = tick();
    v13.Update = function(v15) --[[ Line: 26 ]] --[[ Name: Update ]]
        -- upvalues: v14 (ref), v13 (copy), l_min_0 (ref), l_atan2_0 (ref), l_new_0 (ref), v2 (ref), l_new_1 (ref)
        local v16 = tick();
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        if v14 == nil or v16 - v14 > 1 then
            v13:ResetCameraLook();
            v15.LastCameraTransform = nil;
        end;
        local l_v15_SubjectPosition_0 = v15:GetSubjectPosition();
        if l_v15_SubjectPosition_0 and l_CurrentCamera_0 then
            local l_v15_CameraZoom_0 = v15:GetCameraZoom();
            if l_v15_CameraZoom_0 <= 0 then
                l_v15_CameraZoom_0 = 0.1;
            end;
            local l_v15_Humanoid_0 = v15:GetHumanoid();
            if v14 and l_v15_Humanoid_0 and l_v15_Humanoid_0.Torso then
                local v21 = l_min_0(0.1, v16 - v14);
                local v22 = v15:UpdateGamepad();
                v15.RotateInput = v15.RotateInput + v22 * v21;
                local l_lookVector_0 = l_v15_Humanoid_0.Torso.CFrame.lookVector;
                local l_v15_CameraLook_0 = v15:GetCameraLook();
                local v25 = l_atan2_0(l_v15_CameraLook_0.X * l_lookVector_0.Z - l_v15_CameraLook_0.Z * l_lookVector_0.X, l_v15_CameraLook_0.X * l_lookVector_0.X + l_v15_CameraLook_0.Z * l_lookVector_0.Z);
                l_v15_CameraLook_0 = false;
                if v25 == v25 then
                    l_v15_CameraLook_0 = false;
                    if v25 ~= 1e999 then
                        l_v15_CameraLook_0 = v25 ~= -1e999;
                    end;
                end;
                if l_v15_CameraLook_0 then
                    v15.RotateInput = l_new_0(v25, v15.RotateInput.Y);
                end;
            end;
            local v26 = v15:RotateCamera(v15:GetCameraLook(), v15.RotateInput);
            v15.RotateInput = v2;
            l_CurrentCamera_0.Focus = l_new_1(l_v15_SubjectPosition_0);
            local v27 = l_new_1(l_v15_SubjectPosition_0 - l_v15_CameraZoom_0 * v26, l_v15_SubjectPosition_0);
            l_CurrentCamera_0.CFrame = v27;
            v15.LastCameraTransform = v27;
        end;
        v14 = v16;
    end;
    return v13;
end;