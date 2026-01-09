local v0 = {};
local v1 = {
    "Humanoid", 
    "VehicleSeat", 
    "SkateboardPlatform"
};
local l_status_0, l_result_0 = pcall(function() --[[ Line: 19 ]]
    return UserSettings():IsUserFeatureEnabled("UserPortraitPopperFix");
end);
local v4 = l_status_0 and l_result_0;
local l_Players_0 = game:GetService("Players");
local v6 = nil;
local v7 = nil;
local v8 = nil;
local v9 = {};
local v10 = {};
local v11 = 0;
local v12 = 0;
local v13 = false;
local l_new_0 = CFrame.new;
local l_abs_0 = math.abs;
local function v19() --[[ Line: 50 ]] --[[ Name: OnCameraSubjectChanged ]]
    -- upvalues: v10 (ref), v6 (ref), v13 (ref), v1 (copy), v4 (copy), v8 (ref)
    v10 = {};
    local l_CameraSubject_0 = v6.CameraSubject;
    if l_CameraSubject_0 then
        v13 = false;
        for _, v18 in pairs(v1) do
            if l_CameraSubject_0:IsA(v18) then
                v13 = true;
                break;
            end;
        end;
        if l_CameraSubject_0:IsA("VehicleSeat") then
            v10 = l_CameraSubject_0:GetConnectedParts(true);
        end;
        if v4 then
            if l_CameraSubject_0:IsA("BasePart") then
                v8 = l_CameraSubject_0;
                return;
            elseif l_CameraSubject_0:IsA("Model") then
                v8 = l_CameraSubject_0.PrimaryPart;
                return;
            elseif l_CameraSubject_0:IsA("Humanoid") then
                v8 = l_CameraSubject_0.Torso;
            end;
        end;
    end;
end;
local function _(v20, v21) --[[ Line: 81 ]] --[[ Name: OnCharacterAdded ]]
    -- upvalues: v9 (copy)
    v9[v20] = v21;
end;
local function v25(v23) --[[ Line: 85 ]] --[[ Name: OnPlayersChildAdded ]]
    -- upvalues: v9 (copy)
    if v23:IsA("Player") then
        v23.CharacterAdded:connect(function(v24) --[[ Line: 87 ]]
            -- upvalues: v23 (copy), v9 (ref)
            v9[v23] = v24;
        end);
        if v23.Character then
            v9[v23] = v23.Character;
        end;
    end;
end;
local function v27(v26) --[[ Line: 96 ]] --[[ Name: OnPlayersChildRemoved ]]
    -- upvalues: v9 (copy)
    if v26:IsA("Player") then
        v9[v26] = nil;
    end;
end;
local function v30(v28) --[[ Line: 102 ]] --[[ Name: OnWorkspaceChanged ]]
    -- upvalues: v6 (ref), v7 (ref), v19 (copy)
    if v28 == "CurrentCamera" then
        local l_CurrentCamera_0 = workspace.CurrentCamera;
        if l_CurrentCamera_0 then
            v6 = l_CurrentCamera_0;
            if v7 then
                v7:disconnect();
            end;
            v7 = v6:GetPropertyChangedSignal("CameraSubject"):connect(v19);
            v19();
        end;
    end;
end;
v0.Update = function(_, v32) --[[ Line: 122 ]] --[[ Name: Update ]]
    -- upvalues: v13 (ref), v6 (ref), v4 (copy), v8 (ref), v9 (copy), v10 (ref), v12 (ref), l_abs_0 (copy), v11 (ref), l_new_0 (copy)
    if v13 then
        local l_CFrame_0 = v6.CFrame;
        local l_p_0 = v6.Focus.p;
        if v4 and v8 then
            l_p_0 = v8.CFrame.p;
        end;
        local l_Tagged_0 = game:GetService("CollectionService"):GetTagged("CamIgnore");
        for _, v37 in pairs(v9) do
            l_Tagged_0[#l_Tagged_0 + 1] = v37;
        end;
        for v38 = 1, #v10 do
            l_Tagged_0[#l_Tagged_0 + 1] = v10[v38];
        end;
        local l_v6_LargestCutoffDistance_0 = v6:GetLargestCutoffDistance(l_Tagged_0);
        local l_Magnitude_0 = (l_CFrame_0.p - l_p_0).Magnitude;
        if l_abs_0(l_Magnitude_0 - v12) > 0.001 then
            v11 = 0;
        end;
        local l_l_v6_LargestCutoffDistance_0_0 = l_v6_LargestCutoffDistance_0;
        if l_l_v6_LargestCutoffDistance_0_0 < v11 then
            l_l_v6_LargestCutoffDistance_0_0 = v11;
        end;
        if l_l_v6_LargestCutoffDistance_0_0 > 0 then
            v6.CFrame = l_CFrame_0 + l_CFrame_0.lookVector * l_l_v6_LargestCutoffDistance_0_0;
            v11 = l_l_v6_LargestCutoffDistance_0_0 - 0.3;
            if v11 < 0 then
                v11 = 0;
            end;
        end;
        v12 = l_Magnitude_0;
        if v32 and v32:GetShiftLock() and not v32:IsInFirstPerson() and v32:GetCameraActualZoom() < 1 then
            local l_lastSubjectPosition_0 = v32.lastSubjectPosition;
            if l_lastSubjectPosition_0 then
                v6.Focus = l_new_0(l_lastSubjectPosition_0);
                v6.CFrame = l_new_0(l_lastSubjectPosition_0 - 0.5 * v32:GetCameraLook(), l_lastSubjectPosition_0);
            end;
        end;
    end;
end;
workspace.Changed:connect(v30);
local l_CurrentCamera_1 = workspace.CurrentCamera;
if l_CurrentCamera_1 then
    v6 = l_CurrentCamera_1;
    if v7 then
        v7:disconnect();
    end;
    v7 = v6:GetPropertyChangedSignal("CameraSubject"):connect(v19);
    v19();
end;
l_Players_0.ChildRemoved:connect(v27);
l_Players_0.ChildAdded:connect(v25);
for _, v45 in pairs(l_Players_0:GetPlayers()) do
    v25(v45);
end;
return v0;