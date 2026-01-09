local v0 = {};
local v1 = require(game.ReplicatedStorage.OsTime);
local l_TweenService_0 = game:GetService("TweenService");
local l_UserInputService_0 = game:GetService("UserInputService");
local v4 = require(game.ReplicatedStorage.TimeString);
local v5 = require(game.ReplicatedStorage.ClientStatTools);
local function _() --[[ Line: 15 ]] --[[ Name: makeProtoTile ]]
    local l_Frame_0 = Instance.new("Frame");
    l_Frame_0.Name = "IconObjTile";
    l_Frame_0.BackgroundColor3 = Color3.fromRGB(35, 35, 35);
    l_Frame_0.BackgroundTransparency = 1;
    l_Frame_0.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_0.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_0.BorderSizePixel = 0;
    local l_Frame_1 = Instance.new("Frame");
    l_Frame_1.Name = "BG";
    l_Frame_1.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
    l_Frame_1.BackgroundTransparency = 0;
    l_Frame_1.AnchorPoint = Vector2.new(0.5, 0.5);
    l_Frame_1.Position = UDim2.new(0.5, 0, 0.5, 0);
    l_Frame_1.Size = UDim2.new(1, 0, 1, 0);
    l_Frame_1.Parent = l_Frame_0;
    l_Frame_1.BorderSizePixel = 0;
    l_Frame_1.ClipsDescendants = true;
    local l_Frame_2 = Instance.new("Frame");
    l_Frame_2.Name = "Bar";
    l_Frame_2.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    l_Frame_2.BackgroundTransparency = 0.5;
    l_Frame_2.AnchorPoint = Vector2.new(0.5, 1);
    l_Frame_2.Position = UDim2.new(0.5, 0, 1, 0);
    l_Frame_2.Parent = l_Frame_1;
    l_Frame_2.Size = UDim2.new(1, 0, 0, 0);
    l_Frame_2.BorderSizePixel = 0;
    local l_ImageButton_0 = Instance.new("ImageButton");
    l_ImageButton_0.Name = "IconObj";
    l_ImageButton_0.Parent = l_Frame_1;
    l_ImageButton_0.BackgroundTransparency = 1;
    l_ImageButton_0.ImageTransparency = 0;
    l_ImageButton_0.AnchorPoint = Vector2.new(0.5, 0.5);
    l_ImageButton_0.Position = UDim2.new(0.5, 0, 0.5, 0);
    l_ImageButton_0.Size = UDim2.new(1, 0, 1, 0);
    l_ImageButton_0.ImageTransparency = 0.1;
    l_ImageButton_0.BorderSizePixel = 0;
    local l_TextLabel_0 = Instance.new("TextLabel");
    l_TextLabel_0.Name = "CooldownObj";
    l_TextLabel_0.Text = "";
    l_TextLabel_0.AnchorPoint = Vector2.new(1, 1);
    l_TextLabel_0.TextSize = 10;
    l_TextLabel_0.Size = UDim2.new(1, 0, 0.2, 0);
    l_TextLabel_0.Position = UDim2.new(0.04, 0, 1, 0);
    l_TextLabel_0.Parent = l_Frame_1;
    l_TextLabel_0.TextXAlignment = Enum.TextXAlignment.Left;
    l_TextLabel_0.TextYAlignment = Enum.TextYAlignment.Bottom;
    l_TextLabel_0.BackgroundTransparency = 1;
    l_TextLabel_0.BorderSizePixel = 0;
    l_TextLabel_0.Font = "Highway";
    l_TextLabel_0.TextColor3 = Color3.new(0.95, 0.95, 0.95);
    l_TextLabel_0.TextStrokeTransparency = 0.25;
    local l_TextLabel_1 = Instance.new("TextLabel");
    l_TextLabel_1.Name = "CountObj";
    l_TextLabel_1.Text = "";
    l_TextLabel_1.AnchorPoint = Vector2.new(1, 1);
    l_TextLabel_1.TextSize = 10;
    l_TextLabel_1.Size = UDim2.new(1, 0, 0.2, 0);
    l_TextLabel_1.Position = UDim2.new(0.96, 0, 1, 0);
    l_TextLabel_1.Parent = l_Frame_1;
    l_TextLabel_1.TextXAlignment = Enum.TextXAlignment.Right;
    l_TextLabel_1.TextYAlignment = Enum.TextYAlignment.Bottom;
    l_TextLabel_1.BackgroundTransparency = 1;
    l_TextLabel_1.BorderSizePixel = 0;
    l_TextLabel_1.Font = "Highway";
    l_TextLabel_1.TextColor3 = Color3.new(0.95, 0.95, 0.95);
    l_TextLabel_1.TextStrokeTransparency = 0.25;
    return l_Frame_0;
end;
local v13 = script.ProtoTile:Clone();
v13.AutoButton.Visible = false;
local v101 = {
    SetIconObjImage = function(v14, v15) --[[ Line: 109 ]]
        v14.IconObj.Image = v15;
    end, 
    SetIconObjColor = function(v16, v17) --[[ Line: 128 ]]
        v16.IconObj.ImageColor3 = v17;
    end, 
    SetIconObjTransparency = function(v18, v19) --[[ Line: 132 ]]
        v18.IconObj.ImageTransparency = v19;
    end, 
    CalibrateCooldownObjSize = function(v20) --[[ Line: 136 ]]
        local l_CooldownObj_0 = v20.CooldownObj;
        local v22 = string.len(l_CooldownObj_0.Text);
        if v22 > 3 then
            l_CooldownObj_0.TextSize = v20.Grid.TextSize / (math.pow(v22 - 3, 0.8) / 3 + 1);
            return;
        else
            l_CooldownObj_0.TextSize = v20.Grid.TextSize;
            return;
        end;
    end, 
    Destroy = function(v23) --[[ Line: 188 ]]
        if not v23.Alive then
            return;
        else
            v23.Alive = false;
            if v23.PA then
                v23.PA.Tile = nil;
                v23.PA = nil;
            end;
            v23.CDInstances = -1;
            v23.AutoPressID = -1;
            v23.Obj:Destroy();
            if v23.HotkeyActionTag then
                game:GetService("ContextActionService"):UnbindAction(v23.HotkeyActionTag);
                v23.HotkeyActionTag = nil;
            end;
            return;
        end;
    end, 
    SetMouseoverDesc = function(_, _) --[[ Line: 231 ]]

    end, 
    IsInWorkspace = function(v26) --[[ Line: 249 ]]
        if not v26.Obj then
            return false;
        else
            local l_Parent_0 = v26.Obj.Parent;
            while true do
                if l_Parent_0 ~= nil then
                    if l_Parent_0.Name == "ScreenGui" then
                        return true;
                    else
                        l_Parent_0 = l_Parent_0.Parent;
                    end;
                else
                    return false;
                end;
            end;
        end;
    end, 
    ActivatePlayerActive = function(v28) --[[ Line: 271 ]]
        local v29, v30 = v28.PA:CanActivate();
        if v29 then
            v28.PA:ClientActivate();
            return true;
        else
            return false, v30;
        end;
    end, 
    Click = function(v31) --[[ Line: 284 ]]
        if not v31.PA then
            return;
        else
            if v31.PA.CanAutoPress then
                v31:SetAutoPress(false);
            end;
            v31:ActivatePlayerActive();
            return;
        end;
    end, 
    SetAutoPress = function(v32, v33) --[[ Line: 333 ]]
        if v32.AutoPress == v33 then
            return;
        else
            v32.AutoPress = v33;
            local v34 = v32.AutoPressID + 1;
            v32.AutoPressID = v34;
            local l_AutoButton_0 = v32.Obj.AutoButton;
            if v33 then
                l_AutoButton_0.ImageColor3 = Color3.fromRGB(135, 255, 122);
                l_AutoButton_0.ImageTransparency = 0.2;
                l_AutoButton_0.AutoButton.TextTransparency = 0;
                l_AutoButton_0.AutoButton.Text = "  AUTO: ON  ";
                spawn(function() --[[ Line: 354 ]]
                    -- upvalues: v32 (copy), v34 (copy)
                    while v32.AutoPressID == v34 do
                        local v36, v37 = v32.PA:CanActivate();
                        if not v36 then
                            local v38 = nil;
                            v38 = if v37 then math.max(0.05, v37) else 0.1;
                            wait(v38);
                        else
                            break;
                        end;
                    end;
                    while v32.AutoPressID == v34 do
                        local v39, v40 = v32:ActivatePlayerActive();
                        local v41 = nil;
                        v41 = if v39 then v32.PA.Cooldown + 0.1 else if v40 then math.max(0.05, v40) else 0.1;
                        wait(v41);
                    end;
                end);
                return;
            else
                l_AutoButton_0.ImageColor3 = Color3.fromRGB(204, 95, 98);
                l_AutoButton_0.ImageTransparency = 0.5;
                l_AutoButton_0.AutoButton.TextTransparency = 0.5;
                l_AutoButton_0.AutoButton.Text = " AUTO: OFF ";
                return;
            end;
        end;
    end, 
    Pop = function(v42) --[[ Line: 414 ]]
        if not v42:IsInWorkspace() then
            return;
        else
            local l_Obj_0 = v42.Obj;
            l_Obj_0.Size = UDim2.new(0.6, 0, 0.6, 0);
            l_Obj_0:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
            return;
        end;
    end, 
    SetBarPercent = function(v44, v45) --[[ Line: 436 ]]
        v44.FillBarObj.Size = UDim2.new(1, 0, v45, 0);
    end, 
    CancelBarTween = function(v46, v47) --[[ Line: 444 ]]
        if not v46.BarTween then
            return;
        else
            v46.BarTween:Cancel();
            v46.FillBarObj.Size = UDim2.new(1, 0, v47 or 1, 0);
            v46.BarTween = nil;
            return;
        end;
    end, 
    UpdateColor = function(v48) --[[ Line: 455 ]]
        local v49 = nil;
        local v50 = nil;
        if v48.Phase == "Inactive" then
            if v48.Grid and v48.Grid.Highlighted then
                v49 = Color3.fromRGB(0, 150, 0);
                v50 = Color3.fromRGB(0, 130, 0);
            else
                v49 = Color3.fromRGB(150, 150, 150);
                v50 = Color3.fromRGB(130, 130, 130);
            end;
        elseif v48.Grid and v48.Grid.Highlighted then
            v49 = Color3.fromRGB(0, 220, 0);
            v50 = Color3.fromRGB(0, 255, 0);
        else
            v49 = Color3.fromRGB(200, 200, 200);
            v50 = Color3.fromRGB(255, 255, 255);
        end;
        v48.BorderObj.ImageColor3 = v49;
        v48.StageObj.BackgroundColor3 = v50;
    end, 
    InitToInactive = function(v51, v52) --[[ Line: 499 ]]
        v51:CancelBarTween(v52);
        if v51.Phase == "Inactive" then
            return;
        else
            v51.Phase = "Inactive";
            v51:SetIconObjTransparency(0.5);
            v51:UpdateColor();
            return;
        end;
    end, 
    InitToActive = function(v53) --[[ Line: 520 ]]
        if v53.Phase == "Active" then
            return;
        else
            v53.Phase = "Active";
            v53:UpdateColor();
            v53.CanAfford = true;
            v53:Pop();
            v53:SetIconObjTransparency(0);
            v53:SetBarPercent(0);
            v53.CooldownObj.TextTransparency = 1;
            return;
        end;
    end, 
    ResolvePhase = function(v54, v55) --[[ Line: 550 ]]
        local l_PA_0 = v54.PA;
        if not l_PA_0 then
            return "Inactive";
        else
            if not v55 then
                local v57, v58 = l_PA_0:IsOnCooldown();
                if v57 then
                    return "Inactive", v58;
                end;
            end;
            if not l_PA_0:CanAfford() then
                return "Inactive";
            else
                return "Active";
            end;
        end;
    end, 
    InitCooldown = function(v59, v60, v61) --[[ Line: 604 ]]
        -- upvalues: v1 (copy), l_TweenService_0 (copy), v4 (copy)
        local l_PA_1 = v59.PA;
        if l_PA_1 and (not l_PA_1.Cooldown or l_PA_1.Coolown == 0) then
            return;
        else
            if not v60 then
                v60 = v59.PA.LastUseTime or 0;
            end;
            if not v61 then
                v61 = v59.PA.Cooldown;
            end;
            local l_FillBarObj_0 = v59.FillBarObj;
            local v64 = v1() - v60;
            if v61 <= v64 then
                return;
            else
                v59.TimerStart = v60;
                v59.TimerDur = v61;
                local v65 = v61 - v64;
                local v66 = v65 / v61;
                v59:InitToInactive();
                local v67 = v59.CDInstances + 1;
                v59.CDInstance = v67;
                l_FillBarObj_0.Size = UDim2.new(1, 0, v66, 0);
                local v68 = TweenInfo.new(v65, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
                local v69 = l_TweenService_0:Create(l_FillBarObj_0, v68, {
                    Size = UDim2.new(1, 0, 0, 0)
                });
                v59.BarTween = v69;
                v69.Completed:Connect(function(v70) --[[ Line: 667 ]]
                    -- upvalues: v59 (copy), v67 (copy), v69 (copy)
                    if v59.CDInstance ~= v67 then
                        return;
                    else
                        if v70 == Enum.PlaybackState.Completed and v59:ResolvePhase(true) == "Active" then
                            v59:InitToActive();
                        end;
                        if v59.BarTween == v69 then
                            v59.BarTween = nil;
                        end;
                        return;
                    end;
                end);
                v69:Play();
                spawn(function() --[[ Line: 697 ]]
                    -- upvalues: v59 (copy), v67 (copy), v65 (copy), v4 (ref)
                    if v59.CDInstance ~= v67 then
                        return;
                    else
                        v59.CooldownObj.TextTransparency = 0;
                        local l_v65_0 = v65;
                        while true do
                            if l_v65_0 > 0 then
                                v59.CooldownObj.Text = v4(l_v65_0);
                                wait((math.min(1, l_v65_0)));
                                l_v65_0 = l_v65_0 - 1;
                                if v59.CDInstance ~= v67 then
                                    return;
                                end;
                            else
                                v59.CooldownObj.Text = "";
                                return;
                            end;
                        end;
                    end;
                end);
                return;
            end;
        end;
    end, 
    ResolveCount = function(v72) --[[ Line: 728 ]]
        -- upvalues: v5 (copy)
        local l_PA_2 = v72.PA;
        local v74 = true;
        if l_PA_2.CountFetch then
            local v75 = l_PA_2.CountFetch();
            v72.CountObj.Visible = true;
            v72.CountObj.Text = "x" .. v75;
            if v75 == 0 then
                v74 = false;
            end;
        else
            v72.CountObj.Visible = false;
        end;
        if v74 and l_PA_2.Cost and not v5.HasItem(l_PA_2.Cost) then
            v74 = false;
        end;
        if v74 ~= v72.CanAfford then
            v72.CanAfford = v74;
            if v74 then
                v72:InitCooldown();
                return v74;
            else
                v72:InitToInactive();
            end;
        end;
        return v74;
    end, 
    ClientLoad = function(v76) --[[ Line: 791 ]]
        if v76.PA then
            v76.PA:ClientLoad();
        end;
    end, 
    Refresh = function(v77) --[[ Line: 799 ]]
        local _ = v77.PA;
        v77:InitToActive();
        v77:InitCooldown();
        v77:ResolveCount();
    end, 
    InitToHotkey = function(v79, v80) --[[ Line: 818 ]]
        -- upvalues: l_UserInputService_0 (copy)
        if not l_UserInputService_0.KeyboardEnabled then
            v79.HotkeyObj.Visible = false;
            return;
        else
            if not v79.HotkeyActionTag then
                v79.HotkeyActionTag = tostring(v79) .. "Hotkey";
            end;
            if v79.Hotkey == v80 then
                return;
            else
                v79.Hotkey = v80;
                local l_ContextActionService_0 = game:GetService("ContextActionService");
                l_ContextActionService_0:UnbindAction(v79.HotkeyActionTag);
                v79.HotkeyObj.Text = "[" .. l_UserInputService_0:GetStringForKeyCode(v80) .. "]";
                v79.HotkeyObj.Visible = true;
                local v82 = false;
                l_ContextActionService_0:BindAction(v79.HotkeyActionTag, function(_, v84, _) --[[ Line: 847 ]]
                    -- upvalues: v82 (ref), v79 (copy)
                    if v84 ~= Enum.UserInputState.Begin then
                        return Enum.ContextActionResult.Pass;
                    elseif v82 then
                        return Enum.ContextActionResult.Pass;
                    else
                        if v79.Alive and v79.PA then
                            v79:Click();
                        end;
                        wait(0.03333333333333333);
                        v82 = false;
                        return;
                    end;
                end, false, v80);
                return;
            end;
        end;
    end, 
    InitToGamepadHotkey = function(v86, v87) --[[ Line: 866 ]]
        -- upvalues: l_UserInputService_0 (copy)
        v86.HotkeyObj.Visible = false;
        if not v86.HotkeyActionTag then
            v86.HotkeyActionTag = tostring(v86) .. "Hotkey" .. l_UserInputService_0:GetStringForKeyCode(v87);
        end;
        if v86.Hotkey == v87 then
            return;
        else
            v86.Hotkey = v87;
            local l_GamepadHotkey_0 = v86.Obj.Stage.GamepadHotkey;
            l_GamepadHotkey_0.Image = game.UserInputService:GetImageForKeyCode(v87);
            l_GamepadHotkey_0.Visible = true;
            local l_ContextActionService_1 = game:GetService("ContextActionService");
            l_ContextActionService_1:UnbindAction(v86.HotkeyActionTag);
            local v90 = false;
            l_ContextActionService_1:BindAction(v86.HotkeyActionTag, function(_, v92, _) --[[ Line: 900 ]]
                -- upvalues: v90 (ref), v86 (copy)
                if v92 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif v90 then
                    return Enum.ContextActionResult.Pass;
                else
                    if v86.Alive and v86.PA then
                        v86:Click();
                    end;
                    wait(0.03333333333333333);
                    v90 = false;
                    return;
                end;
            end, false, v87);
            return;
        end;
    end, 
    InitToPlayerAction = function(v94, v95) --[[ Line: 926 ]]
        if v94.PA then
            if v94.PA == v95 then
                v94:Refresh();
                return;
            else
                v94.PA.Tile = nil;
            end;
        end;
        v94.PA = v95;
        if v95.Tile ~= nil then
            if v95.Tile.Grid then
                v95.Tile.Grid:RemoveTile(v95.Tile);
            else
                v95.Tile:Destroy();
            end;
        end;
        v95.Tile = v94;
        if v95.CanAutoPress then
            v94.Obj.AutoButton.Visible = true;
        end;
        v94:SetIconObjImage(v95.Icon);
        v95:ClientLoad();
    end, 
    UpdateCooldown = function(v96) --[[ Line: 991 ]]
        local l_PA_4 = v96.PA;
        local v98 = l_PA_4.Cooldown or 0;
        local _ = (l_PA_4.LastUseTime or 0) + v98;
    end, 
    Update = function(_) --[[ Line: 1014 ]]

    end
};
v0.new = function(v102) --[[ Line: 1023 ]] --[[ Name: new ]]
    -- upvalues: v13 (copy), v101 (copy)
    if typeof(v102) == "string" then
        v102 = require(game.ReplicatedStorage.PlayerActives).Get(v102);
        if not v102 then
            return nil;
        end;
    end;
    local v103 = v13:Clone();
    local v104 = {
        PA = nil, 
        Alive = true, 
        Phase = "Init", 
        CanAfford = true, 
        Type = nil, 
        Tag = nil, 
        Grid = nil, 
        Obj = v103, 
        SlotX = nil, 
        SlotY = nil, 
        SlotId = nil, 
        TimerStart = nil, 
        TimerDur = nil, 
        StartTouchTime = 0, 
        EndTouchTime = 0, 
        AutoPress = false, 
        AutoPressID = 0, 
        CDInstances = 0, 
        StageObj = v103.Stage, 
        FillBarObj = v103.Stage.FillBar, 
        CooldownObj = v103.Stage.TextCooldown, 
        CountObj = v103.Stage.TextCount, 
        IconObj = v103.Stage.IconLabel, 
        BorderObj = v103.Border, 
        HotkeyObj = v103.Stage.TextHotkey
    };
    for v105, v106 in pairs(v101) do
        v104[v105] = v106;
    end;
    v104:InitToPlayerAction(v102);
    v104.BorderObj.MouseButton1Down:Connect(function() --[[ Line: 1097 ]]
        -- upvalues: v104 (copy)
        v104.StartTouchTime = time();
    end);
    v104.BorderObj.MouseButton1Click:Connect(function() --[[ Line: 1105 ]]
        -- upvalues: v104 (copy)
        v104.EndTouchTime = time();
        v104:Click();
    end);
    v104.Obj.AutoButton.AutoButton.MouseButton1Click:Connect(function() --[[ Line: 1113 ]]
        -- upvalues: v104 (copy)
        v104:SetAutoPress(not v104.AutoPress);
    end);
    return v104;
end;
return v0;