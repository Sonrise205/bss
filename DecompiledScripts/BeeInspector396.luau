local v0 = {};
local v1 = require(game.ReplicatedStorage.BeeStats);
local l_TweenService_0 = game:GetService("TweenService");
local v3 = require(game.ReplicatedStorage.Gui.MouseoverBox);
local v4 = require(game.ReplicatedStorage.NumberCommas);
local v5 = nil;
local v6 = nil;
local v7 = false;
local v8 = nil;
local v9 = 0;
local v10 = nil;
local v11 = nil;
local v12 = -1000;
local v13 = 1;
local v14 = false;
local v15 = nil;
local function _() --[[ Line: 37 ]] --[[ Name: getActiveBeeStats ]]
    -- upvalues: v10 (ref), v11 (ref), v0 (copy)
    if not v10 or not v11 then
        return nil;
    else
        return v0.GetBeeStats(v10, v11, false);
    end;
end;
local function _() --[[ Line: 46 ]] --[[ Name: getActiveBeequip ]]
    -- upvalues: v10 (ref), v11 (ref), v0 (copy), v1 (copy)
    local v17 = if v10 and v11 then v0.GetBeeStats(v10, v11, false) else nil;
    if not v17 then
        return nil;
    else
        return v1.GetBeequip(v17);
    end;
end;
v0.GetTargetCellModel = function() --[[ Line: 56 ]] --[[ Name: GetTargetCellModel ]]
    local l_Mouse_0 = game:GetService("Players").LocalPlayer:GetMouse();
    if l_Mouse_0 == nil then
        return;
    else
        l_Mouse_0.TargetFilter = game.Workspace:WaitForChild("Bees");
        local l_Target_0 = l_Mouse_0.Target;
        l_Target_0 = require(game.ReplicatedStorage.HoneycombTools).PartToCellModel(l_Target_0);
        if not l_Target_0 then
            return nil;
        else
            return l_Target_0;
        end;
    end;
end;
v0.GetBeeStats = function(v21, v22, v23) --[[ Line: 83 ]] --[[ Name: GetBeeStats ]]
    local v24 = require(game.ReplicatedStorage.ClientStatCache);
    local _ = nil;
    local v26 = {
        "Honeycomb", 
        "x" .. v21, 
        "y" .. v22
    };
    if v23 then
        return (v24:Update(v26));
    else
        return (v24:Get(v26));
    end;
end;
v0.CellModelToStats = function(v27, v28) --[[ Line: 101 ]] --[[ Name: CellModelToStats ]]
    -- upvalues: v0 (copy)
    if v27.CellType.Value == "Empty" then
        return nil;
    else
        local l_Value_0 = v27.CellX.Value;
        local l_Value_1 = v27.CellY.Value;
        return v0.GetBeeStats(l_Value_0, l_Value_1, v28);
    end;
end;
local v31 = {};
local v32 = false;
local function v35() --[[ Line: 122 ]] --[[ Name: cancelMutationAnimation ]]
    -- upvalues: v31 (ref)
    if v31 then
        for _, v34 in ipairs(v31) do
            v34:Cancel();
            v34:Destroy();
        end;
        v31 = {};
    end;
end;
local function v43(v36) --[[ Line: 134 ]] --[[ Name: animateMutation ]]
    -- upvalues: v32 (ref), v31 (ref)
    if v32 then
        return;
    else
        v32 = true;
        local l_TweenService_1 = game:GetService("TweenService");
        local v38 = {};
        local v39 = UDim2.new(0.25, 0, 0.354, 0);
        local v40 = UDim2.new(-0.203, 0, 0.354, 0);
        v36.Position = v39;
        table.insert(v38, (l_TweenService_1:Create(v36, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out, 0, false), {
            Position = v40
        })));
        v36.Rotation = -5;
        table.insert(v38, (l_TweenService_1:Create(v36, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            Rotation = 5
        })));
        for _, v42 in ipairs(v38) do
            v42:Play();
            table.insert(v31, v42);
        end;
        return;
    end;
end;
local v44 = {};
local v45 = false;
local function v48() --[[ Line: 185 ]] --[[ Name: cancelBeequipAnimation ]]
    -- upvalues: v44 (ref)
    if v44 then
        for _, v47 in ipairs(v44) do
            v47:Cancel();
            v47:Destroy();
        end;
        v44 = {};
    end;
end;
local function v58(v49) --[[ Line: 197 ]] --[[ Name: animateBeequip ]]
    -- upvalues: v45 (ref), v48 (copy), v44 (ref)
    if v45 then
        return;
    else
        v45 = true;
        v48();
        v44 = {};
        local l_TweenService_2 = game:GetService("TweenService");
        local v51 = UDim2.new(-0.15, 0, 0.559, 0);
        local v52 = UDim2.new(-0.45, 0, 0.559, 0);
        v49.Position = v51;
        local v53 = l_TweenService_2:Create(v49, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {
            Position = v52
        });
        v53:Play();
        table.insert(v44, v53);
        local v54 = UDim2.new(0.578, 0, 0.621, 0);
        local v55 = v54:Lerp(UDim2.new(0, 0, 0, 0), 0.05);
        v49.BeequipIcon.Size = v54;
        local v56 = TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
        local v57 = l_TweenService_2:Create(v49.BeequipIcon, v56, {
            Size = v55
        });
        v57:Play();
        table.insert(v44, v57);
        return;
    end;
end;
v0.UpdateStatBox = function(v59) --[[ Line: 272 ]] --[[ Name: UpdateStatBox ]]
    -- upvalues: v5 (ref), v0 (copy), v43 (copy), v35 (copy), v32 (ref), v1 (copy), v4 (copy), v45 (ref), v15 (ref), v48 (copy), v3 (copy), v10 (ref), v11 (ref), v58 (copy)
    if not v5 then
        return;
    elseif not v59 then
        v0.Close();
        return;
    else
        if v59.Mutas then
            local v60 = require(game.ReplicatedStorage.BeeStats.BeeMutations);
            for v61, v62 in pairs(v59.Mutas) do
                local v63 = v60.Description(v61, v62);
                v5.MutationFrame.MutationLabel.Text = v63;
                v5.MutationFrame.Visible = true;
                v43(v5.MutationFrame);
                break;
            end;
        else
            v35();
            v5.MutationFrame.Visible = false;
            v32 = false;
        end;
        v5.Action.Text = v59.Type .. " Bee (Lvl " .. v59.Lvl .. ")";
        local l_DescBackground_0 = v5.DescBackground;
        local v65 = require(game.ReplicatedStorage.BeeTypes):Get(v59.Type);
        if v1.HasTrait(v59, "Gifted") then
            v5.Thumbnail.Image = v65.GiftedThumbnail;
        else
            v5.Thumbnail.Image = v65.Thumbnail;
        end;
        local l_ColorAndRarity_0 = l_DescBackground_0:FindFirstChild("ColorAndRarity");
        l_ColorAndRarity_0.BackgroundColor3 = v65.ColorType3;
        l_ColorAndRarity_0.BorderColor3 = v65.ColorType3:lerp(Color3.new(), 0.5);
        l_ColorAndRarity_0.TextColor3 = v65.RarityColor3;
        local l_Rarity_0 = v65.Rarity;
        if v65.ColorType ~= "None" then
            l_Rarity_0 = v65.ColorType .. " " .. l_Rarity_0;
        else
            l_ColorAndRarity_0.BackgroundColor3 = v65.ColorType3:lerp(Color3.new(), 0.2);
        end;
        l_ColorAndRarity_0.Text = l_Rarity_0;
        local l_LevelBondReqs_0 = v1.LevelBondReqs;
        local l_Bond_0 = v59.Bond;
        if v59.Lvl > 1 then
            l_Bond_0 = l_Bond_0 - l_LevelBondReqs_0[v59.Lvl];
        end;
        if #l_LevelBondReqs_0 >= v59.Lvl + 1 then
            local v70 = l_LevelBondReqs_0[v59.Lvl + 1] - l_LevelBondReqs_0[v59.Lvl];
            local v71 = math.clamp(l_Bond_0 / v70, 0, 1);
            local l_BondBar_0 = l_DescBackground_0.BondBar;
            l_BondBar_0.FillBar.Size = UDim2.new(v71, 0, 1, 0);
            l_BondBar_0.TextLabel.Text = l_Bond_0 .. " / " .. v70;
        else
            local l_BondBar_1 = l_DescBackground_0.BondBar;
            l_BondBar_1.FillBar.Size = UDim2.new(1, 0, 1, 0);
            l_BondBar_1.TextLabel.Text = "Total: " .. l_Bond_0 .. " (Max Lvl)";
        end;
        local v74 = require(game.ReplicatedStorage.ClientStatCache);
        v74:Update("Modifiers");
        local v75 = v74:Get();
        local v76 = v1.GetMovespeed(v59, v75);
        local v77, v78 = v1.GetGatherAmounts(v59, v75, nil, true);
        local v79 = v1.GetConversionRate(v59, v75);
        local v80 = v1.GetConversionSpeed(v59, v75);
        l_DescBackground_0.MovespeedLabel.Text = math.floor(v76 * 100 + 0.5) / 100;
        l_DescBackground_0.GatherLabel.Text = v4((math.floor(v77.White * v78.White + 0.5))) .. " in " .. v65.GatherTime .. " Seconds";
        l_DescBackground_0.ConvertLabel.Text = v4(v79) .. " in " .. v80 .. " Seconds";
        local v81 = v1.GetMaxEnergy(v59, v75);
        local l_Energy_0 = v59.Energy;
        local v83 = nil;
        v83 = v81 > 100000 and 1 or math.clamp(l_Energy_0 / v81, 0, 1);
        local l_EnergyBar_0 = l_DescBackground_0.EnergyBar;
        l_EnergyBar_0.FillBar.Size = UDim2.new(v83, 0, 1, 0);
        if v81 > 100000 then
            l_EnergyBar_0.TextLabel.Text = "Unlimited";
        else
            l_EnergyBar_0.TextLabel.Text = l_Energy_0 .. " / " .. v81;
        end;
        local v85 = v1.GetAttack(v59, v75);
        local v86 = require(game.ReplicatedStorage.Utils.DecimalShorten);
        l_DescBackground_0.AttackLabel.Text = v86(v85);
        local l_BeequipsFrame_0 = v5.BeequipsFrame;
        local v88 = v1.GetBeequip(v59);
        if not v88 then
            l_BeequipsFrame_0.Visible = false;
            if v45 then
                v45 = false;
                if v15 then
                    for _, v90 in ipairs(v15) do
                        v90:Disconnect();
                    end;
                    v15 = nil;
                end;
                v48();
            end;
        else
            local l_v88_TypeDef_0 = v88:GetTypeDef();
            l_BeequipsFrame_0.BeequipIcon.Image = l_v88_TypeDef_0.Icon;
            l_BeequipsFrame_0.Visible = true;
            if not v45 then
                v15 = v3.Register(l_BeequipsFrame_0.BeequipIcon, function() --[[ Line: 520 ]]
                    -- upvalues: v10 (ref), v11 (ref), v0 (ref), v1 (ref)
                    local v92 = if v10 and v11 then v0.GetBeeStats(v10, v11, false) else nil;
                    local v93 = if not v92 then nil else v1.GetBeequip(v92);
                    if not v93 then
                        return nil;
                    else
                        return "  " .. v93:GetDisplayName();
                    end;
                end);
            end;
            v58(l_BeequipsFrame_0);
        end;
        if v59.Type == "Digital" then
            local v94 = require(game.ReplicatedStorage.ClientStatCache):Get();
            local v95 = nil;
            local v96 = nil;
            local v97 = require(game.ReplicatedStorage.DigitalBeeConstants);
            if v94 then
                local l_DBDrives_0 = v94.MiscInfo.DBDrives;
                if l_DBDrives_0 then
                    v95 = l_DBDrives_0.Recent;
                    v96 = {
                        RedDrive = l_DBDrives_0.Counts[v97.DRIVE_COUNT_INDICES.RedDrive], 
                        BlueDrive = l_DBDrives_0.Counts[v97.DRIVE_COUNT_INDICES.BlueDrive], 
                        WhiteDrive = l_DBDrives_0.Counts[v97.DRIVE_COUNT_INDICES.WhiteDrive], 
                        GlitchedDrive = l_DBDrives_0.Counts[v97.DRIVE_COUNT_INDICES.GlitchedDrive]
                    };
                end;
            end;
            if not v96 then
                v96 = {
                    RedDrive = 0, 
                    BlueDrive = 0, 
                    WhiteDrive = 0, 
                    GlitchedDrive = 0
                };
            end;
            local l_DriveFrame_0 = v5.DriveFrame;
            for v100, v101 in pairs(v96) do
                local l_l_DriveFrame_0_FirstChild_0 = l_DriveFrame_0:FindFirstChild(v100);
                l_l_DriveFrame_0_FirstChild_0.CountLbl.Text = "x" .. math.min(v101, 500);
                l_l_DriveFrame_0_FirstChild_0.BackgroundTransparency = v100 == v95 and 0 or 1;
            end;
            v5.DriveFrame.Visible = true;
            return;
        else
            v5.DriveFrame.Visible = false;
            return;
        end;
    end;
end;
v0.UpdateStatBoxToActiveSlot = function() --[[ Line: 581 ]] --[[ Name: UpdateStatBoxToActiveSlot ]]
    -- upvalues: v10 (ref), v11 (ref), v0 (copy)
    if not v10 or not v11 then
        return;
    else
        local v103 = v0.GetBeeStats(v10, v11, true);
        if v103 then
            v0.UpdateStatBox(v103);
        end;
        return;
    end;
end;
v0.MonitorBeeInSlot = function(v104, v105) --[[ Line: 596 ]] --[[ Name: MonitorBeeInSlot ]]
    -- upvalues: v10 (ref), v11 (ref), v9 (ref), v14 (ref), v12 (ref), v13 (ref), v0 (copy)
    if v10 == v104 and v11 == v105 then
        return;
    else
        local v106 = v9 + 1;
        v9 = v106;
        v10 = v104;
        v11 = v105;
        local function v108() --[[ Line: 610 ]] --[[ Name: infoupdate ]]
            -- upvalues: v14 (ref), v12 (ref), v13 (ref), v0 (ref), v10 (ref), v11 (ref)
            if not v14 and tick() - v12 > 20 then
                v14 = true;
                spawn(function() --[[ Line: 614 ]]
                    -- upvalues: v13 (ref), v12 (ref), v14 (ref)
                    v13 = require(game.ReplicatedStorage.Events).ClientCall("RetrieveCachedPlayerStat", "MaxBeeEnergy");
                    v12 = tick();
                    if not v13 then
                        v13 = 1;
                    end;
                    v14 = false;
                end);
            end;
            local v107 = v0.GetBeeStats(v10, v11, true);
            v0.UpdateStatBox(v107);
        end;
        v108();
        spawn(function() --[[ Line: 633 ]]
            -- upvalues: v106 (copy), v9 (ref), v108 (copy)
            while v106 == v9 do
                v108();
                wait(0.25);
            end;
        end);
        return;
    end;
end;
v0.Open = function() --[[ Line: 644 ]] --[[ Name: Open ]]
    -- upvalues: v7 (ref), v5 (ref), v8 (ref), l_TweenService_0 (copy), v6 (ref), v0 (copy)
    if v7 then
        return;
    else
        v7 = true;
        v5.Visible = true;
        if v8 then
            v8:Pause();
            v8:Destroy();
        end;
        v8 = l_TweenService_0:Create(v5, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = v6
        });
        v8:Play();
        if game:GetService("UserInputService").GamepadEnabled then
            game:GetService("ContextActionService"):BindAction("BeeStatsBoxGamepadButtonClose", function(_, v110, _) --[[ Line: 667 ]]
                -- upvalues: v7 (ref), v0 (ref)
                if v110 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v7 then
                    return Enum.ContextActionResult.Pass;
                else
                    v0.Close();
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
        end;
        return;
    end;
end;
v0.Close = function() --[[ Line: 677 ]] --[[ Name: Close ]]
    -- upvalues: v9 (ref), v11 (ref), v10 (ref), v5 (ref), v35 (copy), v32 (ref), v48 (copy), v45 (ref), v7 (ref), v8 (ref), l_TweenService_0 (copy)
    v9 = v9 + 1;
    v11 = nil;
    v10 = nil;
    v5.MutationFrame.Visible = false;
    v35();
    v32 = false;
    v5.BeequipsFrame.Visible = false;
    v48();
    v45 = false;
    v5.DriveFrame.Visible = false;
    v7 = false;
    if v8 then
        v8:Pause();
        v8:Destroy();
    end;
    v8 = l_TweenService_0:Create(v5, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 0, 0, 0)
    });
    v8.Completed:Connect(function(_) --[[ Line: 719 ]]
        -- upvalues: v5 (ref)
        v5.Visible = false;
    end);
    v8:Play();
    if game:GetService("UserInputService").GamepadEnabled then
        game:GetService("ContextActionService"):UnbindAction("BeeStatsBoxGamepadButtonClose");
    end;
end;
v0.Init = function(v113) --[[ Line: 758 ]] --[[ Name: Init ]]
    -- upvalues: v5 (ref), v6 (ref), v10 (ref), v11 (ref), v0 (copy), v1 (copy)
    v5 = v113:WaitForChild("BeeStats");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v5);
    v6 = v5.Size;
    v5:TweenSize(UDim2.new(0, 0, 0, 0), "Out", "Quint", 0, true, function(_) --[[ Line: 768 ]]

    end);
    v5.DriveFrame.Visible = false;
    v5.BeequipsFrame.BeequipIcon.MouseButton1Click:Connect(function() --[[ Line: 775 ]]
        -- upvalues: v10 (ref), v11 (ref), v0 (ref), v1 (ref)
        if not v10 or not v11 then
            return;
        else
            local v115 = v0.GetBeeStats(v10, v11, false);
            if not v115 then
                return;
            else
                local v116 = v1.GetBeequip(v115);
                if not v116 then
                    return;
                else
                    local v117 = require(game.ReplicatedStorage.ClientStatCache):Get();
                    if not v117 then
                        return;
                    else
                        local _ = require(game.ReplicatedStorage.Beequips).SearchForCaseEntry(v117, v116);
                        local v119 = require(game.ReplicatedStorage.Gui.BeequipMenus.BeequipMenuManager).GetByName("Beequip Case");
                        if not v119 then
                            warn(" there is no Beequip Menu Manager ");
                        end;
                        local l_Menu_0 = v119.Menu;
                        if not l_Menu_0 then
                            warn(" there is no bqMenu ");
                        end;
                        local l_BeequipInspector_0 = v119.BeequipInspector;
                        if not l_BeequipInspector_0 then
                            warn(" there is no bqInspector ");
                        end;
                        l_BeequipInspector_0:SetBeequipFile(v116);
                        local v122 = require(game.ReplicatedStorage.Gui.EggMenu).GetSingleton();
                        if v122 then
                            v122.Open();
                        end;
                        l_Menu_0.Open();
                        l_BeequipInspector_0:Toggle();
                        return;
                    end;
                end;
            end;
        end;
    end);
    v0.Close();
    v5.CloseOverlay.MouseButton1Click:connect(function() --[[ Line: 849 ]]
        -- upvalues: v0 (ref)
        v0.Close();
    end);
    v5.CloseButton.MouseButton1Click:connect(function() --[[ Line: 857 ]]
        -- upvalues: v0 (ref)
        v0.Close();
    end);
    local l_Mouse_1 = game.Players.LocalPlayer:GetMouse();
    local v124 = false;
    l_Mouse_1.Button1Down:connect(function() --[[ Line: 870 ]]
        -- upvalues: v124 (ref), v0 (ref)
        if v124 then
            return;
        else
            v124 = true;
            local v125 = v0.GetTargetCellModel();
            if v125 then
                local l_Value_2 = v125.CellX.Value;
                local l_Value_3 = v125.CellY.Value;
                if v0.GetBeeStats(l_Value_2, l_Value_3, true) then
                    v0.Open();
                    v0.MonitorBeeInSlot(l_Value_2, l_Value_3);
                end;
            end;
            wait(0.1);
            v124 = false;
            return;
        end;
    end);
end;
return v0;