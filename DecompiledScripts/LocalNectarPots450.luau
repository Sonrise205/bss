local v0 = {};
local v1 = nil;
local v2 = require(game.ReplicatedStorage.NumberTween);
local v3 = false;
local v4 = nil;
local v5 = nil;
local v6 = {};
local function v15(v7, v8, v9, v10) --[[ Line: 15 ]] --[[ Name: _tweenLiquidPart ]]
    -- upvalues: v2 (copy)
    local l_Size_0 = v7.Size;
    local l_Position_0 = v7.Position;
    local _ = 1 - v7.Transparency;
    v2.new({
        Start = 0, 
        Goal = 1, 
        Dur = v10 or 2, 
        EasingStyle = Enum.EasingStyle.Quint, 
        EasingDir = Enum.EasingDirection.Out, 
        OnUpdate = function(v14) --[[ Line: 27 ]] --[[ Name: OnUpdate ]]
            -- upvalues: v7 (copy), l_Size_0 (copy), v9 (copy), l_Position_0 (copy), v8 (copy)
            v7.Size = l_Size_0:Lerp(v9, v14);
            v7.Position = l_Position_0:Lerp(v8, v14);
        end
    }):Play();
end;
v0.GetTagPotData = function(v16) --[[ Line: 39 ]] --[[ Name: GetTagPotData ]]
    -- upvalues: v1 (ref)
    return v1[v16].PotData;
end;
v0.ClaimPotByTag = function(v17) --[[ Line: 43 ]] --[[ Name: ClaimPotByTag ]]
    require(game.ReplicatedStorage.Events).ClientCall("NectarPotClaim", v17);
end;
v0.InitAppearance = function(v18, v19, v20, v21) --[[ Line: 48 ]] --[[ Name: InitAppearance ]]
    -- upvalues: v1 (ref), v15 (copy)
    local v22 = v1[v18];
    local l_Toy_0 = v1[v18].Toy;
    if not l_Toy_0 then
        return;
    else
        local l_Nectar_0 = l_Toy_0.NectarJar.Nectar;
        local v25 = require(game.ReplicatedStorage.NectarTypes);
        if not v19 or not v19.Type then
            local l_Value_0 = l_Nectar_0.ParamsEmpty.Size.Value;
            local l_Value_1 = l_Nectar_0.ParamsEmpty.Position.Value;
            if v22.LastSize then
                v15(l_Nectar_0, l_Value_1, l_Value_0, 1);
            end;
            local v28 = nil;
            v28 = if v22.PotData and v22.PotData.Type then v25.GetType(v22.PotData.Type) else v25.GetRandomType();
            local l_NectarIcon_0 = l_Toy_0.Screen.SurfaceGui.NectarIcon;
            l_NectarIcon_0.Image = v28.Icon;
            l_NectarIcon_0.ImageColor3 = v28.Color;
            l_Nectar_0.Color = v28.Color;
            v22.LastSize = l_Value_0;
            v22.LastPos = l_Value_1;
            v22.PotData = v19;
            return;
        else
            local v30 = v25.GetType(v19.Type);
            if not v30 then
                print("ERROR no nectar type " .. v19.Type);
            end;
            local l_NectarIcon_1 = l_Toy_0.Screen.SurfaceGui.NectarIcon;
            l_NectarIcon_1.Image = v30.Icon;
            l_NectarIcon_1.ImageColor3 = v30.Color;
            local l_Nectar_1 = l_Toy_0.NectarJar.Nectar;
            l_Nectar_1.Color = v30.Color;
            if v21 then
                local v33 = l_Toy_0.Platform.Position + Vector3.new(0, 3, 0, 0);
                local l_Position_1 = l_Toy_0.NectarJar.Lid.Handle.Position;
                require(game.ReplicatedStorage.Gui.ScreenParticles).DrawNectar(v19.Type, v33, v19.Time, l_Position_1);
            end;
            local v35 = v19.Time / 86400;
            local l_Value_2 = l_Nectar_1.ParamsMin.Size.Value;
            local l_Value_3 = l_Nectar_1.ParamsMin.Position.Value;
            local l_Value_4 = l_Nectar_1.ParamsMax.Size.Value;
            local l_Value_5 = l_Nectar_1.ParamsMax.Position.Value;
            local v40 = l_Value_2:Lerp(l_Value_4, v35);
            local v41 = l_Value_3:Lerp(l_Value_5, v35);
            if v20 then
                v15(l_Nectar_1, v41, v40, 2);
            else
                l_Nectar_1.Size = v40;
                l_Nectar_1.Position = v41;
            end;
            v1[v18].LastSize = v40;
            v1[v18].LastPos = v41;
            v1[v18].PotData = v19;
            return;
        end;
    end;
end;
v0.Init = function() --[[ Line: 143 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v0 (copy)
    local v42 = require(game.ReplicatedStorage.ClientStatCache):Get();
    v1 = {
        ["30Zone"] = {
            Toy = game.Workspace.Toys:FindFirstChild("Nectar Pot")
        }
    };
    local v43 = v42.MiscInfo.NectarPots or {};
    for v44, _ in pairs(v1) do
        v0.InitAppearance(v44, v43[v44], false);
    end;
    local v46 = require(game.ReplicatedStorage.Events);
    v46.ClientListen("NectarPotStore", function(v47, v48) --[[ Line: 164 ]]
        -- upvalues: v0 (ref)
        v0.InitAppearance(v47, v48, true, true);
    end);
    v46.ClientListen("NectarPotClaim", function(v49, _) --[[ Line: 168 ]]
        -- upvalues: v0 (ref)
        v0.InitAppearance(v49, nil, true);
    end);
    require(game.ReplicatedStorage.LocalNectarCondenser).Init();
end;
v0.CloseGui = function() --[[ Line: 180 ]] --[[ Name: CloseGui ]]
    -- upvalues: v4 (ref), v5 (ref)
    if not v4 then
        return;
    elseif not v4.Visible then
        return;
    else
        v4.Visible = false;
        v4.Parent = script;
        v5 = nil;
        if game:GetService("UserInputService").GamepadEnabled then
            game:GetService("ContextActionService"):UnbindAction("NectarPotGamepadCloseButton");
            local l_GuiService_0 = game:GetService("GuiService");
            l_GuiService_0:RemoveSelectionGroup("NectarPotSelection");
            l_GuiService_0.GuiNavigationEnabled = false;
            l_GuiService_0.SelectedObject = nil;
        end;
        local v52 = require(game.ReplicatedStorage.CameraTools);
        v52.EnablePlayerMovement();
        v52.DisableBlur("NectarPot");
        require(game.ReplicatedStorage.Gui.GamepadUtil).EnableYMenuSelect();
        return;
    end;
end;
v0.UpdateButtonVisuals = function() --[[ Line: 213 ]] --[[ Name: UpdateButtonVisuals ]]
    -- upvalues: v6 (copy)
    if not require(game.ReplicatedStorage.ClientStatCache):Get() then
        return;
    else
        local v53 = require(game.ReplicatedStorage.TimeString);
        for v54, v55 in pairs(v6) do
            local v56 = v54 .. " Nectar";
            local v57 = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile).GetBuffTile(v56);
            local v58 = nil;
            if v57 then
                local v59 = require(game.ReplicatedStorage.OsTime)();
                v58 = v57.TimerStart + v57.TimerDur - v59;
            else
                v58 = 0;
            end;
            if v58 < 30 then
                v55.Shade.Visible = true;
                v55.TextTime.Text = "Empty";
                v55.Selectable = false;
            else
                v55.Shade.Visible = false;
                local v60 = v53(v58, true);
                v55.TextTime.Text = v60;
                v55.Selectable = true;
            end;
        end;
        return;
    end;
end;
v0.OpenGui = function(v61) --[[ Line: 263 ]] --[[ Name: OpenGui ]]
    -- upvalues: v0 (copy), v4 (ref), v5 (ref)
    v0.InitGui();
    if v4.Visible then
        return;
    else
        v5 = v61;
        v4.Parent = require(game.ReplicatedStorage.ScreenInfo).GetScreenGui():FindFirstChild("MiscPopUpFrame", true);
        v4.Visible = true;
        if game:GetService("UserInputService").GamepadEnabled then
            game:GetService("ContextActionService"):BindAction("NectarPotGamepadCloseButton", function(_, v63, _) --[[ Line: 277 ]]
                -- upvalues: v4 (ref), v0 (ref)
                if v63 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v4.Visible then
                    return Enum.ContextActionResult.Pass;
                else
                    v0.CloseGui();
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
        end;
        local v65 = require(game.ReplicatedStorage.CameraTools);
        v65.DisablePlayerMovement();
        v65.EnableBlur("NectarPot", function() --[[ Line: 286 ]]
            -- upvalues: v0 (ref)
            v0.CloseGui();
        end);
        require(game.ReplicatedStorage.Gui.GamepadUtil).DisableYMenuSelect();
        require(game.ReplicatedStorage.ClientStatCache):Update();
        v0.UpdateButtonVisuals();
        spawn(function() --[[ Line: 298 ]]
            -- upvalues: v5 (ref), v0 (ref)
            while true do
                if v5 then
                    wait(1);
                    if not v5 then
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
v0.StoreNectarType = function(v66) --[[ Line: 310 ]] --[[ Name: StoreNectarType ]]
    -- upvalues: v5 (ref), v0 (copy)
    if not v5 then
        return;
    elseif not require(game.ReplicatedStorage.ClientStatCache):Get() then
        return;
    else
        local v67 = v66 .. " Nectar";
        local v68 = require(game.ReplicatedStorage.Gui.TileDisplay.BuffTile).GetBuffTile(v67);
        local v69 = nil;
        if v68 then
            local v70 = require(game.ReplicatedStorage.OsTime)();
            v69 = v68.TimerStart + v68.TimerDur - v70;
        else
            v69 = 0;
        end;
        if v69 <= 30 then
            return;
        elseif not require(game.ReplicatedStorage.Gui.QuestionBox).Ask("Store your " .. v67 .. " in the Pot for 5 Tickets?", true) then
            return;
        else
            require(game.ReplicatedStorage.Events).ClientCall("NectarPotStore", v5, v66);
            v0.CloseGui();
            return;
        end;
    end;
end;
v0.InitGui = function() --[[ Line: 354 ]] --[[ Name: InitGui ]]
    -- upvalues: v3 (ref), v4 (ref), v0 (copy), v6 (copy)
    if v3 then
        return;
    else
        v3 = true;
        local v71 = require(game.ReplicatedStorage.ScreenInfo);
        local _ = v71.GetScreenGui();
        local l_NectarPotGui_0 = script.NectarPotGui;
        l_NectarPotGui_0.Visible = true;
        v71.ResizeGui(l_NectarPotGui_0);
        l_NectarPotGui_0.Visible = false;
        v4 = l_NectarPotGui_0;
        l_NectarPotGui_0.CloseButton.MouseButton1Click:connect(function() --[[ Line: 371 ]]
            -- upvalues: v0 (ref)
            v0.CloseGui();
        end);
        local v74 = require(game.ReplicatedStorage.NectarTypes);
        local l_MainScreen_0 = l_NectarPotGui_0:WaitForChild("MainScreen");
        for v76, _ in pairs(v74.GetTypes()) do
            local v78 = l_MainScreen_0:WaitForChild(v76 .. "Button");
            v6[v76] = v78;
            v78.MouseButton1Click:Connect(function() --[[ Line: 386 ]]
                -- upvalues: v0 (ref), v76 (copy)
                v0.StoreNectarType(v76);
            end);
        end;
        return;
    end;
end;
return v0;