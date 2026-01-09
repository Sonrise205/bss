local v0 = {};
local v1 = require(game.ReplicatedStorage.CameraTools);
local l_TweenService_0 = game:GetService("TweenService");
local v3 = require(game.ReplicatedStorage.XmasTreeTools);
local _ = require(game.ReplicatedStorage.XmasOrnamentTypes);
local l_Init_0 = script:WaitForChild("Init");
local l_Update_0 = script:WaitForChild("Update");
local l_Close_0 = script:WaitForChild("Close");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local _ = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
local _ = l_LocalPlayer_0:WaitForChild("PlayerScripts");
local v11 = nil;
local l_CFrameValue_0 = Instance.new("CFrameValue");
local _ = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local v14 = nil;
local _ = v3.GetSlots();
local v16 = false;
v0.Update = function(_, _) --[[ Line: 74 ]] --[[ Name: Update ]]
    -- upvalues: v16 (ref), v1 (copy), l_CFrameValue_0 (copy)
    if v16 then
        v16 = false;
        return "Default";
    else
        v1.CFrame = l_CFrameValue_0.Value;
        return;
    end;
end;
l_Init_0.OnInvoke = function(v19, v20) --[[ Line: 89 ]] --[[ Name: OnInvoke ]]
    -- upvalues: l_LocalPlayer_0 (ref), v16 (ref), v1 (copy), v11 (ref), l_CFrameValue_0 (copy), v14 (ref), l_TweenService_0 (copy)
    l_LocalPlayer_0 = v19;
    v16 = false;
    require(game.ReplicatedStorage.Gui.GuiTools).HideAll();
    v1.CameraType = "Scriptable";
    v11 = v20;
    local l_DBCave_0 = workspace.Map.Buildings.DBCave;
    local l_Position_0 = l_DBCave_0.DBCamPos.Position;
    local l_Position_1 = l_DBCave_0.DBCamTarget.Position;
    local v24 = CFrame.new(l_Position_0, l_Position_1);
    l_CFrameValue_0.Value = v1.GetActiveCFrame();
    local v25 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    v14 = l_TweenService_0:Create(l_CFrameValue_0, v25, {
        Value = v24
    });
    v14:Play();
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    l_LocalPlayer_0:Move(Vector3.new(), true);
end;
l_Update_0.OnInvoke = function(v26, v27) --[[ Line: 162 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v11 (ref), v0 (copy)
    v11 = v27;
    return v0.Update(v26, v27);
end;
l_Close_0.OnInvoke = function(v28, _) --[[ Line: 173 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v14 (ref)
    local l_Character_0 = v28.Character;
    if l_Character_0 ~= nil then
        local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
        if l_Humanoid_0 then
            l_Humanoid_0:ChangeState(Enum.HumanoidStateType.PlatformStanding);
        end;
    end;
    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();
    if v14 ~= nil then
        v14:Cancel();
        v14 = nil;
    end;
    require(game.ReplicatedStorage.Gui.GuiTools).ShowAll();
end;