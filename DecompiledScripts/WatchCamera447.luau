local l_Players_0 = game:GetService("Players");
local v1 = require(script.Parent);
local v2 = Vector2.new(0, 0);
local l_new_0 = CFrame.new;
return function() --[[ Line: 8 ]] --[[ Name: CreateWatchCamera ]]
    -- upvalues: v1 (copy), l_Players_0 (copy), v2 (copy), l_new_0 (copy)
    local v4 = v1();
    v4.PanEnabled = false;
    local v5 = tick();
    v4.Update = function(v6) --[[ Line: 13 ]] --[[ Name: Update ]]
        -- upvalues: l_Players_0 (ref), v5 (ref), v4 (copy), v2 (ref), l_new_0 (ref)
        local v7 = tick();
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
        if v5 == nil or v7 - v5 > 1 then
            v4:ResetCameraLook();
            v6.LastZoom = nil;
        end;
        local l_v6_SubjectPosition_0 = v6:GetSubjectPosition();
        if l_v6_SubjectPosition_0 and l_LocalPlayer_0 and l_CurrentCamera_0 then
            local v11 = nil;
            local l_v6_Humanoid_0 = v6:GetHumanoid();
            if l_v6_Humanoid_0 and l_v6_Humanoid_0.Torso then
                local v13 = l_v6_SubjectPosition_0 - l_CurrentCamera_0.CFrame.p;
                v11 = v13.unit;
                if v6.LastZoom and v6.LastZoom == v6:GetCameraZoom() then
                    v6:ZoomCamera(v13.magnitude);
                end;
            end;
            local l_v6_CameraZoom_0 = v6:GetCameraZoom();
            if l_v6_CameraZoom_0 <= 0 then
                l_v6_CameraZoom_0 = 0.1;
            end;
            local v15 = v6:RotateVector(v11 or v6:GetCameraLook(), v6.RotateInput);
            v6.RotateInput = v2;
            local v16 = l_new_0(l_v6_SubjectPosition_0);
            local v17 = l_new_0(v16.p - l_v6_CameraZoom_0 * v15, l_v6_SubjectPosition_0);
            l_CurrentCamera_0.Focus = v16;
            l_CurrentCamera_0.CFrame = v17;
            v6.LastZoom = l_v6_CameraZoom_0;
        end;
        v5 = v7;
    end;
    return v4;
end;