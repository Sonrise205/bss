local v0 = {};
local v1 = nil;
local v2 = false;
local v3 = false;
local v4 = 0;
local v5 = false;
local v6 = nil;
local v7 = 0;
local v8 = require(game.ReplicatedStorage.Translate);
v0.Ask = function(v9, v10) --[[ Line: 25 ]] --[[ Name: Ask ]]
    -- upvalues: v2 (ref), v1 (ref), v3 (ref), v4 (ref), v8 (copy), v7 (ref), v5 (ref), v6 (ref)
    if v2 then
        return nil;
    elseif not v1 then
        return nil;
    else
        v2 = true;
        v3 = true;
        v4 = 0;
        local v11 = false;
        v1.Box.TextBox.Text = v8(v9);
        if v10 == nil then
            v10 = false;
        end;
        v1.Box.TextBox.TextScaled = false;
        v1.Visible = true;
        v1.Box.TextBox.TextScaled = not v1.Box.TextBox.TextFits;
        local l_UserInputService_0 = game:GetService("UserInputService");
        if game:GetService("GuiService"):IsTenFootInterface() then
            v1.Box.YesButton.GamepadButtonIcon.Image = l_UserInputService_0:GetImageForKeyCode(Enum.KeyCode.ButtonX);
            v1.Box.NoButton.GamepadButtonIcon.Image = l_UserInputService_0:GetImageForKeyCode(Enum.KeyCode.ButtonB);
            v1.Box.YesButton.GamepadButtonIcon.Visible = true;
            v1.Box.NoButton.GamepadButtonIcon.Visible = true;
        else
            v1.Box.YesButton.GamepadButtonIcon.Visible = false;
            v1.Box.NoButton.GamepadButtonIcon.Visible = false;
        end;
        v7 = v7 + 1;
        local v13 = "QuestionGamepadYes" .. tostring(v7);
        local v14 = "QuestionGamepadNo" .. tostring(v7);
        if l_UserInputService_0.GamepadEnabled then
            local l_ContextActionService_0 = game:GetService("ContextActionService");
            l_ContextActionService_0:BindAction(v13, function(_, v17, _) --[[ Line: 83 ]]
                -- upvalues: v2 (ref), v3 (ref), v4 (ref)
                if not v2 then
                    return Enum.ContextActionResult.Pass;
                else
                    if v17 == Enum.UserInputState.Begin then
                        if v3 then
                            return;
                        else
                            v3 = true;
                            v4 = 1;
                        end;
                    end;
                    return;
                end;
            end, false, Enum.KeyCode.ButtonX);
            l_ContextActionService_0:BindAction("QuestionBoxGamepadNo", function(_, v20, _) --[[ Line: 95 ]]
                -- upvalues: v2 (ref), v3 (ref), v4 (ref)
                if v20 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v2 then
                    return Enum.ContextActionResult.Pass;
                elseif v3 then
                    return;
                else
                    v3 = true;
                    v4 = 2;
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
            if require(game.ReplicatedStorage.TestingConsts).GAMEPAD or not l_UserInputService_0.MouseEnabled then
                local l_GamepadService_0 = game.GamepadService;
                v11 = l_GamepadService_0.GamepadCursorEnabled;
                if v11 then
                    l_GamepadService_0:DisableGamepadCursor();
                end;
                local l_GuiService_0 = game:GetService("GuiService");
                v5 = l_GuiService_0.GuiNavigationEnabled;
                v6 = l_GuiService_0.SelectedObject;
                l_GuiService_0.GuiNavigationEnabled = true;
                l_GuiService_0:AddSelectionParent("QuestionBoxSelection", v1.Box);
                v1.Box.SelectionGroup = true;
                l_GuiService_0:Select(v1.Box);
            end;
        end;
        wait(0.2);
        v3 = false;
        while v4 == 0 do
            wait(0.05);
        end;
        if l_UserInputService_0.GamepadEnabled then
            if v11 then
                game.GamepadService:EnableGamepadCursor(nil);
            end;
            local l_ContextActionService_1 = game:GetService("ContextActionService");
            l_ContextActionService_1:UnbindAction(v13);
            l_ContextActionService_1:UnbindAction(v14);
            local l_GuiService_1 = game:GetService("GuiService");
            l_GuiService_1:RemoveSelectionGroup("QuestionBoxSelection");
            l_GuiService_1.GuiNavigationEnabled = v5;
            if v5 then
                l_GuiService_1.SelectedObject = v6;
            else
                l_GuiService_1.SelectedObject = nil;
            end;
        end;
        v1.Visible = false;
        v2 = false;
        if v4 == 1 then
            return true;
        else
            return false;
        end;
    end;
end;
v0.Init = function(v26) --[[ Line: 188 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v3 (ref), v4 (ref)
    v1 = v26:WaitForChild("QuestionBox");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v1);
    v1.Visible = false;
    v1.Box.YesButton.MouseButton1Click:Connect(function() --[[ Line: 198 ]]
        -- upvalues: v3 (ref), v4 (ref)
        if v3 then
            return;
        else
            v3 = true;
            v4 = 1;
            return;
        end;
    end);
    v1.Box.NoButton.MouseButton1Click:Connect(function() --[[ Line: 205 ]]
        -- upvalues: v3 (ref), v4 (ref)
        if v3 then
            return;
        else
            v3 = true;
            v4 = 2;
            return;
        end;
    end);
end;
return v0;