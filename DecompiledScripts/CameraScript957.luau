local l_RunService_0 = game:GetService("RunService");
local l_UserInputService_0 = game:GetService("UserInputService");
local l_Players_0 = game:GetService("Players");
local l_VRService_0 = game:GetService("VRService");
local _ = game:GetService("StarterPlayer");
local l_RootCamera_0 = script:WaitForChild("RootCamera");
local v6 = require(l_RootCamera_0:WaitForChild("AttachCamera"))();
local v7 = require(l_RootCamera_0:WaitForChild("FixedCamera"))();
local v8 = require(l_RootCamera_0:WaitForChild("ScriptableCamera"))();
local v9 = require(l_RootCamera_0:WaitForChild("TrackCamera"))();
local v10 = require(l_RootCamera_0:WaitForChild("WatchCamera"))();
local v11 = require(l_RootCamera_0:WaitForChild("OrbitalCamera"))();
local v12 = require(l_RootCamera_0:WaitForChild("ClassicCamera"))();
local v13 = require(l_RootCamera_0:WaitForChild("FollowCamera"))();
local l_PopperCam_0 = require(script:WaitForChild("PopperCam"));
local l_Invisicam_0 = require(script:WaitForChild("Invisicam"));
local v16 = require(script:WaitForChild("TransparencyController"))();
local v17 = require(l_RootCamera_0:WaitForChild("VRCamera"))();
local l_GameSettings_0 = UserSettings().GameSettings;
local v19 = false;
local l_status_0, l_result_0 = pcall(function() --[[ Line: 28 ]]
    -- upvalues: v19 (ref)
    v19 = UserSettings():IsUserFeatureEnabled("UserAllCamerasInLua");
end);
if not l_status_0 then
    print("Couldn't get feature UserAllCamerasInLua because:", l_result_0);
end;
local l_status_1, l_result_1 = pcall(function() --[[ Line: 35 ]]
    return UserSettings():IsUserFeatureEnabled("UserNoCameraClickToMove");
end);
local v24 = l_status_1 and l_result_1;
if v24 then

end;
local v25 = require(script:WaitForChild("ClickToMove"))();
local v27 = pcall(function() --[[ Line: 39 ]]
    local _ = Enum.CameraType.Orbital;
end);
local l_PlayerScripts_0 = l_Players_0.LocalPlayer:WaitForChild("PlayerScripts");
local l_l_PlayerScripts_0_0 = l_PlayerScripts_0 --[[ copy: 27 -> 47 ]];
if pcall(function() --[[ Line: 44 ]]
    -- upvalues: l_l_PlayerScripts_0_0 (copy)
    l_l_PlayerScripts_0_0:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Default);
end) then
    l_PlayerScripts_0:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Follow);
    l_PlayerScripts_0:RegisterTouchCameraMovementMode(Enum.TouchCameraMovementMode.Classic);
    l_PlayerScripts_0:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Default);
    l_PlayerScripts_0:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Follow);
    l_PlayerScripts_0:RegisterComputerCameraMovementMode(Enum.ComputerCameraMovementMode.Classic);
end;
l_PlayerScripts_0 = {
    [Enum.CameraType.Attach] = v6, 
    [Enum.CameraType.Fixed] = v7, 
    [Enum.CameraType.Scriptable] = v8, 
    [Enum.CameraType.Track] = v9, 
    [Enum.CameraType.Watch] = v10, 
    [Enum.CameraType.Follow] = v13
};
if v27 then
    l_PlayerScripts_0[Enum.CameraType.Orbital] = v11;
end;
local v30 = nil;
local v31 = nil;
local v32 = nil;
local v33 = nil;
local v34 = nil;
local v35 = false;
local function _() --[[ Line: 80 ]] --[[ Name: IsTouch ]]
    -- upvalues: l_UserInputService_0 (copy)
    return l_UserInputService_0.TouchEnabled;
end;
local function _() --[[ Line: 84 ]] --[[ Name: shouldUsePlayerScriptsCamera ]]
    -- upvalues: l_Players_0 (copy), v19 (ref), v27 (copy)
    local l_LocalPlayer_0 = l_Players_0.LocalPlayer;
    local l_CurrentCamera_0 = workspace.CurrentCamera;
    if v19 then
        return true;
    elseif l_LocalPlayer_0 and (l_CurrentCamera_0 == nil or l_CurrentCamera_0.CameraType == Enum.CameraType.Custom or v27 and l_CurrentCamera_0.CameraType == Enum.CameraType.Orbital) then
        return true;
    else
        return false;
    end;
end;
local function v43() --[[ Line: 100 ]] --[[ Name: isClickToMoveOn ]]
    -- upvalues: l_Players_0 (copy), v19 (ref), v27 (copy), v35 (ref), v34 (ref), l_UserInputService_0 (copy), l_GameSettings_0 (copy)
    local l_LocalPlayer_1 = l_Players_0.LocalPlayer;
    local l_CurrentCamera_1 = workspace.CurrentCamera;
    local v42 = v19 and true or if l_LocalPlayer_1 then l_CurrentCamera_1 == nil or not (l_CurrentCamera_1.CameraType ~= Enum.CameraType.Custom) or if v27 then l_CurrentCamera_1.CameraType == Enum.CameraType.Orbital else false else false;
    l_LocalPlayer_1 = l_Players_0.LocalPlayer;
    if v42 and l_LocalPlayer_1 then
        if v35 and v34 == Enum.UserInputType.Touch or l_UserInputService_0.TouchEnabled then
            if l_LocalPlayer_1.DevTouchMovementMode == Enum.DevTouchMovementMode.ClickToMove or l_LocalPlayer_1.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice and l_GameSettings_0.TouchMovementMode == Enum.TouchMovementMode.ClickToMove then
                return true;
            end;
        elseif l_LocalPlayer_1.DevComputerMovementMode == Enum.DevComputerMovementMode.ClickToMove or l_LocalPlayer_1.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice and l_GameSettings_0.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove then
            return true;
        end;
    end;
    return false;
end;
local function v47() --[[ Line: 119 ]] --[[ Name: getCurrentCameraMode ]]
    -- upvalues: l_Players_0 (copy), v19 (ref), v27 (copy), v35 (ref), v34 (ref), l_UserInputService_0 (copy), v24 (copy), v43 (copy), l_GameSettings_0 (copy)
    local l_LocalPlayer_2 = l_Players_0.LocalPlayer;
    local l_CurrentCamera_2 = workspace.CurrentCamera;
    local v46 = v19 and true or if l_LocalPlayer_2 then l_CurrentCamera_2 == nil or not (l_CurrentCamera_2.CameraType ~= Enum.CameraType.Custom) or if v27 then l_CurrentCamera_2.CameraType == Enum.CameraType.Orbital else false else false;
    l_LocalPlayer_2 = l_Players_0.LocalPlayer;
    if v46 and l_LocalPlayer_2 then
        if v35 and v34 == Enum.UserInputType.Touch or l_UserInputService_0.TouchEnabled then
            if not v24 and v43() then
                return Enum.DevTouchMovementMode.ClickToMove.Name;
            elseif l_LocalPlayer_2.DevTouchCameraMode == Enum.DevTouchCameraMovementMode.UserChoice then
                l_CurrentCamera_2 = l_GameSettings_0.TouchCameraMovementMode;
                if l_CurrentCamera_2 == Enum.TouchCameraMovementMode.Default then
                    return Enum.TouchCameraMovementMode.Follow.Name;
                else
                    return l_CurrentCamera_2.Name;
                end;
            else
                return l_LocalPlayer_2.DevTouchCameraMode.Name;
            end;
        elseif not v24 and v43() then
            return Enum.DevComputerMovementMode.ClickToMove.Name;
        elseif l_LocalPlayer_2.DevComputerCameraMode == Enum.DevComputerCameraMovementMode.UserChoice then
            l_CurrentCamera_2 = l_GameSettings_0.ComputerCameraMovementMode;
            if l_CurrentCamera_2 == Enum.ComputerCameraMovementMode.Default then
                return Enum.ComputerCameraMovementMode.Classic.Name;
            else
                return l_CurrentCamera_2.Name;
            end;
        else
            return l_LocalPlayer_2.DevComputerCameraMode.Name;
        end;
    else
        return;
    end;
end;
local function _() --[[ Line: 151 ]] --[[ Name: getCameraOcclusionMode ]]
    -- upvalues: l_Players_0 (copy), v19 (ref), v27 (copy)
    local l_LocalPlayer_3 = l_Players_0.LocalPlayer;
    local l_CurrentCamera_3 = workspace.CurrentCamera;
    local v50 = v19 and true or if l_LocalPlayer_3 then l_CurrentCamera_3 == nil or not (l_CurrentCamera_3.CameraType ~= Enum.CameraType.Custom) or if v27 then l_CurrentCamera_3.CameraType == Enum.CameraType.Orbital else false else false;
    l_LocalPlayer_3 = l_Players_0.LocalPlayer;
    if v50 and l_LocalPlayer_3 then
        return l_LocalPlayer_3.DevCameraOcclusionMode;
    else
        return;
    end;
end;
local function _() --[[ Line: 160 ]] --[[ Name: shouldUseOcclusionModule ]]
    -- upvalues: l_Players_0 (copy)
    if l_Players_0.LocalPlayer and game.Workspace.CurrentCamera and game.Workspace.CurrentCamera.CameraType == Enum.CameraType.Custom then
        return true;
    else
        return false;
    end;
end;
local function v55() --[[ Line: 168 ]] --[[ Name: Update ]]
    -- upvalues: v30 (ref), v31 (ref), l_VRService_0 (copy), l_Players_0 (copy), v19 (ref), v27 (copy), v16 (copy)
    if v30 then
        v30:Update();
    end;
    if v31 and not l_VRService_0.VREnabled then
        v31:Update(v30);
    end;
    local l_LocalPlayer_4 = l_Players_0.LocalPlayer;
    local l_CurrentCamera_4 = workspace.CurrentCamera;
    if v19 and true or if l_LocalPlayer_4 then l_CurrentCamera_4 == nil or not (l_CurrentCamera_4.CameraType ~= Enum.CameraType.Custom) or if v27 then l_CurrentCamera_4.CameraType == Enum.CameraType.Orbital else false else false then
        v16:Update();
    end;
end;
local function _(v56) --[[ Line: 180 ]] --[[ Name: SetEnabledCamera ]]
    -- upvalues: v30 (ref)
    if v30 ~= v56 then
        if v30 then
            v30:SetEnabled(false);
        end;
        v30 = v56;
        if v30 then
            v30:SetEnabled(true);
        end;
    end;
end;
local function v70(v58) --[[ Line: 192 ]] --[[ Name: OnCameraMovementModeChange ]]
    -- upvalues: v24 (copy), v25 (copy), v30 (ref), v16 (copy), l_VRService_0 (copy), v17 (copy), v19 (ref), v12 (copy), v13 (copy), v27 (copy), v11 (copy), l_PlayerScripts_0 (copy), l_Players_0 (copy), v31 (ref), l_Invisicam_0 (copy), l_PopperCam_0 (copy)
    if v58 == Enum.DevComputerMovementMode.ClickToMove.Name then
        if v24 then
            return;
        else
            v25:Start();
            if v30 ~= nil then
                if v30 then
                    v30:SetEnabled(false);
                end;
                v30 = nil;
                if v30 then
                    v30:SetEnabled(true);
                end;
            end;
            v16:SetEnabled(true);
        end;
    else
        local v59 = workspace.CurrentCamera and workspace.CurrentCamera.CameraType;
        if l_VRService_0.VREnabled and v59 ~= Enum.CameraType.Scriptable then
            local l_v17_0 = v17;
            if v30 ~= l_v17_0 then
                if v30 then
                    v30:SetEnabled(false);
                end;
                v30 = l_v17_0;
                if v30 then
                    v30:SetEnabled(true);
                end;
            end;
            v16:SetEnabled(false);
        elseif (v59 == Enum.CameraType.Custom or not v19) and v58 == Enum.ComputerCameraMovementMode.Classic.Name then
            local l_v12_0 = v12;
            if v30 ~= l_v12_0 then
                if v30 then
                    v30:SetEnabled(false);
                end;
                v30 = l_v12_0;
                if v30 then
                    v30:SetEnabled(true);
                end;
            end;
            v16:SetEnabled(true);
        elseif (v59 == Enum.CameraType.Custom or not v19) and v58 == Enum.ComputerCameraMovementMode.Follow.Name then
            local l_v13_0 = v13;
            if v30 ~= l_v13_0 then
                if v30 then
                    v30:SetEnabled(false);
                end;
                v30 = l_v13_0;
                if v30 then
                    v30:SetEnabled(true);
                end;
            end;
            v16:SetEnabled(true);
        elseif (v59 == Enum.CameraType.Custom or not v19) and v27 and v58 == Enum.ComputerCameraMovementMode.Orbital.Name then
            local l_v11_0 = v11;
            if v30 ~= l_v11_0 then
                if v30 then
                    v30:SetEnabled(false);
                end;
                v30 = l_v11_0;
                if v30 then
                    v30:SetEnabled(true);
                end;
            end;
            v16:SetEnabled(true);
        elseif v19 and l_PlayerScripts_0[v59] then
            local v64 = l_PlayerScripts_0[v59];
            if v30 ~= v64 then
                if v30 then
                    v30:SetEnabled(false);
                end;
                v30 = v64;
                if v30 then
                    v30:SetEnabled(true);
                end;
            end;
            v16:SetEnabled(false);
        else
            if v30 ~= nil then
                if v30 then
                    v30:SetEnabled(false);
                end;
                v30 = nil;
                if v30 then
                    v30:SetEnabled(true);
                end;
            end;
            v16:SetEnabled(false);
        end;
        v25:Stop();
    end;
    local v65 = if l_Players_0.LocalPlayer and game.Workspace.CurrentCamera then game.Workspace.CurrentCamera.CameraType == Enum.CameraType.Custom else false;
    local l_LocalPlayer_5 = l_Players_0.LocalPlayer;
    local l_CurrentCamera_5 = workspace.CurrentCamera;
    local v68 = v19 and true or if l_LocalPlayer_5 then l_CurrentCamera_5 == nil or not (l_CurrentCamera_5.CameraType ~= Enum.CameraType.Custom) or if v27 then l_CurrentCamera_5.CameraType == Enum.CameraType.Orbital else false else false;
    l_LocalPlayer_5 = l_Players_0.LocalPlayer;
    local v69 = if v68 and l_LocalPlayer_5 then l_LocalPlayer_5.DevCameraOcclusionMode else nil;
    if v31 == l_Invisicam_0 and (v69 ~= Enum.DevCameraOcclusionMode.Invisicam or not v65) then
        l_Invisicam_0:Cleanup();
    end;
    if v65 then
        if v69 == Enum.DevCameraOcclusionMode.Zoom and v27 and v58 ~= Enum.ComputerCameraMovementMode.Orbital.Name then
            v31 = l_PopperCam_0;
            return;
        elseif v69 == Enum.DevCameraOcclusionMode.Invisicam then
            v31 = l_Invisicam_0;
            return;
        else
            v31 = nil;
            return;
        end;
    else
        v31 = nil;
        return;
    end;
end;
local function _(v71) --[[ Line: 245 ]] --[[ Name: OnCameraTypeChanged ]]
    -- upvalues: l_UserInputService_0 (copy)
    if v71 == Enum.CameraType.Scriptable then
        l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.Default;
    end;
end;
local function _(v73) --[[ Line: 252 ]] --[[ Name: OnCameraSubjectChanged ]]
    -- upvalues: v16 (copy)
    v16:SetSubject(v73);
end;
local function v78() --[[ Line: 256 ]] --[[ Name: OnNewCamera ]]
    -- upvalues: v70 (copy), v47 (copy), v32 (ref), v33 (ref), v16 (copy), l_UserInputService_0 (copy)
    v70(v47());
    local l_CurrentCamera_6 = workspace.CurrentCamera;
    if l_CurrentCamera_6 then
        if v32 then
            v32:disconnect();
        end;
        if v33 then
            v33:disconnect();
        end;
        v32 = l_CurrentCamera_6:GetPropertyChangedSignal("CameraSubject"):connect(function() --[[ Line: 269 ]]
            -- upvalues: l_CurrentCamera_6 (copy), v16 (ref)
            local l_CameraSubject_0 = l_CurrentCamera_6.CameraSubject;
            v16:SetSubject(l_CameraSubject_0);
        end);
        v33 = l_CurrentCamera_6:GetPropertyChangedSignal("CameraType"):connect(function() --[[ Line: 273 ]]
            -- upvalues: v70 (ref), v47 (ref), l_CurrentCamera_6 (copy), l_UserInputService_0 (ref)
            v70(v47());
            if l_CurrentCamera_6.CameraType == Enum.CameraType.Scriptable then
                l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.Default;
            end;
        end);
        local l_CameraSubject_1 = l_CurrentCamera_6.CameraSubject;
        v16:SetSubject(l_CameraSubject_1);
        if l_CurrentCamera_6.CameraType == Enum.CameraType.Scriptable then
            l_UserInputService_0.MouseBehavior = Enum.MouseBehavior.Default;
        end;
    end;
end;
local function v83(v79) --[[ Line: 284 ]] --[[ Name: OnPlayerAdded ]]
    -- upvalues: v78 (copy), v70 (copy), v47 (copy), l_GameSettings_0 (copy), l_RunService_0 (copy), v55 (copy)
    workspace.Changed:connect(function(v80) --[[ Line: 285 ]]
        -- upvalues: v78 (ref)
        if v80 == "CurrentCamera" then
            v78();
        end;
    end);
    v79.Changed:connect(function(_) --[[ Line: 291 ]]
        -- upvalues: v70 (ref), v47 (ref)
        v70(v47());
    end);
    l_GameSettings_0.Changed:connect(function(_) --[[ Line: 295 ]]
        -- upvalues: v70 (ref), v47 (ref)
        v70(v47());
    end);
    l_RunService_0:BindToRenderStep("cameraRenderUpdate", Enum.RenderPriority.Camera.Value, v55);
    v78();
    v70(v47());
end;
while l_Players_0.LocalPlayer == nil do
    l_Players_0.PlayerAdded:wait();
end;
v35 = pcall(function() --[[ Line: 307 ]]
    -- upvalues: v34 (ref), l_UserInputService_0 (copy)
    v34 = l_UserInputService_0:GetLastInputType();
    l_UserInputService_0.LastInputTypeChanged:connect(function(v84) --[[ Line: 309 ]]
        -- upvalues: v34 (ref)
        v34 = v84;
    end);
end);
v83(l_Players_0.LocalPlayer);
l_VRService_0:GetPropertyChangedSignal("VREnabled"):connect(function() --[[ Line: 316 ]] --[[ Name: OnVREnabled ]]
    -- upvalues: v70 (copy), v47 (copy)
    v70(v47());
end);