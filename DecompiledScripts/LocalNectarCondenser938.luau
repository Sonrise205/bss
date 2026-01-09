local v0 = {
    NECTAR_COST = 43200, 
    USE_COOLDOWN = 5
};
local v1 = nil;
local v2 = nil;
local v3 = {
    Refreshing = Color3.fromRGB(42, 193, 90), 
    Motivating = Color3.fromRGB(165, 60, 240), 
    Invigorating = Color3.fromRGB(240, 60, 60), 
    Satisfying = Color3.fromRGB(228, 137, 240), 
    Comforting = Color3.fromRGB(93, 157, 240)
};
v0.SetModelToNectarType = function(v4, v5) --[[ Line: 22 ]] --[[ Name: SetModelToNectarType ]]
    -- upvalues: v3 (copy)
    local l_FirstChild_0 = game.Workspace.Toys:FindFirstChild("Nectar Condenser");
    if not l_FirstChild_0 then
        return;
    else
        local v7 = require(game.ReplicatedStorage.NectarTypes).GetType(v4);
        if not v7 then
            return;
        else
            local l_l_FirstChild_0_FirstChild_0 = l_FirstChild_0:FindFirstChild("FluidModel", true);
            if l_l_FirstChild_0_FirstChild_0 then
                l_l_FirstChild_0_FirstChild_0.Color = v3[v4];
            end;
            local l_l_FirstChild_0_FirstChild_1 = l_FirstChild_0:FindFirstChild("NectarIcon", true);
            if l_l_FirstChild_0_FirstChild_1 then
                l_l_FirstChild_0_FirstChild_1.ImageColor3 = v7.Color;
                l_l_FirstChild_0_FirstChild_1.Image = v7.Icon;
            end;
            if v5 then
                local v10 = l_FirstChild_0.Platform.Position + Vector3.new(0, 3, 0, 0);
                local l_WorldPosition_0 = l_FirstChild_0:FindFirstChild("NectarPos", true).WorldPosition;
                require(game.ReplicatedStorage.Gui.ScreenParticles).DrawNectar(v4, v10, 43200, l_WorldPosition_0);
            end;
            return;
        end;
    end;
end;
v0.Init = function() --[[ Line: 54 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    local v12 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v12 then
        return;
    else
        local l_LastNectarCondenserType_0 = v12.MiscInfo.LastNectarCondenserType;
        if not l_LastNectarCondenserType_0 then
            return;
        else
            v0.SetModelToNectarType(l_LastNectarCondenserType_0, false);
            return;
        end;
    end;
end;
v0.OpenGui = function() --[[ Line: 67 ]] --[[ Name: OpenGui ]]
    -- upvalues: v1 (ref), v2 (ref), v0 (copy)
    if v1 then
        return;
    else
        v1 = script.NectarCondenserGui:Clone();
        local v14 = require(game.ReplicatedStorage.ScreenInfo);
        v14.ResizeGui(v1);
        v1.Parent = v14.GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
        v2 = {};
        local v15 = require(game.ReplicatedStorage.ClientStatCache);
        local v16 = require(game.ReplicatedStorage.NectarTypes);
        for v17, _ in pairs(v16.GetTypes()) do
            local l_v1_FirstChild_0 = v1:FindFirstChild(v17 .. "Button", true);
            v2[v17] = l_v1_FirstChild_0;
            l_v1_FirstChild_0.Visible = false;
            l_v1_FirstChild_0.MouseButton1Click:Connect(function() --[[ Line: 90 ]]
                -- upvalues: v17 (copy), v15 (copy), v0 (ref)
                local v20 = v17 .. "Vial";
                local v21 = v15:Get();
                if not v21 then
                    return;
                elseif (v21.Eggs[v20] or 0) >= 10 then
                    local v22 = "You already have 10 or more " .. v17 .. " Vials";
                    require(game.ReplicatedStorage.Gui.MessagePromptBox).Show(v22);
                    return;
                else
                    v0.CondenseNectarType(v17);
                    return;
                end;
            end);
        end;
        v1.CloseButton.MouseButton1Click:connect(function() --[[ Line: 115 ]]
            -- upvalues: v0 (ref)
            v0.CloseGui();
        end);
        local l_UserInputService_0 = game:GetService("UserInputService");
        if l_UserInputService_0.GamepadEnabled then
            game:GetService("ContextActionService"):BindAction("NectarCondenserGamepadCloseButton", function(_, v25, _) --[[ Line: 124 ]]
                -- upvalues: v1 (ref), v0 (ref)
                if v25 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v1 then
                    return Enum.ContextActionResult.Pass;
                else
                    v0.CloseGui();
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
            if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or not l_UserInputService_0.MouseEnabled then
                game.GamepadService:DisableGamepadCursor();
                local l_GuiService_0 = game:GetService("GuiService");
                l_GuiService_0.GuiNavigationEnabled = true;
                l_GuiService_0:AddSelectionParent("NectarCondenserSelection", v1);
                v1.SelectionGroup = true;
                l_GuiService_0:Select(v1);
            end;
        end;
        local v28 = require(game.ReplicatedStorage.CameraTools);
        v28.DisablePlayerMovement();
        v28.EnableBlur("NectarCondenser", function() --[[ Line: 144 ]]
            -- upvalues: v0 (ref)
            v0.CloseGui();
        end);
        require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
        v15:Update();
        v0.UpdateButtonVisuals();
        spawn(function() --[[ Line: 155 ]]
            -- upvalues: v1 (ref), v0 (ref)
            while true do
                if v1 then
                    wait(1);
                    if not v1 then
                        return;
                    else
                        v0.UpdateButtonVisuals();
                    end;
                else
                    return;
                end;
            end;
        end);
        return;
    end;
end;
v0.UpdateButtonVisuals = function() --[[ Line: 166 ]] --[[ Name: UpdateButtonVisuals ]]
    -- upvalues: v2 (ref)
    if not v2 then
        return;
    elseif not require(game.ReplicatedStorage.ClientStatCache):Get() then
        return;
    else
        local v29 = require(game.ReplicatedStorage.TimeString);
        local _ = require(game.ReplicatedStorage.NectarTypes).GetTypes();
        for v31, v32 in pairs(v2) do
            v32.Visible = true;
            local v33 = v31 .. " Nectar";
            local v34 = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile).GetBuffTile(v33);
            local v35 = nil;
            if v34 then
                local v36 = require(game.ReplicatedStorage.OsTime)();
                v35 = v34.TimerStart + v34.TimerDur - v36;
            else
                v35 = 0;
            end;
            local v37 = v29(v35, true);
            v32.TextTime.Text = v37;
            if v35 < 43200 then
                v32.Shade.Visible = true;
                v32.Selectable = false;
                if v35 < 1 then
                    v32.TextTime.Text = "Empty";
                end;
            else
                v32.Shade.Visible = false;
                v32.Selectable = true;
            end;
        end;
        return;
    end;
end;
v0.CloseGui = function() --[[ Line: 225 ]] --[[ Name: CloseGui ]]
    -- upvalues: v1 (ref), v2 (ref)
    if not v1 then
        return;
    else
        v1:Destroy();
        v1 = nil;
        v2 = nil;
        local v38 = require(game.ReplicatedStorage.CameraTools);
        v38.EnablePlayerMovement();
        v38.DisableBlur("NectarCondenser");
        require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
        return;
    end;
end;
v0.ToggleGui = function() --[[ Line: 242 ]] --[[ Name: ToggleGui ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        v0.CloseGui();
        return;
    else
        v0.OpenGui();
        return;
    end;
end;
v0.CondenseNectarType = function(v39) --[[ Line: 252 ]] --[[ Name: CondenseNectarType ]]
    -- upvalues: v0 (copy)
    local v40 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v40 then
        return;
    elseif not require(game.ReplicatedStorage.NectarTypes).GetType(v39) then
        return;
    else
        local v41 = v39 .. " Nectar";
        local v42 = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile).GetBuffTile(v41);
        local v43 = nil;
        if v42 then
            local v44 = require(game.ReplicatedStorage.OsTime)();
            v43 = v42.TimerStart + v42.TimerDur - v44;
        else
            v43 = 0;
        end;
        if v43 < 43200 then
            return;
        else
            v40.MiscInfo.LastNectarCondenserType = v39;
            v0.SetModelToNectarType(v39, true);
            if not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Convert 12 hours of " .. v41 .. " into a " .. v39 .. " Vial?", true) then
                return;
            else
                require(game.ReplicatedStorage.Events).ClientCall("NectarCondenser", v39);
                v0.CloseGui();
                return;
            end;
        end;
    end;
end;
return v0;