local l_status_0, l_result_0 = pcall(function() --[[ Line: 5 ]]
    return UserSettings():IsUserFeatureEnabled("UserNavigationClickToMoveNoDirectPath");
end);
local v2 = l_status_0 and l_result_0;
local l_UserInputService_0 = game:GetService("UserInputService");
local l_PathfindingService_0 = game:GetService("PathfindingService");
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local l_Debris_0 = game:GetService("Debris");
local _ = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
local _ = l_LocalPlayer_0.PlayerScripts;
local l_script_FirstAncestor_0 = script:FindFirstAncestor("CameraScript");
local v13 = nil;
if l_script_FirstAncestor_0 then
    v13 = require(l_script_FirstAncestor_0:WaitForChild("Invisicam"));
end;
local l_Parent_0 = script.Parent;
local v15 = require(l_Parent_0);
local v16 = nil;
if v15 then
    local l_TouchJump_0 = l_Parent_0:FindFirstChild("TouchJump");
    if l_TouchJump_0 then
        v16 = require(l_TouchJump_0);
    end;
end;
local l_FindPartOnRayWithIgnoreList_0 = workspace.FindPartOnRayWithIgnoreList;
local l_min_0 = math.min;
local l_max_0 = math.max;
local l_atan2_0 = math.atan2;
local l_new_0 = Vector3.new;
local l_new_1 = Vector2.new;
local _ = CFrame.new;
local v25 = nil;
local v26 = nil;
local v27 = l_new_1(0, 0);
local v28 = nil;
if l_UserInputService_0.TouchEnabled then
    v28 = v15:GetClickToMoveFailStateChanged();
end;
local v35 = {
    ViewSizeX = function() --[[ Line: 67 ]] --[[ Name: ViewSizeX ]]
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local v30 = l_CurrentCamera_0 and l_CurrentCamera_0.ViewportSize.X or 0;
        local v31 = l_CurrentCamera_0 and l_CurrentCamera_0.ViewportSize.Y or 0;
        if v30 == 0 then
            return 1024;
        elseif v31 < v30 then
            return v30;
        else
            return v31;
        end;
    end, 
    ViewSizeY = function() --[[ Line: 83 ]] --[[ Name: ViewSizeY ]]
        local l_CurrentCamera_1 = workspace.CurrentCamera;
        local v33 = l_CurrentCamera_1 and l_CurrentCamera_1.ViewportSize.X or 0;
        local v34 = l_CurrentCamera_1 and l_CurrentCamera_1.ViewportSize.Y or 0;
        if v34 == 0 then
            return 768;
        elseif v34 < v33 then
            return v34;
        else
            return v33;
        end;
    end
};
local function v36(v37) --[[ Line: 99 ]] --[[ Name: FindCharacterAncestor ]]
    -- upvalues: v36 (copy)
    if v37 then
        local l_Humanoid_0 = v37:FindFirstChild("Humanoid");
        if l_Humanoid_0 then
            return v37, l_Humanoid_0;
        else
            return v36(v37.Parent);
        end;
    else
        return;
    end;
end;
v35.FindCharacterAncestor = v36;
local function v39(v40, v41, v42) --[[ Line: 111 ]] --[[ Name: Raycast ]]
    -- upvalues: l_FindPartOnRayWithIgnoreList_0 (copy), v39 (copy)
    local v43 = v42 or {};
    local v44, v45, v46, v47 = l_FindPartOnRayWithIgnoreList_0(workspace, v40, v43);
    if v44 then
        if v41 and v44.CanCollide == false then
            table.insert(v43, v44);
            return v39(v40, v41, v43);
        else
            return v44, v45, v46, v47;
        end;
    else
        return nil, nil;
    end;
end;
v35.Raycast = v39;
v35.AveragePoints = function(v48) --[[ Line: 125 ]] --[[ Name: AveragePoints ]]
    -- upvalues: v27 (copy)
    local l_v27_0 = v27;
    if #v48 > 0 then
        for v50 = 1, #v48 do
            l_v27_0 = l_v27_0 + v48[v50];
        end;
        l_v27_0 = l_v27_0 / #v48;
    end;
    return l_v27_0;
end;
local v51 = {};
local function _(v52) --[[ Line: 139 ]] --[[ Name: findPlayerHumanoid ]]
    -- upvalues: v51 (copy)
    local v53 = v52 and v52.Character;
    if v53 then
        local v54 = v51[v52];
        if v54 and v54.Parent == v53 then
            return v54;
        else
            v51[v52] = nil;
            local l_Humanoid_1 = v53:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_1 then
                v51[v52] = l_Humanoid_1;
            end;
            return l_Humanoid_1;
        end;
    else
        return;
    end;
end;
v36 = nil;
v39 = function() --[[ Line: 161 ]] --[[ Name: GetCharacter ]]
    -- upvalues: l_LocalPlayer_0 (copy)
    return l_LocalPlayer_0 and l_LocalPlayer_0.Character;
end;
local function _() --[[ Line: 165 ]] --[[ Name: GetTorso ]]
    -- upvalues: l_LocalPlayer_0 (copy), v51 (copy)
    local l_l_LocalPlayer_0_0 = l_LocalPlayer_0;
    local v58 = l_l_LocalPlayer_0_0 and l_l_LocalPlayer_0_0.Character;
    local v59;
    if v58 then
        local v60 = v51[l_l_LocalPlayer_0_0];
        if v60 and v60.Parent == v58 then
            v59 = v60;
        else
            v51[l_l_LocalPlayer_0_0] = nil;
            local l_Humanoid_2 = v58:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_2 then
                v51[l_l_LocalPlayer_0_0] = l_Humanoid_2;
            end;
            v59 = l_Humanoid_2;
        end;
    else
        v59 = nil;
    end;
    return v59 and v59.RootPart;
end;
local function _() --[[ Line: 170 ]] --[[ Name: getIgnoreList ]]
    -- upvalues: v36 (ref), l_LocalPlayer_0 (copy)
    if v36 then
        return v36;
    else
        v36 = {};
        table.insert(v36, l_LocalPlayer_0 and l_LocalPlayer_0.Character);
        return v36;
    end;
end;
local v64 = nil;
local function _() --[[ Line: 184 ]] --[[ Name: getPopupAdorneePart ]]
    -- upvalues: v64 (ref)
    if v64 and not v64.Parent then
        v64 = nil;
    end;
    if not v64 then
        v64 = Instance.new("Part");
        v64.Name = "ClickToMovePopupAdornee";
        v64.Transparency = 1;
        v64.CanCollide = false;
        v64.Anchored = true;
        v64.Size = Vector3.new(2, 2, 2, 0);
        v64.CFrame = CFrame.new();
        v64.Parent = workspace.CurrentCamera;
    end;
    return v64;
end;
local v66 = {};
local function v86(v67) --[[ Line: 207 ]] --[[ Name: createNewPopup ]]
    -- upvalues: v27 (copy), v66 (copy), l_TweenService_0 (copy), v64 (ref), l_LocalPlayer_0 (copy)
    local l_ImageHandleAdornment_0 = Instance.new("ImageHandleAdornment");
    l_ImageHandleAdornment_0.AlwaysOnTop = false;
    l_ImageHandleAdornment_0.Transparency = 1;
    l_ImageHandleAdornment_0.Size = v27;
    l_ImageHandleAdornment_0.SizeRelativeOffset = Vector3.new(0, 0, 0, 0);
    l_ImageHandleAdornment_0.Image = "rbxasset://textures/ui/move.png";
    l_ImageHandleAdornment_0.ZIndex = 20;
    local v69 = 0;
    if v67 == "DestinationPopup" then
        l_ImageHandleAdornment_0.Color3 = Color3.fromRGB(0, 175, 255);
        v69 = 1.25;
    elseif v67 == "DirectWalkPopup" then
        l_ImageHandleAdornment_0.Color3 = Color3.fromRGB(0, 175, 255);
        v69 = 1.25;
    elseif v67 == "FailurePopup" then
        l_ImageHandleAdornment_0.Color3 = Color3.fromRGB(255, 100, 100);
        v69 = 1.25;
    elseif v67 == "PatherPopup" then
        l_ImageHandleAdornment_0.Color3 = Color3.fromRGB(255, 255, 255);
        v69 = 1;
        l_ImageHandleAdornment_0.ZIndex = 10;
    end;
    l_ImageHandleAdornment_0.Size = Vector2.new(5, 0.1) * v69;
    local v70 = {
        Model = l_ImageHandleAdornment_0
    };
    v66[#v66 + 1] = l_ImageHandleAdornment_0;
    v70.TweenIn = function(_) --[[ Line: 239 ]] --[[ Name: TweenIn ]]
        -- upvalues: l_TweenService_0 (ref), l_ImageHandleAdornment_0 (copy), v69 (ref)
        local v72 = TweenInfo.new(1.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
        local v73 = l_TweenService_0:Create(l_ImageHandleAdornment_0, v72, {
            Size = Vector2.new(2, 2) * v69
        });
        v73:Play();
        l_TweenService_0:Create(l_ImageHandleAdornment_0, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0.1), {
            Transparency = 0, 
            SizeRelativeOffset = Vector3.new(0, v69 * 1.5, 0)
        }):Play();
        return v73;
    end;
    v70.TweenOut = function(_) --[[ Line: 247 ]] --[[ Name: TweenOut ]]
        -- upvalues: l_TweenService_0 (ref), l_ImageHandleAdornment_0 (copy), v27 (ref), v66 (ref)
        local v75 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        local v76 = l_TweenService_0:Create(l_ImageHandleAdornment_0, v75, {
            Size = v27
        });
        v76:Play();
        coroutine.wrap(function() --[[ Line: 252 ]]
            -- upvalues: v76 (copy), v66 (ref), l_ImageHandleAdornment_0 (ref)
            v76.Completed:Wait();
            for v77 = 1, #v66 do
                if v66[v77] == l_ImageHandleAdornment_0 then
                    table.remove(v66, v77);
                    return;
                end;
            end;
        end)();
        return v76;
    end;
    v70.Place = function(v78, v79, _) --[[ Line: 265 ]] --[[ Name: Place ]]
        -- upvalues: v64 (ref), l_LocalPlayer_0 (ref), v69 (ref)
        if not v78.Model.Parent then
            if v64 and not v64.Parent then
                v64 = nil;
            end;
            if not v64 then
                v64 = Instance.new("Part");
                v64.Name = "ClickToMovePopupAdornee";
                v64.Transparency = 1;
                v64.CanCollide = false;
                v64.Anchored = true;
                v64.Size = Vector3.new(2, 2, 2, 0);
                v64.CFrame = CFrame.new();
                v64.Parent = workspace.CurrentCamera;
            end;
            local l_v64_0 = v64;
            v78.Model.Parent = l_v64_0;
            v78.Model.Adornee = l_v64_0;
            local v82 = Ray.new(v79 + Vector3.new(0, 2.5, 0, 0), (Vector3.new(0, -10, 0, 0)));
            local _, v84, _ = workspace:FindPartOnRayWithIgnoreList(v82, {
                workspace.CurrentCamera, 
                l_LocalPlayer_0.Character
            });
            v78.Model.CFrame = CFrame.new(v84) + Vector3.new(0, -v69, 0);
        end;
    end;
    return v70;
end;
local function v102(v87, v88) --[[ Line: 284 ]] --[[ Name: createPopupPath ]]
    -- upvalues: v86 (copy)
    local v89 = {};
    local v90 = false;
    local function v95(v91) --[[ Line: 289 ]] --[[ Name: killPopup ]]
        -- upvalues: v89 (copy)
        for v92, v93 in pairs(v89) do
            if v92 <= v91 then
                local v94 = v93:TweenOut();
                spawn(function() --[[ Line: 294 ]]
                    -- upvalues: v94 (copy), v93 (copy)
                    v94.Completed:Wait();
                    v93.Model:Destroy();
                end);
                v89[v92] = nil;
            end;
        end;
    end;
    local function v96() --[[ Line: 303 ]] --[[ Name: stopFunction ]]
        -- upvalues: v90 (ref), v95 (copy), v87 (copy)
        v90 = true;
        v95(#v87);
    end;
    spawn(function() --[[ Line: 308 ]]
        -- upvalues: v87 (copy), v90 (ref), v88 (copy), v86 (ref), v89 (copy)
        for v97 = 1, #v87 do
            if not v90 then
                local v98 = false;
                if v97 % v88 == 0 then
                    v98 = false;
                    if v97 < #v87 then
                        v98 = (v87[#v87].Position - v87[v97].Position).magnitude > 4;
                    end;
                end;
                if v98 then
                    local v99 = v86("PatherPopup");
                    v89[v97] = v99;
                    local v100 = v87[v97 + 1];
                    v99:Place(v87[v97].Position, v100 and v100.Position or v87[#v87].Position);
                    local _ = v99:TweenIn();
                    wait(0.2);
                end;
            else
                break;
            end;
        end;
    end);
    return v96, v95;
end;
local function v156(_, v104, v105) --[[ Line: 331 ]] --[[ Name: Pather ]]
    -- upvalues: l_LocalPlayer_0 (copy), v51 (copy), l_PathfindingService_0 (copy), v102 (copy), v25 (ref), l_FindPartOnRayWithIgnoreList_0 (copy), v36 (ref)
    local v106 = {
        Cancelled = false, 
        Started = false, 
        Finished = Instance.new("BindableEvent"), 
        PathFailed = Instance.new("BindableEvent"), 
        PathComputing = false, 
        PathComputed = false, 
        TargetPoint = v104, 
        TargetSurfaceNormal = v105, 
        DiedConn = nil, 
        SeatedConn = nil, 
        MoveToConn = nil, 
        BlockedConn = nil, 
        CurrentPoint = 0, 
        stopTraverseFunc = nil, 
        setPointFunc = nil, 
        pointList = nil, 
        pathResult = nil
    };
    v106.Cleanup = function(_) --[[ Line: 357 ]] --[[ Name: Cleanup ]]
        -- upvalues: v106 (copy)
        if v106.stopTraverseFunc then
            v106.stopTraverseFunc();
            v106.stopTraverseFunc = nil;
        end;
        if v106.MoveToConn then
            v106.MoveToConn:Disconnect();
            v106.MoveToConn = nil;
        end;
        if v106.BlockedConn then
            v106.BlockedConn:Disconnect();
            v106.BlockedConn = nil;
        end;
        if v106.DiedConn then
            v106.DiedConn:Disconnect();
            v106.DiedConn = nil;
        end;
        if v106.SeatedConn then
            v106.SeatedConn:Disconnect();
            v106.SeatedConn = nil;
        end;
        v106.humanoid = nil;
    end;
    v106.Cancel = function(_) --[[ Line: 386 ]] --[[ Name: Cancel ]]
        -- upvalues: v106 (copy)
        v106.Cancelled = true;
        v106:Cleanup();
    end;
    v106.OnPathInterrupted = function(_) --[[ Line: 391 ]] --[[ Name: OnPathInterrupted ]]
        -- upvalues: v106 (copy)
        v106.Cancelled = true;
        v106:OnPointReached(false);
    end;
    v106.ComputePath = function(_) --[[ Line: 397 ]] --[[ Name: ComputePath ]]
        -- upvalues: l_LocalPlayer_0 (ref), v51 (ref), v106 (copy), l_PathfindingService_0 (ref)
        local l_l_LocalPlayer_0_1 = l_LocalPlayer_0;
        local v112 = l_l_LocalPlayer_0_1 and l_l_LocalPlayer_0_1.Character;
        local v113;
        if v112 then
            local v114 = v51[l_l_LocalPlayer_0_1];
            if v114 and v114.Parent == v112 then
                v113 = v114;
            else
                v51[l_l_LocalPlayer_0_1] = nil;
                local l_Humanoid_3 = v112:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_3 then
                    v51[l_l_LocalPlayer_0_1] = l_Humanoid_3;
                end;
                v113 = l_Humanoid_3;
            end;
        else
            v113 = nil;
        end;
        l_l_LocalPlayer_0_1 = v113 and v113.Torso;
        v112 = false;
        if l_l_LocalPlayer_0_1 then
            if v106.PathComputed or v106.PathComputing then
                return;
            else
                v106.PathComputing = true;
                v112 = pcall(function() --[[ Line: 404 ]]
                    -- upvalues: v106 (ref), l_PathfindingService_0 (ref), l_l_LocalPlayer_0_1 (copy)
                    v106.pathResult = l_PathfindingService_0:FindPathAsync(l_l_LocalPlayer_0_1.CFrame.p, v106.TargetPoint);
                end);
                v106.pointList = v106.pathResult and v106.pathResult:GetWaypoints();
                if v106.pathResult then
                    v106.BlockedConn = v106.pathResult.Blocked:Connect(function(v116) --[[ Line: 409 ]]
                        -- upvalues: v106 (ref)
                        v106:OnPathBlocked(v116);
                    end);
                end;
                v106.PathComputing = false;
                v106.PathComputed = v106.pathResult and v106.pathResult.Status == Enum.PathStatus.Success or false;
            end;
        end;
        return true;
    end;
    v106.IsValidPath = function(_) --[[ Line: 417 ]] --[[ Name: IsValidPath ]]
        -- upvalues: v106 (copy)
        if not v106.pathResult then
            v106:ComputePath();
        end;
        return v106.pathResult.Status == Enum.PathStatus.Success;
    end;
    v106.Recomputing = false;
    v106.OnPathBlocked = function(_, v119) --[[ Line: 425 ]] --[[ Name: OnPathBlocked ]]
        -- upvalues: v106 (copy), v102 (ref), l_LocalPlayer_0 (ref), v51 (ref)
        if v106.CurrentPoint > v119 or v106.Recomputing then
            return;
        else
            v106.Recomputing = true;
            if v106.stopTraverseFunc then
                v106.stopTraverseFunc();
                v106.stopTraverseFunc = nil;
            end;
            v106.pathResult:ComputeAsync(v106.humanoid.Torso.CFrame.p, v106.TargetPoint);
            v106.pointList = v106.pathResult:GetWaypoints();
            v106.PathComputed = v106.pathResult and v106.pathResult.Status == Enum.PathStatus.Success or false;
            local l_v106_0 = v106;
            local l_v106_1 = v106;
            local v122, v123 = v102(v106.pointList, 4);
            l_v106_0.stopTraverseFunc = v122;
            l_v106_1.setPointFunc = v123;
            if v106.PathComputed then
                l_v106_0 = v106;
                v122 = l_LocalPlayer_0;
                v123 = v122 and v122.Character;
                if v123 then
                    local v124 = v51[v122];
                    if v124 and v124.Parent == v123 then
                        l_v106_1 = v124;
                    else
                        v51[v122] = nil;
                        local l_Humanoid_4 = v123:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_4 then
                            v51[v122] = l_Humanoid_4;
                        end;
                        l_v106_1 = l_Humanoid_4;
                    end;
                else
                    l_v106_1 = nil;
                end;
                l_v106_0.humanoid = l_v106_1;
                v106.CurrentPoint = 1;
                v106:OnPointReached(true);
            else
                v106.PathFailed:Fire();
                v106:Cleanup();
            end;
            v106.Recomputing = false;
            return;
        end;
    end;
    v106.OnPointReached = function(_, v127) --[[ Line: 457 ]] --[[ Name: OnPointReached ]]
        -- upvalues: v106 (copy)
        if v127 and not v106.Cancelled then
            local v128 = v106.CurrentPoint + 1;
            if #v106.pointList < v128 then
                if v106.stopTraverseFunc then
                    v106.stopTraverseFunc();
                end;
                v106.Finished:Fire();
                v106:Cleanup();
                return;
            else
                local v129 = v106.pointList[v106.CurrentPoint];
                local v130 = v106.pointList[v128];
                local l_State_0 = v106.humanoid:GetState();
                local v132 = true;
                if l_State_0 ~= Enum.HumanoidStateType.FallingDown then
                    v132 = true;
                    if l_State_0 ~= Enum.HumanoidStateType.Freefall then
                        v132 = l_State_0 == Enum.HumanoidStateType.Jumping;
                    end;
                end;
                if v132 then
                    local v133 = v130.Action == Enum.PathWaypointAction.Jump;
                    if not v133 and v106.CurrentPoint > 1 then
                        local v134 = v106.pointList[v106.CurrentPoint - 1];
                        local v135 = v129.Position - v134.Position;
                        local v136 = v130.Position - v129.Position;
                        v133 = Vector2.new(v135.x, v135.z).Unit:Dot(Vector2.new(v136.x, v136.z).Unit) < 0.996;
                    end;
                    if v133 then
                        v106.humanoid.FreeFalling:Wait();
                        wait(0.1);
                    end;
                end;
                local v137 = nil;
                local v138 = v129.Position - v130.Position;
                if v138.Magnitude > 1.0E-6 then
                    v138 = v138.Unit;
                    local v139 = v138:Dot(v130.Position);
                    v137 = v138:Dot(v106.humanoid.RootPart.Position - Vector3.new(0, 0.5 * v106.humanoid.RootPart.Size.y + v106.humanoid.HipHeight, 0)) - v139 < 1;
                else
                    v137 = true;
                end;
                if v106.setPointFunc then
                    v106.setPointFunc(v128);
                end;
                v106.CurrentPoint = v128;
                if v137 then
                    v106:OnPointReached(true);
                    return;
                else
                    if v130.Action == Enum.PathWaypointAction.Jump then
                        v106.humanoid.Jump = true;
                    end;
                    v106.humanoid:MoveTo(v130.Position);
                    return;
                end;
            end;
        else
            v106.PathFailed:Fire();
            v106:Cleanup();
            return;
        end;
    end;
    v106.Start = function(_) --[[ Line: 548 ]] --[[ Name: Start ]]
        -- upvalues: v25 (ref), v106 (copy), l_LocalPlayer_0 (ref), v51 (ref), v102 (ref)
        if v25 then
            return;
        else
            local l_v106_2 = v106;
            local l_l_LocalPlayer_0_2 = l_LocalPlayer_0;
            local v143 = l_l_LocalPlayer_0_2 and l_l_LocalPlayer_0_2.Character;
            local v144;
            if v143 then
                local v145 = v51[l_l_LocalPlayer_0_2];
                if v145 and v145.Parent == v143 then
                    v144 = v145;
                else
                    v51[l_l_LocalPlayer_0_2] = nil;
                    local l_Humanoid_5 = v143:FindFirstChildOfClass("Humanoid");
                    if l_Humanoid_5 then
                        v51[l_l_LocalPlayer_0_2] = l_Humanoid_5;
                    end;
                    v144 = l_Humanoid_5;
                end;
            else
                v144 = nil;
            end;
            l_v106_2.humanoid = v144;
            if not v106.humanoid then
                v106.PathFailed:Fire();
                return;
            elseif v106.Started then
                return;
            else
                v106.Started = true;
                l_v106_2 = v106;
                v144 = v106;
                l_l_LocalPlayer_0_2, v143 = v102(v106.pointList, 4);
                l_v106_2.stopTraverseFunc = l_l_LocalPlayer_0_2;
                v144.setPointFunc = v143;
                if #v106.pointList > 0 then
                    v106.SeatedConn = v106.humanoid.Seated:Connect(function(_) --[[ Line: 568 ]]
                        -- upvalues: v106 (ref)
                        v106:OnPathInterrupted();
                    end);
                    v106.DiedConn = v106.humanoid.Died:Connect(function(_) --[[ Line: 569 ]]
                        -- upvalues: v106 (ref)
                        v106:OnPathInterrupted();
                    end);
                    v106.MoveToConn = v106.humanoid.MoveToFinished:Connect(function(v149) --[[ Line: 570 ]]
                        -- upvalues: v106 (ref)
                        v106:OnPointReached(v149);
                    end);
                    v106.CurrentPoint = 1;
                    v106:OnPointReached(true);
                    return;
                else
                    v106.PathFailed:Fire();
                    if v106.stopTraverseFunc then
                        v106.stopTraverseFunc();
                    end;
                    return;
                end;
            end;
        end;
    end;
    v106:ComputePath();
    if not v106.PathComputed then
        local v150 = v106.TargetPoint + v106.TargetSurfaceNormal * 1.5;
        local v151 = Ray.new(v150, (Vector3.new(0, -50, 0, 0)));
        local l_l_FindPartOnRayWithIgnoreList_0_0 = l_FindPartOnRayWithIgnoreList_0;
        local l_workspace_0 = workspace;
        local l_v151_0 = v151;
        local v155;
        if v36 then
            v155 = v36;
        else
            v36 = {};
            table.insert(v36, l_LocalPlayer_0 and l_LocalPlayer_0.Character);
            v155 = v36;
        end;
        l_l_FindPartOnRayWithIgnoreList_0_0, l_workspace_0 = l_l_FindPartOnRayWithIgnoreList_0_0(l_workspace_0, l_v151_0, v155);
        if l_l_FindPartOnRayWithIgnoreList_0_0 then
            v106.TargetPoint = l_workspace_0;
        end;
        v106:ComputePath();
    end;
    return v106;
end;
local function _(v157) --[[ Line: 600 ]] --[[ Name: IsInBottomLeft ]]
    -- upvalues: v35 (copy), l_min_0 (copy)
    local v158 = l_min_0(v35.ViewSizeY() * 0.33, 250);
    local v159 = false;
    if v157.X <= v158 then
        v159 = v157.Y > v35.ViewSizeY() - v158;
    end;
    return v159;
end;
local function _(v161) --[[ Line: 606 ]] --[[ Name: IsInBottomRight ]]
    -- upvalues: v35 (copy), l_min_0 (copy)
    local v162 = l_min_0(v35.ViewSizeY() * 0.33, 250);
    local v163 = false;
    if v161.X >= v35.ViewSizeX() - v162 then
        v163 = v161.Y > v35.ViewSizeY() - v162;
    end;
    return v163;
end;
local _ = function(_) --[[ Line: 612 ]] --[[ Name: CheckAlive ]]
    -- upvalues: l_LocalPlayer_0 (copy), v51 (copy)
    local l_l_LocalPlayer_0_3 = l_LocalPlayer_0;
    local v167 = l_l_LocalPlayer_0_3 and l_l_LocalPlayer_0_3.Character;
    local v168;
    if v167 then
        local v169 = v51[l_l_LocalPlayer_0_3];
        if v169 and v169.Parent == v167 then
            v168 = v169;
        else
            v51[l_l_LocalPlayer_0_3] = nil;
            local l_Humanoid_6 = v167:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_6 then
                v51[l_l_LocalPlayer_0_3] = l_Humanoid_6;
            end;
            v168 = l_Humanoid_6;
        end;
    else
        v168 = nil;
    end;
    l_l_LocalPlayer_0_3 = false;
    if v168 ~= nil then
        l_l_LocalPlayer_0_3 = v168.Health > 0;
    end;
    return l_l_LocalPlayer_0_3;
end;
local function v175(v172) --[[ Line: 617 ]] --[[ Name: GetEquippedTool ]]
    if v172 ~= nil then
        for _, v174 in pairs(v172:GetChildren()) do
            if v174:IsA("Tool") then
                return v174;
            end;
        end;
    end;
end;
local v176 = nil;
local v177 = nil;
local v178 = nil;
local v179 = nil;
local function v184() --[[ Line: 632 ]] --[[ Name: CleanupPath ]]
    -- upvalues: v26 (ref), v176 (ref), v178 (ref), v179 (ref), v177 (ref)
    v26 = nil;
    if v176 then
        v176:Cancel();
    end;
    if v178 then
        v178:Disconnect();
        v178 = nil;
    end;
    if v179 then
        v179:Disconnect();
        v179 = nil;
    end;
    if v177 then
        local l_v177_0 = v177;
        local v181 = l_v177_0:TweenOut();
        local v182 = nil;
        do
            local l_v182_0 = v182;
            l_v182_0 = v181.Completed:connect(function() --[[ Line: 649 ]]
                -- upvalues: l_v182_0 (ref), l_v177_0 (copy)
                l_v182_0:Disconnect();
                l_v177_0.Model:Destroy();
            end);
            v177 = nil;
        end;
    end;
end;
local function v193(v185) --[[ Line: 657 ]] --[[ Name: getExtentsSize ]]
    -- upvalues: l_max_0 (copy), l_min_0 (copy), l_new_0 (copy)
    local v186 = -1e999;
    local v187 = -1e999;
    local v188 = -1e999;
    local v189 = 1e999;
    local v190 = 1e999;
    local v191 = 1e999;
    for v192 = 1, #v185 do
        v186 = l_max_0(v186, v185[v192].Position.X);
        v187 = l_max_0(v187, v185[v192].Position.Y);
        v188 = l_max_0(v188, v185[v192].Position.Z);
        v189 = l_min_0(v189, v185[v192].Position.X);
        v190 = l_min_0(v190, v185[v192].Position.Y);
        v191 = l_min_0(v191, v185[v192].Position.Z);
    end;
    return Region3.new(l_new_0(v189, v190, v191), (l_new_0(v186, v187, v188)));
end;
local function v196(v194, v195) --[[ Line: 667 ]] --[[ Name: inExtents ]]
    if v195.X < v194.CFrame.p.X - v194.Size.X / 2 or v195.X > v194.CFrame.p.X + v194.Size.X / 2 then
        return false;
    elseif v195.Z < v194.CFrame.p.Z - v194.Size.Z / 2 or v195.Z > v194.CFrame.p.Z + v194.Size.Z / 2 then
        return false;
    else
        return true;
    end;
end;
local function v200(v197, v198) --[[ Line: 678 ]] --[[ Name: showQuickPopupAsync ]]
    -- upvalues: v86 (copy), l_new_0 (copy)
    local v199 = v86(v198);
    v199:Place(v197, (l_new_0(0, v197.y, 0)));
    v199:TweenIn().Completed:Wait();
    v199:TweenOut().Completed:Wait();
    v199.Model:Destroy();
    v199 = nil;
end;
local v201 = 0;
local function v202(v203, v204) --[[ Line: 690 ]] --[[ Name: OnTap ]]
    -- upvalues: l_LocalPlayer_0 (copy), v51 (copy), v36 (ref), v13 (ref), v35 (copy), v2 (copy), v175 (copy), v25 (ref), v156 (copy), v201 (ref), v28 (ref), v184 (copy), v86 (copy), l_new_0 (copy), v176 (ref), v177 (ref), v178 (ref), v179 (ref), v200 (copy), v26 (ref), v193 (copy), v196 (copy), v202 (copy)
    local l_CurrentCamera_2 = workspace.CurrentCamera;
    local l_Character_0 = l_LocalPlayer_0.Character;
    local l_l_LocalPlayer_0_4 = l_LocalPlayer_0;
    local v208 = l_l_LocalPlayer_0_4 and l_l_LocalPlayer_0_4.Character;
    local v209;
    if v208 then
        local v210 = v51[l_l_LocalPlayer_0_4];
        if v210 and v210.Parent == v208 then
            v209 = v210;
        else
            v51[l_l_LocalPlayer_0_4] = nil;
            local l_Humanoid_7 = v208:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_7 then
                v51[l_l_LocalPlayer_0_4] = l_Humanoid_7;
            end;
            v209 = l_Humanoid_7;
        end;
    else
        v209 = nil;
    end;
    local v212 = false;
    if v209 ~= nil then
        v212 = v209.Health > 0;
    end;
    if not v212 then
        return;
    else
        if #v203 == 1 or v204 then
            if l_CurrentCamera_2 then
                v212 = l_CurrentCamera_2:ScreenPointToRay(v203[1].x, v203[1].y);
                v209 = Ray.new(v212.Origin, v212.Direction * 1000);
                if v36 then
                    l_l_LocalPlayer_0_4 = v36;
                else
                    v36 = {};
                    table.insert(v36, l_LocalPlayer_0 and l_LocalPlayer_0.Character);
                    l_l_LocalPlayer_0_4 = v36;
                end;
                v208 = v13 and v13:GetObscuredParts() or {};
                local v213 = {};
                for v214, _ in pairs(v208) do
                    v213[#v213 + 1] = v214;
                end;
                for v216 = 1, #l_l_LocalPlayer_0_4 do
                    v213[#v213 + 1] = l_l_LocalPlayer_0_4[v216];
                end;
                local l_l_LocalPlayer_0_5 = l_LocalPlayer_0;
                local v218 = l_l_LocalPlayer_0_5 and l_l_LocalPlayer_0_5.Character;
                local v219;
                if v218 then
                    local v220 = v51[l_l_LocalPlayer_0_5];
                    if v220 and v220.Parent == v218 then
                        v219 = v220;
                    else
                        v51[l_l_LocalPlayer_0_5] = nil;
                        local l_Humanoid_8 = v218:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_8 then
                            v51[l_l_LocalPlayer_0_5] = l_Humanoid_8;
                        end;
                        v219 = l_Humanoid_8;
                    end;
                else
                    v219 = nil;
                end;
                local v222, v223;
                l_l_LocalPlayer_0_5, v218, v222, v223 = v35.Raycast(v209, true, v213);
                local v224, v225 = v35.FindCharacterAncestor(l_l_LocalPlayer_0_5);
                local l_l_LocalPlayer_0_6 = l_LocalPlayer_0;
                local v227 = l_l_LocalPlayer_0_6 and l_l_LocalPlayer_0_6.Character;
                local v228;
                if v227 then
                    local v229 = v51[l_l_LocalPlayer_0_6];
                    if v229 and v229.Parent == v227 then
                        v228 = v229;
                    else
                        v51[l_l_LocalPlayer_0_6] = nil;
                        local l_Humanoid_9 = v227:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_9 then
                            v51[l_l_LocalPlayer_0_6] = l_Humanoid_9;
                        end;
                        v228 = l_Humanoid_9;
                    end;
                else
                    v228 = nil;
                end;
                local v231 = v228 and v228.RootPart;
                v228 = v231.CFrame.p;
                if v204 then
                    v218 = v204;
                    v224 = nil;
                end;
                if not v2 and v224 and v225 and v225.RootPart and (v225.Torso.CFrame.p - v231.CFrame.p).magnitude < 7 then
                    l_l_LocalPlayer_0_6 = v175(l_Character_0);
                    if l_l_LocalPlayer_0_6 then
                        l_l_LocalPlayer_0_6:Activate();
                    end;
                elseif v218 and l_Character_0 and not v25 then
                    l_l_LocalPlayer_0_6 = v156(l_Character_0, v218, v222);
                    if l_l_LocalPlayer_0_6:IsValidPath() then
                        v201 = 0;
                        l_l_LocalPlayer_0_6:Start();
                        if v28 then
                            v28:Fire(false);
                        end;
                        v184();
                        v227 = v86("DestinationPopup");
                        v227:Place(v218, (l_new_0(0, v218.y, 0)));
                        local v232 = v86("FailurePopup");
                        local _ = v227:TweenIn();
                        v176 = l_l_LocalPlayer_0_6;
                        v177 = v227;
                        do
                            local l_v227_0, l_v232_0 = v227, v232;
                            v178 = l_l_LocalPlayer_0_6.Finished.Event:Connect(function() --[[ Line: 752 ]]
                                -- upvalues: l_v227_0 (ref), v177 (ref), v2 (ref), v224 (ref), v175 (ref), l_Character_0 (copy), l_LocalPlayer_0 (ref), v51 (ref), v218 (ref)
                                if l_v227_0 then
                                    if v177 == l_v227_0 then
                                        v177 = nil;
                                    end;
                                    local v236 = l_v227_0:TweenOut();
                                    local v237 = nil;
                                    do
                                        local l_v237_0 = v237;
                                        l_v237_0 = v236.Completed:Connect(function() --[[ Line: 759 ]]
                                            -- upvalues: l_v237_0 (ref), l_v227_0 (ref)
                                            l_v237_0:Disconnect();
                                            l_v227_0.Model:Destroy();
                                            l_v227_0 = nil;
                                        end);
                                    end;
                                end;
                                if v2 then
                                    if v224 then
                                        local v239 = v175(l_Character_0);
                                        if v239 then
                                            v239:Activate();
                                            return;
                                        end;
                                    end;
                                elseif v224 then
                                    local l_l_LocalPlayer_0_7 = l_LocalPlayer_0;
                                    local v241 = l_l_LocalPlayer_0_7 and l_l_LocalPlayer_0_7.Character;
                                    local v242;
                                    if v241 then
                                        local v243 = v51[l_l_LocalPlayer_0_7];
                                        if v243 and v243.Parent == v241 then
                                            v242 = v243;
                                        else
                                            v51[l_l_LocalPlayer_0_7] = nil;
                                            local l_Humanoid_10 = v241:FindFirstChildOfClass("Humanoid");
                                            if l_Humanoid_10 then
                                                v51[l_l_LocalPlayer_0_7] = l_Humanoid_10;
                                            end;
                                            v242 = l_Humanoid_10;
                                        end;
                                    else
                                        v242 = nil;
                                    end;
                                    l_l_LocalPlayer_0_7 = v175(l_Character_0);
                                    if l_l_LocalPlayer_0_7 then
                                        l_l_LocalPlayer_0_7:Activate();
                                    end;
                                    if v242 then
                                        v242:MoveTo(v218);
                                    end;
                                end;
                            end);
                            v179 = l_l_LocalPlayer_0_6.PathFailed.Event:Connect(function() --[[ Line: 785 ]]
                                -- upvalues: v184 (ref), l_v232_0 (ref), v218 (ref), l_new_0 (ref)
                                v184();
                                if l_v232_0 then
                                    l_v232_0:Place(v218, (l_new_0(0, v218.y, 0)));
                                    l_v232_0:TweenIn().Completed:Wait();
                                    l_v232_0:TweenOut().Completed:Wait();
                                    l_v232_0.Model:Destroy();
                                    l_v232_0 = nil;
                                end;
                            end);
                        end;
                    elseif not v2 and v218 then
                        v227 = false;
                        if (v218 - v228).Magnitude < 25 and v228.y - v218.y > -3 and v219 then
                            if v219.Sit then
                                v219.Jump = true;
                            end;
                            v219:MoveTo(v218);
                            v227 = true;
                        end;
                        coroutine.wrap(v200)(v218, v227 and "DirectWalkPopup" or "FailurePopup");
                    end;
                elseif v218 and l_Character_0 and v25 then
                    l_l_LocalPlayer_0_6 = v86("DestinationPopup");
                    v177 = l_l_LocalPlayer_0_6;
                    l_l_LocalPlayer_0_6:Place(v218, (l_new_0(0, v218.y, 0)));
                    l_l_LocalPlayer_0_6:TweenIn();
                    v26 = v218;
                    v227 = v25:GetConnectedParts(true);
                    while wait() do
                        if v25 and v177 == l_l_LocalPlayer_0_6 then
                            local v245 = v193(v227);
                            if v196(v245, v218) then
                                local l_l_l_LocalPlayer_0_6_0 = l_l_LocalPlayer_0_6;
                                spawn(function() --[[ Line: 829 ]]
                                    -- upvalues: l_l_l_LocalPlayer_0_6_0 (copy)
                                    l_l_l_LocalPlayer_0_6_0:TweenOut().Completed:Wait();
                                    l_l_l_LocalPlayer_0_6_0.Model:Destroy();
                                end);
                                l_l_LocalPlayer_0_6 = nil;
                                v26 = nil;
                                break;
                            end;
                        else
                            if v25 == nil and l_l_LocalPlayer_0_6 == v177 then
                                v26 = nil;
                                v202(v203, v218);
                            end;
                            local l_l_l_LocalPlayer_0_6_1 = l_l_LocalPlayer_0_6;
                            spawn(function() --[[ Line: 844 ]]
                                -- upvalues: l_l_l_LocalPlayer_0_6_1 (copy)
                                l_l_l_LocalPlayer_0_6_1:TweenOut().Completed:Wait();
                                l_l_l_LocalPlayer_0_6_1.Model:Destroy();
                            end);
                            l_l_LocalPlayer_0_6 = nil;
                            break;
                        end;
                    end;
                end;
                return;
            end;
        elseif #v203 >= 2 and l_CurrentCamera_2 then
            v212 = v35.AveragePoints(v203);
            v209 = l_CurrentCamera_2:ScreenPointToRay(v212.x, v212.y);
            l_l_LocalPlayer_0_4 = v175(l_Character_0);
            if l_l_LocalPlayer_0_4 then
                l_l_LocalPlayer_0_4:Activate();
            end;
        end;
        return;
    end;
end;
return ((function() --[[ Line: 869 ]] --[[ Name: CreateClickToMoveModule ]]
    -- upvalues: l_new_1 (copy), l_RunService_0 (copy), l_atan2_0 (copy), l_UserInputService_0 (copy), v35 (copy), l_min_0 (copy), v28 (ref), v184 (copy), v202 (copy), v25 (ref), v26 (ref), v66 (copy), v16 (ref), v177 (ref), l_Debris_0 (copy), l_LocalPlayer_0 (copy)
    local v248 = {};
    local _ = Enum.HumanoidStateType.Running;
    local v250 = {};
    local v251 = 0;
    local v252 = tick();
    local v253 = l_new_1();
    local v254 = tick();
    local v255 = l_new_1();
    local v256 = tick();
    local v257 = {
        [Enum.KeyCode.W] = true, 
        [Enum.KeyCode.A] = true, 
        [Enum.KeyCode.S] = true, 
        [Enum.KeyCode.D] = true, 
        [Enum.KeyCode.Up] = true, 
        [Enum.KeyCode.Down] = true
    };
    local v258 = nil;
    local v259 = nil;
    local v260 = nil;
    local v261 = nil;
    local v262 = nil;
    local v263 = nil;
    local v264 = nil;
    local v265 = nil;
    local v266 = nil;
    local function _(v267) --[[ Line: 903 ]] --[[ Name: disconnectEvent ]]
        if v267 then
            v267:Disconnect();
        end;
    end;
    local function v270() --[[ Line: 909 ]] --[[ Name: DisconnectEvents ]]
        -- upvalues: v258 (ref), v259 (ref), v260 (ref), v261 (ref), v262 (ref), v263 (ref), v264 (ref), v265 (ref), l_RunService_0 (ref), v266 (ref)
        local l_v258_0 = v258;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
        l_v258_0 = v259;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
        l_v258_0 = v260;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
        l_v258_0 = v261;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
        l_v258_0 = v262;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
        l_v258_0 = v263;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
        l_v258_0 = v264;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
        l_v258_0 = v265;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
        pcall(function() --[[ Line: 919 ]]
            -- upvalues: l_RunService_0 (ref)
            l_RunService_0:UnbindFromRenderStep("ClickToMoveRenderUpdate");
        end);
        l_v258_0 = v266;
        if l_v258_0 then
            l_v258_0:Disconnect();
        end;
    end;
    local function _(v271) --[[ Line: 925 ]] --[[ Name: IsFinite ]]
        local v272 = false;
        if v271 == v271 then
            v272 = false;
            if v271 ~= 1e999 then
                v272 = v271 ~= -1e999;
            end;
        end;
        return v272;
    end;
    local function _(v274, v275) --[[ Line: 929 ]] --[[ Name: findAngleBetweenXZVectors ]]
        -- upvalues: l_atan2_0 (ref)
        return (l_atan2_0(v275.X * v274.Z - v275.Z * v274.X, v275.X * v274.X + v275.Z * v274.Z));
    end;
    local function _(v277, v278) --[[ Line: 933 ]] --[[ Name: OnTouchBegan ]]
        -- upvalues: v250 (copy), v251 (ref)
        if v250[v277] == nil and not v278 then
            v251 = v251 + 1;
        end;
        v250[v277] = v278;
    end;
    local function _(v280, v281) --[[ Line: 940 ]] --[[ Name: OnTouchChanged ]]
        -- upvalues: v250 (copy), v251 (ref)
        if v250[v280] == nil then
            v250[v280] = v281;
            if not v281 then
                v251 = v251 + 1;
            end;
        end;
    end;
    local _ = function(v283, _) --[[ Line: 949 ]] --[[ Name: OnTouchEnded ]]
        -- upvalues: v250 (copy), v251 (ref)
        if v250[v283] ~= nil and v250[v283] == false then
            v251 = v251 - 1;
        end;
        v250[v283] = nil;
    end;
    local function v337(v286) --[[ Line: 957 ]] --[[ Name: OnCharacterAdded ]]
        -- upvalues: v270 (copy), v259 (ref), l_UserInputService_0 (ref), v250 (copy), v251 (ref), v35 (ref), l_min_0 (ref), v28 (ref), v257 (copy), v184 (ref), v252 (ref), v253 (ref), v254 (ref), v255 (ref), v260 (ref), v261 (ref), v256 (ref), v202 (ref), v258 (ref), l_atan2_0 (ref), v25 (ref), v26 (ref), v66 (ref), l_RunService_0 (ref), v16 (ref), v262 (ref), v177 (ref), l_Debris_0 (ref), v266 (ref), v263 (ref), v265 (ref)
        v270();
        v259 = l_UserInputService_0.InputBegan:Connect(function(v287, v288) --[[ Line: 960 ]]
            -- upvalues: v250 (ref), v251 (ref), v35 (ref), l_min_0 (ref), v28 (ref), v257 (ref), v184 (ref), v252 (ref), v253 (ref), v254 (ref), v255 (ref)
            if v287.UserInputType == Enum.UserInputType.Touch then
                if v250[v287] == nil and not v288 then
                    v251 = v251 + 1;
                end;
                v250[v287] = v288;
                local l_Position_0 = v287.Position;
                local v290 = l_min_0(v35.ViewSizeY() * 0.33, 250);
                local v291 = false;
                if l_Position_0.X <= v290 then
                    v291 = l_Position_0.Y > v35.ViewSizeY() - v290;
                end;
                v290 = v287.Position;
                local v292 = l_min_0(v35.ViewSizeY() * 0.33, 250);
                l_Position_0 = false;
                if v290.X >= v35.ViewSizeX() - v292 then
                    l_Position_0 = v290.Y > v35.ViewSizeY() - v292;
                end;
                if l_Position_0 or v291 then
                    for v293, _ in pairs(v250) do
                        if v293 ~= v287 then
                            local l_Position_1 = v293.Position;
                            local v296 = l_min_0(v35.ViewSizeY() * 0.33, 250);
                            local v297 = false;
                            if l_Position_1.X <= v296 then
                                v297 = l_Position_1.Y > v35.ViewSizeY() - v296;
                            end;
                            v296 = v293.Position;
                            local v298 = l_min_0(v35.ViewSizeY() * 0.33, 250);
                            l_Position_1 = false;
                            if v296.X >= v35.ViewSizeX() - v298 then
                                l_Position_1 = v296.Y > v35.ViewSizeY() - v298;
                            end;
                            if v293.UserInputState ~= Enum.UserInputState.End and (v291 and l_Position_1 or l_Position_0 and v297) then
                                if v28 then
                                    v28:Fire(true);
                                end;
                                return;
                            end;
                        end;
                    end;
                end;
            end;
            if v288 == false and v287.UserInputType == Enum.UserInputType.Keyboard and v257[v287.KeyCode] then
                v184();
            end;
            if v287.UserInputType == Enum.UserInputType.MouseButton1 then
                v252 = tick();
                v253 = v287.Position;
            end;
            if v287.UserInputType == Enum.UserInputType.MouseButton2 then
                v254 = tick();
                v255 = v287.Position;
            end;
        end);
        v260 = l_UserInputService_0.InputChanged:Connect(function(v299, v300) --[[ Line: 997 ]]
            -- upvalues: v250 (ref), v251 (ref)
            if v299.UserInputType == Enum.UserInputType.Touch and v250[v299] == nil then
                v250[v299] = v300;
                if not v300 then
                    v251 = v251 + 1;
                end;
            end;
        end);
        v261 = l_UserInputService_0.InputEnded:Connect(function(v301, _) --[[ Line: 1003 ]]
            -- upvalues: v250 (ref), v251 (ref), v256 (ref), v254 (ref), v255 (ref), v202 (ref)
            if v301.UserInputType == Enum.UserInputType.Touch then
                if v250[v301] ~= nil and v250[v301] == false then
                    v251 = v251 - 1;
                end;
                v250[v301] = nil;
            end;
            if v301.UserInputType == Enum.UserInputType.MouseButton2 then
                v256 = tick();
                local l_Position_2 = v301.Position;
                if v256 - v254 < 0.25 and (l_Position_2 - v255).magnitude < 5 then
                    v202({
                        l_Position_2
                    });
                end;
            end;
        end);
        v258 = l_UserInputService_0.TouchTap:Connect(function(v304, v305) --[[ Line: 1018 ]]
            -- upvalues: v202 (ref)
            if not v305 then
                v202(v304);
            end;
        end);
        local function _(v306) --[[ Line: 1024 ]] --[[ Name: computeThrottle ]]
            if v306 > 0.2 then
                return 0.5 + v306 ^ 2 / 2;
            else
                return 0;
            end;
        end;
        local v308 = 0;
        local function v316(v309, v310) --[[ Line: 1038 ]] --[[ Name: getThrottleAndSteer ]]
            -- upvalues: l_min_0 (ref), l_atan2_0 (ref), v308 (ref)
            local v311 = 0;
            local v312 = 0;
            local v313 = v309.CFrame:pointToObjectSpace(v310);
            local v314 = -v313.z;
            local v315 = l_min_0(1, v313.magnitude / 50);
            v311 = (if v315 > 0.2 then 0.5 + v315 ^ 2 / 2 else 0) * math.sign(v314);
            v312 = -l_atan2_0(-v313.x, -v313.z) / 0.7853981633974483;
            v315 = v312 - v308;
            v308 = v312;
            return v311, v312 * 1 + v312 * 0.5;
        end;
        local function v322() --[[ Line: 1059 ]] --[[ Name: Update ]]
            -- upvalues: v25 (ref), v26 (ref), v316 (copy), v66 (ref)
            if v25 then
                if v26 then
                    local v317, v318 = v316(v25, v26);
                    v25.ThrottleFloat = v317;
                    v25.SteerFloat = v318;
                else
                    v25.ThrottleFloat = 0;
                    v25.SteerFloat = 0;
                end;
            end;
            local l_p_0 = workspace.CurrentCamera.CFrame.p;
            for v320 = 1, #v66 do
                local v321 = v66[v320];
                v321.CFrame = CFrame.new(v321.CFrame.p, l_p_0);
            end;
        end;
        l_RunService_0:BindToRenderStep("ClickToMoveRenderUpdate", Enum.RenderPriority.Camera.Value - 1, v322);
        local _ = function(_, v324, v325) --[[ Line: 1080 ]] --[[ Name: onSeated ]]
            -- upvalues: v16 (ref), l_UserInputService_0 (ref), v25 (ref)
            if v324 then
                if v16 and l_UserInputService_0.TouchEnabled then
                    v16:Enable();
                end;
                if v325 and v325.ClassName == "VehicleSeat" then
                    v25 = v325;
                    return;
                end;
            else
                v25 = nil;
                if v16 and l_UserInputService_0.TouchEnabled then
                    v16:Disable();
                end;
            end;
        end;
        local function v332(v327) --[[ Line: 1096 ]] --[[ Name: OnCharacterChildAdded ]]
            -- upvalues: l_UserInputService_0 (ref), v262 (ref), v177 (ref), l_Debris_0 (ref), v266 (ref), v16 (ref), v25 (ref)
            if l_UserInputService_0.TouchEnabled and v327:IsA("Tool") then
                v327.ManualActivationOnly = true;
            end;
            if v327:IsA("Humanoid") then
                local l_v262_0 = v262;
                if l_v262_0 then
                    l_v262_0:Disconnect();
                end;
                v262 = v327.Died:Connect(function() --[[ Line: 1104 ]]
                    -- upvalues: v177 (ref), l_Debris_0 (ref)
                    if v177 then
                        l_Debris_0:AddItem(v177.Model, 1);
                    end;
                end);
                v266 = v327.Seated:Connect(function(v329, v330) --[[ Line: 1109 ]]
                    -- upvalues: v327 (copy), v16 (ref), l_UserInputService_0 (ref), v25 (ref)
                    local _ = v327;
                    if v329 then
                        if v16 and l_UserInputService_0.TouchEnabled then
                            v16:Enable();
                        end;
                        if v330 and v330.ClassName == "VehicleSeat" then
                            v25 = v330;
                            return;
                        end;
                    else
                        v25 = nil;
                        if v16 and l_UserInputService_0.TouchEnabled then
                            v16:Disable();
                        end;
                    end;
                end);
                if v327.SeatPart then
                    l_v262_0 = v327.SeatPart;
                    if v16 and l_UserInputService_0.TouchEnabled then
                        v16:Enable();
                    end;
                    if l_v262_0 and l_v262_0.ClassName == "VehicleSeat" then
                        v25 = l_v262_0;
                    end;
                end;
            end;
        end;
        v263 = v286.ChildAdded:Connect(function(v333) --[[ Line: 1116 ]]
            -- upvalues: v332 (copy)
            v332(v333);
        end);
        v265 = v286.ChildRemoved:Connect(function(v334) --[[ Line: 1119 ]]
            -- upvalues: l_UserInputService_0 (ref)
            if l_UserInputService_0.TouchEnabled and v334:IsA("Tool") then
                v334.ManualActivationOnly = false;
            end;
        end);
        for _, v336 in pairs(v286:GetChildren()) do
            v332(v336);
        end;
    end;
    local v338 = false;
    v248.Disable = function(_) --[[ Line: 1133 ]] --[[ Name: Disable ]]
        -- upvalues: v338 (ref), v270 (copy), v184 (ref), l_UserInputService_0 (ref), l_LocalPlayer_0 (ref), v26 (ref)
        if v338 then
            v270();
            v184();
            if l_UserInputService_0.TouchEnabled then
                local l_Character_1 = l_LocalPlayer_0.Character;
                if l_Character_1 then
                    for _, v342 in pairs(l_Character_1:GetChildren()) do
                        if v342:IsA("Tool") then
                            v342.ManualActivationOnly = false;
                        end;
                    end;
                end;
            end;
            v26 = nil;
            v338 = false;
        end;
    end;
    v248.Stop = function(_) --[[ Line: 1152 ]] --[[ Name: Stop ]]
        -- upvalues: v248 (copy)
        v248:Disable();
    end;
    v248.Enable = function(_) --[[ Line: 1156 ]] --[[ Name: Enable ]]
        -- upvalues: v338 (ref), l_LocalPlayer_0 (ref), v337 (copy), v264 (ref)
        if not v338 then
            if l_LocalPlayer_0.Character then
                v337(l_LocalPlayer_0.Character);
            end;
            v264 = l_LocalPlayer_0.CharacterAdded:Connect(v337);
            v338 = true;
        end;
    end;
    v248.Start = function(_) --[[ Line: 1165 ]] --[[ Name: Start ]]
        -- upvalues: v248 (copy)
        v248:Enable();
    end;
    v248.GetName = function(_) --[[ Line: 1169 ]] --[[ Name: GetName ]]
        return "ClickToMoveController";
    end;
    return v248;
end)());