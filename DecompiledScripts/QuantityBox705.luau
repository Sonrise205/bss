local v0 = {};
local v1 = nil;
local v2 = false;
local v3 = false;
local v4 = 1;
local v5 = nil;
local v6 = false;
local v7 = false;
local v8 = nil;
local v9 = nil;
local v10 = false;
local v11 = false;
local v12 = nil;
local function _(v13, v14) --[[ Line: 23 ]] --[[ Name: setButtonState ]]
    if v14 then
        v13.AutoButtonColor = true;
        v13.Transparency = 0;
        return;
    else
        v13.AutoButtonColor = false;
        v13.Transparency = 0.5;
        return;
    end;
end;
v0.Ask = function(v16, v17, v18, v19, v20) --[[ Line: 36 ]] --[[ Name: Ask ]]
    -- upvalues: v2 (ref), v1 (ref), v5 (ref), v3 (ref), v7 (ref), v6 (ref), v8 (ref), v9 (ref), v10 (ref), v11 (ref), v12 (ref)
    if v2 then
        return nil;
    elseif not v1 then
        return nil;
    else
        v5 = 0;
        v2 = true;
        v3 = false;
        v7 = false;
        v6 = false;
        v8 = v20;
        v9 = v17;
        if v18 then
            v1.Box.ButtonMax.Text = v18;
        end;
        v1.Box.TextBox.Text = v16;
        v1.Visible = true;
        v1.Box.NumberBox.Text = "1";
        v1.Box.ButtonGifted.Visible = v19;
        local v21 = require(game.ReplicatedStorage.Gui.GamepadUtil);
        local l_UserInputService_0 = game:GetService("UserInputService");
        if v21.UseGamepadUI() then
            local l_GamepadService_0 = game.GamepadService;
            v10 = l_GamepadService_0.GamepadCursorEnabled;
            if v10 then
                l_GamepadService_0:DisableGamepadCursor();
            end;
            local l_GuiService_0 = game:GetService("GuiService");
            v11 = l_GuiService_0.GuiNavigationEnabled;
            v12 = l_GuiService_0.SelectedObject;
            l_GuiService_0.GuiNavigationEnabled = true;
            l_GuiService_0:AddSelectionParent("QuestionBoxSelection", v1.Box);
            v1.Box.SelectionGroup = true;
            l_GuiService_0:Select(v1.Box);
        end;
        while not v7 do
            wait(0.05);
        end;
        v1.Visible = false;
        if l_UserInputService_0.GamepadEnabled then
            if v10 then
                game.GamepadService:EnableGamepadCursor(nil);
            end;
            local _ = game:GetService("ContextActionService");
            local l_GuiService_1 = game:GetService("GuiService");
            l_GuiService_1:RemoveSelectionGroup("QuestionBoxSelection");
            l_GuiService_1.GuiNavigationEnabled = v11;
            if v11 then
                l_GuiService_1.SelectedObject = v12;
                if v12 then
                    print("selectedObj " .. v12.Name);
                end;
            else
                l_GuiService_1.SelectedObject = nil;
            end;
        end;
        v2 = false;
        return v5, v6;
    end;
end;
v0.Init = function(v27) --[[ Line: 165 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v4 (ref), v8 (ref), v3 (ref), v5 (ref), v7 (ref), v6 (ref), v9 (ref)
    if v1 then
        return;
    else
        v1 = v27:WaitForChild("QuantityBox");
        require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v1);
        v1.Visible = false;
        local v28 = -1;
        local v29 = nil;
        local l_NumberBox_0 = v1.Box.NumberBox;
        local v31 = "1";
        l_NumberBox_0:GetPropertyChangedSignal("Text"):Connect(function() --[[ Line: 245 ]]
            -- upvalues: l_NumberBox_0 (copy), v29 (ref), v28 (ref), v31 (ref), v4 (ref), v8 (ref)
            local l_Text_0 = l_NumberBox_0.Text;
            if l_Text_0 == v29 then
                v29 = nil;
                return;
            else
                local v33 = os.clock();
                if v33 - v28 < 0.04 then
                    v29 = v31;
                    l_NumberBox_0.Text = v31;
                    return;
                else
                    v28 = v33;
                    local v34 = tonumber((l_Text_0:gsub("%D+", "")));
                    if not v34 then
                        v4 = 1;
                        return;
                    else
                        v34 = math.clamp(v34, 1, v8);
                        v4 = v34;
                        local v35 = tostring(v34);
                        v31 = v35;
                        v29 = v35;
                        l_NumberBox_0.Text = v29;
                        return;
                    end;
                end;
            end;
        end);
        local _ = v1.Box.NumberBox;
        v1.Box.ButtonSelection.MouseButton1Click:Connect(function() --[[ Line: 338 ]]
            -- upvalues: v3 (ref), v4 (ref), v5 (ref), v8 (ref), v7 (ref)
            if v3 then
                return;
            else
                if not v4 then
                    v4 = 0;
                end;
                v5 = math.clamp(v4, 1, v8);
                v3 = true;
                v7 = true;
                return;
            end;
        end);
        v1.Box.ButtonGifted.MouseButton1Click:Connect(function() --[[ Line: 350 ]]
            -- upvalues: v3 (ref), v6 (ref), v5 (ref), v4 (ref), v7 (ref)
            if v3 then
                return;
            else
                v3 = true;
                v6 = true;
                v5 = v4;
                v7 = true;
                return;
            end;
        end);
        v1.Box.ButtonMax.MouseButton1Click:Connect(function() --[[ Line: 358 ]]
            -- upvalues: v3 (ref), v9 (ref), v5 (ref), v7 (ref)
            if v3 then
                return;
            else
                v3 = true;
                local v37 = require(game.ReplicatedStorage.Gui.QuestionBox);
                local v38 = require(game.ReplicatedStorage.NumberCommas);
                if v37.Ask("Feed " .. v38(v9) .. "?") then
                    v5 = v9;
                    v7 = true;
                    return;
                else
                    v3 = false;
                    return;
                end;
            end;
        end);
        v1.Box.CancelButton.MouseButton1Click:Connect(function() --[[ Line: 374 ]]
            -- upvalues: v3 (ref), v5 (ref), v7 (ref)
            if v3 then
                return;
            else
                v3 = true;
                v5 = 0;
                v7 = true;
                return;
            end;
        end);
        return;
    end;
end;
return v0;