local v0 = require(game.ReplicatedStorage.CameraTools);
local l_ContextActionService_0 = game:GetService("ContextActionService");
local l_Parent_0 = script.Parent;
local v3 = "Default";
local l_Controllers_0 = l_Parent_0:WaitForChild("Controllers");
local v5 = false;
local function v7(v6) --[[ Line: 17 ]] --[[ Name: setPlayerFrozen ]]
    -- upvalues: v5 (ref), l_ContextActionService_0 (copy)
    if v5 == v6 then
        return;
    else
        v5 = v6;
        if v6 then
            l_ContextActionService_0:BindAction("freezeMovement", function() --[[ Line: 40 ]]
                return Enum.ContextActionResult.Sink;
            end, false, unpack(Enum.PlayerActions:GetEnumItems()));
            return;
        else
            l_ContextActionService_0:UnbindAction("freezeMovement");
            return;
        end;
    end;
end;
local function v17() --[[ Line: 61 ]] --[[ Name: updateCameraController ]]
    -- upvalues: l_Parent_0 (copy), v3 (ref), l_Controllers_0 (copy)
    local l_CurrentCamera_0 = workspace.CurrentCamera;
    local l_LocalPlayer_0 = game.Players.LocalPlayer;
    if l_LocalPlayer_0 == nil then
        return;
    else
        local l_Value_0 = l_Parent_0.CamState.Value;
        local v11 = "Update";
        if l_Value_0 ~= v3 then
            local l_l_Controllers_0_FirstChild_0 = l_Controllers_0:FindFirstChild(v3);
            if l_l_Controllers_0_FirstChild_0 ~= nil then
                local l_Close_0 = l_l_Controllers_0_FirstChild_0:FindFirstChild("Close");
                if l_Close_0 ~= nil then
                    l_Close_0:Invoke(l_LocalPlayer_0, l_CurrentCamera_0);
                end;
            end;
            v3 = l_Value_0;
            v11 = "Init";
        end;
        local l_l_Controllers_0_FirstChild_1 = l_Controllers_0:FindFirstChild(v3);
        if l_l_Controllers_0_FirstChild_1 == nil then
            l_Parent_0.CamState.Value = "Default";
            return;
        else
            local l_l_l_Controllers_0_FirstChild_1_FirstChild_0 = l_l_Controllers_0_FirstChild_1:FindFirstChild(v11);
            if l_l_l_Controllers_0_FirstChild_1_FirstChild_0 == nil then
                return;
            else
                local v16 = l_l_l_Controllers_0_FirstChild_1_FirstChild_0:Invoke(l_LocalPlayer_0, l_CurrentCamera_0);
                if v16 ~= nil then
                    l_Parent_0.CamState.Value = v16;
                end;
                return;
            end;
        end;
    end;
end;
local function v20() --[[ Line: 107 ]] --[[ Name: updateCameraCFrame ]]
    -- upvalues: v0 (copy), v7 (copy)
    local l_CurrentCamera_1 = workspace.CurrentCamera;
    local v19 = v0.Cutscenes.Update();
    if v19 then
        l_CurrentCamera_1.CameraType = "Scriptable";
        l_CurrentCamera_1.CoordinateFrame = v19;
        v7(true);
        return;
    else
        l_CurrentCamera_1.CameraType = v0.CameraType;
        if v0.CameraType == "Scriptable" and v0.CFrame then
            l_CurrentCamera_1.CoordinateFrame = v0.CFrame;
        end;
        v7(v0.PlayerFrozen);
        return;
    end;
end;
require(game.ReplicatedStorage.LocalCameraTools).Init(script);
while wait() do
    v17();
    v20();
end;