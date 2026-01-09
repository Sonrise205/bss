local v0 = {};
local v1 = require(game.ReplicatedStorage.CameraTools);
local l_TweenService_0 = game:GetService("TweenService");
local v3 = require(game.ReplicatedStorage.XmasTreeTools);
local _ = require(game.ReplicatedStorage.XmasOrnamentTypes);
local l_Init_0 = script:WaitForChild("Init");
local l_Update_0 = script:WaitForChild("Update");
local l_Close_0 = script:WaitForChild("Close");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_ScreenGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
local _ = l_LocalPlayer_0:WaitForChild("PlayerScripts");
local l_XmasTree_0 = l_ScreenGui_0:WaitForChild("XmasTree");
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_XmasTree_0);
local l_Scroller_0 = l_XmasTree_0:WaitForChild("Scroller");
local _ = l_Scroller_0:WaitForChild("LeftButton");
local _ = l_Scroller_0:WaitForChild("RightButton");
local _ = l_Scroller_0:WaitForChild("IndexLabel");
local l_OrnamentInfo_0 = l_XmasTree_0:WaitForChild("OrnamentInfo");
local _ = l_OrnamentInfo_0:WaitForChild("SourceLabel");
local _ = l_OrnamentInfo_0:WaitForChild("DescLabel");
local _ = l_OrnamentInfo_0:WaitForChild("NameLabel");
local v20 = nil;
local l_CFrameValue_0 = Instance.new("CFrameValue");
local _ = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local v23 = nil;
local v24 = v3.GetSlots();
local v25 = false;
v0.Update = function(_, _) --[[ Line: 91 ]] --[[ Name: Update ]]
    -- upvalues: v25 (ref), v1 (copy), l_CFrameValue_0 (copy)
    if v25 then
        v25 = false;
        return "Default";
    else
        v1.CFrame = l_CFrameValue_0.Value;
        return;
    end;
end;
l_Init_0.OnInvoke = function(v28, v29) --[[ Line: 109 ]] --[[ Name: OnInvoke ]]
    -- upvalues: l_LocalPlayer_0 (ref), v25 (ref), v1 (copy), v20 (ref), v3 (copy), l_CFrameValue_0 (copy), v24 (copy), v23 (ref), l_TweenService_0 (copy)
    l_LocalPlayer_0 = v28;
    v25 = false;
    require(game.ReplicatedStorage.MenuTools).HideRoot();
    local v30 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
    if v30 then
        v30:Hide();
    end;
    require(game.ReplicatedStorage.Gui.TileDisplay).Hide();
    require(game.ReplicatedStorage.Activatables).HideButton();
    v1.CameraType = "Scriptable";
    v20 = v29;
    local v31 = v3.GetTree();
    l_CFrameValue_0.Value = CFrame.new(v31.AttachFarView.WorldPosition, v31.AttachCenter.WorldPosition);
    local l_Value_0 = script.ActiveSlot.Value;
    local v33 = v24[l_Value_0];
    local l_CamCFrame_0 = v24[l_Value_0].CamCFrame;
    spawn(function() --[[ Line: 165 ]]
        -- upvalues: v33 (copy), v23 (ref), l_TweenService_0 (ref), l_CFrameValue_0 (ref), l_CamCFrame_0 (copy), v3 (ref), v25 (ref)
        script.Sleighbells:Play();
        local v35 = script.SlotSparkles:Clone();
        v35.CFrame = v33.SlotCFrame;
        v35.Parent = workspace.Particles;
        local v36 = TweenInfo.new(1.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
        v23 = l_TweenService_0:Create(l_CFrameValue_0, v36, {
            Value = l_CamCFrame_0
        });
        v23:Play();
        wait(1.5);
        v35.Sparkles.Rate = 30;
        wait(0.4);
        script.XmasBell:Play();
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = v33.SlotCFrame.Position, 
            Radius = 8, 
            Color = Color3.fromRGB(239, 241, 150), 
            Dur = 0.9
        });
        wait(0.1);
        v3.LocalCreateActiveOrnamentModels();
        wait(1.7);
        v35:Destroy();
        v25 = true;
    end);
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    l_LocalPlayer_0:Move(Vector3.new(), true);
end;
l_Update_0.OnInvoke = function(v37, v38) --[[ Line: 230 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v20 (ref), v0 (copy)
    v20 = v38;
    return v0.Update(v37, v38);
end;
l_Close_0.OnInvoke = function(v39, _) --[[ Line: 244 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v23 (ref)
    local l_Character_0 = v39.Character;
    if l_Character_0 ~= nil then
        local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
        if l_Humanoid_0 then
            l_Humanoid_0:ChangeState(Enum.HumanoidStateType.PlatformStanding);
        end;
    end;
    require(game.ReplicatedStorage.LocalCameraTools).EnablePlayerMovement();
    if v23 ~= nil then
        v23:Cancel();
        v23 = nil;
    end;
    local v43 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
    if v43 then
        v43:Reveal();
    end;
    require(game.ReplicatedStorage.MenuTools).ShowRoot();
    require(game.ReplicatedStorage.Gui.TileDisplay).Show();
    require(game.ReplicatedStorage.Activatables).ShowButton();
end;