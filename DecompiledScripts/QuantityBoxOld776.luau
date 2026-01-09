local v0 = {};
local v1 = nil;
local v2 = false;
local v3 = false;
local v4 = nil;
local v5 = false;
local v6 = nil;
local function _(v7, v8) --[[ Line: 15 ]] --[[ Name: setButtonState ]]
    if v8 then
        v7.AutoButtonColor = true;
        v7.Transparency = 0;
        return;
    else
        v7.AutoButtonColor = false;
        v7.Transparency = 0.5;
        return;
    end;
end;
v0.Ask = function(v10, v11, v12) --[[ Line: 28 ]] --[[ Name: Ask ]]
    -- upvalues: v2 (ref), v1 (ref), v4 (ref), v3 (ref), v5 (ref), v6 (ref)
    if v2 then
        return nil;
    elseif not v1 then
        return nil;
    else
        v4 = 0;
        v2 = true;
        v3 = false;
        v5 = false;
        v6 = v11;
        if v12 then
            v1.Box.ButtonMax.Text = v12;
        end;
        v1.Box.TextBox.Text = v10;
        v1.Visible = true;
        local l_Button50_0 = v1.Box.Button50;
        if v11 >= 50 then
            l_Button50_0.AutoButtonColor = true;
            l_Button50_0.Transparency = 0;
        else
            l_Button50_0.AutoButtonColor = false;
            l_Button50_0.Transparency = 0.5;
        end;
        while not v5 do
            wait(0.05);
        end;
        v1.Visible = false;
        v2 = false;
        return v4;
    end;
end;
v0.Init = function(v14) --[[ Line: 66 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v3 (ref), v4 (ref), v5 (ref), v6 (ref)
    v1 = v14:WaitForChild("QuantityBox");
    require(game.ReplicatedStorage.ScreenInfo).ResizeGui(v1);
    v1.Visible = false;
    v1.Box.Button1.MouseButton1Click:Connect(function() --[[ Line: 75 ]]
        -- upvalues: v3 (ref), v4 (ref), v5 (ref)
        if v3 then
            return;
        else
            v3 = true;
            v4 = 1;
            v5 = true;
            return;
        end;
    end);
    v1.Box.Button50.MouseButton1Click:Connect(function() --[[ Line: 82 ]]
        -- upvalues: v3 (ref), v6 (ref), v4 (ref), v5 (ref)
        if v3 then
            return;
        else
            if v6 >= 50 then
                v3 = true;
                v4 = 50;
                v5 = true;
            end;
            return;
        end;
    end);
    v1.Box.ButtonMax.MouseButton1Click:Connect(function() --[[ Line: 91 ]]
        -- upvalues: v3 (ref), v4 (ref), v6 (ref), v5 (ref)
        if v3 then
            return;
        else
            v3 = true;
            v4 = v6;
            v5 = true;
            return;
        end;
    end);
    v1.Box.CancelButton.MouseButton1Click:Connect(function() --[[ Line: 98 ]]
        -- upvalues: v3 (ref), v4 (ref), v5 (ref)
        if v3 then
            return;
        else
            v3 = true;
            v4 = 0;
            v5 = true;
            return;
        end;
    end);
end;
return v0;