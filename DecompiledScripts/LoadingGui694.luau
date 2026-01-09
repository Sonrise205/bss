local v0 = {};
local v1 = nil;
v0.GetGui = function() --[[ Line: 11 ]] --[[ Name: GetGui ]]
    -- upvalues: v1 (ref)
    if not v1 then
        local v2 = game.ReplicatedFirst.LoadingScreenGui:Clone();
        v2.IgnoreGuiInset = true;
        v1 = v2:FindFirstChild("LoadingMessage", true);
        v2.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    end;
    return v1;
end;
v0.Show = function(v3) --[[ Line: 39 ]] --[[ Name: Show ]]
    -- upvalues: v0 (copy)
    local v4 = v0.GetGui();
    v4.Visible = true;
    v0.VISIBLE = true;
    task.spawn(function() --[[ Line: 48 ]]
        local v5 = false;
        while not v5 do
            local l_status_0, _ = pcall(function() --[[ Line: 53 ]]
                local l_StarterGui_0 = game:GetService("StarterGui");
                l_StarterGui_0.ResetPlayerGuiOnSpawn = false;
                l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);
                l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false);
                l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false);
                l_StarterGui_0:SetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu, false);
            end);
            if l_status_0 then
                v5 = true;
            else
                task.wait(0.1);
            end;
        end;
    end);
    local l_LoadingMessage_0 = v4:FindFirstChild("Frame"):FindFirstChild("LoadingMessage");
    task.spawn(function() --[[ Line: 80 ]]
        -- upvalues: v0 (ref), l_LoadingMessage_0 (copy)
        local v10 = 3;
        while v0.VISIBLE do
            wait(0.5);
            local v11 = "          Loading";
            for _ = 1, v10 do
                v11 = v11 .. ".";
            end;
            v11 = v11 .. "        ";
            for _ = 1, 4 - v10 do
                v11 = v11 .. " ";
            end;
            l_LoadingMessage_0.Text = v11;
            v10 = v10 + 1;
            if v10 > 3 then
                v10 = 0;
            end;
        end;
    end);
    if v3 then
        local v14 = v0.GetGui();
        local l_NumberValue_0 = Instance.new("NumberValue");
        l_NumberValue_0.Value = 1;
        l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 118 ]]
            -- upvalues: l_NumberValue_0 (copy), v14 (copy)
            local l_Value_0 = l_NumberValue_0.Value;
            if l_Value_0 >= 1 then
                v14.Visible = false;
                return;
            else
                v14.BackgroundTransparency = l_Value_0;
                v14.Frame.ImageTransparency = l_Value_0;
                v14.Frame.LoadingMessage.TextTransparency = l_Value_0;
                v14.Visible = true;
                return;
            end;
        end);
        game:GetService("TweenService"):Create(l_NumberValue_0, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Value = 0
        }):Play();
        return;
    else
        v4.BackgroundTransparency = 0;
        v4.Frame.ImageTransparency = 0;
        v4.Frame.LoadingMessage.TextTransparency = 0;
        return;
    end;
end;
v0.Hide = function() --[[ Line: 154 ]] --[[ Name: Hide ]]
    -- upvalues: v0 (copy)
    v0.VISIBLE = nil;
    local v17 = v0.GetGui();
    local l_NumberValue_1 = Instance.new("NumberValue");
    l_NumberValue_1.Value = 0;
    l_NumberValue_1:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 170 ]]
        -- upvalues: l_NumberValue_1 (copy), v17 (copy)
        local l_Value_1 = l_NumberValue_1.Value;
        if l_Value_1 >= 1 then
            v17.Visible = false;
            return;
        else
            v17.BackgroundTransparency = l_Value_1;
            v17.Frame.ImageTransparency = l_Value_1;
            v17.Frame.LoadingMessage.TextTransparency = l_Value_1;
            v17.Visible = true;
            return;
        end;
    end);
    game:GetService("TweenService"):Create(l_NumberValue_1, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Value = 1
    }):Play();
    require(game.ReplicatedStorage.Events).ClientListen("TeleportingToPlace", function(_, _) --[[ Line: 198 ]]
        -- upvalues: v0 (ref)
        v0.Show();
    end);
end;
return v0;