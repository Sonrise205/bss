local v0 = {};
local v1 = require(game.ReplicatedStorage.CameraTools);
local l_TweenService_0 = game:GetService("TweenService");
local v3 = require(game.ReplicatedStorage.XmasTreeTools);
local v4 = require(game.ReplicatedStorage.XmasOrnamentTypes);
local l_Init_0 = script:WaitForChild("Init");
local l_Update_0 = script:WaitForChild("Update");
local l_Close_0 = script:WaitForChild("Close");
local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
local l_ScreenGui_0 = l_LocalPlayer_0:WaitForChild("PlayerGui"):WaitForChild("ScreenGui");
local _ = l_LocalPlayer_0:WaitForChild("PlayerScripts");
local l_XmasTree_0 = l_ScreenGui_0:WaitForChild("XmasTree");
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_XmasTree_0);
local l_Scroller_0 = l_XmasTree_0:WaitForChild("Scroller");
local l_LeftButton_0 = l_Scroller_0:WaitForChild("LeftButton");
local l_RightButton_0 = l_Scroller_0:WaitForChild("RightButton");
local l_IndexLabel_0 = l_Scroller_0:WaitForChild("IndexLabel");
local l_OrnamentInfo_0 = l_XmasTree_0:WaitForChild("OrnamentInfo");
local l_SourceLabel_0 = l_OrnamentInfo_0:WaitForChild("SourceLabel");
local l_DescLabel_0 = l_OrnamentInfo_0:WaitForChild("DescLabel");
local l_NameLabel_0 = l_OrnamentInfo_0:WaitForChild("NameLabel");
local v20 = nil;
local l_CFrameValue_0 = Instance.new("CFrameValue");
local v22 = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local v23 = nil;
local v24 = v3.GetSlots();
local v25 = -1;
local v26 = {};
local function _(v27) --[[ Line: 68 ]] --[[ Name: shiftSlot ]]
    -- upvalues: v25 (ref), v24 (copy), v0 (copy)
    local v28 = v25 + v27;
    if v28 < 0 then
        v28 = v28 + #v24;
    end;
    v28 = math.floor((v28 - 1) % #v24) + 1;
    v0.ViewSlot(v28);
end;
l_LeftButton_0.MouseButton1Click:Connect(function(_) --[[ Line: 82 ]]
    -- upvalues: v25 (ref), v24 (copy), v0 (copy)
    local v31 = v25 + -1;
    if v31 < 0 then
        v31 = v31 + #v24;
    end;
    v31 = math.floor((v31 - 1) % #v24) + 1;
    v0.ViewSlot(v31);
end);
l_RightButton_0.MouseButton1Click:Connect(function(_) --[[ Line: 86 ]]
    -- upvalues: v25 (ref), v24 (copy), v0 (copy)
    local v33 = v25 + 1;
    if v33 < 0 then
        v33 = v33 + #v24;
    end;
    v33 = math.floor((v33 - 1) % #v24) + 1;
    v0.ViewSlot(v33);
end);
v0.ViewSlot = function(v34, v35) --[[ Line: 107 ]] --[[ Name: ViewSlot ]]
    -- upvalues: v25 (ref), l_IndexLabel_0 (copy), v24 (copy), v4 (copy), v3 (copy), l_SourceLabel_0 (copy), l_DescLabel_0 (copy), l_NameLabel_0 (copy), v23 (ref), l_TweenService_0 (copy), l_CFrameValue_0 (copy), v22 (copy), v1 (copy)
    if v34 == v25 then
        return;
    else
        v25 = v34;
        l_IndexLabel_0.Text = tostring(v34) .. " / " .. tostring(#v24);
        local v36 = v4.GetBySlotIndex(v34);
        local v37 = v3.LocalPlayerHasOrnament(v36.Name);
        local v38 = require(game.ReplicatedStorage.NPCs).Get(v36.Source);
        local v39 = nil;
        v39 = not v37 and v36.SourceHidden and "???" or if v38 then if v38.DisplayName then v38.DisplayName else v38.Name else v36.Source;
        l_SourceLabel_0.Text = "From: " .. v39;
        l_DescLabel_0.TextScaled = false;
        if v37 then
            l_NameLabel_0.Text = v36.Name;
            local v40 = v36.Desc .. "\n\n- Boosts -";
            local v41 = require(game.ReplicatedStorage.StatModifiers);
            for _, v43 in ipairs(v36.Buffs) do
                v40 = v40 .. "\n" .. v41.Description(v43);
            end;
            l_DescLabel_0.Text = v40 .. "\n";
            l_DescLabel_0.TextScaled = not l_DescLabel_0.TextFits;
        else
            l_NameLabel_0.Text = "???";
            if v39 == "???" then
                l_DescLabel_0.Text = "???";
            else
                l_DescLabel_0.Text = "Talk to " .. v39 .. " to learn more.";
            end;
        end;
        local l_CamCFrame_0 = v24[v34].CamCFrame;
        if not v35 then
            v23 = l_TweenService_0:Create(l_CFrameValue_0, v22, {
                Value = l_CamCFrame_0
            });
            v23:Play();
            return;
        else
            l_CFrameValue_0.Value = l_CamCFrame_0;
            v1.CFrame = l_CamCFrame_0;
            return;
        end;
    end;
end;
v0.Update = function(_, _) --[[ Line: 225 ]] --[[ Name: Update ]]
    -- upvalues: v1 (copy), l_CFrameValue_0 (copy)
    v1.CFrame = l_CFrameValue_0.Value;
end;
l_Init_0.OnInvoke = function(v47, v48) --[[ Line: 277 ]] --[[ Name: OnInvoke ]]
    -- upvalues: l_LocalPlayer_0 (ref), l_XmasTree_0 (copy), v24 (copy), v4 (copy), v3 (copy), v26 (ref), v1 (copy), v20 (ref), v25 (ref), v0 (copy)
    l_LocalPlayer_0 = v47;
    l_XmasTree_0.Visible = true;
    require(game.ReplicatedStorage.MenuTools).HideRoot();
    local v49 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
    if v49 then
        v49:Hide();
    end;
    for v50 = 1, #v24 do
        local v51 = v4.GetBySlotIndex(v50);
        if not v3.LocalPlayerHasOrnament(v51.Name) then
            local v52 = game.ReplicatedStorage.XmasTreeTools.BlankOrnament:Clone();
            v3.PlaceModelAtSlot(v52, v50);
            table.insert(v26, v52);
        end;
    end;
    v1.CameraType = "Scriptable";
    v20 = v48;
    v25 = -1;
    v0.ViewSlot(1, true);
    require(game.ReplicatedStorage.LocalCameraTools).DisablePlayerMovement();
    l_LocalPlayer_0:Move(Vector3.new(), true);
end;
l_Update_0.OnInvoke = function(v53, v54) --[[ Line: 338 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v20 (ref), v0 (copy)
    v20 = v54;
    return v0.Update(v53, v54);
end;
l_Close_0.OnInvoke = function(v55, _) --[[ Line: 352 ]] --[[ Name: OnInvoke ]]
    -- upvalues: v23 (ref), v26 (ref), l_XmasTree_0 (copy)
    local l_Character_0 = v55.Character;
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
    for _, v60 in ipairs(v26) do
        v60:Destroy();
    end;
    v26 = {};
    local v61 = require(game.ReplicatedStorage.Gui.PlayerActivesGui).GetActive();
    if v61 then
        v61:Reveal();
    end;
    require(game.ReplicatedStorage.MenuTools).ShowRoot();
    l_XmasTree_0.Visible = false;
end;