local l_UserInputService_0 = game:GetService("UserInputService");
local l_PathfindingService_0 = game:GetService("PathfindingService");
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local l_Debris_0 = game:GetService("Debris");
local _ = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_script_FirstAncestor_0 = script:FindFirstAncestor("CameraScript");
local l_Invisicam_0 = require(l_script_FirstAncestor_0:WaitForChild("Invisicam"));
local l_OrbitalCamera_0 = require(l_script_FirstAncestor_0:WaitForChild("RootCamera"):WaitForChild("OrbitalCamera"));
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local l_PlayerScripts_0 = l_LocalPlayer_0.PlayerScripts;
local l_ControlScript_0 = l_PlayerScripts_0:FindFirstChild("ControlScript");
local v13 = nil;
local v14 = nil;
if l_ControlScript_0 then
    v13 = l_ControlScript_0:FindFirstChild("MasterControl");
    if v13 then
        local l_TouchJump_0 = v13:FindFirstChild("TouchJump");
        if l_TouchJump_0 then
            v14 = require(l_TouchJump_0);
        end;
    end;
end;
local l_FindPartOnRayWithIgnoreList_0 = workspace.FindPartOnRayWithIgnoreList;
local l_min_0 = math.min;
local l_max_0 = math.max;
local l_atan2_0 = math.atan2;
local l_new_0 = Vector3.new;
local l_new_1 = Vector2.new;
local _ = CFrame.new;
local v23 = nil;
local v24 = nil;
local v25 = l_new_1(0, 0);
local v26 = nil;
if l_UserInputService_0.TouchEnabled then
    v26 = Instance.new("BindableEvent");
    v26.Name = "OnClickToMoveFailStateChange";
    v26.Parent = l_PlayerScripts_0;
end;
local v46 = {
    Signal = {
        Create = function() --[[ Line: 64 ]] --[[ Name: Create ]]
            local v27 = {};
            local l_BindableEvent_0 = Instance.new("BindableEvent");
            local v29 = nil;
            local v30 = nil;
            v27.fire = function(_, ...) --[[ Line: 72 ]] --[[ Name: fire ]]
                -- upvalues: v29 (ref), v30 (ref), l_BindableEvent_0 (copy)
                v29 = {
                    ...
                };
                v30 = select("#", ...);
                l_BindableEvent_0:Fire();
            end;
            v27.connect = function(_, v33) --[[ Line: 78 ]] --[[ Name: connect ]]
                -- upvalues: l_BindableEvent_0 (copy), v29 (ref), v30 (ref)
                if not v33 then
                    error("connect(nil)", 2);
                end;
                return l_BindableEvent_0.Event:connect(function() --[[ Line: 80 ]]
                    -- upvalues: v33 (copy), v29 (ref), v30 (ref)
                    v33(unpack(v29, 1, v30));
                end);
            end;
            v27.wait = function(_) --[[ Line: 85 ]] --[[ Name: wait ]]
                -- upvalues: l_BindableEvent_0 (copy), v29 (ref), v30 (ref)
                l_BindableEvent_0.Event:wait();
                assert(v29, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.");
                return unpack(v29, 1, v30);
            end;
            return v27;
        end
    }, 
    Create = function(v35) --[[ Line: 95 ]] --[[ Name: Create ]]
        return function(v36) --[[ Line: 96 ]]
            -- upvalues: v35 (copy)
            local v37 = Instance.new(v35);
            for v38, v39 in pairs(v36) do
                if type(v38) == "number" then
                    v39.Parent = v37;
                else
                    v37[v38] = v39;
                end;
            end;
            return v37;
        end;
    end, 
    ViewSizeX = function() --[[ Line: 109 ]] --[[ Name: ViewSizeX ]]
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local v41 = l_CurrentCamera_0 and l_CurrentCamera_0.ViewportSize.X or 0;
        local v42 = l_CurrentCamera_0 and l_CurrentCamera_0.ViewportSize.Y or 0;
        if v41 == 0 then
            return 1024;
        elseif v42 < v41 then
            return v41;
        else
            return v42;
        end;
    end, 
    ViewSizeY = function() --[[ Line: 125 ]] --[[ Name: ViewSizeY ]]
        local l_CurrentCamera_1 = workspace.CurrentCamera;
        local v44 = l_CurrentCamera_1 and l_CurrentCamera_1.ViewportSize.X or 0;
        local v45 = l_CurrentCamera_1 and l_CurrentCamera_1.ViewportSize.Y or 0;
        if v45 == 0 then
            return 768;
        elseif v45 < v44 then
            return v45;
        else
            return v44;
        end;
    end
};
local function v47(v48) --[[ Line: 141 ]] --[[ Name: FindChacterAncestor ]]
    -- upvalues: v47 (copy)
    if v48 then
        local l_Humanoid_0 = v48:FindFirstChild("Humanoid");
        if l_Humanoid_0 then
            return v48, l_Humanoid_0;
        else
            return v47(v48.Parent);
        end;
    else
        return;
    end;
end;
v46.FindChacterAncestor = v47;
local function v50(v51, v52, v53) --[[ Line: 153 ]] --[[ Name: Raycast ]]
    -- upvalues: l_FindPartOnRayWithIgnoreList_0 (copy), v50 (copy)
    local v54 = v53 or {};
    local v55, v56, v57, v58 = l_FindPartOnRayWithIgnoreList_0(workspace, v51, v54);
    if v55 then
        if v52 and v55.CanCollide == false then
            table.insert(v54, v55);
            return v50(v51, v52, v54);
        else
            return v55, v56, v57, v58;
        end;
    else
        return nil, nil;
    end;
end;
v46.Raycast = v50;
v46.AveragePoints = function(v59) --[[ Line: 167 ]] --[[ Name: AveragePoints ]]
    -- upvalues: v25 (copy)
    local l_v25_0 = v25;
    if #v59 > 0 then
        for v61 = 1, #v59 do
            l_v25_0 = l_v25_0 + v59[v61];
        end;
        l_v25_0 = l_v25_0 / #v59;
    end;
    return l_v25_0;
end;
v46.FuzzyEquals = function(v62, v63) --[[ Line: 179 ]] --[[ Name: FuzzyEquals ]]
    local v64 = false;
    if v63 < v62 + 0.1 then
        v64 = v62 - 0.1 < v63;
    end;
    return v64;
end;
local v65 = 0;
do
    local l_v65_0 = v65;
    l_UserInputService_0.InputBegan:connect(function(v67, v68) --[[ Line: 185 ]]
        -- upvalues: l_v65_0 (ref)
        if not v68 and (v67.UserInputType == Enum.UserInputType.Touch or v67.UserInputType == Enum.UserInputType.MouseButton1 or v67.UserInputType == Enum.UserInputType.MouseButton2) then
            l_v65_0 = tick();
        end;
    end);
    v46.GetLastInput = function() --[[ Line: 194 ]]
        -- upvalues: l_v65_0 (ref)
        return l_v65_0;
    end;
end;
local v69 = {};
local function _(v70) --[[ Line: 200 ]] --[[ Name: findPlayerHumanoid ]]
    -- upvalues: v69 (copy)
    local v71 = v70 and v70.Character;
    if v71 then
        local v72 = v69[v70];
        if v72 and v72.Parent == v71 then
            return v72;
        else
            v69[v70] = nil;
            local l_Humanoid_1 = v71:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_1 then
                v69[v70] = l_Humanoid_1;
            end;
            return l_Humanoid_1;
        end;
    else
        return;
    end;
end;
local l_Signal_0 = v46.Signal;
v47 = v46.Create;
v50 = nil;
local function _() --[[ Line: 225 ]] --[[ Name: GetCharacter ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    return l_LocalPlayer_0 and l_LocalPlayer_0.Character;
end;
local function _() --[[ Line: 229 ]] --[[ Name: GetTorso ]]
    -- upvalues: l_LocalPlayer_0 (copy), v69 (copy)
    local l_l_LocalPlayer_0_0 = l_LocalPlayer_0;
    local v78 = l_l_LocalPlayer_0_0 and l_l_LocalPlayer_0_0.Character;
    local v79;
    if v78 then
        local v80 = v69[l_l_LocalPlayer_0_0];
        if v80 and v80.Parent == v78 then
            v79 = v80;
        else
            v69[l_l_LocalPlayer_0_0] = nil;
            local l_Humanoid_2 = v78:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_2 then
                v69[l_l_LocalPlayer_0_0] = l_Humanoid_2;
            end;
            v79 = l_Humanoid_2;
        end;
    else
        v79 = nil;
    end;
    return v79 and v79.Torso;
end;
v65 = function() --[[ Line: 234 ]] --[[ Name: getIgnoreList ]]
    -- upvalues: v50 (ref), l_LocalPlayer_0 (copy)
    if v50 then
        return v50;
    else
        v50 = {};
        table.insert(v50, l_LocalPlayer_0 and l_LocalPlayer_0.Character);
        return v50;
    end;
end;
local function v93(v83) --[[ Line: 247 ]] --[[ Name: createNewPopup ]]
    -- upvalues: v25 (copy), l_TweenService_0 (copy)
    local l_ImageHandleAdornment_0 = Instance.new("ImageHandleAdornment");
    l_ImageHandleAdornment_0.AlwaysOnTop = false;
    l_ImageHandleAdornment_0.Image = "rbxasset://textures/Cursors/Gamepad/Pointer@2x.png";
    l_ImageHandleAdornment_0.ZIndex = 2;
    local l_v25_1 = v25;
    if v83 == "DestinationPopup" then
        l_ImageHandleAdornment_0.Color3 = Color3.fromRGB(0, 175, 255);
        l_v25_1 = Vector2.new(4, 4);
    elseif v83 == "DirectWalkPopup" then
        l_ImageHandleAdornment_0.Color3 = Color3.fromRGB(255, 255, 100);
        l_v25_1 = Vector2.new(4, 4);
    elseif v83 == "FailurePopup" then
        l_ImageHandleAdornment_0.Color3 = Color3.fromRGB(255, 100, 100);
        l_v25_1 = Vector2.new(4, 4);
    elseif v83 == "PatherPopup" then
        l_ImageHandleAdornment_0.Color3 = Color3.fromRGB(255, 255, 255);
        l_v25_1 = Vector2.new(3, 3);
        l_ImageHandleAdornment_0.ZIndex = 1;
    end;
    return {
        Model = l_ImageHandleAdornment_0, 
        TweenIn = function(v86) --[[ Line: 274 ]] --[[ Name: TweenIn ]]
            -- upvalues: l_TweenService_0 (ref), l_v25_1 (ref)
            local v87 = l_TweenService_0:Create(v86.Model, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false, 0), {
                Size = l_v25_1
            });
            v87:Play();
            return v87;
        end, 
        TweenOut = function(v88) --[[ Line: 291 ]] --[[ Name: TweenOut ]]
            -- upvalues: l_TweenService_0 (ref), v25 (ref)
            local v89 = l_TweenService_0:Create(v88.Model, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0), {
                Size = v25
            });
            v89:Play();
            return v89;
        end, 
        Place = function(v90, v91, v92) --[[ Line: 308 ]] --[[ Name: Place ]]
            if not v90.Model.Parent then
                v90.Model.Parent = workspace.Terrain;
                v90.Model.Adornee = workspace.Terrain;
                v90.Model.CFrame = CFrame.new(v91, v92) * CFrame.Angles(1.5707963267948966, 0, 0) - Vector3.new(0, -0.20000000298023224, 0, 0);
            end;
        end
    };
end;
local function v109(v94, v95) --[[ Line: 320 ]] --[[ Name: createPopupPath ]]
    -- upvalues: v93 (copy)
    local v96 = {};
    local v97 = false;
    local function v102(v98) --[[ Line: 325 ]] --[[ Name: killPopup ]]
        -- upvalues: v96 (copy)
        for v99, v100 in pairs(v96) do
            if v99 <= v98 then
                local v101 = v100:TweenOut();
                spawn(function() --[[ Line: 330 ]]
                    -- upvalues: v101 (copy), v100 (copy)
                    v101.Completed:wait();
                    v100.Model:Destroy();
                end);
                v96[v99] = nil;
            end;
        end;
    end;
    local function v103() --[[ Line: 339 ]] --[[ Name: stopFunction ]]
        -- upvalues: v97 (ref), v102 (copy), v94 (copy)
        v97 = true;
        v102(#v94);
    end;
    spawn(function() --[[ Line: 344 ]]
        -- upvalues: v94 (copy), v97 (ref), v95 (copy), v93 (ref), v96 (copy)
        for v104 = 1, #v94 do
            if not v97 then
                local v105 = false;
                if v104 % v95 == 0 then
                    v105 = false;
                    if v104 < #v94 then
                        v105 = (v94[#v94].Position - v94[v104].Position).magnitude > 4;
                    end;
                end;
                if v105 then
                    local v106 = v93("PatherPopup");
                    v96[v104] = v106;
                    local v107 = v94[v104 + 1];
                    v106:Place(v94[v104].Position, v107 and v107.Position or v94[#v94].Position);
                    local _ = v106:TweenIn();
                    wait(0.2);
                end;
            else
                break;
            end;
        end;
    end);
    return v103, v102;
end;
local function v141(_, v111, v112) --[[ Line: 367 ]] --[[ Name: Pather ]]
    -- upvalues: l_Signal_0 (copy), l_LocalPlayer_0 (copy), v69 (copy), l_PathfindingService_0 (copy), v23 (ref), v109 (copy), l_FindPartOnRayWithIgnoreList_0 (copy), v50 (ref)
    local v113 = {
        Cancelled = false, 
        Started = false, 
        Finished = l_Signal_0.Create(), 
        PathFailed = l_Signal_0.Create(), 
        PathStarted = l_Signal_0.Create(), 
        PathComputing = false, 
        PathComputed = false, 
        TargetPoint = v111, 
        TargetSurfaceNormal = v112, 
        MoveToConn = nil, 
        CurrentPoint = 0
    };
    v113.Cleanup = function(_) --[[ Line: 386 ]] --[[ Name: Cleanup ]]
        -- upvalues: v113 (copy)
        if v113.stopTraverseFunc then
            v113.stopTraverseFunc();
        end;
        if v113.MoveToConn then
            v113.MoveToConn:disconnect();
            v113.MoveToConn = nil;
            v113.humanoid = nil;
        end;
        v113.humanoid = nil;
    end;
    v113.Cancel = function(_) --[[ Line: 400 ]] --[[ Name: Cancel ]]
        -- upvalues: v113 (copy)
        v113.Cancelled = true;
        v113:Cleanup();
    end;
    v113.ComputePath = function(_) --[[ Line: 405 ]] --[[ Name: ComputePath ]]
        -- upvalues: l_LocalPlayer_0 (ref), v69 (ref), v113 (copy), l_PathfindingService_0 (ref)
        local l_l_LocalPlayer_0_1 = l_LocalPlayer_0;
        local v118 = l_l_LocalPlayer_0_1 and l_l_LocalPlayer_0_1.Character;
        local v119;
        if v118 then
            local v120 = v69[l_l_LocalPlayer_0_1];
            if v120 and v120.Parent == v118 then
                v119 = v120;
            else
                v69[l_l_LocalPlayer_0_1] = nil;
                local l_Humanoid_3 = v118:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_3 then
                    v69[l_l_LocalPlayer_0_1] = l_Humanoid_3;
                end;
                v119 = l_Humanoid_3;
            end;
        else
            v119 = nil;
        end;
        l_l_LocalPlayer_0_1 = v119 and v119.Torso;
        v118 = false;
        if l_l_LocalPlayer_0_1 then
            if v113.PathComputed or v113.PathComputing then
                return;
            else
                v113.PathComputing = true;
                v118 = pcall(function() --[[ Line: 412 ]]
                    -- upvalues: v113 (ref), l_PathfindingService_0 (ref), l_l_LocalPlayer_0_1 (copy)
                    v113.pathResult = l_PathfindingService_0:FindPathAsync(l_l_LocalPlayer_0_1.CFrame.p, v113.TargetPoint);
                end);
                v113.pointList = v113.pathResult and v113.pathResult:GetWaypoints();
                v113.PathComputing = false;
                v113.PathComputed = v113.pathResult and v113.pathResult.Status == Enum.PathStatus.Success or false;
            end;
        end;
        return true;
    end;
    v113.IsValidPath = function(_) --[[ Line: 422 ]] --[[ Name: IsValidPath ]]
        -- upvalues: v113 (copy)
        if not v113.pathResult then
            v113:ComputePath();
        end;
        return v113.pathResult.Status == Enum.PathStatus.Success;
    end;
    v113.OnPointReached = function(_, v124) --[[ Line: 429 ]] --[[ Name: OnPointReached ]]
        -- upvalues: v113 (copy)
        if v124 and not v113.Cancelled then
            v113.CurrentPoint = v113.CurrentPoint + 1;
            if v113.CurrentPoint > #v113.pointList then
                if v113.stopTraverseFunc then
                    v113.stopTraverseFunc();
                end;
                v113.Finished:fire();
                v113:Cleanup();
                return;
            else
                if v113.CurrentPoint + 1 <= #v113.pointList and v113.pointList[v113.CurrentPoint + 1].Action == Enum.PathWaypointAction.Jump then
                    local l_State_0 = v113.humanoid:GetState();
                    if l_State_0 == Enum.HumanoidStateType.FallingDown or l_State_0 == Enum.HumanoidStateType.Freefall or l_State_0 == Enum.HumanoidStateType.Jumping then
                        v113.humanoid.FreeFalling:wait();
                        wait(0.1);
                    end;
                end;
                if v113.setPointFunc then
                    v113.setPointFunc(v113.CurrentPoint);
                end;
                local v126 = v113.pointList[v113.CurrentPoint];
                if v126.Action == Enum.PathWaypointAction.Jump then
                    v113.humanoid.Jump = true;
                end;
                v113.humanoid:MoveTo(v126.Position);
                return;
            end;
        else
            v113.PathFailed:fire();
            v113:Cleanup();
            return;
        end;
    end;
    v113.Start = function(_) --[[ Line: 482 ]] --[[ Name: Start ]]
        -- upvalues: v23 (ref), v113 (copy), l_LocalPlayer_0 (ref), v69 (ref), v109 (ref)
        if v23 then
            return;
        else
            local l_v113_0 = v113;
            local l_l_LocalPlayer_0_2 = l_LocalPlayer_0;
            local v130 = l_l_LocalPlayer_0_2 and l_l_LocalPlayer_0_2.Character;
            local v131;
            if v130 then
                local v132 = v69[l_l_LocalPlayer_0_2];
                if v132 and v132.Parent == v130 then
                    v131 = v132;
                else
                    v69[l_l_LocalPlayer_0_2] = nil;
                    local l_Humanoid_4 = v130:FindFirstChildOfClass("Humanoid");
                    if l_Humanoid_4 then
                        v69[l_l_LocalPlayer_0_2] = l_Humanoid_4;
                    end;
                    v131 = l_Humanoid_4;
                end;
            else
                v131 = nil;
            end;
            l_v113_0.humanoid = v131;
            if v113.Started then
                return;
            else
                v113.Started = true;
                l_v113_0 = v113;
                v131 = v113;
                l_l_LocalPlayer_0_2, v130 = v109(v113.pointList, 4);
                l_v113_0.stopTraverseFunc = l_l_LocalPlayer_0_2;
                v131.setPointFunc = v130;
                if #v113.pointList > 0 then
                    v113.MoveToConn = v113.humanoid.MoveToFinished:connect(function(v134) --[[ Line: 497 ]]
                        -- upvalues: v113 (ref)
                        v113:OnPointReached(v134);
                    end);
                    v113.CurrentPoint = 1;
                    v113:OnPointReached(true);
                    return;
                else
                    v113.PathFailed:fire();
                    if v113.stopTraverseFunc then
                        v113.stopTraverseFunc();
                    end;
                    return;
                end;
            end;
        end;
    end;
    v113:ComputePath();
    if not v113.PathComputed then
        local v135 = v113.TargetPoint + v113.TargetSurfaceNormal * 1.5;
        local v136 = Ray.new(v135, (Vector3.new(0, -50, 0, 0)));
        local l_l_FindPartOnRayWithIgnoreList_0_0 = l_FindPartOnRayWithIgnoreList_0;
        local l_workspace_0 = workspace;
        local l_v136_0 = v136;
        local v140;
        if v50 then
            v140 = v50;
        else
            v50 = {};
            table.insert(v50, l_LocalPlayer_0 and l_LocalPlayer_0.Character);
            v140 = v50;
        end;
        l_l_FindPartOnRayWithIgnoreList_0_0, l_workspace_0 = l_l_FindPartOnRayWithIgnoreList_0_0(l_workspace_0, l_v136_0, v140);
        if l_l_FindPartOnRayWithIgnoreList_0_0 then
            v113.TargetPoint = l_workspace_0;
        end;
        v113:ComputePath();
    end;
    return v113;
end;
local function _(v142) --[[ Line: 526 ]] --[[ Name: IsInBottomLeft ]]
    -- upvalues: v46 (copy), l_min_0 (copy)
    local v143 = l_min_0(v46.ViewSizeY() * 0.33, 250);
    local v144 = false;
    if v142.X <= v143 then
        v144 = v142.Y > v46.ViewSizeY() - v143;
    end;
    return v144;
end;
local function _(v146) --[[ Line: 532 ]] --[[ Name: IsInBottomRight ]]
    -- upvalues: v46 (copy), l_min_0 (copy)
    local v147 = l_min_0(v46.ViewSizeY() * 0.33, 250);
    local v148 = false;
    if v146.X >= v46.ViewSizeX() - v147 then
        v148 = v146.Y > v46.ViewSizeY() - v147;
    end;
    return v148;
end;
local _ = function(_) --[[ Line: 538 ]] --[[ Name: CheckAlive ]]
    -- upvalues: l_LocalPlayer_0 (copy), v69 (copy)
    local l_l_LocalPlayer_0_3 = l_LocalPlayer_0;
    local v152 = l_l_LocalPlayer_0_3 and l_l_LocalPlayer_0_3.Character;
    local v153;
    if v152 then
        local v154 = v69[l_l_LocalPlayer_0_3];
        if v154 and v154.Parent == v152 then
            v153 = v154;
        else
            v69[l_l_LocalPlayer_0_3] = nil;
            local l_Humanoid_5 = v152:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_5 then
                v69[l_l_LocalPlayer_0_3] = l_Humanoid_5;
            end;
            v153 = l_Humanoid_5;
        end;
    else
        v153 = nil;
    end;
    l_l_LocalPlayer_0_3 = false;
    if v153 ~= nil then
        l_l_LocalPlayer_0_3 = v153.Health > 0;
    end;
    return l_l_LocalPlayer_0_3;
end;
local function v160(v157) --[[ Line: 543 ]] --[[ Name: GetEquippedTool ]]
    if v157 ~= nil then
        for _, v159 in pairs(v157:GetChildren()) do
            if v159:IsA("Tool") then
                return v159;
            end;
        end;
    end;
end;
local v161 = nil;
local v162 = nil;
local v163 = nil;
local v164 = nil;
local function v169() --[[ Line: 558 ]] --[[ Name: CleanupPath ]]
    -- upvalues: v24 (ref), v161 (ref), v163 (ref), v164 (ref), v162 (ref)
    v24 = nil;
    if v161 then
        v161:Cancel();
    end;
    if v163 then
        v163:disconnect();
        v163 = nil;
    end;
    if v164 then
        v164:disconnect();
        v164 = nil;
    end;
    if v162 then
        local l_v162_0 = v162;
        local v166 = l_v162_0:TweenOut();
        local v167 = nil;
        do
            local l_v167_0 = v167;
            l_v167_0 = v166.Completed:connect(function() --[[ Line: 575 ]]
                -- upvalues: l_v167_0 (ref), l_v162_0 (copy)
                l_v167_0:disconnect();
                l_v162_0.Model:Destroy();
            end);
            v162 = nil;
        end;
    end;
end;
local function v178(v170) --[[ Line: 583 ]] --[[ Name: getExtentsSize ]]
    -- upvalues: l_max_0 (copy), l_min_0 (copy), l_new_0 (copy)
    local v171 = -1e999;
    local v172 = -1e999;
    local v173 = -1e999;
    local v174 = 1e999;
    local v175 = 1e999;
    local v176 = 1e999;
    for v177 = 1, #v170 do
        v171 = l_max_0(v171, v170[v177].Position.X);
        v172 = l_max_0(v172, v170[v177].Position.Y);
        v173 = l_max_0(v173, v170[v177].Position.Z);
        v174 = l_min_0(v174, v170[v177].Position.X);
        v175 = l_min_0(v175, v170[v177].Position.Y);
        v176 = l_min_0(v176, v170[v177].Position.Z);
    end;
    return Region3.new(l_new_0(v174, v175, v176), (l_new_0(v171, v172, v173)));
end;
local function v181(v179, v180) --[[ Line: 593 ]] --[[ Name: inExtents ]]
    if v180.X < v179.CFrame.p.X - v179.Size.X / 2 or v180.X > v179.CFrame.p.X + v179.Size.X / 2 then
        return false;
    elseif v180.Z < v179.CFrame.p.Z - v179.Size.Z / 2 or v180.Z > v179.CFrame.p.Z + v179.Size.Z / 2 then
        return false;
    else
        return true;
    end;
end;
local v182 = 0;
local function v183(v184, v185) --[[ Line: 605 ]] --[[ Name: OnTap ]]
    -- upvalues: l_LocalPlayer_0 (copy), v69 (copy), v50 (ref), l_Invisicam_0 (copy), v46 (copy), v169 (copy), v160 (copy), v23 (ref), v141 (copy), v182 (ref), v26 (ref), v93 (copy), l_new_0 (copy), v161 (ref), v162 (ref), v163 (ref), v164 (ref), v24 (ref), v178 (copy), v181 (copy), v183 (copy)
    local l_CurrentCamera_2 = workspace.CurrentCamera;
    local l_Character_0 = l_LocalPlayer_0.Character;
    local l_l_LocalPlayer_0_4 = l_LocalPlayer_0;
    local v189 = l_l_LocalPlayer_0_4 and l_l_LocalPlayer_0_4.Character;
    local v190;
    if v189 then
        local v191 = v69[l_l_LocalPlayer_0_4];
        if v191 and v191.Parent == v189 then
            v190 = v191;
        else
            v69[l_l_LocalPlayer_0_4] = nil;
            local l_Humanoid_6 = v189:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_6 then
                v69[l_l_LocalPlayer_0_4] = l_Humanoid_6;
            end;
            v190 = l_Humanoid_6;
        end;
    else
        v190 = nil;
    end;
    local v193 = false;
    if v190 ~= nil then
        v193 = v190.Health > 0;
    end;
    if not v193 then
        return;
    else
        if #v184 == 1 or v185 then
            if l_CurrentCamera_2 then
                v193 = l_CurrentCamera_2:ScreenPointToRay(v184[1].x, v184[1].y);
                v190 = Ray.new(v193.Origin, v193.Direction * 400);
                if v50 then
                    l_l_LocalPlayer_0_4 = v50;
                else
                    v50 = {};
                    table.insert(v50, l_LocalPlayer_0 and l_LocalPlayer_0.Character);
                    l_l_LocalPlayer_0_4 = v50;
                end;
                v189 = l_Invisicam_0:GetObscuredParts();
                local v194 = {};
                for v195, _ in pairs(v189) do
                    v194[#v194 + 1] = v195;
                end;
                for v197 = 1, #l_l_LocalPlayer_0_4 do
                    v194[#v194 + 1] = l_l_LocalPlayer_0_4[v197];
                end;
                local l_l_LocalPlayer_0_5 = l_LocalPlayer_0;
                local v199 = l_l_LocalPlayer_0_5 and l_l_LocalPlayer_0_5.Character;
                local v200;
                if v199 then
                    local v201 = v69[l_l_LocalPlayer_0_5];
                    if v201 and v201.Parent == v199 then
                        v200 = v201;
                    else
                        v69[l_l_LocalPlayer_0_5] = nil;
                        local l_Humanoid_7 = v199:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_7 then
                            v69[l_l_LocalPlayer_0_5] = l_Humanoid_7;
                        end;
                        v200 = l_Humanoid_7;
                    end;
                else
                    v200 = nil;
                end;
                local v203, v204;
                l_l_LocalPlayer_0_5, v199, v203, v204 = v46.Raycast(v190, true, v194);
                local v205, v206 = v46.FindChacterAncestor(l_l_LocalPlayer_0_5);
                local l_l_LocalPlayer_0_6 = l_LocalPlayer_0;
                local v208 = l_l_LocalPlayer_0_6 and l_l_LocalPlayer_0_6.Character;
                local v209;
                if v208 then
                    local v210 = v69[l_l_LocalPlayer_0_6];
                    if v210 and v210.Parent == v208 then
                        v209 = v210;
                    else
                        v69[l_l_LocalPlayer_0_6] = nil;
                        local l_Humanoid_8 = v208:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_8 then
                            v69[l_l_LocalPlayer_0_6] = l_Humanoid_8;
                        end;
                        v209 = l_Humanoid_8;
                    end;
                else
                    v209 = nil;
                end;
                local v212 = v209 and v209.Torso;
                v209 = v212.CFrame.p;
                if v185 then
                    v199 = v185;
                    v205 = nil;
                end;
                if v205 and v206 and v206.Torso and (v206.Torso.CFrame.p - v212.CFrame.p).magnitude < 7 then
                    v169();
                    if v200 then
                        v200:MoveTo(v199);
                    end;
                    l_l_LocalPlayer_0_6 = v160(l_Character_0);
                    if l_l_LocalPlayer_0_6 then
                        l_l_LocalPlayer_0_6:Activate();
                        LastFired = tick();
                    end;
                elseif v199 and l_Character_0 and not v23 then
                    l_l_LocalPlayer_0_6 = v141(l_Character_0, v199, v203);
                    if l_l_LocalPlayer_0_6:IsValidPath() then
                        v182 = 0;
                        l_l_LocalPlayer_0_6:Start();
                        if v26 then
                            v26:Fire(false);
                        end;
                        v169();
                        v208 = v93("DestinationPopup");
                        v208:Place(v199, (l_new_0(0, v199.y, 0)));
                        local v213 = v93("FailurePopup");
                        local _ = v208:TweenIn();
                        v161 = l_l_LocalPlayer_0_6;
                        v162 = v208;
                        do
                            local l_v208_0, l_v213_0 = v208, v213;
                            v163 = l_l_LocalPlayer_0_6.Finished:connect(function() --[[ Line: 673 ]]
                                -- upvalues: l_v208_0 (ref), v162 (ref), v205 (ref), l_LocalPlayer_0 (ref), v69 (ref), v160 (ref), l_Character_0 (copy), v199 (ref)
                                if l_v208_0 then
                                    if v162 == l_v208_0 then
                                        v162 = nil;
                                    end;
                                    local v217 = l_v208_0:TweenOut();
                                    local v218 = nil;
                                    do
                                        local l_v218_0 = v218;
                                        l_v218_0 = v217.Completed:connect(function() --[[ Line: 680 ]]
                                            -- upvalues: l_v218_0 (ref), l_v208_0 (ref)
                                            l_v218_0:disconnect();
                                            l_v208_0.Model:Destroy();
                                            l_v208_0 = nil;
                                        end);
                                    end;
                                end;
                                if v205 then
                                    local l_l_LocalPlayer_0_7 = l_LocalPlayer_0;
                                    local v221 = l_l_LocalPlayer_0_7 and l_l_LocalPlayer_0_7.Character;
                                    local v222;
                                    if v221 then
                                        local v223 = v69[l_l_LocalPlayer_0_7];
                                        if v223 and v223.Parent == v221 then
                                            v222 = v223;
                                        else
                                            v69[l_l_LocalPlayer_0_7] = nil;
                                            local l_Humanoid_9 = v221:FindFirstChildOfClass("Humanoid");
                                            if l_Humanoid_9 then
                                                v69[l_l_LocalPlayer_0_7] = l_Humanoid_9;
                                            end;
                                            v222 = l_Humanoid_9;
                                        end;
                                    else
                                        v222 = nil;
                                    end;
                                    l_l_LocalPlayer_0_7 = v160(l_Character_0);
                                    if l_l_LocalPlayer_0_7 then
                                        l_l_LocalPlayer_0_7:Activate();
                                        LastFired = tick();
                                    end;
                                    if v222 then
                                        v222:MoveTo(v199);
                                    end;
                                end;
                            end);
                            v164 = l_l_LocalPlayer_0_6.PathFailed:connect(function() --[[ Line: 699 ]]
                                -- upvalues: l_v213_0 (ref), v199 (ref), l_new_0 (ref)
                                if l_v213_0 then
                                    l_v213_0:Place(v199, (l_new_0(0, v199.y, 0)));
                                    l_v213_0:TweenIn().Completed:wait();
                                    l_v213_0:TweenOut().Completed:wait();
                                    l_v213_0.Model:Destroy();
                                    l_v213_0 = nil;
                                end;
                            end);
                        end;
                    elseif v199 then
                        v208 = false;
                        if (v199 - v209).Magnitude < 25 and v209.y - v199.y > -3 and v200 then
                            if v200.Sit then
                                v200.Jump = true;
                            end;
                            v200:MoveTo(v199);
                            v208 = true;
                        end;
                        do
                            local l_v208_1 = v208;
                            spawn(function() --[[ Line: 726 ]]
                                -- upvalues: v93 (ref), l_v208_1 (ref), v199 (ref), l_new_0 (ref)
                                local v226 = v93(l_v208_1 and "DirectWalkPopup" or "FailurePopup");
                                v226:Place(v199, (l_new_0(0, v199.y, 0)));
                                v226:TweenIn().Completed:wait();
                                v226:TweenOut().Completed:wait();
                                v226.Model:Destroy();
                                v226 = nil;
                            end);
                        end;
                    end;
                elseif v199 and l_Character_0 and v23 then
                    l_l_LocalPlayer_0_6 = v93("DestinationPopup");
                    v162 = l_l_LocalPlayer_0_6;
                    l_l_LocalPlayer_0_6:Place(v199, (l_new_0(0, v199.y, 0)));
                    l_l_LocalPlayer_0_6:TweenIn();
                    v24 = v199;
                    v208 = v23:GetConnectedParts(true);
                    while wait() do
                        if v23 and v162 == l_l_LocalPlayer_0_6 then
                            local v227 = v178(v208);
                            if v181(v227, v199) then
                                local l_l_l_LocalPlayer_0_6_0 = l_l_LocalPlayer_0_6;
                                spawn(function() --[[ Line: 752 ]]
                                    -- upvalues: l_l_l_LocalPlayer_0_6_0 (copy)
                                    l_l_l_LocalPlayer_0_6_0:TweenOut().Completed:wait();
                                    l_l_l_LocalPlayer_0_6_0.Model:Destroy();
                                end);
                                l_l_LocalPlayer_0_6 = nil;
                                v24 = nil;
                                break;
                            end;
                        else
                            if v23 == nil and l_l_LocalPlayer_0_6 == v162 then
                                v24 = nil;
                                v183(v184, v199);
                            end;
                            local l_l_l_LocalPlayer_0_6_1 = l_l_LocalPlayer_0_6;
                            spawn(function() --[[ Line: 767 ]]
                                -- upvalues: l_l_l_LocalPlayer_0_6_1 (copy)
                                l_l_l_LocalPlayer_0_6_1:TweenOut().Completed:wait();
                                l_l_l_LocalPlayer_0_6_1.Model:Destroy();
                            end);
                            l_l_LocalPlayer_0_6 = nil;
                            break;
                        end;
                    end;
                end;
                return;
            end;
        elseif #v184 >= 2 and l_CurrentCamera_2 then
            v193 = v46.AveragePoints(v184);
            v190 = l_CurrentCamera_2:ScreenPointToRay(v193.x, v193.y);
            l_l_LocalPlayer_0_4 = v160(l_Character_0);
            if l_l_LocalPlayer_0_4 then
                l_l_LocalPlayer_0_4:Activate();
                LastFired = tick();
            end;
        end;
        return;
    end;
end;
return function() --[[ Line: 793 ]] --[[ Name: CreateClickToMoveModule ]]
    -- upvalues: l_new_1 (copy), l_RunService_0 (copy), l_atan2_0 (copy), l_OrbitalCamera_0 (copy), l_UserInputService_0 (copy), v46 (copy), l_min_0 (copy), v26 (ref), v169 (copy), v183 (copy), v23 (ref), v24 (ref), v14 (ref), v162 (ref), l_Debris_0 (copy), l_LocalPlayer_0 (copy)
    local v230 = {};
    local _ = Enum.HumanoidStateType.Running;
    local v232 = {};
    local v233 = 0;
    local v234 = tick();
    local v235 = l_new_1();
    local v236 = tick();
    local v237 = l_new_1();
    local v238 = tick();
    local v239 = {
        [Enum.KeyCode.W] = true, 
        [Enum.KeyCode.A] = true, 
        [Enum.KeyCode.S] = true, 
        [Enum.KeyCode.D] = true, 
        [Enum.KeyCode.Up] = true, 
        [Enum.KeyCode.Down] = true
    };
    local v240 = nil;
    local v241 = nil;
    local v242 = nil;
    local v243 = nil;
    local v244 = nil;
    local v245 = nil;
    local v246 = nil;
    local v247 = nil;
    local v248 = nil;
    local function _(v249) --[[ Line: 827 ]] --[[ Name: disconnectEvent ]]
        if v249 then
            v249:disconnect();
        end;
    end;
    local function v252() --[[ Line: 833 ]] --[[ Name: DisconnectEvents ]]
        -- upvalues: v240 (ref), v241 (ref), v242 (ref), v243 (ref), v244 (ref), v245 (ref), v246 (ref), v247 (ref), l_RunService_0 (ref), v248 (ref)
        local l_v240_0 = v240;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
        l_v240_0 = v241;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
        l_v240_0 = v242;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
        l_v240_0 = v243;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
        l_v240_0 = v244;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
        l_v240_0 = v245;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
        l_v240_0 = v246;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
        l_v240_0 = v247;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
        pcall(function() --[[ Line: 843 ]]
            -- upvalues: l_RunService_0 (ref)
            l_RunService_0:UnbindFromRenderStep("ClickToMoveRenderUpdate");
        end);
        l_v240_0 = v248;
        if l_v240_0 then
            l_v240_0:disconnect();
        end;
    end;
    local function _(v253) --[[ Line: 849 ]] --[[ Name: IsFinite ]]
        local v254 = false;
        if v253 == v253 then
            v254 = false;
            if v253 ~= 1e999 then
                v254 = v253 ~= -1e999;
            end;
        end;
        return v254;
    end;
    local function _(v256, v257) --[[ Line: 853 ]] --[[ Name: findAngleBetweenXZVectors ]]
        -- upvalues: l_atan2_0 (ref)
        return (l_atan2_0(v257.X * v256.Z - v257.Z * v256.X, v257.X * v256.X + v257.Z * v256.Z));
    end;
    CameraModule = l_OrbitalCamera_0();
    local function _(v259, v260) --[[ Line: 860 ]] --[[ Name: OnTouchBegan ]]
        -- upvalues: v232 (copy), v233 (ref)
        if v232[v259] == nil and not v260 then
            v233 = v233 + 1;
        end;
        v232[v259] = v260;
    end;
    local function _(v262, v263) --[[ Line: 867 ]] --[[ Name: OnTouchChanged ]]
        -- upvalues: v232 (copy), v233 (ref)
        if v232[v262] == nil then
            v232[v262] = v263;
            if not v263 then
                v233 = v233 + 1;
            end;
        end;
    end;
    local _ = function(v265, _) --[[ Line: 876 ]] --[[ Name: OnTouchEnded ]]
        -- upvalues: v232 (copy), v233 (ref)
        if v232[v265] ~= nil and v232[v265] == false then
            v233 = v233 - 1;
        end;
        v232[v265] = nil;
    end;
    local function v322(v268) --[[ Line: 884 ]] --[[ Name: OnCharacterAdded ]]
        -- upvalues: v252 (copy), v241 (ref), l_UserInputService_0 (ref), v232 (copy), v233 (ref), v46 (ref), l_min_0 (ref), v26 (ref), v239 (copy), v169 (ref), v234 (ref), v235 (ref), v236 (ref), v237 (ref), v242 (ref), v243 (ref), v238 (ref), v183 (ref), v240 (ref), l_atan2_0 (ref), v23 (ref), v24 (ref), l_RunService_0 (ref), v14 (ref), v244 (ref), v162 (ref), l_Debris_0 (ref), v248 (ref), v245 (ref), v247 (ref)
        v252();
        v241 = l_UserInputService_0.InputBegan:connect(function(v269, v270) --[[ Line: 887 ]]
            -- upvalues: v232 (ref), v233 (ref), v46 (ref), l_min_0 (ref), v26 (ref), v239 (ref), v169 (ref), v234 (ref), v235 (ref), v236 (ref), v237 (ref)
            if v269.UserInputType == Enum.UserInputType.Touch then
                if v232[v269] == nil and not v270 then
                    v233 = v233 + 1;
                end;
                v232[v269] = v270;
                local l_Position_0 = v269.Position;
                local v272 = l_min_0(v46.ViewSizeY() * 0.33, 250);
                local v273 = false;
                if l_Position_0.X <= v272 then
                    v273 = l_Position_0.Y > v46.ViewSizeY() - v272;
                end;
                v272 = v269.Position;
                local v274 = l_min_0(v46.ViewSizeY() * 0.33, 250);
                l_Position_0 = false;
                if v272.X >= v46.ViewSizeX() - v274 then
                    l_Position_0 = v272.Y > v46.ViewSizeY() - v274;
                end;
                if l_Position_0 or v273 then
                    for v275, _ in pairs(v232) do
                        if v275 ~= v269 then
                            local l_Position_1 = v275.Position;
                            local v278 = l_min_0(v46.ViewSizeY() * 0.33, 250);
                            local v279 = false;
                            if l_Position_1.X <= v278 then
                                v279 = l_Position_1.Y > v46.ViewSizeY() - v278;
                            end;
                            v278 = v275.Position;
                            local v280 = l_min_0(v46.ViewSizeY() * 0.33, 250);
                            l_Position_1 = false;
                            if v278.X >= v46.ViewSizeX() - v280 then
                                l_Position_1 = v278.Y > v46.ViewSizeY() - v280;
                            end;
                            if v275.UserInputState ~= Enum.UserInputState.End and (v273 and l_Position_1 or l_Position_0 and v279) then
                                if v26 then
                                    v26:Fire(true);
                                end;
                                return;
                            end;
                        end;
                    end;
                end;
            end;
            if v270 == false and v269.UserInputType == Enum.UserInputType.Keyboard and v239[v269.KeyCode] then
                v169();
            end;
            if v269.UserInputType == Enum.UserInputType.MouseButton1 then
                v234 = tick();
                v235 = v269.Position;
            end;
            if v269.UserInputType == Enum.UserInputType.MouseButton2 then
                v236 = tick();
                v237 = v269.Position;
            end;
        end);
        v242 = l_UserInputService_0.InputChanged:connect(function(v281, v282) --[[ Line: 924 ]]
            -- upvalues: v232 (ref), v233 (ref)
            if v281.UserInputType == Enum.UserInputType.Touch and v232[v281] == nil then
                v232[v281] = v282;
                if not v282 then
                    v233 = v233 + 1;
                end;
            end;
        end);
        v243 = l_UserInputService_0.InputEnded:connect(function(v283, _) --[[ Line: 930 ]]
            -- upvalues: v232 (ref), v233 (ref), v238 (ref), v236 (ref), v237 (ref), v183 (ref)
            if v283.UserInputType == Enum.UserInputType.Touch then
                if v232[v283] ~= nil and v232[v283] == false then
                    v233 = v233 - 1;
                end;
                v232[v283] = nil;
            end;
            if v283.UserInputType == Enum.UserInputType.MouseButton2 then
                v238 = tick();
                local l_Position_2 = v283.Position;
                if v238 - v236 < 0.25 and (l_Position_2 - v237).magnitude < 5 then
                    v183({
                        l_Position_2
                    });
                end;
            end;
        end);
        v240 = l_UserInputService_0.TouchTap:connect(function(v286, v287) --[[ Line: 945 ]]
            -- upvalues: v183 (ref)
            if not v287 then
                v183(v286);
            end;
        end);
        local function _(v288) --[[ Line: 951 ]] --[[ Name: computeThrottle ]]
            if v288 > 0.2 then
                return 0.5 + v288 ^ 2 / 2;
            else
                return 0;
            end;
        end;
        local _ = function(v290, v291) --[[ Line: 959 ]] --[[ Name: getThrottleAndSteer ]]
            -- upvalues: l_min_0 (ref), l_atan2_0 (ref)
            local _ = 0;
            local _ = 0;
            local v294 = v290.CFrame:pointToObjectSpace(v291);
            local v295 = -v294.z;
            local v296 = l_min_0(1, v294.magnitude / 50);
            return (if v296 > 0.2 then 0.5 + v296 ^ 2 / 2 else 0) * math.sign(v295), -l_atan2_0(-v294.x, -v294.z) / 0.7853981633974483;
        end;
        local function v307() --[[ Line: 976 ]] --[[ Name: Update ]]
            -- upvalues: v23 (ref), v24 (ref), l_min_0 (ref), l_atan2_0 (ref)
            if CameraModule then
                CameraModule.UserPanningTheCamera = true;
                if CameraModule.UserPanningTheCamera then
                    CameraModule.UpdateTweenFunction = nil;
                elseif CameraModule.UpdateTweenFunction and CameraModule.UpdateTweenFunction() then
                    CameraModule.UpdateTweenFunction = nil;
                end;
                CameraModule:Update();
            end;
            if v23 then
                if v24 then
                    local l_v23_0 = v23;
                    local l_v24_0 = v24;
                    local v300 = 0;
                    local v301 = 0;
                    local v302 = l_v23_0.CFrame:pointToObjectSpace(l_v24_0);
                    local v303 = -v302.z;
                    local v304 = l_min_0(1, v302.magnitude / 50);
                    v300 = (if v304 > 0.2 then 0.5 + v304 ^ 2 / 2 else 0) * math.sign(v303);
                    v301 = -l_atan2_0(-v302.x, -v302.z) / 0.7853981633974483;
                    local l_v300_0 = v300;
                    local l_v301_0 = v301;
                    v23.ThrottleFloat = l_v300_0;
                    v23.SteerFloat = l_v301_0;
                    return;
                else
                    v23.ThrottleFloat = 0;
                    v23.SteerFloat = 0;
                end;
            end;
        end;
        l_RunService_0:BindToRenderStep("ClickToMoveRenderUpdate", Enum.RenderPriority.Camera.Value - 1, v307);
        local _ = function(_, v309, v310) --[[ Line: 1006 ]] --[[ Name: onSeated ]]
            -- upvalues: v14 (ref), l_UserInputService_0 (ref), v23 (ref)
            if v309 then
                if v14 and l_UserInputService_0.TouchEnabled then
                    v14:Enable();
                end;
                if v310 and v310.ClassName == "VehicleSeat" then
                    v23 = v310;
                    return;
                end;
            else
                v23 = nil;
                if v14 and l_UserInputService_0.TouchEnabled then
                    v14:Disable();
                end;
            end;
        end;
        local function v317(v312) --[[ Line: 1022 ]] --[[ Name: OnCharacterChildAdded ]]
            -- upvalues: l_UserInputService_0 (ref), v244 (ref), v162 (ref), l_Debris_0 (ref), v248 (ref), v14 (ref), v23 (ref)
            if l_UserInputService_0.TouchEnabled and v312:IsA("Tool") then
                v312.ManualActivationOnly = true;
            end;
            if v312:IsA("Humanoid") then
                local l_v244_0 = v244;
                if l_v244_0 then
                    l_v244_0:disconnect();
                end;
                v244 = v312.Died:connect(function() --[[ Line: 1030 ]]
                    -- upvalues: v162 (ref), l_Debris_0 (ref)
                    if v162 then
                        l_Debris_0:AddItem(v162.Model, 1);
                    end;
                end);
                v248 = v312.Seated:connect(function(v314, v315) --[[ Line: 1035 ]]
                    -- upvalues: v312 (copy), v14 (ref), l_UserInputService_0 (ref), v23 (ref)
                    local _ = v312;
                    if v314 then
                        if v14 and l_UserInputService_0.TouchEnabled then
                            v14:Enable();
                        end;
                        if v315 and v315.ClassName == "VehicleSeat" then
                            v23 = v315;
                            return;
                        end;
                    else
                        v23 = nil;
                        if v14 and l_UserInputService_0.TouchEnabled then
                            v14:Disable();
                        end;
                    end;
                end);
                if v312.SeatPart then
                    l_v244_0 = v312.SeatPart;
                    if v14 and l_UserInputService_0.TouchEnabled then
                        v14:Enable();
                    end;
                    if l_v244_0 and l_v244_0.ClassName == "VehicleSeat" then
                        v23 = l_v244_0;
                    end;
                end;
            end;
        end;
        v245 = v268.ChildAdded:connect(function(v318) --[[ Line: 1042 ]]
            -- upvalues: v317 (copy)
            v317(v318);
        end);
        v247 = v268.ChildRemoved:connect(function(v319) --[[ Line: 1045 ]]
            -- upvalues: l_UserInputService_0 (ref)
            if l_UserInputService_0.TouchEnabled and v319:IsA("Tool") then
                v319.ManualActivationOnly = false;
            end;
        end);
        for _, v321 in pairs(v268:GetChildren()) do
            v317(v321);
        end;
    end;
    local v323 = false;
    v230.Stop = function(_) --[[ Line: 1059 ]] --[[ Name: Stop ]]
        -- upvalues: v323 (ref), v252 (copy), v169 (ref), l_UserInputService_0 (ref), l_LocalPlayer_0 (ref), v24 (ref)
        if v323 then
            v252();
            v169();
            if CameraModule then
                CameraModule.UpdateTweenFunction = nil;
                CameraModule:SetEnabled(false);
            end;
            if l_UserInputService_0.TouchEnabled then
                local l_Character_1 = l_LocalPlayer_0.Character;
                if l_Character_1 then
                    for _, v327 in pairs(l_Character_1:GetChildren()) do
                        if v327:IsA("Tool") then
                            v327.ManualActivationOnly = false;
                        end;
                    end;
                end;
            end;
            v24 = nil;
            v323 = false;
        end;
    end;
    v230.Start = function(_) --[[ Line: 1083 ]] --[[ Name: Start ]]
        -- upvalues: v323 (ref), l_LocalPlayer_0 (ref), v322 (copy), v246 (ref)
        if not v323 then
            if l_LocalPlayer_0.Character then
                v322(l_LocalPlayer_0.Character);
            end;
            v246 = l_LocalPlayer_0.CharacterAdded:connect(v322);
            if CameraModule then
                CameraModule:SetEnabled(true);
            end;
            v323 = true;
        end;
    end;
    return v230;
end;