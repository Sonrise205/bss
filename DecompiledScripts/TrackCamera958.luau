local l_Players_0 = game:GetService("Players");
local v1 = require(script.Parent);
local v2 = Vector2.new(0, 0);
local l_new_0 = CFrame.new;
local l_min_0 = math.min;
return function() --[[ Line: 9 ]] --[[ Name: CreateTrackCamera ]]
    -- upvalues: v1 (copy), l_Players_0 (copy), l_min_0 (copy), v2 (copy), l_new_0 (copy)
    local v5 = v1();
    local v6 = tick();
    v5.Update = function(v7) --[[ Line: 13 ]] --[[ Name: Update ]]
        -- upvalues: l_Players_0 (ref), v6 (ref), v5 (copy), l_min_0 (ref), v2 (ref), l_new_0 (ref)
        local v8 = tick();
        local v9 = v7.UserPanningTheCamera == true;
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
        if v6 == nil or v8 - v6 > 1 then
            v5:ResetCameraLook();
            v7.LastCameraTransform = nil;
        end;
        if v6 then
            local v12 = l_min_0(0.1, v8 - v6);
            local v13 = v7:UpdateGamepad();
            if v13 ~= v2 then
                v9 = true;
                v7.RotateInput = v7.RotateInput + v13 * v12;
            end;
        end;
        local l_v7_SubjectPosition_0 = v7:GetSubjectPosition();
        if l_v7_SubjectPosition_0 and l_LocalPlayer_0 and l_CurrentCamera_0 then
            local l_v7_CameraZoom_0 = v7:GetCameraZoom();
            if l_v7_CameraZoom_0 <= 0 then
                l_v7_CameraZoom_0 = 0.1;
            end;
            local v16 = v7:RotateCamera(v7:GetCameraLook(), v7.RotateInput);
            v7.RotateInput = v2;
            l_CurrentCamera_0.Focus = l_new_0(l_v7_SubjectPosition_0);
            l_CurrentCamera_0.CFrame = l_new_0(l_v7_SubjectPosition_0 - l_v7_CameraZoom_0 * v16, l_v7_SubjectPosition_0);
            v7.LastCameraTransform = l_CurrentCamera_0.CoordinateFrame;
        end;
        v6 = v8;
    end;
    return v5;
end;