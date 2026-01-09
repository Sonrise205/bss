local v0 = {};
local v1 = nil;
local v2 = false;
local v3 = false;
local v4 = 0;
local v5 = require(game.ReplicatedStorage.Translate);
v0.Show = function(v6, v7) --[[ Line: 18 ]] --[[ Name: Show ]]
    -- upvalues: v2 (ref), v1 (ref), v3 (ref), v4 (ref), v5 (copy)
    if v2 then
        return nil;
    elseif not v1 then
        return nil;
    else
        v2 = true;
        v3 = false;
        v4 = 0;
        local l_TextBox_0 = v1.Box.TextBox;
        l_TextBox_0.TextScaled = false;
        l_TextBox_0.Text = v5(v6);
        v1.Visible = true;
        l_TextBox_0.TextScaled = v7 or not l_TextBox_0.TextFits;
        if game:GetService("UserInputService").GamepadEnabled then
            game:GetService("ContextActionService"):BindAction("MessagePromptClose", function(_, v10, _) --[[ Line: 43 ]]
                -- upvalues: v2 (ref), v4 (ref)
                if v10 ~= Enum.UserInputState.Begin then
                    return Enum.ContextActionResult.Pass;
                elseif not v2 then
                    return Enum.ContextActionResult.Pass;
                else
                    v4 = 2;
                    return;
                end;
            end, false, Enum.KeyCode.ButtonB);
        end;
        while v4 == 0 do
            wait(0.05);
        end;
        v1.Visible = false;
        game:GetService("ContextActionService"):UnbindAction("MessagePromptClose");
        v2 = false;
        if v4 == 1 then
            return true;
        else
            return false;
        end;
    end;
end;
v0.Init = function(v12) --[[ Line: 77 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v3 (ref), v4 (ref)
    v1 = v12:WaitForChild("MessagePromptBox");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v1);
    v1.Visible = false;
    v1.Box.OkButton.MouseButton1Click:Connect(function() --[[ Line: 85 ]]
        -- upvalues: v3 (ref), v4 (ref)
        if v3 then
            return;
        else
            v3 = true;
            v4 = 1;
            return;
        end;
    end);
end;
return v0;