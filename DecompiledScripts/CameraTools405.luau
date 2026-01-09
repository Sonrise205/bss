local v0 = {
    Cutscenes = require(script.CameraCutScenes), 
    CameraType = "Custom", 
    CFrame = nil, 
    PlayerFrozen = false
};
local v1 = {};
v0.Init = function(v2) --[[ Line: 18 ]] --[[ Name: Init ]]
    -- upvalues: v1 (copy)
    local l_Children_0 = v2.Parent:WaitForChild("Controllers"):GetChildren();
    for _, v5 in ipairs(l_Children_0) do
        local v6 = {};
        for _, v8 in ipairs(v5:GetChildren()) do
            if v8:IsA("BindableFunction") then
                local l_CurrentCamera_0 = workspace.CurrentCamera;
                local l_LocalPlayer_0 = game.Players.LocalPlayer;
                v6[v8.Name] = function(v11) --[[ Line: 34 ]]
                    -- upvalues: v8 (copy), l_LocalPlayer_0 (copy), l_CurrentCamera_0 (copy)
                    v8:Invoke(l_LocalPlayer_0, l_CurrentCamera_0, v11);
                end;
            end;
        end;
        v1[v5.Name] = v6;
    end;
end;
v0.GetActiveCamState = function() --[[ Line: 48 ]] --[[ Name: GetActiveCamState ]]
    local l_LocalPlayer_1 = game:GetService("Players").LocalPlayer;
    if not l_LocalPlayer_1 then
        return nil;
    else
        return l_LocalPlayer_1.PlayerGui.Camera.CamState.Value;
    end;
end;
v0.SetActiveCamState = function(v13) --[[ Line: 59 ]] --[[ Name: SetActiveCamState ]]
    local l_LocalPlayer_2 = game:GetService("Players").LocalPlayer;
    if not l_LocalPlayer_2 then
        return nil;
    else
        l_LocalPlayer_2.PlayerGui.Camera.CamState.Value = v13;
        return;
    end;
end;
local v15 = 0;
v0.DisablePlayerMovement = function() --[[ Line: 76 ]] --[[ Name: DisablePlayerMovement ]]
    -- upvalues: v15 (ref), v0 (copy)
    v15 = v15 + 1;
    if v15 > 0 then
        if v15 == 1 then
            local l_LocalPlayer_3 = game:GetService("Players").LocalPlayer;
            if l_LocalPlayer_3 then
                local l_ControlScript_0 = l_LocalPlayer_3.PlayerScripts:FindFirstChild("ControlScript");
                if l_ControlScript_0 then
                    require(l_ControlScript_0.MasterControl):Disable();
                end;
            end;
        end;
        v0.PlayerFrozen = true;
    end;
end;
v0.EnablePlayerMovement = function() --[[ Line: 163 ]] --[[ Name: EnablePlayerMovement ]]
    -- upvalues: v15 (ref), v0 (copy)
    v15 = v15 - 1;
    if v15 <= 0 then
        v0.PlayerFrozen = false;
        local l_LocalPlayer_4 = game:GetService("Players").LocalPlayer;
        if l_LocalPlayer_4 then
            local l_ControlScript_1 = l_LocalPlayer_4.PlayerScripts:FindFirstChild("ControlScript");
            if l_ControlScript_1 then
                require(l_ControlScript_1.MasterControl):Enable();
            end;
        end;
    end;
end;
v0.EnableBlur = function(v20, v21) --[[ Line: 209 ]] --[[ Name: EnableBlur ]]
    local v22 = require(game.ReplicatedStorage.CameraBlur);
    local v23 = nil;
    if v21 then
        v23 = function() --[[ Line: 215 ]]
            -- upvalues: v21 (copy), v22 (copy), v23 (ref)
            v21();
            v22.RemoveCloseCallback(v23);
        end;
    end;
    v22.Enable(v20, v23);
end;
v0.DisableBlur = function(v24) --[[ Line: 226 ]] --[[ Name: DisableBlur ]]
    require(game.ReplicatedStorage.CameraBlur).Disable(v24);
end;
v0.Call = function(v25, v26, v27) --[[ Line: 233 ]] --[[ Name: Call ]]
    -- upvalues: v1 (copy)
    local v28 = v1[v25];
    if not v28 then
        return nil;
    else
        local v29 = v28[v26];
        if not v29 then
            return nil;
        else
            return v29(v27);
        end;
    end;
end;
v0.UpdateCutscenes = function() --[[ Line: 246 ]] --[[ Name: UpdateCutscenes ]]
    -- upvalues: v0 (copy)
    return v0.Cutscenes.Update();
end;
v0.GetActiveCamera = function() --[[ Line: 252 ]] --[[ Name: GetActiveCamera ]]
    return workspace.Camera;
end;
v0.GetActiveCFrame = function() --[[ Line: 256 ]] --[[ Name: GetActiveCFrame ]]
    return workspace.CurrentCamera.CFrame;
end;
return v0;