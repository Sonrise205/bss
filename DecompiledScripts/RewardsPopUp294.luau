local v0 = {};
local v1 = require(game.ReplicatedStorage.ClientStatCache);
local v2 = require(game.ReplicatedStorage.Amulets);
local v3 = nil;
local v4 = nil;
local v5 = nil;
local v6 = 0;
local v7 = nil;
local v8 = 0;
v0.Init = function(v9) --[[ Line: 23 ]] --[[ Name: Init ]]
    -- upvalues: v3 (ref), v5 (ref), v4 (ref), v8 (ref), v0 (copy), v7 (ref), v2 (copy)
    v3 = v9:WaitForChild("RewardsPopUp");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v3);
    v3.Visible = false;
    v5 = v3.Size;
    v4 = UDim2.new(0, 0, 0, 0);
    local v10 = false;
    v3.NoButton.MouseButton1Click:connect(function() --[[ Line: 42 ]]
        -- upvalues: v10 (ref), v8 (ref), v0 (ref), v7 (ref), v2 (ref)
        if v10 then
            return;
        elseif tick() - v8 < 0.5 then
            return;
        else
            v10 = true;
            v0.Close();
            if v7 then
                local v11 = require(game.ReplicatedStorage.Events);
                local v12 = v2.GetGroup(v7.Type);
                v11.ClientCall("ClientRejectAmulet", v12, v7.Type);
                v7 = nil;
            end;
            wait(0.2);
            v10 = false;
            return;
        end;
    end);
    local v13 = false;
    v3.YesButton.MouseButton1Click:connect(function() --[[ Line: 66 ]]
        -- upvalues: v13 (ref), v8 (ref), v7 (ref), v2 (ref), v0 (ref)
        if v13 then
            return;
        elseif tick() - v8 < 0.5 then
            return;
        else
            v13 = true;
            if v7 then
                if require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Equip the new amulet?", false) then
                    local v14 = require(game.ReplicatedStorage.Events);
                    local v15 = v2.GetGroup(v7.Type);
                    local v16 = v2.ModsDescription(v7);
                    v14.ClientCall("ClientAcceptAmulet", v15, v7.Type, v16);
                    v7 = nil;
                    v0.Close();
                end;
            else
                v0.Close();
            end;
            wait(0.2);
            v13 = false;
            return;
        end;
    end);
end;
v0.Close = function() --[[ Line: 116 ]] --[[ Name: Close ]]
    -- upvalues: v3 (ref), v4 (ref)
    if not v3 then
        return;
    else
        v3:TweenSize(v4, "Out", "Quint", 0.2, true, function(v17) --[[ Line: 120 ]]
            -- upvalues: v3 (ref)
            if v17 == Enum.TweenStatus.Completed then
                v3.Visible = false;
                return;
            else
                return;
            end;
        end);
        if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
            local l_GuiService_0 = game.GuiService;
            l_GuiService_0:RemoveSelectionGroup("AmuletGenSelect");
            l_GuiService_0.GuiNavigationEnabled = false;
            l_GuiService_0.SelectedObject = nil;
        end;
        return;
    end;
end;
v0.Show = function(v19, v20) --[[ Line: 143 ]] --[[ Name: Show ]]
    -- upvalues: v3 (ref), v6 (ref), v8 (ref), v4 (ref), v5 (ref), v2 (copy), v7 (ref), v1 (copy)
    if not v3 then
        return;
    else
        if not v20 then
            v20 = "Rewards:";
        end;
        local v21 = v6 + 1;
        v6 = v21;
        v8 = tick();
        v3.Size = v4;
        v3:TweenSize(v5, "Out", "Back", 0.35, true);
        v3.Title.Text = v20;
        local v22 = nil;
        local v23 = nil;
        for _, v25 in ipairs(v19) do
            if v25.Category == "Amulet" then
                if v2.Exists(v25.Type) then
                    v22 = v25;
                    v23 = v2.GetGroup(v22.Type);
                    break;
                else
                    error("invalid amulet");
                end;
            end;
        end;
        v7 = v22;
        local l_AmuletFrame_0 = v3.AmuletFrame;
        if v22 then
            l_AmuletFrame_0.Title.Text = v22.Type;
            local v27 = (v1:Get("Amulets") or {})[v23];
            if v27 then
                l_AmuletFrame_0.InfoOld.Text = v2.ModsDescription(v27);
            else
                l_AmuletFrame_0.InfoOld.Text = "None";
            end;
            l_AmuletFrame_0.InfoNew.Text = v2.ModsDescription(v22);
        else
            l_AmuletFrame_0.InfoOld.Text = "";
            l_AmuletFrame_0.InfoNew.Text = "";
        end;
        local v28 = require(game.ReplicatedStorage.ItemPackages);
        local v29 = require(game.ReplicatedStorage.NumberCommas);
        local v30 = require(game.ReplicatedStorage.EggTypes);
        local v31 = {};
        for _, v33 in ipairs(v19) do
            local v34 = true;
            if v33.Category == "Eggs" and v30.Get(v33.Type).Hidden then
                v34 = false;
            end;
            if v34 then
                table.insert(v31, v33);
            end;
        end;
        for v35, v36 in ipairs(v31) do
            local l_FirstChild_0 = v3.ItemFrame:FindFirstChild("Slot" .. v35);
            l_FirstChild_0.Visible = true;
            l_FirstChild_0.Icon.Image = v28.Icon(v36);
            l_FirstChild_0.Icon.Size = UDim2.new(0.05, 0, 0.05, 0);
            spawn(function() --[[ Line: 246 ]]
                -- upvalues: v35 (copy), v6 (ref), v21 (copy), v3 (ref), l_FirstChild_0 (copy)
                wait(0.15 * (v35 - 1));
                if v6 == v21 and v3.Visible then
                    l_FirstChild_0.Icon:TweenSize(UDim2.new(0.8, 0, 0.8, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 1, true);
                end;
            end);
            local v38 = nil;
            v38 = if v36.Amount then v36.Amount else 1;
            l_FirstChild_0.TextLabel.Text = "x" .. v29(v38);
            if v35 >= 4 then
                break;
            end;
        end;
        local v39 = #v31 + 1;
        while v39 <= 4 do
            v3.ItemFrame:FindFirstChild("Slot" .. v39).Visible = false;
            v39 = v39 + 1;
        end;
        v3.Visible = true;
        spawn(function() --[[ Line: 285 ]]
            -- upvalues: v3 (ref)
            wait(0.3);
            if not v3.Visible then
                return;
            else
                if require(game.ReplicatedStorage.Gui.GamepadUtil).UseGamepadUI() then
                    require(game.ReplicatedStorage.Gui.GamepadUtil).DisableCursor();
                    local l_GuiService_1 = game.GuiService;
                    l_GuiService_1.GuiNavigationEnabled = true;
                    l_GuiService_1:AddSelectionParent("AmuletGenSelect", v3);
                    v3.SelectionGroup = true;
                    l_GuiService_1.SelectedObject = v3.YesButton;
                end;
                return;
            end;
        end);
        return;
    end;
end;
return v0;