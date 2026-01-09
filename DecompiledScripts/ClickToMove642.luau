local l_NewClickToMove_0 = script:FindFirstChild("NewClickToMove");
if l_NewClickToMove_0 then
    local l_status_0, l_result_0 = pcall(function() --[[ Line: 5 ]]
        return UserSettings():IsUserFeatureEnabled("UserUseNewClickToMove");
    end);
    if l_status_0 and l_result_0 then
        return require(l_NewClickToMove_0);
    end;
end;
local l_UserInputService_0 = game:GetService("UserInputService");
local l_PathfindingService_0 = game:GetService("PathfindingService");
local l_Players_0 = game:GetService("Players");
local l_RunService_0 = game:GetService("RunService");
local l_Debris_0 = game:GetService("Debris");
local _ = game:GetService("ReplicatedStorage");
local l_Parent_0 = script.Parent;
local l_ClassicCamera_0 = require(l_Parent_0:WaitForChild("RootCamera"):WaitForChild("ClassicCamera"));
local l_localPlayer_0 = l_Players_0.localPlayer;
local l_l_localPlayer_0_Mouse_0 = l_localPlayer_0:GetMouse();
local v13 = Vector2.new(0, 0);
local l_FindPartOnRayWithIgnoreList_0 = workspace.FindPartOnRayWithIgnoreList;
local _ = workspace.FindPartsInRegion3;
local l_min_0 = math.min;
local l_max_0 = math.max;
local l_floor_0 = math.floor;
local l_abs_0 = math.abs;
local l_deg_0 = math.deg;
local l_acos_0 = math.acos;
local l_sin_0 = math.sin;
local l_atan2_0 = math.atan2;
local l_new_0 = Vector3.new;
local l_new_1 = Vector2.new;
local l_new_2 = CFrame.new;
local v27 = nil;
local v28 = nil;
local v29 = nil;
local v30 = nil;
if l_UserInputService_0.TouchEnabled then
    v29 = Instance.new("BindableEvent");
    v29.Name = "OnClickToMoveFailStateChange";
    v30 = Instance.new("BindableEvent");
    v30.Name = "EnableTouchJump";
    local l_Parent_1 = script.Parent.Parent;
    v29.Parent = l_Parent_1;
    v30.Parent = l_Parent_1;
end;
local function _(v32, v33, v34) --[[ Line: 72 ]] --[[ Name: clamp ]]
    return v33 < v34 and v33 or v34 < v32 and v32 or v34;
end;
local v60 = {
    Signal = {
        Create = function() --[[ Line: 81 ]] --[[ Name: Create ]]
            local v36 = {};
            local l_BindableEvent_0 = Instance.new("BindableEvent");
            local v38 = nil;
            local v39 = nil;
            v36.fire = function(_, ...) --[[ Line: 89 ]] --[[ Name: fire ]]
                -- upvalues: v38 (ref), v39 (ref), l_BindableEvent_0 (copy)
                v38 = {
                    ...
                };
                v39 = select("#", ...);
                l_BindableEvent_0:Fire();
            end;
            v36.connect = function(_, v42) --[[ Line: 95 ]] --[[ Name: connect ]]
                -- upvalues: l_BindableEvent_0 (copy), v38 (ref), v39 (ref)
                if not v42 then
                    error("connect(nil)", 2);
                end;
                return l_BindableEvent_0.Event:connect(function() --[[ Line: 97 ]]
                    -- upvalues: v42 (copy), v38 (ref), v39 (ref)
                    v42(unpack(v38, 1, v39));
                end);
            end;
            v36.wait = function(_) --[[ Line: 102 ]] --[[ Name: wait ]]
                -- upvalues: l_BindableEvent_0 (copy), v38 (ref), v39 (ref)
                l_BindableEvent_0.Event:wait();
                assert(v38, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.");
                return unpack(v38, 1, v39);
            end;
            return v36;
        end
    }, 
    Create = function(v44) --[[ Line: 112 ]] --[[ Name: Create ]]
        return function(v45) --[[ Line: 113 ]]
            -- upvalues: v44 (copy)
            local v46 = Instance.new(v44);
            for v47, v48 in pairs(v45) do
                if type(v47) == "number" then
                    v48.Parent = v46;
                else
                    v46[v47] = v48;
                end;
            end;
            return v46;
        end;
    end, 
    ViewSizeX = function() --[[ Line: 126 ]] --[[ Name: ViewSizeX ]]
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        local v50 = l_CurrentCamera_0 and l_CurrentCamera_0.ViewportSize.X or 0;
        local v51 = l_CurrentCamera_0 and l_CurrentCamera_0.ViewportSize.Y or 0;
        if v50 == 0 then
            return 1024;
        elseif v51 < v50 then
            return v50;
        else
            return v51;
        end;
    end, 
    ViewSizeY = function() --[[ Line: 142 ]] --[[ Name: ViewSizeY ]]
        local l_CurrentCamera_1 = workspace.CurrentCamera;
        local v53 = l_CurrentCamera_1 and l_CurrentCamera_1.ViewportSize.X or 0;
        local v54 = l_CurrentCamera_1 and l_CurrentCamera_1.ViewportSize.Y or 0;
        if v54 == 0 then
            return 768;
        elseif v54 < v53 then
            return v54;
        else
            return v53;
        end;
    end, 
    AspectRatio = function() --[[ Line: 158 ]] --[[ Name: AspectRatio ]]
        local l_CurrentCamera_2 = workspace.CurrentCamera;
        local v56 = l_CurrentCamera_2 and l_CurrentCamera_2.ViewportSize.X or 0;
        local v57 = l_CurrentCamera_2 and l_CurrentCamera_2.ViewportSize.Y or 0;
        local v58 = v56 == 0 and 1024 or if v57 < v56 then v56 else v57;
        v56 = workspace.CurrentCamera;
        v57 = v56 and v56.ViewportSize.X or 0;
        local v59 = v56 and v56.ViewportSize.Y or 0;
        return v58 / (v59 == 0 and 768 or if v59 < v57 then v59 else v57);
    end
};
local function v61(v62) --[[ Line: 163 ]] --[[ Name: FindChacterAncestor ]]
    -- upvalues: v61 (copy)
    if v62 then
        local l_Humanoid_0 = v62:FindFirstChild("Humanoid");
        if l_Humanoid_0 then
            return v62, l_Humanoid_0;
        else
            return v61(v62.Parent);
        end;
    else
        return;
    end;
end;
v60.FindChacterAncestor = v61;
v60.GetUnitRay = function(v64, v65, _, _, v68) --[[ Line: 176 ]] --[[ Name: GetUnitRay ]]
    return v68:ScreenPointToRay(v64, v65);
end;
local function v69(v70, v71, v72) --[[ Line: 181 ]] --[[ Name: Raycast ]]
    -- upvalues: l_FindPartOnRayWithIgnoreList_0 (copy), v69 (copy)
    local v73 = v72 or {};
    local v74, v75 = l_FindPartOnRayWithIgnoreList_0(workspace, v70, v73);
    if v74 then
        if v71 and v74.CanCollide == false then
            table.insert(v73, v74);
            return v69(v70, v71, v73);
        else
            return v74, v75;
        end;
    else
        return nil, nil;
    end;
end;
v60.Raycast = v69;
v60.Round = function(v76, v77) --[[ Line: 196 ]]
    -- upvalues: l_floor_0 (copy)
    v77 = v77 or 1;
    return l_floor_0((v76 + v77 / 2) / v77) * v77;
end;
v60.AveragePoints = function(v78) --[[ Line: 201 ]] --[[ Name: AveragePoints ]]
    -- upvalues: v13 (copy)
    local l_v13_0 = v13;
    if #v78 > 0 then
        for v80 = 1, #v78 do
            l_v13_0 = l_v13_0 + v78[v80];
        end;
        l_v13_0 = l_v13_0 / #v78;
    end;
    return l_v13_0;
end;
v60.FuzzyEquals = function(v81, v82) --[[ Line: 213 ]] --[[ Name: FuzzyEquals ]]
    local v83 = false;
    if v82 < v81 + 0.1 then
        v83 = v81 - 0.1 < v82;
    end;
    return v83;
end;
local v84 = 0;
do
    local l_v84_0 = v84;
    l_UserInputService_0.InputBegan:connect(function(v86, v87) --[[ Line: 219 ]]
        -- upvalues: l_v84_0 (ref)
        if not v87 and (v86.UserInputType == Enum.UserInputType.Touch or v86.UserInputType == Enum.UserInputType.MouseButton1 or v86.UserInputType == Enum.UserInputType.MouseButton2) then
            l_v84_0 = tick();
        end;
    end);
    v60.GetLastInput = function() --[[ Line: 228 ]]
        -- upvalues: l_v84_0 (ref)
        return l_v84_0;
    end;
end;
local v88 = {};
local function _(v89) --[[ Line: 234 ]] --[[ Name: findPlayerHumanoid ]]
    -- upvalues: v88 (copy)
    local v90 = v89 and v89.Character;
    if v90 then
        local v91 = v88[v89];
        if v91 and v91.Parent == v90 then
            return v91;
        else
            v88[v89] = nil;
            local l_Humanoid_1 = v90:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_1 then
                v88[v89] = l_Humanoid_1;
            end;
            return l_Humanoid_1;
        end;
    else
        return;
    end;
end;
local v94 = nil;
local l_components_0 = CFrame.new().components;
v61 = CFrame.new().inverse;
local l_acos_1 = math.acos;
local l_l_components_0_0 = l_components_0 --[[ copy: 34 -> 69 ]];
local l_v61_0 = v61 --[[ copy: 35 -> 70 ]];
v94 = function(v99, v100) --[[ Line: 256 ]]
    -- upvalues: l_l_components_0_0 (copy), l_v61_0 (copy), l_acos_1 (copy)
    local _, _, _, v104, _, _, _, v108, _, _, _, v112 = l_l_components_0_0(l_v61_0(v99) * v100);
    local v113 = (v104 + v108 + v112 - 1) / 2;
    if v113 >= 0.999 then
        return 0;
    elseif v113 <= -0.999 then
        return 3.141592653589793;
    else
        return (l_acos_1(v113));
    end;
end;
l_components_0 = v60.Signal;
v61 = v60.Create;
v69 = (function() --[[ Line: 280 ]] --[[ Name: CreateController ]]
    -- upvalues: l_localPlayer_0 (copy), v88 (copy), l_new_0 (copy)
    local v114 = {
        TorsoLookPoint = nil
    };
    v114.SetTorsoLookPoint = function(v115, v116) --[[ Line: 285 ]] --[[ Name: SetTorsoLookPoint ]]
        -- upvalues: l_localPlayer_0 (ref), v88 (ref), v114 (copy)
        local l_l_localPlayer_0_0 = l_localPlayer_0;
        local v118 = l_l_localPlayer_0_0 and l_l_localPlayer_0_0.Character;
        local v119;
        if v118 then
            local v120 = v88[l_l_localPlayer_0_0];
            if v120 and v120.Parent == v118 then
                v119 = v120;
            else
                v88[l_l_localPlayer_0_0] = nil;
                local l_Humanoid_2 = v118:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_2 then
                    v88[l_l_localPlayer_0_0] = l_Humanoid_2;
                end;
                v119 = l_Humanoid_2;
            end;
        else
            v119 = nil;
        end;
        if v119 then
            v119.AutoRotate = false;
        end;
        v114.TorsoLookPoint = v116;
        v115:UpdateTorso();
        delay(2, function() --[[ Line: 293 ]]
            -- upvalues: v114 (ref), v116 (copy), v119 (copy)
            if v114.TorsoLookPoint == v116 then
                v114.TorsoLookPoint = nil;
                if v119 then
                    v119.AutoRotate = true;
                end;
            end;
        end);
    end;
    v114.UpdateTorso = function(_, v123) --[[ Line: 304 ]] --[[ Name: UpdateTorso ]]
        -- upvalues: v114 (copy), l_localPlayer_0 (ref), v88 (ref), l_new_0 (ref)
        if v114.TorsoLookPoint then
            v123 = v114.TorsoLookPoint;
            local l_l_localPlayer_0_1 = l_localPlayer_0;
            local v125 = l_l_localPlayer_0_1 and l_l_localPlayer_0_1.Character;
            local v126;
            if v125 then
                local v127 = v88[l_l_localPlayer_0_1];
                if v127 and v127.Parent == v125 then
                    v126 = v127;
                else
                    v88[l_l_localPlayer_0_1] = nil;
                    local l_Humanoid_3 = v125:FindFirstChildOfClass("Humanoid");
                    if l_Humanoid_3 then
                        v88[l_l_localPlayer_0_1] = l_Humanoid_3;
                    end;
                    v126 = l_Humanoid_3;
                end;
            else
                v126 = nil;
            end;
            l_l_localPlayer_0_1 = v126 and v126.Torso;
            if l_l_localPlayer_0_1 then
                v125 = (v123 - l_l_localPlayer_0_1.CFrame.p).unit;
                local l_unit_0 = l_new_0(v125.X, 0, v125.Z).unit;
                l_l_localPlayer_0_1.CFrame = CFrame.new(l_l_localPlayer_0_1.CFrame.p, l_l_localPlayer_0_1.CFrame.p + l_unit_0);
            end;
            return;
        else
            return;
        end;
    end;
    return v114;
end)();
local function _() --[[ Line: 328 ]] --[[ Name: GetCharacter ]]
    -- upvalues: l_localPlayer_0 (copy)
    return l_localPlayer_0 and l_localPlayer_0.Character;
end;
local function _() --[[ Line: 332 ]] --[[ Name: GetTorso ]]
    -- upvalues: l_localPlayer_0 (copy), v88 (copy)
    local l_l_localPlayer_0_2 = l_localPlayer_0;
    local v132 = l_l_localPlayer_0_2 and l_l_localPlayer_0_2.Character;
    local v133;
    if v132 then
        local v134 = v88[l_l_localPlayer_0_2];
        if v134 and v134.Parent == v132 then
            v133 = v134;
        else
            v88[l_l_localPlayer_0_2] = nil;
            local l_Humanoid_4 = v132:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_4 then
                v88[l_l_localPlayer_0_2] = l_Humanoid_4;
            end;
            v133 = l_Humanoid_4;
        end;
    else
        v133 = nil;
    end;
    return v133 and v133.Torso;
end;
v84 = function(v137) --[[ Line: 337 ]] --[[ Name: IsPartAHumanoid ]]
    return v137 and v137.Parent and v137.Parent:FindFirstChild("Humanoid") ~= nil;
end;
local function v154() --[[ Line: 341 ]] --[[ Name: doAutoJump ]]
    -- upvalues: l_localPlayer_0 (copy), v88 (copy), l_new_0 (copy), l_FindPartOnRayWithIgnoreList_0 (copy)
    local v138 = l_localPlayer_0 and l_localPlayer_0.Character;
    if v138 == nil then
        return;
    else
        local l_l_localPlayer_0_3 = l_localPlayer_0;
        local v140 = l_l_localPlayer_0_3 and l_l_localPlayer_0_3.Character;
        local v141;
        if v140 then
            local v142 = v88[l_l_localPlayer_0_3];
            if v142 and v142.Parent == v140 then
                v141 = v142;
            else
                v88[l_l_localPlayer_0_3] = nil;
                local l_Humanoid_5 = v140:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_5 then
                    v88[l_l_localPlayer_0_3] = l_Humanoid_5;
                end;
                v141 = l_Humanoid_5;
            end;
        else
            v141 = nil;
        end;
        if v141 == nil then
            return;
        else
            local l_l_localPlayer_0_4 = l_localPlayer_0;
            local v145 = l_l_localPlayer_0_4 and l_l_localPlayer_0_4.Character;
            if v145 then
                local v146 = v88[l_l_localPlayer_0_4];
                if v146 and v146.Parent == v145 then
                    v140 = v146;
                else
                    v88[l_l_localPlayer_0_4] = nil;
                    local l_Humanoid_6 = v145:FindFirstChildOfClass("Humanoid");
                    if l_Humanoid_6 then
                        v88[l_l_localPlayer_0_4] = l_Humanoid_6;
                    end;
                    v140 = l_Humanoid_6;
                end;
            else
                v140 = nil;
            end;
            l_l_localPlayer_0_3 = v140 and v140.Torso;
            if l_l_localPlayer_0_3 == nil then
                return;
            else
                v140 = l_l_localPlayer_0_3.CFrame;
                l_l_localPlayer_0_4 = v140.lookVector;
                v145 = v140.p;
                local v148 = Ray.new(v145 + l_new_0(0, -l_l_localPlayer_0_3.Size.Y / 2, 0), l_l_localPlayer_0_4 * 1.5);
                local v149 = Ray.new(v145 + l_new_0(0, 7 - l_l_localPlayer_0_3.Size.Y, 0), l_l_localPlayer_0_4 * 1.5);
                local v150, _ = l_FindPartOnRayWithIgnoreList_0(workspace, v148, {
                    v138
                }, false);
                local v152, _ = l_FindPartOnRayWithIgnoreList_0(workspace, v149, {
                    v138
                }, false);
                if v150 and v152 == nil and v150.CanCollide == true and not (v150 and v150.Parent and v150.Parent:FindFirstChild("Humanoid") ~= nil) then
                    v141.Jump = true;
                end;
                return;
            end;
        end;
    end;
end;
local v155 = {
    [Enum.HumanoidStateType.FallingDown] = false, 
    [Enum.HumanoidStateType.Flying] = false, 
    [Enum.HumanoidStateType.Freefall] = false, 
    [Enum.HumanoidStateType.GettingUp] = false, 
    [Enum.HumanoidStateType.Ragdoll] = false, 
    [Enum.HumanoidStateType.Running] = false, 
    [Enum.HumanoidStateType.Seated] = false, 
    [Enum.HumanoidStateType.Swimming] = false, 
    [Enum.HumanoidStateType.Climbing] = false
};
local function _() --[[ Line: 394 ]] --[[ Name: enableAutoJump ]]
    -- upvalues: l_localPlayer_0 (copy), v88 (copy), v155 (copy)
    local l_l_localPlayer_0_5 = l_localPlayer_0;
    local v157 = l_l_localPlayer_0_5 and l_l_localPlayer_0_5.Character;
    local v158;
    if v157 then
        local v159 = v88[l_l_localPlayer_0_5];
        if v159 and v159.Parent == v157 then
            v158 = v159;
        else
            v88[l_l_localPlayer_0_5] = nil;
            local l_Humanoid_7 = v157:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_7 then
                v88[l_l_localPlayer_0_5] = l_Humanoid_7;
            end;
            v158 = l_Humanoid_7;
        end;
    else
        v158 = nil;
    end;
    l_l_localPlayer_0_5 = v158 and v158:GetState();
    if l_l_localPlayer_0_5 then
        return v155[l_l_localPlayer_0_5] == nil;
    else
        return false;
    end;
end;
local function _() --[[ Line: 403 ]] --[[ Name: getAutoJump ]]
    return true;
end;
local function _(v163) --[[ Line: 407 ]] --[[ Name: vec3IsZero ]]
    return v163.magnitude < 0.05;
end;
local function _() --[[ Line: 413 ]] --[[ Name: calcDesiredWalkVelocity ]]
    return (Vector3.new(1, 1, 1, 0));
end;
local _ = function(_) --[[ Line: 418 ]] --[[ Name: preStepSimulatorSide ]]
    -- upvalues: l_localPlayer_0 (copy), v88 (copy), v155 (copy), v154 (copy)
    if true then
        local l_l_localPlayer_0_6 = l_localPlayer_0;
        local v168 = l_l_localPlayer_0_6 and l_l_localPlayer_0_6.Character;
        local v169;
        if v168 then
            local v170 = v88[l_l_localPlayer_0_6];
            if v170 and v170.Parent == v168 then
                v169 = v170;
            else
                v88[l_l_localPlayer_0_6] = nil;
                local l_Humanoid_8 = v168:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_8 then
                    v88[l_l_localPlayer_0_6] = l_Humanoid_8;
                end;
                v169 = l_Humanoid_8;
            end;
        else
            v169 = nil;
        end;
        l_l_localPlayer_0_6 = v169 and v169:GetState();
        if (if l_l_localPlayer_0_6 then v155[l_l_localPlayer_0_6] == nil else false) and not (Vector3.new(1, 1, 1, 0).magnitude < 0.05) then
            v154();
        end;
    end;
end;
local function v185() --[[ Line: 427 ]] --[[ Name: AutoJumper ]]
    -- upvalues: l_localPlayer_0 (copy), v88 (copy), v155 (copy), v154 (copy)
    local v173 = {};
    local v174 = false;
    local v175 = nil;
    v173.Run = function(_) --[[ Line: 432 ]] --[[ Name: Run ]]
        -- upvalues: v174 (ref), v175 (ref), v173 (copy)
        v174 = true;
        local v177 = nil;
        v177 = coroutine.create(function() --[[ Line: 435 ]]
            -- upvalues: v174 (ref), v177 (ref), v175 (ref), v173 (ref)
            while v174 and v177 == v175 do
                v173:Step();
                wait();
            end;
        end);
        v175 = v177;
        coroutine.resume(v177);
    end;
    v173.Stop = function(_) --[[ Line: 445 ]] --[[ Name: Stop ]]
        -- upvalues: v174 (ref)
        v174 = false;
    end;
    v173.Step = function(_) --[[ Line: 449 ]] --[[ Name: Step ]]
        -- upvalues: l_localPlayer_0 (ref), v88 (ref), v155 (ref), v154 (ref)
        if true then
            local l_l_localPlayer_0_7 = l_localPlayer_0;
            local v181 = l_l_localPlayer_0_7 and l_l_localPlayer_0_7.Character;
            local v182;
            if v181 then
                local v183 = v88[l_l_localPlayer_0_7];
                if v183 and v183.Parent == v181 then
                    v182 = v183;
                else
                    v88[l_l_localPlayer_0_7] = nil;
                    local l_Humanoid_9 = v181:FindFirstChildOfClass("Humanoid");
                    if l_Humanoid_9 then
                        v88[l_l_localPlayer_0_7] = l_Humanoid_9;
                    end;
                    v182 = l_Humanoid_9;
                end;
            else
                v182 = nil;
            end;
            l_l_localPlayer_0_7 = v182 and v182:GetState();
            if (if l_l_localPlayer_0_7 then v155[l_l_localPlayer_0_7] == nil else false) and not (Vector3.new(1, 1, 1, 0).magnitude < 0.05) then
                v154();
            end;
        end;
    end;
    return v173;
end;
local function v187(v186) --[[ Line: 460 ]] --[[ Name: CreateDestinationIndicator ]]
    -- upvalues: v61 (copy)
    return (v61("Part")({
        Name = "PathGlobe", 
        TopSurface = "Smooth", 
        BottomSurface = "Smooth", 
        Shape = "Ball", 
        CanCollide = false, 
        Size = Vector3.new(2, 2, 2, 0), 
        BrickColor = BrickColor.new("Institutional white"), 
        Transparency = 0, 
        Anchored = true, 
        CFrame = CFrame.new(v186)
    }));
end;
local function v315(v188, v189) --[[ Line: 477 ]] --[[ Name: Pather ]]
    -- upvalues: l_components_0 (copy), l_localPlayer_0 (copy), v88 (copy), v69 (copy), l_new_0 (copy), v60 (copy), l_floor_0 (copy), l_abs_0 (copy), l_PathfindingService_0 (copy), v27 (ref), l_acos_0 (copy), l_deg_0 (copy)
    local v190 = {
        Cancelled = false, 
        Started = false, 
        Finished = l_components_0.Create(), 
        PathFailed = l_components_0.Create(), 
        PathStarted = l_components_0.Create(), 
        PathComputed = false
    };
    v190.YieldUntilPointReached = function(_, _, v193, v194) --[[ Line: 489 ]] --[[ Name: YieldUntilPointReached ]]
        -- upvalues: l_localPlayer_0 (ref), v88 (ref), v190 (copy), v69 (ref)
        v194 = v194 or 10000000;
        local l_l_localPlayer_0_8 = l_localPlayer_0;
        local v196 = l_l_localPlayer_0_8 and l_l_localPlayer_0_8.Character;
        local v197;
        if v196 then
            local v198 = v88[l_l_localPlayer_0_8];
            if v198 and v198.Parent == v196 then
                v197 = v198;
            else
                v88[l_l_localPlayer_0_8] = nil;
                local l_Humanoid_10 = v196:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_10 then
                    v88[l_l_localPlayer_0_8] = l_Humanoid_10;
                end;
                v197 = l_Humanoid_10;
            end;
        else
            v197 = nil;
        end;
        l_l_localPlayer_0_8 = v197 and v197.Torso;
        v196 = tick();
        local l_v196_0 = v196;
        while true do
            if l_l_localPlayer_0_8 and tick() - v196 < v194 and v190.Cancelled == false then
                local v201 = v193 - l_l_localPlayer_0_8.CFrame.p;
                local l_magnitude_0 = (v201 * Vector3.new(1, 0, 1, 0)).magnitude;
                if l_magnitude_0 < 6 and v201.Y >= 2.2 then
                    v197.Jump = true;
                end;
                if l_magnitude_0 < 2 then
                    return true;
                else
                    if tick() - l_v196_0 > 1.5 then
                        v197:MoveTo(v193);
                        l_v196_0 = tick();
                    end;
                    v69:UpdateTorso(v193);
                    wait();
                end;
            else
                return false;
            end;
        end;
    end;
    v190.Cancel = function(_) --[[ Line: 520 ]] --[[ Name: Cancel ]]
        -- upvalues: v190 (copy), l_localPlayer_0 (ref), v88 (ref)
        v190.Cancelled = true;
        local l_l_localPlayer_0_9 = l_localPlayer_0;
        local v205 = l_l_localPlayer_0_9 and l_l_localPlayer_0_9.Character;
        local v206;
        if v205 then
            local v207 = v88[l_l_localPlayer_0_9];
            if v207 and v207.Parent == v205 then
                v206 = v207;
            else
                v88[l_l_localPlayer_0_9] = nil;
                local l_Humanoid_11 = v205:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_11 then
                    v88[l_l_localPlayer_0_9] = l_Humanoid_11;
                end;
                v206 = l_Humanoid_11;
            end;
        else
            v206 = nil;
        end;
        l_l_localPlayer_0_9 = v206 and v206.Torso;
        if v206 and l_l_localPlayer_0_9 then
            v206:MoveTo(l_l_localPlayer_0_9.CFrame.p);
        end;
    end;
    v190.CheckOcclusion = function(_, v210, v211, v212, v213) --[[ Line: 529 ]] --[[ Name: CheckOcclusion ]]
        -- upvalues: l_localPlayer_0 (ref), v88 (ref), l_new_0 (ref), v60 (ref), l_floor_0 (ref)
        local l_l_localPlayer_0_10 = l_localPlayer_0;
        local v215 = l_l_localPlayer_0_10 and l_l_localPlayer_0_10.Character;
        local v216;
        if v215 then
            local v217 = v88[l_l_localPlayer_0_10];
            if v217 and v217.Parent == v215 then
                v216 = v217;
            else
                v88[l_l_localPlayer_0_10] = nil;
                local l_Humanoid_12 = v215:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_12 then
                    v88[l_l_localPlayer_0_10] = l_Humanoid_12;
                end;
                v216 = l_Humanoid_12;
            end;
        else
            v216 = nil;
        end;
        l_l_localPlayer_0_10 = v216 and v216.Torso;
        if v213 == nil then
            v213 = l_l_localPlayer_0_10 and l_new_0(l_l_localPlayer_0_10.Size.X / 2, 0, l_l_localPlayer_0_10.Size.Z / 2) or Vector3.new(1, 0, 1, 0);
        end;
        v215 = v211 - v210;
        local l_unit_1 = v215.unit;
        local v220 = Vector3.new(0, 1, 0, 0):Cross(l_unit_1) * v213;
        local v221, _ = v60.Raycast(Ray.new(v210 + v220, v215 + v220), true, {
            v212
        });
        local v223, _ = v60.Raycast(Ray.new(v210, v215), true, {
            v212
        });
        local v225, _ = v60.Raycast(Ray.new(v210 - v220, v215 - v220), true, {
            v212
        });
        if v221 or v223 or v225 then
            return false;
        else
            local _ = (v211 + v210) / 2;
            for v228 = 1, l_floor_0(v215.magnitude / 2) do
                local v229, _ = v60.Raycast(Ray.new(v210 + l_unit_1 * v228 * 2, (Vector3.new(0, -7, 0, 0))), true, {
                    v212
                });
                if not v229 then
                    return false;
                end;
            end;
            return true;
        end;
    end;
    v190.SmoothPoints = function(_, v232) --[[ Line: 562 ]] --[[ Name: SmoothPoints ]]
        -- upvalues: l_localPlayer_0 (ref), v88 (ref), l_new_0 (ref), v60 (ref), v190 (copy), v188 (copy)
        local v233 = {};
        local l_l_localPlayer_0_11 = l_localPlayer_0;
        local v235 = l_l_localPlayer_0_11 and l_l_localPlayer_0_11.Character;
        local v236;
        if v235 then
            local v237 = v88[l_l_localPlayer_0_11];
            if v237 and v237.Parent == v235 then
                v236 = v237;
            else
                v88[l_l_localPlayer_0_11] = nil;
                local l_Humanoid_13 = v235:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_13 then
                    v88[l_l_localPlayer_0_11] = l_Humanoid_13;
                end;
                v236 = l_Humanoid_13;
            end;
        else
            v236 = nil;
        end;
        l_l_localPlayer_0_11 = v236 and v236.Torso;
        for v239 = 1, #v232 do
            table.insert(v233, v232[v239]);
        end;
        for v240 = #v233 - 1, 1, -1 do
            local l_v240_0 = v240;
            if l_v240_0 + 1 <= #v233 then
                local v242 = v233[l_v240_0 + 1];
                local v243 = v233[l_v240_0];
                local v244 = v233[l_v240_0 - 1];
                if v244 == nil then
                    v244 = l_l_localPlayer_0_11 and l_new_0(l_l_localPlayer_0_11.CFrame.p.X, v243.Y, l_l_localPlayer_0_11.CFrame.p.Z);
                end;
                if v244 and v60.FuzzyEquals(v243.Y, v244.Y) and v60.FuzzyEquals(v243.Y, v242.Y) and v190:CheckOcclusion(v244, v242, v188) then
                    table.remove(v233, l_v240_0);
                    l_v240_0 = l_v240_0 + 1;
                end;
            end;
        end;
        return v233;
    end;
    v190.CheckNeighboringCells = function(_, v246) --[[ Line: 596 ]] --[[ Name: CheckNeighboringCells ]]
        -- upvalues: l_localPlayer_0 (ref), v88 (ref), v60 (ref), l_new_0 (ref), v190 (copy)
        local v247 = {};
        local l_l_localPlayer_0_12 = l_localPlayer_0;
        local v249 = l_l_localPlayer_0_12 and l_l_localPlayer_0_12.Character;
        local v250;
        if v249 then
            local v251 = v88[l_l_localPlayer_0_12];
            if v251 and v251.Parent == v249 then
                v250 = v251;
            else
                v88[l_l_localPlayer_0_12] = nil;
                local l_Humanoid_14 = v249:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_14 then
                    v88[l_l_localPlayer_0_12] = l_Humanoid_14;
                end;
                v250 = l_Humanoid_14;
            end;
        else
            v250 = nil;
        end;
        l_l_localPlayer_0_12 = v246 and v250 and v250.Torso;
        if l_l_localPlayer_0_12 then
            local l_p_0 = l_l_localPlayer_0_12.CFrame.p;
            local v254 = l_new_0(v60.Round(l_p_0.X - 2, 4) + 2, v60.Round(l_p_0.Y - 2, 4) + 2, v60.Round(l_p_0.Z - 2, 4) + 2);
            local v255 = {};
            for v256 = -4, 4, 8 do
                table.insert(v255, v254 + l_new_0(v256, 0, -4));
                table.insert(v255, v254 + l_new_0(v256, 0, 4));
            end;
            for _, v258 in pairs(v255) do
                if v190:CheckOcclusion(v254, v258, v246, (Vector3.new(0, 0, 0, 0))) then
                    table.insert(v247, v258);
                end;
            end;
        end;
        return v247;
    end;
    v190.ComputeDirectPath = function(_) --[[ Line: 621 ]] --[[ Name: ComputeDirectPath ]]
        -- upvalues: l_localPlayer_0 (ref), v88 (ref), v189 (copy), v190 (copy), v188 (copy)
        local l_l_localPlayer_0_13 = l_localPlayer_0;
        local v261 = l_l_localPlayer_0_13 and l_l_localPlayer_0_13.Character;
        local v262;
        if v261 then
            local v263 = v88[l_l_localPlayer_0_13];
            if v263 and v263.Parent == v261 then
                v262 = v263;
            else
                v88[l_l_localPlayer_0_13] = nil;
                local l_Humanoid_15 = v261:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_15 then
                    v88[l_l_localPlayer_0_13] = l_Humanoid_15;
                end;
                v262 = l_Humanoid_15;
            end;
        else
            v262 = nil;
        end;
        l_l_localPlayer_0_13 = v262 and v262.Torso;
        if l_l_localPlayer_0_13 then
            v261 = l_l_localPlayer_0_13.CFrame.p;
            local l_v189_0 = v189;
            do
                local l_l_v189_0_0 = l_v189_0;
                if (l_l_v189_0_0 - v261).magnitude < 150 then
                    l_l_v189_0_0 = l_l_v189_0_0 - (l_l_v189_0_0 - v261).unit * 2;
                    if v190:CheckOcclusion(v261, l_l_v189_0_0, v188, (Vector3.new(0, 0, 0, 0))) then
                        return {
                            Status = Enum.PathStatus.Success, 
                            GetPointCoordinates = function(_) --[[ Line: 633 ]] --[[ Name: GetPointCoordinates ]]
                                -- upvalues: l_l_v189_0_0 (ref)
                                return {
                                    l_l_v189_0_0
                                };
                            end
                        };
                    end;
                end;
            end;
        end;
    end;
    local function _(v268, v269, v270) --[[ Line: 642 ]] --[[ Name: AllAxisInThreshhold ]]
        -- upvalues: l_abs_0 (ref)
        local v271 = false;
        if l_abs_0(v268.X - v269.X) <= v270 then
            v271 = false;
            if l_abs_0(v268.Y - v269.Y) <= v270 then
                v271 = l_abs_0(v268.Z - v269.Z) <= v270;
            end;
        end;
        return v271;
    end;
    v190.ComputePath = function(_) --[[ Line: 648 ]] --[[ Name: ComputePath ]]
        -- upvalues: l_localPlayer_0 (ref), v88 (ref), v190 (copy), l_PathfindingService_0 (ref), v189 (copy), l_abs_0 (ref), v188 (copy)
        local v274 = false;
        local l_l_localPlayer_0_14 = l_localPlayer_0;
        local v276 = l_l_localPlayer_0_14 and l_l_localPlayer_0_14.Character;
        local v277;
        if v276 then
            local v278 = v88[l_l_localPlayer_0_14];
            if v278 and v278.Parent == v276 then
                v277 = v278;
            else
                v88[l_l_localPlayer_0_14] = nil;
                local l_Humanoid_16 = v276:FindFirstChildOfClass("Humanoid");
                if l_Humanoid_16 then
                    v88[l_l_localPlayer_0_14] = l_Humanoid_16;
                end;
                v277 = l_Humanoid_16;
            end;
        else
            v277 = nil;
        end;
        l_l_localPlayer_0_14 = v277 and v277.Torso;
        if l_l_localPlayer_0_14 then
            if v190.PathComputed then
                return;
            else
                v190.PathComputed = true;
                if not pcall(function() --[[ Line: 657 ]]
                    -- upvalues: v190 (ref), l_PathfindingService_0 (ref), l_l_localPlayer_0_14 (copy), v189 (ref), v274 (ref)
                    v190.pathResult = l_PathfindingService_0:ComputeSmoothPathAsync(l_l_localPlayer_0_14.CFrame.p - Vector3.new(0, 3, 0, 0), v189, 400);
                    v274 = true;
                end) then
                    v190.pathResult = l_PathfindingService_0:ComputeRawPathAsync(l_l_localPlayer_0_14.CFrame.p - Vector3.new(0, 3, 0, 0), v189, 400);
                    v274 = false;
                end;
                v190.pointList = v190.pathResult and v190.pathResult:GetPointCoordinates();
                local v280 = false;
                if v190.pathResult.Status == Enum.PathStatus.FailFinishNotEmpty then
                    local v281 = v189 - workspace.CurrentCamera.CoordinateFrame.p;
                    if v281.magnitude > 2 then
                        local v282 = v189 - v281.unit * 2.1;
                        local l_v282_0 = v282 --[[ copy: 7 -> 13 ]];
                        if not pcall(function() --[[ Line: 674 ]]
                            -- upvalues: v190 (ref), l_PathfindingService_0 (ref), l_l_localPlayer_0_14 (copy), l_v282_0 (copy), v274 (ref)
                            v190.pathResult = l_PathfindingService_0:ComputeSmoothPathAsync(l_l_localPlayer_0_14.CFrame.p, l_v282_0, 400);
                            v274 = true;
                        end) then
                            v190.pathResult = l_PathfindingService_0:ComputeRawPathAsync(l_l_localPlayer_0_14.CFrame.p, v282, 400);
                            v274 = false;
                        end;
                        v190.pointList = v190.pathResult and v190.pathResult:GetPointCoordinates();
                        v280 = true;
                    end;
                end;
                if v190.pathResult.Status == Enum.PathStatus.ClosestNoPath and #v190.pointList >= 1 and v280 == false then
                    local v284 = v190.pointList[#v190.pointList];
                    local l_v189_1 = v189;
                    local v286 = false;
                    if l_abs_0(l_v189_1.X - v284.X) <= 4 then
                        v286 = false;
                        if l_abs_0(l_v189_1.Y - v284.Y) <= 4 then
                            v286 = l_abs_0(l_v189_1.Z - v284.Z) <= 4;
                        end;
                    end;
                    if v286 and (l_l_localPlayer_0_14.CFrame.p - v189).magnitude > (v284 - v189).magnitude then
                        v190.pathResult = {
                            Status = Enum.PathStatus.Success, 
                            GetPointCoordinates = function(_) --[[ Line: 691 ]] --[[ Name: GetPointCoordinates ]]
                                -- upvalues: v190 (ref)
                                return {
                                    v190.pointList
                                };
                            end
                        };
                        v280 = true;
                    end;
                end;
                if (v190.pathResult.Status == Enum.PathStatus.FailStartNotEmpty or v190.pathResult.Status == Enum.PathStatus.ClosestNoPath) and v280 == false then
                    local v288 = v190:CheckNeighboringCells(v188);
                    for _, v290 in pairs(v288) do
                        local v291 = nil;
                        if not pcall(function() --[[ Line: 702 ]]
                            -- upvalues: v291 (ref), l_PathfindingService_0 (ref), v290 (copy), v189 (ref), v274 (ref)
                            v291 = l_PathfindingService_0:ComputeSmoothPathAsync(v290, v189, 400);
                            v274 = true;
                        end) then
                            v291 = l_PathfindingService_0:ComputeRawPathAsync(v290, v189, 400);
                            v274 = false;
                        end;
                        if v291 and v291.Status == Enum.PathStatus.Success then
                            v190.pathResult = v291;
                            if v190.pathResult then
                                v190.pointList = v190.pathResult:GetPointCoordinates();
                                table.insert(v190.pointList, 1, v290);
                            end;
                            --[[ close >= 12 ]]
                            break;
                        else
                            --[[ close >= 12 ]]
                        end;
                    end;
                end;
            end;
        end;
        return v274;
    end;
    v190.IsValidPath = function(_) --[[ Line: 733 ]] --[[ Name: IsValidPath ]]
        -- upvalues: v190 (copy)
        v190:ComputePath();
        return v190.pathResult.Status == Enum.PathStatus.Success;
    end;
    v190.GetPathStatus = function(_) --[[ Line: 739 ]] --[[ Name: GetPathStatus ]]
        -- upvalues: v190 (copy)
        v190:ComputePath();
        return v190.pathResult.Status;
    end;
    v190.Start = function(_) --[[ Line: 744 ]] --[[ Name: Start ]]
        -- upvalues: v27 (ref), l_localPlayer_0 (ref), v88 (ref), v190 (copy), l_abs_0 (ref), l_acos_0 (ref), l_deg_0 (ref), v60 (ref), v188 (copy)
        if v27 then
            return;
        else
            spawn(function() --[[ Line: 748 ]]
                -- upvalues: l_localPlayer_0 (ref), v88 (ref), v190 (ref), l_abs_0 (ref), l_acos_0 (ref), l_deg_0 (ref), v60 (ref), v188 (ref)
                local l_l_localPlayer_0_15 = l_localPlayer_0;
                local v296 = l_l_localPlayer_0_15 and l_l_localPlayer_0_15.Character;
                local v297;
                if v296 then
                    local v298 = v88[l_l_localPlayer_0_15];
                    if v298 and v298.Parent == v296 then
                        v297 = v298;
                    else
                        v88[l_l_localPlayer_0_15] = nil;
                        local l_Humanoid_17 = v296:FindFirstChildOfClass("Humanoid");
                        if l_Humanoid_17 then
                            v88[l_l_localPlayer_0_15] = l_Humanoid_17;
                        end;
                        v297 = l_Humanoid_17;
                    end;
                else
                    v297 = nil;
                end;
                l_l_localPlayer_0_15 = v297 and v297.Torso;
                if l_l_localPlayer_0_15 then
                    if v190.Started then
                        return;
                    else
                        v190.Started = true;
                        v296 = v190:ComputePath();
                        if v190:IsValidPath() then
                            v190.PathStarted:fire();
                            local v300 = v296 and v190.pointList or v190:SmoothPoints(v190.pointList);
                            for v301, v302 in pairs(v300) do
                                if v297 then
                                    if v190.Cancelled then
                                        return;
                                    else
                                        local _ = nil;
                                        v297:MoveTo(v302);
                                        local l_magnitude_1 = ((l_l_localPlayer_0_15.CFrame.p - v302) * Vector3.new(1, 0, 1, 0)).magnitude;
                                        local v305 = 10;
                                        if l_abs_0(v297.WalkSpeed) > 0 then
                                            v305 = l_magnitude_1 / l_abs_0(v297.WalkSpeed);
                                        end;
                                        local v306 = true;
                                        if v301 == 1 and CameraModule then
                                            local v307 = CameraModule:LookAtPreserveHeight(v300[#v300]);
                                            local _, _ = CameraModule:TweenCameraLook(v307);
                                        end;
                                        if (v297.Torso.CFrame.p - v302).magnitude > 9 then
                                            spawn(function() --[[ Line: 795 ]]
                                                -- upvalues: v306 (ref), v190 (ref), v302 (copy), l_acos_0 (ref), l_deg_0 (ref), v60 (ref)
                                                while v306 and v190.Cancelled == false do
                                                    if CameraModule then
                                                        local v310 = l_deg_0((l_acos_0(((CameraModule:GetCameraLook() * Vector3.new(1, 0, 1, 0)).unit:Dot(((v302 - CameraModule.cframe.p) * Vector3.new(1, 0, 1, 0)).unit)))));
                                                        if tick() - v60.GetLastInput() > 2 and workspace.CurrentCamera.FieldOfView / 2 < v310 then
                                                            local v311 = CameraModule:LookAtPreserveHeight(v302);
                                                            local _, _ = CameraModule:TweenCameraLook(v311);
                                                        end;
                                                    end;
                                                    wait(0.1);
                                                end;
                                            end);
                                        end;
                                        local v314 = v190:YieldUntilPointReached(v188, v302, v305 * 3 + 1);
                                        v306 = false;
                                        if not v314 then
                                            v190.PathFailed:fire();
                                            return;
                                        else
                                            --[[ close >= 12 ]]
                                        end;
                                    end;
                                end;
                            end;
                            v190.Finished:fire();
                            return;
                        end;
                    end;
                end;
                v190.PathFailed:fire();
            end);
            return;
        end;
    end;
    return v190;
end;
local function _(v316) --[[ Line: 843 ]] --[[ Name: FlashRed ]]
    local l_BrickColor_0 = v316.BrickColor;
    local v318 = BrickColor.new("Really red");
    local v319 = tick();
    spawn(function() --[[ Line: 848 ]]
        -- upvalues: v316 (copy), v319 (copy), l_BrickColor_0 (copy), v318 (copy)
        while v316 and tick() - v319 < 4 do
            v316.BrickColor = l_BrickColor_0;
            wait(0.13);
            if v316 then
                v316.BrickColor = v318;
            end;
            wait(0.13);
        end;
    end);
end;
local function _(v321) --[[ Line: 862 ]] --[[ Name: IsInBottomLeft ]]
    -- upvalues: v60 (copy)
    local v322 = math.min(v60.ViewSizeY() * 0.33, 250);
    local v323 = false;
    if v321.X <= v322 then
        v323 = v321.Y > v60.ViewSizeY() - v322;
    end;
    return v323;
end;
local function _(v325) --[[ Line: 868 ]] --[[ Name: IsInBottomRight ]]
    -- upvalues: v60 (copy)
    local v326 = math.min(v60.ViewSizeY() * 0.33, 250);
    local v327 = false;
    if v325.X >= v60.ViewSizeX() - v326 then
        v327 = v325.Y > v60.ViewSizeY() - v326;
    end;
    return v327;
end;
local _ = function(_) --[[ Line: 874 ]] --[[ Name: CheckAlive ]]
    -- upvalues: l_localPlayer_0 (copy), v88 (copy)
    local l_l_localPlayer_0_16 = l_localPlayer_0;
    local v331 = l_l_localPlayer_0_16 and l_l_localPlayer_0_16.Character;
    local v332;
    if v331 then
        local v333 = v88[l_l_localPlayer_0_16];
        if v333 and v333.Parent == v331 then
            v332 = v333;
        else
            v88[l_l_localPlayer_0_16] = nil;
            local l_Humanoid_18 = v331:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_18 then
                v88[l_l_localPlayer_0_16] = l_Humanoid_18;
            end;
            v332 = l_Humanoid_18;
        end;
    else
        v332 = nil;
    end;
    l_l_localPlayer_0_16 = false;
    if v332 ~= nil then
        l_l_localPlayer_0_16 = v332.Health > 0;
    end;
    return l_l_localPlayer_0_16;
end;
local function v339(v336) --[[ Line: 879 ]] --[[ Name: GetEquippedTool ]]
    if v336 ~= nil then
        for _, v338 in pairs(v336:GetChildren()) do
            if v338:IsA("Tool") then
                return v338;
            end;
        end;
    end;
end;
local function v354(v340, v341) --[[ Line: 889 ]] --[[ Name: ExploreWithRayCast ]]
    -- upvalues: v60 (copy), l_localPlayer_0 (copy)
    local v342 = {};
    for v343 = 0, 15 do
        table.insert(v342, CFrame.Angles(0, 0.39269908169872414 * v343, 0) * v341);
    end;
    local v344 = {};
    local function v347() --[[ Line: 901 ]] --[[ Name: ExploreHeuristic ]]
        -- upvalues: v344 (copy), v341 (copy)
        for _, v346 in pairs(v344) do
            v346.Value = ((-1 * v341):Dot(v346.Vector) + 1) / 2 * (v346.Distance / 40);
        end;
    end;
    for _, v349 in pairs(v342) do
        local _, v351 = v60.Raycast(Ray.new(v340, v349 * 40), true, {
            l_localPlayer_0.Character
        });
        if v351 then
            table.insert(v344, {
                Vector = v349, 
                Distance = (v351 - v340).magnitude
            });
        else
            table.insert(v344, {
                Vector = v349, 
                Distance = 40
            });
        end;
    end;
    v347();
    table.sort(v344, function(v352, v353) --[[ Line: 921 ]]
        return v352.Value > v353.Value;
    end);
    return v344;
end;
local v355 = 1;
local v356 = nil;
local v357 = nil;
local v358 = nil;
local v359 = nil;
local function _() --[[ Line: 932 ]] --[[ Name: CleanupPath ]]
    -- upvalues: v28 (ref), v356 (ref), v358 (ref), v359 (ref), v357 (ref), l_Debris_0 (copy)
    v28 = nil;
    if v356 then
        v356:Cancel();
    end;
    if v358 then
        v358:disconnect();
        v358 = nil;
    end;
    if v359 then
        v359:disconnect();
        v359 = nil;
    end;
    if v357 then
        l_Debris_0:AddItem(v357, 0);
        v357 = nil;
    end;
end;
local function v369(v361) --[[ Line: 951 ]] --[[ Name: getExtentsSize ]]
    -- upvalues: l_max_0 (copy), l_min_0 (copy), l_new_0 (copy)
    local l_X_0 = v361[1].Position.X;
    local l_Y_0 = v361[1].Position.Y;
    local l_Z_0 = v361[1].Position.Z;
    local l_X_1 = v361[1].Position.X;
    local l_Y_1 = v361[1].Position.Y;
    local l_Z_1 = v361[1].Position.Z;
    for v368 = 2, #v361 do
        l_X_0 = l_max_0(l_X_0, v361[v368].Position.X);
        l_Y_0 = l_max_0(l_Y_0, v361[v368].Position.Y);
        l_Z_0 = l_max_0(l_Z_0, v361[v368].Position.Z);
        l_X_1 = l_min_0(l_X_1, v361[v368].Position.X);
        l_Y_1 = l_min_0(l_Y_1, v361[v368].Position.Y);
        l_Z_1 = l_min_0(l_Z_1, v361[v368].Position.Z);
    end;
    return Region3.new(l_new_0(l_X_1, l_Y_1, l_Z_1), (l_new_0(l_X_0, l_Y_0, l_Z_0)));
end;
local function v372(v370, v371) --[[ Line: 969 ]] --[[ Name: inExtents ]]
    if v371.X < v370.CFrame.p.X - v370.Size.X / 2 or v371.X > v370.CFrame.p.X + v370.Size.X / 2 then
        return false;
    elseif v371.Z < v370.CFrame.p.Z - v370.Size.Z / 2 or v371.Z > v370.CFrame.p.Z + v370.Size.Z / 2 then
        return false;
    else
        return true;
    end;
end;
local v373 = nil;
local v374 = 0;
local v375 = 0;
local function v376(v377, v378) --[[ Line: 983 ]] --[[ Name: OnTap ]]
    -- upvalues: v355 (ref), l_localPlayer_0 (copy), v88 (copy), v60 (copy), l_l_localPlayer_0_Mouse_0 (copy), v28 (ref), v356 (ref), v358 (ref), v359 (ref), v357 (ref), l_Debris_0 (copy), v374 (ref), v339 (copy), v27 (ref), v315 (copy), v375 (ref), v29 (ref), v187 (copy), v373 (ref), v354 (copy), v369 (copy), v372 (copy), v376 (copy)
    v355 = v355 + 1;
    local _ = v355;
    local l_CurrentCamera_3 = workspace.CurrentCamera;
    local l_Character_0 = l_localPlayer_0.Character;
    local l_l_localPlayer_0_17 = l_localPlayer_0;
    local v383 = l_l_localPlayer_0_17 and l_l_localPlayer_0_17.Character;
    local v384;
    if v383 then
        local v385 = v88[l_l_localPlayer_0_17];
        if v385 and v385.Parent == v383 then
            v384 = v385;
        else
            v88[l_l_localPlayer_0_17] = nil;
            local l_Humanoid_19 = v383:FindFirstChildOfClass("Humanoid");
            if l_Humanoid_19 then
                v88[l_l_localPlayer_0_17] = l_Humanoid_19;
            end;
            v384 = l_Humanoid_19;
        end;
    else
        v384 = nil;
    end;
    local v387 = false;
    if v384 ~= nil then
        v387 = v384.Health > 0;
    end;
    if not v387 then
        return;
    else
        if #v377 == 1 or v378 then
            if l_CurrentCamera_3 then
                v387 = v60.GetUnitRay(v377[1].x, v377[1].y, l_l_localPlayer_0_Mouse_0.ViewSizeX, l_l_localPlayer_0_Mouse_0.ViewSizeY, l_CurrentCamera_3);
                v384 = Ray.new(v387.Origin, v387.Direction * 400);
                l_l_localPlayer_0_17, v383 = v60.Raycast(v384, true, {
                    l_Character_0
                });
                local v388, v389 = v60.FindChacterAncestor(l_l_localPlayer_0_17);
                local v390 = l_Character_0 and l_Character_0:FindFirstChild("Humanoid") and l_Character_0:FindFirstChild("Humanoid").Torso;
                local l_p_1 = v390.CFrame.p;
                if v378 then
                    v383 = v378;
                    v388 = nil;
                end;
                if v388 and v389 and v389.Torso and (v389.Torso.CFrame.p - v390.CFrame.p).magnitude < 7 then
                    v28 = nil;
                    if v356 then
                        v356:Cancel();
                    end;
                    if v358 then
                        v358:disconnect();
                        v358 = nil;
                    end;
                    if v359 then
                        v359:disconnect();
                        v359 = nil;
                    end;
                    if v357 then
                        l_Debris_0:AddItem(v357, 0);
                        v357 = nil;
                    end;
                    local l_l_localPlayer_0_18 = l_localPlayer_0;
                    local v393 = l_l_localPlayer_0_18 and l_l_localPlayer_0_18.Character;
                    local v394;
                    if v393 then
                        local v395 = v88[l_l_localPlayer_0_18];
                        if v395 and v395.Parent == v393 then
                            v394 = v395;
                        else
                            v88[l_l_localPlayer_0_18] = nil;
                            local l_Humanoid_20 = v393:FindFirstChildOfClass("Humanoid");
                            if l_Humanoid_20 then
                                v88[l_l_localPlayer_0_18] = l_Humanoid_20;
                            end;
                            v394 = l_Humanoid_20;
                        end;
                    else
                        v394 = nil;
                    end;
                    if v394 then
                        v394:MoveTo(v383);
                    end;
                    v374 = v374 + 1;
                    l_l_localPlayer_0_18 = v374;
                    v393 = v339(l_Character_0);
                    if v393 then
                        v393:Activate();
                        LastFired = tick();
                    end;
                elseif v383 and l_Character_0 and not v27 then
                    local v397 = v315(l_Character_0, v383);
                    if v397:IsValidPath() then
                        v375 = 0;
                        l_localPlayer_0:Move((Vector3.new(1, 0, 0, 0)));
                        l_localPlayer_0:Move((Vector3.new(0, 0, 0, 0)));
                        v397:Start();
                        if v29 then
                            v29:Fire(false);
                        end;
                        v28 = nil;
                        if v356 then
                            v356:Cancel();
                        end;
                        if v358 then
                            v358:disconnect();
                            v358 = nil;
                        end;
                        if v359 then
                            v359:disconnect();
                            v359 = nil;
                        end;
                        if v357 then
                            l_Debris_0:AddItem(v357, 0);
                            v357 = nil;
                        end;
                        local v398 = v187(v383);
                        v398.Parent = l_CurrentCamera_3;
                        v356 = v397;
                        v357 = v398;
                        if v373 then
                            v373:Run();
                        end;
                        do
                            local l_v398_0 = v398;
                            v358 = v397.Finished:connect(function() --[[ Line: 1048 ]]
                                -- upvalues: v373 (ref), l_v398_0 (ref), v357 (ref), l_Debris_0 (ref), v388 (ref), l_localPlayer_0 (ref), v88 (ref), v374 (ref), v339 (ref), l_Character_0 (copy), v383 (ref), v390 (copy), l_p_1 (copy), v60 (ref), v354 (ref)
                                if v373 then
                                    v373:Stop();
                                end;
                                if l_v398_0 then
                                    if v357 == l_v398_0 then
                                        v357 = nil;
                                    end;
                                    l_Debris_0:AddItem(l_v398_0, 0);
                                    l_v398_0 = nil;
                                end;
                                if v388 then
                                    local l_l_localPlayer_0_19 = l_localPlayer_0;
                                    local v401 = l_l_localPlayer_0_19 and l_l_localPlayer_0_19.Character;
                                    local v402;
                                    if v401 then
                                        local v403 = v88[l_l_localPlayer_0_19];
                                        if v403 and v403.Parent == v401 then
                                            v402 = v403;
                                        else
                                            v88[l_l_localPlayer_0_19] = nil;
                                            local l_Humanoid_21 = v401:FindFirstChildOfClass("Humanoid");
                                            if l_Humanoid_21 then
                                                v88[l_l_localPlayer_0_19] = l_Humanoid_21;
                                            end;
                                            v402 = l_Humanoid_21;
                                        end;
                                    else
                                        v402 = nil;
                                    end;
                                    v374 = v374 + 1;
                                    l_l_localPlayer_0_19 = v374;
                                    v401 = v339(l_Character_0);
                                    if v401 then
                                        v401:Activate();
                                        LastFired = tick();
                                    end;
                                    if v402 then
                                        v402:MoveTo(v383);
                                    end;
                                end;
                                local v405 = v390 and v390.CFrame.p;
                                if v405 and l_p_1 and tick() - v60.GetLastInput() > 2 then
                                    local v406 = v354(v405, ((l_p_1 - v405) * Vector3.new(1, 0, 1, 0)).unit);
                                    if v406[1] and v406[1].Vector and v406[1].Vector.magnitude >= 0.5 and v406[1].Distance > 3 and CameraModule then
                                        local v407 = CameraModule:LookAtPreserveHeight(v405 + v406[1].Vector * v406[1].Distance);
                                        local _, _ = CameraModule:TweenCameraLook(v407);
                                    end;
                                end;
                            end);
                            v359 = v397.PathFailed:connect(function() --[[ Line: 1085 ]]
                                -- upvalues: v373 (ref), l_v398_0 (ref), l_Debris_0 (ref)
                                if v373 then
                                    v373:Stop();
                                end;
                                if l_v398_0 then
                                    local l_l_v398_0_0 = l_v398_0;
                                    local l_BrickColor_1 = l_l_v398_0_0.BrickColor;
                                    local v412 = BrickColor.new("Really red");
                                    local v413 = tick();
                                    spawn(function() --[[ Line: 848 ]]
                                        -- upvalues: l_l_v398_0_0 (copy), v413 (copy), l_BrickColor_1 (copy), v412 (copy)
                                        while l_l_v398_0_0 and tick() - v413 < 4 do
                                            l_l_v398_0_0.BrickColor = l_BrickColor_1;
                                            wait(0.13);
                                            if l_l_v398_0_0 then
                                                l_l_v398_0_0.BrickColor = v412;
                                            end;
                                            wait(0.13);
                                        end;
                                    end);
                                    l_Debris_0:AddItem(l_v398_0, 3);
                                end;
                            end);
                        end;
                    elseif v383 then
                        local v414 = v187(v383);
                        local l_BrickColor_2 = v414.BrickColor;
                        local v416 = BrickColor.new("Really red");
                        local v417 = tick();
                        spawn(function() --[[ Line: 848 ]]
                            -- upvalues: v414 (copy), v417 (copy), l_BrickColor_2 (copy), v416 (copy)
                            while v414 and tick() - v417 < 4 do
                                v414.BrickColor = l_BrickColor_2;
                                wait(0.13);
                                if v414 then
                                    v414.BrickColor = v416;
                                end;
                                wait(0.13);
                            end;
                        end);
                        l_Debris_0:AddItem(v414, 1);
                        v414.Parent = l_CurrentCamera_3;
                        if v357 == nil then
                            v375 = v375 + 1;
                            if v375 >= 3 then
                                if v29 then
                                    v29:Fire(true);
                                end;
                                v28 = nil;
                                if v356 then
                                    v356:Cancel();
                                end;
                                if v358 then
                                    v358:disconnect();
                                    v358 = nil;
                                end;
                                if v359 then
                                    v359:disconnect();
                                    v359 = nil;
                                end;
                                if v357 then
                                    l_Debris_0:AddItem(v357, 0);
                                    v357 = nil;
                                end;
                            end;
                        end;
                    end;
                elseif v383 and l_Character_0 and v27 then
                    local v418 = v187(v383);
                    v418.Parent = l_CurrentCamera_3;
                    v357 = v418;
                    v28 = v383;
                    local l_v27_ConnectedParts_0 = v27:GetConnectedParts(true);
                    while wait() do
                        if v27 and v357 == v418 then
                            local v420 = v369(l_v27_ConnectedParts_0);
                            if v372(v420, v418.Position) then
                                l_Debris_0:AddItem(v418, 0);
                                v418 = nil;
                                v28 = nil;
                                break;
                            end;
                        else
                            l_Debris_0:AddItem(v418, 0);
                            if v27 == nil and v418 == v357 then
                                v28 = nil;
                                v376(v377, v383);
                            end;
                            v418 = nil;
                            break;
                        end;
                    end;
                end;
                return;
            end;
        elseif #v377 >= 2 and l_CurrentCamera_3 then
            v374 = v374 + 1;
            v387 = v374;
            v384 = v60.AveragePoints(v377);
            l_l_localPlayer_0_17 = v60.GetUnitRay(v384.x, v384.y, l_l_localPlayer_0_Mouse_0.ViewSizeX, l_l_localPlayer_0_Mouse_0.ViewSizeY, l_CurrentCamera_3);
            v383 = v339(l_Character_0);
            if v383 then
                v383:Activate();
                LastFired = tick();
            end;
        end;
        return;
    end;
end;
return function() --[[ Line: 1160 ]] --[[ Name: CreateClickToMoveModule ]]
    -- upvalues: l_RunService_0 (copy), l_atan2_0 (copy), l_ClassicCamera_0 (copy), l_new_0 (copy), l_sin_0 (copy), l_new_2 (copy), v94 (ref), l_abs_0 (copy), l_new_1 (copy), l_UserInputService_0 (copy), v60 (copy), v29 (ref), v28 (ref), v356 (ref), v358 (ref), v359 (ref), v357 (ref), l_Debris_0 (copy), v376 (copy), v373 (ref), v185 (copy), l_acos_0 (copy), l_deg_0 (copy), v27 (ref), l_min_0 (copy), l_max_0 (copy), v30 (ref), l_localPlayer_0 (copy)
    local v421 = {};
    local _ = Enum.HumanoidStateType.Running;
    local v423 = {};
    local v424 = 0;
    local v425 = tick();
    local v426 = Vector2.new();
    local v427 = tick();
    local v428 = Vector2.new();
    local v429 = tick();
    local v430 = {
        [Enum.KeyCode.W] = true, 
        [Enum.KeyCode.A] = true, 
        [Enum.KeyCode.S] = true, 
        [Enum.KeyCode.D] = true, 
        [Enum.KeyCode.Up] = true, 
        [Enum.KeyCode.Down] = true
    };
    local v431 = nil;
    local v432 = nil;
    local v433 = nil;
    local v434 = nil;
    local v435 = nil;
    local v436 = nil;
    local v437 = nil;
    local v438 = nil;
    local v439 = nil;
    local v440 = nil;
    local function _(v441) --[[ Line: 1194 ]] --[[ Name: disconnectEvent ]]
        if v441 then
            v441:disconnect();
        end;
    end;
    local function v444() --[[ Line: 1200 ]] --[[ Name: DisconnectEvents ]]
        -- upvalues: v431 (ref), v432 (ref), v433 (ref), v434 (ref), v435 (ref), v436 (ref), v437 (ref), v439 (ref), v438 (ref), l_RunService_0 (ref), v440 (ref)
        local l_v431_0 = v431;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        l_v431_0 = v432;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        l_v431_0 = v433;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        l_v431_0 = v434;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        l_v431_0 = v435;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        l_v431_0 = v436;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        l_v431_0 = v437;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        l_v431_0 = v439;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        l_v431_0 = v438;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
        pcall(function() --[[ Line: 1210 ]]
            -- upvalues: l_RunService_0 (ref)
            l_RunService_0:UnbindFromRenderStep("ClickToMoveRenderUpdate");
        end);
        l_v431_0 = v440;
        if l_v431_0 then
            l_v431_0:disconnect();
        end;
    end;
    local function _(v445) --[[ Line: 1216 ]] --[[ Name: IsFinite ]]
        local v446 = false;
        if v445 == v445 then
            v446 = false;
            if v445 ~= 1e999 then
                v446 = v445 ~= -1e999;
            end;
        end;
        return v446;
    end;
    local function _(v448, v449) --[[ Line: 1220 ]] --[[ Name: findAngleBetweenXZVectors ]]
        -- upvalues: l_atan2_0 (ref)
        return (l_atan2_0(v449.X * v448.Z - v449.Z * v448.X, v449.X * v448.X + v449.Z * v448.Z));
    end;
    CameraModule = l_ClassicCamera_0();
    CameraModule.LookAtPreserveHeight = function(_, v452) --[[ Line: 1229 ]] --[[ Name: LookAtPreserveHeight ]]
        -- upvalues: l_new_0 (ref)
        local l_p_2 = workspace.CurrentCamera.Focus.p;
        local l_cframe_0 = CameraModule.cframe;
        local l_magnitude_2 = l_new_0(l_cframe_0.lookVector.x, 0, l_cframe_0.lookVector.z).magnitude;
        local v456 = (l_new_0(v452.x, l_p_2.y, v452.z) - l_p_2).unit * l_magnitude_2 + l_new_0(0, l_cframe_0.lookVector.y, 0);
        local l_magnitude_3 = (l_p_2 - l_cframe_0.p).magnitude;
        local v458 = l_p_2 - v456.unit * l_magnitude_3;
        return CFrame.new(v458, v458 + v456);
    end;
    local l_lerp_0 = CFrame.new().lerp;
    local l_l_lerp_0_0 = l_lerp_0 --[[ copy: 24 -> 29 ]];
    CameraModule.TweenCameraLook = function(v461, v462, v463) --[[ Line: 1246 ]] --[[ Name: TweenCameraLook ]]
        -- upvalues: l_sin_0 (ref), l_new_2 (ref), v94 (ref), l_l_lerp_0_0 (copy), l_atan2_0 (ref), l_abs_0 (ref), l_new_1 (ref)
        local function _(v464) --[[ Line: 1249 ]] --[[ Name: SCurve ]]
            return 1 / (1 + 2.718281828459 ^ (-v464 * 1.5));
        end;
        local function _(v466, v467, v468, v469) --[[ Line: 1253 ]] --[[ Name: easeOutSine ]]
            -- upvalues: l_sin_0 (ref)
            if v469 <= v466 then
                return v467 + v468;
            else
                return v468 * l_sin_0(v466 / v469 * 1.5707963267948966) + v467;
            end;
        end;
        local v471 = l_new_2(Vector3.new(0, 0, 0, 0), v461:GetCameraLook());
        local v472 = v462 - v462.p;
        local v473 = v94(v471, v472);
        local v474 = v473 > 3.141592653589793 and 3.141592653589793 or v473 < 0 and 0 or v473;
        v473 = 0.65 * (1 / (1 + 2.718281828459 ^ (-(v474 - 0.7853981633974483) * 1.5))) + 0.15;
        if v463 then
            v473 = v474 / v463;
        end;
        local v475 = tick();
        local v476 = v475 + v473;
        v461.UpdateTweenFunction = function() --[[ Line: 1268 ]]
            -- upvalues: v475 (copy), v473 (ref), l_sin_0 (ref), l_l_lerp_0_0 (ref), v471 (copy), v472 (copy), v461 (copy), l_atan2_0 (ref), l_abs_0 (ref), l_new_1 (ref), v476 (copy)
            local v477 = tick() - v475;
            local l_v473_0 = v473;
            local v479 = l_v473_0 <= v477 and 1 or 1 * l_sin_0(v477 / l_v473_0 * 1.5707963267948966) + 0;
            local v480 = v479 > 1 and 1 or v479 < 0 and 0 or v479;
            local l_lookVector_0 = l_l_lerp_0_0(v471, v472, v480).lookVector;
            local l_v461_CameraLook_0 = v461:GetCameraLook();
            l_v473_0 = l_atan2_0(l_v461_CameraLook_0.X * l_lookVector_0.Z - l_v461_CameraLook_0.Z * l_lookVector_0.X, l_v461_CameraLook_0.X * l_lookVector_0.X + l_v461_CameraLook_0.Z * l_lookVector_0.Z);
            l_lookVector_0 = false;
            if l_v473_0 == l_v473_0 then
                l_lookVector_0 = false;
                if l_v473_0 ~= 1e999 then
                    l_lookVector_0 = l_v473_0 ~= -1e999;
                end;
            end;
            if l_lookVector_0 and l_abs_0(l_v473_0) > 1.0E-4 then
                v461.RotateInput = v461.RotateInput + l_new_1(l_v473_0, 0);
            end;
            l_lookVector_0 = true;
            if v476 > v477 then
                l_lookVector_0 = v480 >= 1;
            end;
            return l_lookVector_0;
        end;
    end;
    l_lerp_0 = function(v483, v484) --[[ Line: 1283 ]] --[[ Name: OnTouchBegan ]]
        -- upvalues: v423 (copy), v424 (ref)
        if v423[v483] == nil and not v484 then
            v424 = v424 + 1;
        end;
        v423[v483] = v484;
    end;
    local function _(v485, v486) --[[ Line: 1290 ]] --[[ Name: OnTouchChanged ]]
        -- upvalues: v423 (copy), v424 (ref)
        if v423[v485] == nil then
            v423[v485] = v486;
            if not v486 then
                v424 = v424 + 1;
            end;
        end;
    end;
    local _ = function(v488, _) --[[ Line: 1299 ]] --[[ Name: OnTouchEnded ]]
        -- upvalues: v423 (copy), v424 (ref)
        if v423[v488] ~= nil and v423[v488] == false then
            v424 = v424 - 1;
        end;
        v423[v488] = nil;
    end;
    local function v543(v491) --[[ Line: 1311 ]] --[[ Name: OnCharacterAdded ]]
        -- upvalues: v444 (copy), v432 (ref), l_UserInputService_0 (ref), v423 (copy), v424 (ref), v60 (ref), v29 (ref), v430 (copy), v28 (ref), v356 (ref), v358 (ref), v359 (ref), v357 (ref), l_Debris_0 (ref), v425 (ref), v426 (ref), v427 (ref), v428 (ref), v433 (ref), v434 (ref), v429 (ref), v376 (ref), v431 (ref), v373 (ref), v185 (ref), l_new_0 (ref), l_acos_0 (ref), l_deg_0 (ref), v27 (ref), l_min_0 (ref), l_max_0 (ref), l_RunService_0 (ref), v439 (ref), v30 (ref), v435 (ref), v440 (ref), v436 (ref), v438 (ref)
        v444();
        v432 = l_UserInputService_0.InputBegan:connect(function(v492, v493) --[[ Line: 1314 ]]
            -- upvalues: v423 (ref), v424 (ref), v60 (ref), v29 (ref), v430 (ref), v28 (ref), v356 (ref), v358 (ref), v359 (ref), v357 (ref), l_Debris_0 (ref), v425 (ref), v426 (ref), v427 (ref), v428 (ref)
            if v492.UserInputType == Enum.UserInputType.Touch then
                if v423[v492] == nil and not v493 then
                    v424 = v424 + 1;
                end;
                v423[v492] = v493;
                local l_Position_0 = v492.Position;
                local v495 = math.min(v60.ViewSizeY() * 0.33, 250);
                local v496 = false;
                if l_Position_0.X <= v495 then
                    v496 = l_Position_0.Y > v60.ViewSizeY() - v495;
                end;
                v495 = v492.Position;
                local v497 = math.min(v60.ViewSizeY() * 0.33, 250);
                l_Position_0 = false;
                if v495.X >= v60.ViewSizeX() - v497 then
                    l_Position_0 = v495.Y > v60.ViewSizeY() - v497;
                end;
                if l_Position_0 or v496 then
                    for v498, _ in pairs(v423) do
                        if v498 ~= v492 then
                            local l_Position_1 = v498.Position;
                            local v501 = math.min(v60.ViewSizeY() * 0.33, 250);
                            local v502 = false;
                            if l_Position_1.X <= v501 then
                                v502 = l_Position_1.Y > v60.ViewSizeY() - v501;
                            end;
                            v501 = v498.Position;
                            local v503 = math.min(v60.ViewSizeY() * 0.33, 250);
                            l_Position_1 = false;
                            if v501.X >= v60.ViewSizeX() - v503 then
                                l_Position_1 = v501.Y > v60.ViewSizeY() - v503;
                            end;
                            if v498.UserInputState ~= Enum.UserInputState.End and (v496 and l_Position_1 or l_Position_0 and v502) then
                                if v29 then
                                    v29:Fire(true);
                                end;
                                return;
                            end;
                        end;
                    end;
                end;
            end;
            if v493 == false and v492.UserInputType == Enum.UserInputType.Keyboard and v430[v492.KeyCode] then
                v28 = nil;
                if v356 then
                    v356:Cancel();
                end;
                if v358 then
                    v358:disconnect();
                    v358 = nil;
                end;
                if v359 then
                    v359:disconnect();
                    v359 = nil;
                end;
                if v357 then
                    l_Debris_0:AddItem(v357, 0);
                    v357 = nil;
                end;
            end;
            if v492.UserInputType == Enum.UserInputType.MouseButton1 then
                v425 = tick();
                v426 = v492.Position;
            end;
            if v492.UserInputType == Enum.UserInputType.MouseButton2 then
                v427 = tick();
                v428 = v492.Position;
            end;
        end);
        v433 = l_UserInputService_0.InputChanged:connect(function(v504, v505) --[[ Line: 1352 ]]
            -- upvalues: v423 (ref), v424 (ref)
            if v504.UserInputType == Enum.UserInputType.Touch and v423[v504] == nil then
                v423[v504] = v505;
                if not v505 then
                    v424 = v424 + 1;
                end;
            end;
        end);
        v434 = l_UserInputService_0.InputEnded:connect(function(v506, _) --[[ Line: 1358 ]]
            -- upvalues: v423 (ref), v424 (ref), v429 (ref), v427 (ref), v428 (ref), v376 (ref)
            if v506.UserInputType == Enum.UserInputType.Touch then
                if v423[v506] ~= nil and v423[v506] == false then
                    v424 = v424 - 1;
                end;
                v423[v506] = nil;
            end;
            if v506.UserInputType == Enum.UserInputType.MouseButton2 then
                v429 = tick();
                local l_Position_2 = v506.Position;
                if v429 - v427 < 0.25 and (l_Position_2 - v428).magnitude < 5 then
                    v376({
                        l_Position_2
                    });
                end;
            end;
        end);
        v431 = l_UserInputService_0.TouchTap:connect(function(v509, v510) --[[ Line: 1373 ]]
            -- upvalues: v376 (ref)
            if not v510 then
                v376(v509);
            end;
        end);
        if not l_UserInputService_0.TouchEnabled then
            if v373 then
                v373:Stop();
                v373 = nil;
            end;
            v373 = v185();
        end;
        local function v524(v511, v512) --[[ Line: 1387 ]] --[[ Name: getThrottleAndSteer ]]
            -- upvalues: l_new_0 (ref), l_acos_0 (ref), l_deg_0 (ref), v27 (ref), v28 (ref), l_min_0 (ref), l_max_0 (ref)
            local v513 = v512 - v511.Position;
            v513 = l_new_0(v513.X, 0, v513.Z).unit;
            local l_unit_2 = l_new_0(v511.CFrame.lookVector.X, 0, v511.CFrame.lookVector.Z).unit;
            local l_magnitude_4 = (v513 - l_unit_2).magnitude;
            local v516 = l_deg_0((l_acos_0((v513:Dot(l_unit_2)))));
            local v517 = v511.CFrame:pointToObjectSpace(v512).X > 0;
            local v518 = 0;
            if l_magnitude_4 < 0.25 then
                v518 = 1;
            end;
            if l_magnitude_4 > 1.8 then
                v518 = -1;
            end;
            local v519 = v27.Position - v28;
            local l_Velocity_0 = v27.Velocity;
            if l_Velocity_0.magnitude * 1.5 > v519.magnitude then
                v518 = if l_Velocity_0.magnitude * 0.5 > v519.magnitude then -v518 else 0;
            end;
            local v521 = 0;
            if v516 > 5 and v516 < 175 then
                v521 = v517 and 1 or -1;
            end;
            local v522 = l_deg_0(v27.RotVelocity.magnitude);
            local v523 = l_max_0(l_min_0(v516, 180 - v516), 10);
            if v27.RotVelocity.X < 0 == (v521 < 0) and v523 < v522 * 1.5 then
                v521 = if v523 < v522 * 0.5 then -v521 else 0;
            end;
            return v518, v521;
        end;
        local function v527() --[[ Line: 1433 ]] --[[ Name: Update ]]
            -- upvalues: v27 (ref), v28 (ref), v524 (copy)
            if CameraModule then
                if CameraModule.UserPanningTheCamera then
                    CameraModule.UpdateTweenFunction = nil;
                elseif CameraModule.UpdateTweenFunction and CameraModule.UpdateTweenFunction() then
                    CameraModule.UpdateTweenFunction = nil;
                end;
                CameraModule:Update();
            end;
            if v27 and v28 then
                local v525, v526 = v524(v27, v28);
                v27.Throttle = v525;
                v27.Steer = v526;
            end;
        end;
        if not pcall(function() --[[ Line: 1457 ]]
            -- upvalues: l_RunService_0 (ref), v527 (copy)
            l_RunService_0:BindToRenderStep("ClickToMoveRenderUpdate", Enum.RenderPriority.Camera.Value - 1, v527);
        end) then
            if v439 then
                v439:disconnect();
            end;
            v439 = l_RunService_0.RenderStepped:connect(v527);
        end;
        local v528 = false;
        local v529 = false;
        local function v533(v530, v531, v532) --[[ Line: 1467 ]] --[[ Name: onSeated ]]
            -- upvalues: v30 (ref), v27 (ref), v373 (ref), v528 (ref), v529 (ref), v185 (ref)
            if v531 then
                if v30 then
                    v30:Fire(true);
                end;
                if v532 and v532.ClassName == "VehicleSeat" then
                    v27 = v532;
                    if v373 then
                        v373:Stop();
                        v373 = nil;
                        v528 = true;
                    else
                        v528 = false;
                    end;
                    if v530.AutoJumpEnabled then
                        v529 = true;
                        v530.AutoJumpEnabled = false;
                        return;
                    end;
                end;
            else
                v27 = nil;
                if v30 then
                    v30:Fire(false);
                end;
                if v528 then
                    v373 = v185();
                    v528 = false;
                end;
                if v529 then
                    v530.AutoJumpEnabled = true;
                    v529 = false;
                end;
            end;
        end;
        local function v538(v534) --[[ Line: 1502 ]] --[[ Name: OnCharacterChildAdded ]]
            -- upvalues: l_UserInputService_0 (ref), v435 (ref), l_Debris_0 (ref), v357 (ref), v373 (ref), v440 (ref), v533 (copy)
            if l_UserInputService_0.TouchEnabled and v534:IsA("Tool") then
                v534.ManualActivationOnly = true;
            end;
            if v534:IsA("Humanoid") then
                local l_v435_0 = v435;
                if l_v435_0 then
                    l_v435_0:disconnect();
                end;
                v435 = v534.Died:connect(function() --[[ Line: 1510 ]]
                    -- upvalues: l_Debris_0 (ref), v357 (ref), v373 (ref)
                    l_Debris_0:AddItem(v357, 1);
                    if v373 then
                        v373:Stop();
                        v373 = nil;
                    end;
                end);
                v440 = v534.Seated:connect(function(v536, v537) --[[ Line: 1519 ]]
                    -- upvalues: v533 (ref), v534 (copy)
                    v533(v534, v536, v537);
                end);
                if v534.SeatPart then
                    v533(v534, true, v534.SeatPart);
                end;
            end;
        end;
        v436 = v491.ChildAdded:connect(function(v539) --[[ Line: 1526 ]]
            -- upvalues: v538 (copy)
            v538(v539);
        end);
        v438 = v491.ChildRemoved:connect(function(v540) --[[ Line: 1529 ]]
            -- upvalues: l_UserInputService_0 (ref)
            if l_UserInputService_0.TouchEnabled and v540:IsA("Tool") then
                v540.ManualActivationOnly = false;
            end;
        end);
        for _, v542 in pairs(v491:GetChildren()) do
            v538(v542);
        end;
    end;
    local v544 = false;
    v421.Stop = function(_) --[[ Line: 1543 ]] --[[ Name: Stop ]]
        -- upvalues: v544 (ref), v444 (copy), v28 (ref), v356 (ref), v358 (ref), v359 (ref), v357 (ref), l_Debris_0 (ref), v373 (ref), l_UserInputService_0 (ref), l_localPlayer_0 (ref)
        if v544 then
            v444();
            v28 = nil;
            if v356 then
                v356:Cancel();
            end;
            if v358 then
                v358:disconnect();
                v358 = nil;
            end;
            if v359 then
                v359:disconnect();
                v359 = nil;
            end;
            if v357 then
                l_Debris_0:AddItem(v357, 0);
                v357 = nil;
            end;
            if v373 then
                v373:Stop();
                v373 = nil;
            end;
            if CameraModule then
                CameraModule.UpdateTweenFunction = nil;
                CameraModule:SetEnabled(false);
            end;
            if l_UserInputService_0.TouchEnabled then
                local l_Character_1 = l_localPlayer_0.Character;
                if l_Character_1 then
                    for _, v548 in pairs(l_Character_1:GetChildren()) do
                        if v548:IsA("Tool") then
                            v548.ManualActivationOnly = false;
                        end;
                    end;
                end;
            end;
            v28 = nil;
            v544 = false;
        end;
    end;
    v421.Start = function(_) --[[ Line: 1571 ]] --[[ Name: Start ]]
        -- upvalues: v544 (ref), l_localPlayer_0 (ref), v543 (copy), v437 (ref)
        if not v544 then
            if l_localPlayer_0.Character then
                v543(l_localPlayer_0.Character);
            end;
            v437 = l_localPlayer_0.CharacterAdded:connect(v543);
            if CameraModule then
                CameraModule:SetEnabled(true);
            end;
            v544 = true;
        end;
    end;
    return v421;
end;