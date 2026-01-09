local v0 = {};
local _ = require(game.ReplicatedStorage.Events);
local _ = game.Players.LocalPlayer;
local l_ScreenGui_0 = require(game.ReplicatedStorage.ScreenInfo):GetScreenGui();
local v4 = {};
local l_script_Children_0 = script:GetChildren();
for _, v7 in ipairs(l_script_Children_0) do
    local v8 = require(v7);
    if v8 then
        v8.Name = v7.Name;
        v4[v7.Name] = v8;
    end;
end;
local v9 = nil;
local v10 = nil;
local v11 = nil;
local v12 = nil;
local l_ActivateButton_0 = l_ScreenGui_0:WaitForChild("ActivateButton");
require(game.ReplicatedStorage.ScreenInfo).ResizeGui(l_ActivateButton_0);
local _ = l_ActivateButton_0.Size;
local v15 = false;
local l_Position_0 = l_ActivateButton_0.Position;
local v17 = UDim2.new(l_Position_0.X.Scale, l_Position_0.X.Offset, 0, -(l_ActivateButton_0.Size.Y.Offset * 2 + 32));
l_ActivateButton_0.Position = v17;
l_ActivateButton_0.Visible = true;
local l_UserInputService_0 = game:GetService("UserInputService");
if game:GetService("GuiService"):IsTenFootInterface() then
    l_ActivateButton_0.KeyTag.Text = " ";
    l_ActivateButton_0.KeyTag.GamepadButtonIcon.Image = l_UserInputService_0:GetImageForKeyCode(Enum.KeyCode.ButtonX);
else
    l_ActivateButton_0.KeyTag.GamepadButtonIcon.Visible = false;
    if l_UserInputService_0.TouchEnabled then
        l_ActivateButton_0.KeyTag.Text = " Tap ";
        l_ActivateButton_0.KeyTag.TextScaled = true;
    end;
end;
local l_Size_1 = l_ActivateButton_0.TextBox.Size;
local l_Size_2 = l_ActivateButton_0.BigTextBox.Size;
local l_Size_3 = l_ActivateButton_0.TextBox.Size;
local l_Position_1 = l_ActivateButton_0.BigTextBox.Position;
local l_Position_2 = l_ActivateButton_0.TextBox.Position;
local v24 = false;
local function _() --[[ Line: 103 ]] --[[ Name: pressActivateButton ]]
    -- upvalues: v24 (ref), v9 (ref), v10 (ref)
    if v24 or not v9 or not v10 then
        return;
    else
        v24 = true;
        local l_LocalPlayer_1 = game.Players.LocalPlayer;
        v10.ButtonEffect(l_LocalPlayer_1, v9);
        wait(0.1);
        v24 = false;
        return;
    end;
end;
local l_ContextActionService_0 = game:GetService("ContextActionService");
local function v32(_, v29, _) --[[ Line: 126 ]] --[[ Name: activateButtonAction ]]
    -- upvalues: v24 (ref), v9 (ref), v10 (ref)
    if v24 or not v9 or not v10 then
        return Enum.ContextActionResult.Pass;
    else
        if v29 == Enum.UserInputState.Begin and not v24 and v9 then
            if not v10 then
                return;
            else
                v24 = true;
                local l_LocalPlayer_2 = game.Players.LocalPlayer;
                v10.ButtonEffect(l_LocalPlayer_2, v9);
                wait(0.1);
                v24 = false;
            end;
        end;
        return;
    end;
end;
l_ActivateButton_0.MouseButton1Click:Connect(function(_) --[[ Line: 152 ]]
    -- upvalues: v24 (ref), v9 (ref), v10 (ref)
    if not v24 and v9 then
        if not v10 then
            return;
        else
            v24 = true;
            local l_LocalPlayer_3 = game.Players.LocalPlayer;
            v10.ButtonEffect(l_LocalPlayer_3, v9);
            wait(0.1);
            v24 = false;
        end;
    end;
end);
local function _() --[[ Line: 157 ]] --[[ Name: hideActivateButton ]]
    -- upvalues: v15 (ref), l_ActivateButton_0 (copy), v17 (copy), l_ContextActionService_0 (copy)
    if not v15 then
        return;
    else
        v15 = false;
        l_ActivateButton_0:TweenPosition(v17, "Out", "Quad", 0.1, true);
        l_ContextActionService_0:UnbindAction("activatablesKeyPressE");
        return;
    end;
end;
local function _() --[[ Line: 165 ]] --[[ Name: showActivateButton ]]
    -- upvalues: v15 (ref), l_ActivateButton_0 (copy), l_Position_0 (copy), l_ContextActionService_0 (copy), v32 (copy)
    if v15 then
        return;
    else
        v15 = true;
        l_ActivateButton_0:TweenPosition(l_Position_0, "Out", "Back", 0.25, true);
        l_ContextActionService_0:BindAction("activatablesKeyPressE", v32, false, Enum.KeyCode.E, Enum.KeyCode.ButtonX);
        return;
    end;
end;
local v37 = 123;
local function _() --[[ Line: 180 ]] --[[ Name: initAlwaysHideKey ]]
    -- upvalues: v37 (ref)
    if v37 ~= 123 then
        return;
    else
        v37 = not game:GetService("UserInputService").KeyboardEnabled;
        return;
    end;
end;
v0.SetTargetOverride = function(v39, v40) --[[ Line: 192 ]] --[[ Name: SetTargetOverride ]]
    -- upvalues: v11 (ref), v12 (ref), v4 (copy)
    v11 = v39;
    if v39 ~= nil then
        v12 = v4[v40];
        return;
    else
        v12 = nil;
        return;
    end;
end;
local v41 = false;
v0.HideButton = function() --[[ Line: 209 ]] --[[ Name: HideButton ]]
    -- upvalues: v41 (ref)
    v41 = true;
end;
v0.ShowButton = function() --[[ Line: 214 ]] --[[ Name: ShowButton ]]
    -- upvalues: v41 (ref)
    v41 = false;
end;
v0.Update = function() --[[ Line: 222 ]] --[[ Name: Update ]]
    -- upvalues: v41 (ref), v9 (ref), v10 (ref), v15 (ref), l_ActivateButton_0 (copy), v17 (copy), l_ContextActionService_0 (copy), v11 (ref), v12 (ref), v4 (copy), l_ActivateButton_0 (copy), l_Size_1 (ref), l_Size_2 (copy), l_Position_1 (copy), l_Size_3 (copy), l_Position_2 (copy), l_ScreenGui_0 (copy), l_Position_0 (copy), v32 (copy)
    if v41 then
        v9 = nil;
        v10 = nil;
        if not v15 then
            return;
        else
            v15 = false;
            l_ActivateButton_0:TweenPosition(v17, "Out", "Quad", 0.1, true);
            l_ContextActionService_0:UnbindAction("activatablesKeyPressE");
            return;
        end;
    else
        v9 = v11;
        v10 = v12;
        local l_LocalPlayer_4 = game.Players.LocalPlayer;
        local l_Character_0 = l_LocalPlayer_4.Character;
        if not v9 and l_Character_0 and l_Character_0.PrimaryPart then
            for _, v45 in pairs(v4) do
                v9 = v45.Search(l_LocalPlayer_4);
                if v9 then
                    v10 = v45;
                    break;
                end;
            end;
        end;
        if not v10 then
            if not v15 then
                return;
            else
                v15 = false;
                l_ActivateButton_0:TweenPosition(v17, "Out", "Quad", 0.1, true);
                l_ContextActionService_0:UnbindAction("activatablesKeyPressE");
                return;
            end;
        else
            local v46, v47, v48, v49 = v10.ButtonText(l_LocalPlayer_4, v9);
            if v48 then
                l_ActivateButton_0.KeyTag.Visible = false;
                l_Size_1 = l_Size_2;
                l_ActivateButton_0.TextBox.Position = l_Position_1;
            else
                l_ActivateButton_0.KeyTag.Visible = true;
                l_Size_1 = l_Size_3;
                l_ActivateButton_0.TextBox.Position = l_Position_2;
            end;
            if v46 then
                if string.len(v46) <= 0 then
                    if not v15 then
                        return;
                    else
                        v15 = false;
                        l_ActivateButton_0:TweenPosition(v17, "Out", "Quad", 0.1, true);
                        l_ContextActionService_0:UnbindAction("activatablesKeyPressE");
                        return;
                    end;
                else
                    local l_TextBox_0 = l_ActivateButton_0.TextBox;
                    if l_TextBox_0.Text ~= v46 then
                        l_TextBox_0.Text = v46;
                        if not v49 then
                            l_TextBox_0.Size = l_Size_1:lerp(UDim2.new(UDim.new(0, 0), l_Size_1.Y), 0.2);
                            l_TextBox_0:TweenSize(l_Size_1, "Out", "Quint", 0.15, true);
                        else
                            l_TextBox_0.Size = l_Size_1;
                        end;
                    end;
                    local v51 = nil;
                    if v47 then
                        if type(v47) == "string" then
                            v47 = l_ScreenGui_0:FindFirstChild("BoxColor" .. v47).Value;
                        end;
                        v51 = v47:lerp(Color3.new(0, 0, 0), 0.25);
                    else
                        v47 = l_ScreenGui_0:FindFirstChild("BoxColorBlue").Value;
                        v51 = l_ScreenGui_0:FindFirstChild("BorderColorBlue").Value;
                    end;
                    l_ActivateButton_0.BackgroundColor3 = v47;
                    l_ActivateButton_0.BorderColor3 = v51;
                end;
            end;
            if not l_ActivateButton_0.ForceInvisible.Value then
                if v15 then
                    return;
                else
                    v15 = true;
                    l_ActivateButton_0:TweenPosition(l_Position_0, "Out", "Back", 0.25, true);
                    l_ContextActionService_0:BindAction("activatablesKeyPressE", v32, false, Enum.KeyCode.E, Enum.KeyCode.ButtonX);
                end;
            end;
            return;
        end;
    end;
end;
v0.GetTarget = function() --[[ Line: 319 ]] --[[ Name: GetTarget ]]
    -- upvalues: v9 (ref)
    return v9;
end;
return v0;