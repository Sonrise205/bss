local l_VRService_0 = game:GetService("VRService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_RunService_0 = game:GetService("RunService");
local l_Players_0 = game:GetService("Players");
local l_PathfindingService_0 = game:GetService("PathfindingService");
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_StarterGui_0 = game:GetService("StarterGui");
local v7 = require(script.Parent);
local v8 = nil;
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local v10 = {};
local v11 = nil;
local v12 = nil;
local v13 = nil;
local v14 = nil;
local v15 = nil;
local v16 = 0;
local v17 = Vector3.new(0, 0, 0, 0);
local v18 = 0;
local v19 = tick();
local l_BindableEvent_0 = Instance.new("BindableEvent");
l_BindableEvent_0.Name = "MovementUpdate";
l_BindableEvent_0.Parent = script;
coroutine.wrap(function() --[[ Line: 45 ]]
    -- upvalues: v8 (ref)
    local l_PathDisplay_0 = script.Parent.Parent:WaitForChild("PathDisplay");
    if l_PathDisplay_0 then
        v8 = require(l_PathDisplay_0);
    end;
end)();
local function _(v22) --[[ Line: 52 ]] --[[ Name: setLaserPointerMode ]]
    -- upvalues: l_StarterGui_0 (copy)
    pcall(function() --[[ Line: 53 ]]
        -- upvalues: l_StarterGui_0 (ref), v22 (copy)
        l_StarterGui_0:SetCore("VRLaserPointerMode", v22);
    end);
end;
local function v27() --[[ Line: 58 ]] --[[ Name: getLocalHumanoid ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    local l_Character_0 = l_LocalPlayer_0.Character;
    if not l_Character_0 then
        return;
    else
        for _, v26 in pairs(l_Character_0:GetChildren()) do
            if v26:IsA("Humanoid") then
                return v26;
            end;
        end;
        return nil;
    end;
end;
local function _() --[[ Line: 72 ]] --[[ Name: hasBothHandControllers ]]
    -- upvalues: l_VRService_0 (copy)
    return l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);
end;
local function _() --[[ Line: 76 ]] --[[ Name: hasAnyHandControllers ]]
    -- upvalues: l_VRService_0 (copy)
    return l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand);
end;
local function _() --[[ Line: 80 ]] --[[ Name: isMobileVR ]]
    -- upvalues: l_UserInputService_0 (copy)
    return l_UserInputService_0.TouchEnabled;
end;
local function _() --[[ Line: 84 ]] --[[ Name: hasGamepad ]]
    -- upvalues: l_UserInputService_0 (copy)
    return l_UserInputService_0.GamepadEnabled;
end;
local function _() --[[ Line: 88 ]] --[[ Name: shouldUseNavigationLaser ]]
    -- upvalues: l_UserInputService_0 (copy), l_VRService_0 (copy)
    if l_UserInputService_0.TouchEnabled then
        return true;
    elseif l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand) then
        return false;
    elseif not (l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) then
        return not l_UserInputService_0.GamepadEnabled;
    else
        return true;
    end;
end;
local function _(v33) --[[ Line: 108 ]] --[[ Name: IsFinite ]]
    local v34 = false;
    if v33 == v33 then
        v34 = false;
        if v33 ~= 1e999 then
            v34 = v33 ~= -1e999;
        end;
    end;
    return v34;
end;
local function _(v36) --[[ Line: 112 ]] --[[ Name: IsFiniteVector3 ]]
    local l_x_0 = v36.x;
    local v38 = false;
    if l_x_0 == l_x_0 then
        v38 = false;
        if l_x_0 ~= 1e999 then
            v38 = l_x_0 ~= -1e999;
        end;
    end;
    if v38 then
        l_x_0 = v36.y;
        v38 = false;
        if l_x_0 == l_x_0 then
            v38 = false;
            if l_x_0 ~= 1e999 then
                v38 = l_x_0 ~= -1e999;
            end;
        end;
        if v38 then
            l_x_0 = v36.z;
            v38 = false;
            if l_x_0 == l_x_0 then
                v38 = false;
                if l_x_0 ~= 1e999 then
                    v38 = l_x_0 ~= -1e999;
                end;
            end;
        end;
    end;
    return v38;
end;
local v40 = false;
local function v43(v41) --[[ Line: 118 ]] --[[ Name: startFollowingPath ]]
    -- upvalues: v14 (ref), v15 (ref), v16 (ref), v40 (ref), v19 (ref), v27 (copy), v18 (ref), l_BindableEvent_0 (copy), v13 (ref)
    v14 = v41;
    v15 = v14:GetPointCoordinates();
    v16 = 1;
    v40 = true;
    v19 = tick();
    local v42 = v27();
    if v42 and v42.Torso and #v15 >= 1 then
        v18 = (v15[1] - v42.Torso.Position).magnitude / v42.WalkSpeed;
    end;
    l_BindableEvent_0:Fire("targetPoint", v13);
end;
local function v47(v44) --[[ Line: 135 ]] --[[ Name: goToPoint ]]
    -- upvalues: v14 (ref), v15 (ref), v16 (ref), v40 (ref), v27 (copy), v19 (ref), v18 (ref), l_BindableEvent_0 (copy)
    v14 = true;
    v15 = {
        v44
    };
    v16 = 1;
    v40 = true;
    local v45 = v27();
    local v46 = (v45.Torso.Position - v44).magnitude / v45.WalkSpeed;
    v19 = tick();
    v18 = v46;
    l_BindableEvent_0:Fire("targetPoint", v44);
end;
local function _() --[[ Line: 151 ]] --[[ Name: stopFollowingPath ]]
    -- upvalues: v14 (ref), v15 (ref), v16 (ref), v40 (ref), v7 (copy), v17 (ref)
    v14 = nil;
    v15 = nil;
    v16 = 0;
    v40 = false;
    v7:AddToPlayerMovement(-v17);
    v17 = Vector3.new(0, 0, 0, 0);
end;
local function v53(v49, v50) --[[ Line: 160 ]] --[[ Name: tryComputePath ]]
    -- upvalues: l_PathfindingService_0 (copy)
    local v51 = 0;
    local v52 = nil;
    while true do
        if not v52 and v51 < 5 then
            v52 = l_PathfindingService_0:ComputeSmoothPathAsync(v49, v50, 200);
            v51 = v51 + 1;
            if v52.Status == Enum.PathStatus.ClosestNoPath or v52.Status == Enum.PathStatus.ClosestOutOfRange then
                return nil;
            else
                if v52 and v52.Status == Enum.PathStatus.FailStartNotEmpty then
                    v49 = v49 + (v50 - v49).unit;
                    v52 = nil;
                end;
                if v52 and v52.Status == Enum.PathStatus.FailFinishNotEmpty then
                    v50 = v50 + Vector3.new(0, 1, 0, 0);
                    v52 = nil;
                end;
            end;
        else
            return v52;
        end;
    end;
end;
local function v61(v54, _) --[[ Line: 187 ]] --[[ Name: onNavigationRequest ]]
    -- upvalues: v13 (ref), v27 (copy), v47 (copy), v53 (copy), v43 (copy), v8 (ref), v15 (ref), v14 (ref), v16 (ref), v40 (ref), v7 (copy), v17 (ref)
    local l_p_0 = v54.p;
    local l_v13_0 = v13;
    local l_x_1 = l_p_0.x;
    local v59 = false;
    if l_x_1 == l_x_1 then
        v59 = false;
        if l_x_1 ~= 1e999 then
            v59 = l_x_1 ~= -1e999;
        end;
    end;
    if v59 then
        l_x_1 = l_p_0.y;
        v59 = false;
        if l_x_1 == l_x_1 then
            v59 = false;
            if l_x_1 ~= 1e999 then
                v59 = l_x_1 ~= -1e999;
            end;
        end;
        if v59 then
            l_x_1 = l_p_0.z;
            v59 = false;
            if l_x_1 == l_x_1 then
                v59 = false;
                if l_x_1 ~= 1e999 then
                    v59 = l_x_1 ~= -1e999;
                end;
            end;
        end;
    end;
    if not v59 then
        return;
    else
        v13 = l_p_0;
        v59 = v27();
        if not v59 or not v59.Torso then
            return;
        else
            l_x_1 = v59.Torso.Position;
            if (v13 - l_x_1).magnitude < 12 then
                v47(v13);
                return;
            else
                if not l_v13_0 or (v13 - l_v13_0).magnitude > 4 then
                    local v60 = v53(l_x_1, v13);
                    if v60 then
                        v43(v60);
                        if v8 then
                            v8.setCurrentPoints(v15);
                            v8.renderPath();
                            return;
                        end;
                    else
                        v14 = nil;
                        v15 = nil;
                        v16 = 0;
                        v40 = false;
                        v7:AddToPlayerMovement(-v17);
                        v17 = Vector3.new(0, 0, 0, 0);
                        if v8 then
                            v8.clearRenderedPath();
                            return;
                        end;
                    end;
                elseif v40 then
                    v15[#v15] = v13;
                    return;
                else
                    v47(v13);
                end;
                return;
            end;
        end;
    end;
end;
local v62 = false;
local function v66(_, v64, _) --[[ Line: 234 ]] --[[ Name: onJumpAction ]]
    -- upvalues: v7 (copy)
    if v64 == Enum.UserInputState.Begin then
        v7:DoJump();
    end;
end;
local function _(v67) --[[ Line: 240 ]] --[[ Name: bindJumpAction ]]
    -- upvalues: v62 (ref), l_ContextActionService_0 (copy), v66 (copy)
    if v67 then
        if not v62 then
            v62 = true;
            l_ContextActionService_0:BindAction("VRJumpAction", v66, false, Enum.KeyCode.ButtonA);
            return;
        end;
    elseif v62 then
        v62 = false;
        l_ContextActionService_0:UnbindAction("VRJumpAction");
    end;
end;
local v69 = false;
local function v77(_, v71, v72) --[[ Line: 255 ]]
    -- upvalues: v7 (copy), v17 (ref), v14 (ref), v15 (ref), v16 (ref), v40 (ref), v8 (ref), l_UserInputService_0 (copy), l_VRService_0 (copy), v62 (ref), l_ContextActionService_0 (copy), v66 (copy), l_StarterGui_0 (copy), v69 (ref), l_BindableEvent_0 (copy)
    if v72.KeyCode ~= Enum.KeyCode.Thumbstick1 then
        return;
    elseif v71 == Enum.UserInputState.Cancel then
        v7:AddToPlayerMovement(-v17);
        v17 = Vector3.new(0, 0, 0, 0);
        return;
    else
        if v71 ~= Enum.UserInputState.End then
            v14 = nil;
            v15 = nil;
            v16 = 0;
            v40 = false;
            v7:AddToPlayerMovement(-v17);
            v17 = Vector3.new(0, 0, 0, 0);
            if v8 then
                v8.clearRenderedPath();
            end;
            if l_UserInputService_0.TouchEnabled and true or not (l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and ((l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not l_UserInputService_0.GamepadEnabled) then
                if not v62 then
                    v62 = true;
                    l_ContextActionService_0:BindAction("VRJumpAction", v66, false, Enum.KeyCode.ButtonA);
                end;
                local l_pcall_0 = pcall;
                local v74 = "Hidden";
                l_pcall_0(function() --[[ Line: 53 ]]
                    -- upvalues: l_StarterGui_0 (ref), v74 (copy)
                    l_StarterGui_0:SetCore("VRLaserPointerMode", v74);
                end);
            end;
            if v72.Position.magnitude > 0.22 then
                v7:AddToPlayerMovement(-v17);
                v17 = Vector3.new(v72.Position.X, 0, -v72.Position.Y);
                if v17.magnitude > 0 then
                    v17 = v17.unit * math.min(1, v72.Position.magnitude);
                end;
                v7:AddToPlayerMovement(v17);
                v69 = true;
                return;
            end;
        else
            v7:AddToPlayerMovement(-v17);
            v17 = Vector3.new(0, 0, 0, 0);
            if l_UserInputService_0.TouchEnabled and true or not (l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and ((l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not l_UserInputService_0.GamepadEnabled) then
                if v62 then
                    v62 = false;
                    l_ContextActionService_0:UnbindAction("VRJumpAction");
                end;
                local l_pcall_1 = pcall;
                local v76 = "Navigation";
                l_pcall_1(function() --[[ Line: 53 ]]
                    -- upvalues: l_StarterGui_0 (ref), v76 (copy)
                    l_StarterGui_0:SetCore("VRLaserPointerMode", v76);
                end);
            end;
            if v69 then
                v69 = false;
                l_BindableEvent_0:Fire("offtrack");
            end;
        end;
        return;
    end;
end;
local function v103(v78) --[[ Line: 301 ]] --[[ Name: onHeartbeat ]]
    -- upvalues: v17 (ref), v27 (copy), v40 (ref), v15 (ref), v16 (ref), v14 (ref), v7 (copy), v8 (ref), v18 (ref), v19 (ref), l_BindableEvent_0 (copy)
    local l_v17_0 = v17;
    local v80 = v27();
    if not v80 or not v80.Torso then
        return;
    else
        if v40 and v15 then
            local l_Position_0 = v80.Torso.Position;
            local v82 = (v15[1] - l_Position_0) * Vector3.new(1, 0, 1, 0);
            local l_magnitude_0 = v82.magnitude;
            local v84 = v82 / l_magnitude_0;
            if l_magnitude_0 < 1 then
                local v85 = 0;
                local v86 = v15[1];
                for v87, v88 in pairs(v15) do
                    if v87 ~= 1 then
                        local l_magnitude_1 = (v88 - v86).magnitude;
                        v86 = v88;
                        v85 = v85 + l_magnitude_1 / v80.WalkSpeed;
                    end;
                end;
                table.remove(v15, 1);
                v16 = v16 + 1;
                if #v15 == 0 then
                    v14 = nil;
                    v15 = nil;
                    v16 = 0;
                    v40 = false;
                    v7:AddToPlayerMovement(-v17);
                    v17 = Vector3.new(0, 0, 0, 0);
                    if v8 then
                        v8.clearRenderedPath();
                    end;
                    return;
                else
                    if v8 then
                        v8.setCurrentPoints(v15);
                        v8.renderPath();
                    end;
                    v18 = (v15[1] - l_Position_0).magnitude / v80.WalkSpeed;
                    v19 = tick();
                end;
            else
                local v90 = {
                    game.Players.LocalPlayer.Character, 
                    workspace.CurrentCamera
                };
                local v91 = Ray.new(l_Position_0 - Vector3.new(0, 1, 0, 0), v84 * 3);
                local l_workspace_PartOnRayWithIgnoreList_0, v93, _ = workspace:FindPartOnRayWithIgnoreList(v91, v90);
                if l_workspace_PartOnRayWithIgnoreList_0 then
                    local v95 = Ray.new(v93 + v84 * 0.5 + Vector3.new(0, 100, 0, 0), (Vector3.new(-0, -100, -0, -0)));
                    local _, v97, _ = workspace:FindPartOnRayWithIgnoreList(v95, v90);
                    local v99 = v97.Y - l_Position_0.Y;
                    if v99 < 6 and v99 > -2 then
                        v80.Jump = true;
                    end;
                end;
                if tick() - v19 > v18 + 2 then
                    v14 = nil;
                    v15 = nil;
                    v16 = 0;
                    v40 = false;
                    v7:AddToPlayerMovement(-v17);
                    v17 = Vector3.new(0, 0, 0, 0);
                    if v8 then
                        v8.clearRenderedPath();
                    end;
                    l_BindableEvent_0:Fire("offtrack");
                end;
                l_v17_0 = v17:Lerp(v84, v78 * 10);
            end;
        end;
        local l_l_v17_0_0 = l_v17_0;
        local l_x_2 = l_l_v17_0_0.x;
        local v102 = false;
        if l_x_2 == l_x_2 then
            v102 = false;
            if l_x_2 ~= 1e999 then
                v102 = l_x_2 ~= -1e999;
            end;
        end;
        if v102 then
            l_x_2 = l_l_v17_0_0.y;
            v102 = false;
            if l_x_2 == l_x_2 then
                v102 = false;
                if l_x_2 ~= 1e999 then
                    v102 = l_x_2 ~= -1e999;
                end;
            end;
            if v102 then
                l_x_2 = l_l_v17_0_0.z;
                v102 = false;
                if l_x_2 == l_x_2 then
                    v102 = false;
                    if l_x_2 ~= 1e999 then
                        v102 = l_x_2 ~= -1e999;
                    end;
                end;
            end;
        end;
        if v102 then
            v7:AddToPlayerMovement(l_v17_0 - v17);
            v17 = l_v17_0;
        end;
        return;
    end;
end;
local v104 = nil;
local function v109() --[[ Line: 386 ]] --[[ Name: onUserCFrameEnabled ]]
    -- upvalues: l_UserInputService_0 (copy), l_VRService_0 (copy), v62 (ref), l_ContextActionService_0 (copy), l_StarterGui_0 (copy), v66 (copy)
    if l_UserInputService_0.TouchEnabled and true or not (l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and ((l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not l_UserInputService_0.GamepadEnabled) then
        if v62 then
            v62 = false;
            l_ContextActionService_0:UnbindAction("VRJumpAction");
        end;
        local l_pcall_2 = pcall;
        local v106 = "Navigation";
        l_pcall_2(function() --[[ Line: 53 ]]
            -- upvalues: l_StarterGui_0 (ref), v106 (copy)
            l_StarterGui_0:SetCore("VRLaserPointerMode", v106);
        end);
        return;
    else
        if not v62 then
            v62 = true;
            l_ContextActionService_0:BindAction("VRJumpAction", v66, false, Enum.KeyCode.ButtonA);
        end;
        local l_pcall_3 = pcall;
        local v108 = "Hidden";
        l_pcall_3(function() --[[ Line: 53 ]]
            -- upvalues: l_StarterGui_0 (ref), v108 (copy)
            l_StarterGui_0:SetCore("VRLaserPointerMode", v108);
        end);
        return;
    end;
end;
v10.Enable = function(_) --[[ Line: 396 ]] --[[ Name: Enable ]]
    -- upvalues: v11 (ref), l_VRService_0 (copy), v61 (copy), v12 (ref), l_RunService_0 (copy), v103 (copy), l_ContextActionService_0 (copy), v77 (copy), v104 (ref), v109 (copy), l_UserInputService_0 (copy), v62 (ref), l_StarterGui_0 (copy), v66 (copy)
    v11 = l_VRService_0.NavigationRequested:connect(v61);
    v12 = l_RunService_0.Heartbeat:connect(v103);
    l_ContextActionService_0:BindAction("MoveThumbstick", v77, false, Enum.KeyCode.Thumbstick1);
    l_ContextActionService_0:BindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2);
    v104 = l_VRService_0.UserCFrameEnabled:connect(v109);
    if l_UserInputService_0.TouchEnabled and true or not (l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) and l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and ((l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.RightHand) or l_VRService_0:GetUserCFrameEnabled(Enum.UserCFrame.LeftHand)) and true or not l_UserInputService_0.GamepadEnabled) then
        if v62 then
            v62 = false;
            l_ContextActionService_0:UnbindAction("VRJumpAction");
        end;
        local l_pcall_4 = pcall;
        local v112 = "Navigation";
        l_pcall_4(function() --[[ Line: 53 ]]
            -- upvalues: l_StarterGui_0 (ref), v112 (copy)
            l_StarterGui_0:SetCore("VRLaserPointerMode", v112);
        end);
    else
        if not v62 then
            v62 = true;
            l_ContextActionService_0:BindAction("VRJumpAction", v66, false, Enum.KeyCode.ButtonA);
        end;
        local l_pcall_5 = pcall;
        local v114 = "Hidden";
        l_pcall_5(function() --[[ Line: 53 ]]
            -- upvalues: l_StarterGui_0 (ref), v114 (copy)
            l_StarterGui_0:SetCore("VRLaserPointerMode", v114);
        end);
    end;
    pcall(function() --[[ Line: 406 ]]
        -- upvalues: l_VRService_0 (ref)
        l_VRService_0:SetTouchpadMode(Enum.VRTouchpad.Left, Enum.VRTouchpadMode.VirtualThumbstick);
        l_VRService_0:SetTouchpadMode(Enum.VRTouchpad.Right, Enum.VRTouchpadMode.ABXY);
    end);
end;
v10.Disable = function(_) --[[ Line: 412 ]] --[[ Name: Disable ]]
    -- upvalues: v14 (ref), v15 (ref), v16 (ref), v40 (ref), v7 (copy), v17 (ref), l_ContextActionService_0 (copy), v62 (ref), l_StarterGui_0 (copy), v11 (ref), v12 (ref), v104 (ref)
    v14 = nil;
    v15 = nil;
    v16 = 0;
    v40 = false;
    v7:AddToPlayerMovement(-v17);
    v17 = Vector3.new(0, 0, 0, 0);
    l_ContextActionService_0:UnbindAction("MoveThumbstick");
    l_ContextActionService_0:UnbindActivate(Enum.UserInputType.Gamepad1, Enum.KeyCode.ButtonR2);
    if v62 then
        v62 = false;
        l_ContextActionService_0:UnbindAction("VRJumpAction");
    end;
    local l_pcall_6 = pcall;
    local v117 = "Disabled";
    l_pcall_6(function() --[[ Line: 53 ]]
        -- upvalues: l_StarterGui_0 (ref), v117 (copy)
        l_StarterGui_0:SetCore("VRLaserPointerMode", v117);
    end);
    if v11 then
        v11:disconnect();
        v11 = nil;
    end;
    if v12 then
        v12:disconnect();
        v12 = nil;
    end;
    if v104 then
        v104:disconnect();
        v104 = nil;
    end;
end;
return v10;