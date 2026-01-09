local v0 = {};
local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_RunService_0 = game:GetService("RunService");
local l_Players_0 = game:GetService("Players");
local l_TweenService_0 = game:GetService("TweenService");
local v5 = nil;
local v6 = nil;
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = false;
local v11 = nil;
local v12 = UDim2.new(0.5, 0, 0.75, 0);
local v13 = UDim2.new(0.4, 0, 0.1, 0);
local function _(v14) --[[ Line: 26 ]] --[[ Name: formatTime ]]
    if v14 < 0 then
        v14 = 0;
    end;
    local v15 = math.floor(v14 / 60);
    local v16 = v14 % 60;
    return string.format("%02d:%02d", v15, v16);
end;
local function v23() --[[ Line: 34 ]] --[[ Name: constructInterface ]]
    -- upvalues: v5 (ref), l_Players_0 (copy), v6 (ref), v12 (copy), v13 (copy), v7 (ref), v8 (ref)
    if v5 then
        return;
    else
        local l_PlayerGui_0 = l_Players_0.LocalPlayer:WaitForChild("PlayerGui");
        v5 = Instance.new("ScreenGui");
        v5.Name = "ShutdownGUI";
        v5.ResetOnSpawn = false;
        v5.IgnoreGuiInset = true;
        v5.Enabled = false;
        v5.DisplayOrder = 3;
        v5.Parent = l_PlayerGui_0;
        v6 = Instance.new("Frame");
        v6.Name = "Container";
        v6.AnchorPoint = Vector2.new(0.5, 0.5);
        v6.Position = v12;
        v6.Size = v13;
        v6.BackgroundTransparency = 1;
        v6.Parent = v5;
        local l_UIAspectRatioConstraint_0 = Instance.new("UIAspectRatioConstraint");
        l_UIAspectRatioConstraint_0.AspectRatio = 6;
        l_UIAspectRatioConstraint_0.Parent = v6;
        v7 = Instance.new("UIScale");
        v7.Parent = v6;
        local l_Frame_0 = Instance.new("Frame");
        l_Frame_0.Name = "Background";
        l_Frame_0.Size = UDim2.new(1, 0, 1, 0);
        l_Frame_0.BackgroundColor3 = Color3.fromRGB(215, 28, 5);
        l_Frame_0.BackgroundTransparency = 0.3;
        l_Frame_0.BorderSizePixel = 0;
        l_Frame_0.Parent = v6;
        local l_UICorner_0 = Instance.new("UICorner");
        l_UICorner_0.CornerRadius = UDim.new(0.2, 0);
        l_UICorner_0.Parent = l_Frame_0;
        v8 = Instance.new("TextLabel");
        v8.Name = "TimerLabel";
        v8.Size = UDim2.new(1, 0, 1, 0);
        v8.BackgroundTransparency = 1;
        v8.Font = Enum.Font.Highway;
        v8.TextColor3 = Color3.fromRGB(255, 255, 255);
        v8.TextScaled = true;
        v8.Text = "Server Closing in 00:00";
        v8.Parent = v6;
        local l_UIStroke_0 = Instance.new("UIStroke");
        l_UIStroke_0.Thickness = 2;
        l_UIStroke_0.Color = Color3.fromRGB(0, 0, 0);
        l_UIStroke_0.Transparency = 0.5;
        l_UIStroke_0.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual;
        l_UIStroke_0.Parent = v8;
        return;
    end;
end;
local function _() --[[ Line: 94 ]] --[[ Name: startTimer ]]
    -- upvalues: v5 (ref), v23 (copy), v11 (ref), l_RunService_0 (copy), v10 (ref), v8 (ref), v9 (ref)
    if not v5 then
        v23();
    end;
    v5.Enabled = true;
    if v11 then
        v11:Disconnect();
    end;
    local v24 = false;
    v11 = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 103 ]]
        -- upvalues: v10 (ref), v8 (ref), v9 (ref), v24 (ref)
        if v10 then
            v8.Text = "Server Closing...";
            v8.TextColor3 = Color3.fromRGB(247, 255, 249);
            return;
        elseif not v9 then
            return;
        else
            local v25 = math.ceil(v9 - os.time());
            if v25 <= 0 then
                if not v24 then
                    v24 = true;
                    require(game.ReplicatedFirst.LoadingGui).Show();
                end;
                v8.Text = "Saving Data...";
                v8.TextColor3 = Color3.fromRGB(247, 255, 249);
                return;
            else
                local l_v8_0 = v8;
                local v27 = "   Server Reboot: ";
                local l_v25_0 = v25;
                if l_v25_0 < 0 then
                    l_v25_0 = 0;
                end;
                local v29 = math.floor(l_v25_0 / 60);
                local v30 = l_v25_0 % 60;
                l_v8_0.Text = v27 .. string.format("%02d:%02d", v29, v30) .. "   ";
                v8.TextColor3 = Color3.fromRGB(247, 255, 249);
                return;
            end;
        end;
    end);
end;
v0.ShowGui = function(v32) --[[ Line: 133 ]]
    -- upvalues: v5 (ref), v23 (copy), v9 (ref), v11 (ref), l_RunService_0 (copy), v10 (ref), v8 (ref), v7 (ref), l_TweenService_0 (copy)
    if not v5 then
        v23();
    end;
    if not v32 then
        return;
    else
        local l_State_0 = v32.State;
        if l_State_0 == "Preparing" then
            v9 = v32.TargetTimestamp;
            if not v5 then
                v23();
            end;
            v5.Enabled = true;
            if v11 then
                v11:Disconnect();
            end;
            local v34 = false;
            do
                local l_v34_0 = v34;
                v11 = l_RunService_0.Heartbeat:Connect(function() --[[ Line: 103 ]]
                    -- upvalues: v10 (ref), v8 (ref), v9 (ref), l_v34_0 (ref)
                    if v10 then
                        v8.Text = "Server Closing...";
                        v8.TextColor3 = Color3.fromRGB(247, 255, 249);
                        return;
                    elseif not v9 then
                        return;
                    else
                        local v36 = math.ceil(v9 - os.time());
                        if v36 <= 0 then
                            if not l_v34_0 then
                                l_v34_0 = true;
                                require(game.ReplicatedFirst.LoadingGui).Show();
                            end;
                            v8.Text = "Saving Data...";
                            v8.TextColor3 = Color3.fromRGB(247, 255, 249);
                            return;
                        else
                            local l_v8_1 = v8;
                            local v38 = "   Server Reboot: ";
                            local l_v36_0 = v36;
                            if l_v36_0 < 0 then
                                l_v36_0 = 0;
                            end;
                            local v40 = math.floor(l_v36_0 / 60);
                            local v41 = l_v36_0 % 60;
                            l_v8_1.Text = v38 .. string.format("%02d:%02d", v40, v41) .. "   ";
                            v8.TextColor3 = Color3.fromRGB(247, 255, 249);
                            return;
                        end;
                    end;
                end);
            end;
            v7.Scale = 0;
            l_TweenService_0:Create(v7, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
                Scale = 1
            }):Play();
            return;
        elseif l_State_0 == "ShuttingDown" then
            v10 = true;
            v9 = nil;
            v5.Enabled = true;
            if (v32.Mode or "Kick") == "Teleport" then
                v8.Text = "Teleporting to New Server...";
            else
                v8.Text = "Server Shutting Down...";
            end;
            v8.TextColor3 = Color3.fromRGB(255, 85, 85);
            return;
        else
            if l_State_0 == "Cancelled" then
                v10 = false;
                v9 = nil;
                if v11 then
                    v11:Disconnect();
                end;
                v11 = nil;
                if v7 then
                    local v42 = l_TweenService_0:Create(v7, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                        Scale = 0
                    });
                    v42:Play();
                    v42.Completed:Connect(function() --[[ Line: 176 ]]
                        -- upvalues: v5 (ref)
                        v5.Enabled = false;
                    end);
                end;
            end;
            return;
        end;
    end;
end;
v0.Init = function() --[[ Line: 183 ]] --[[ Name: Init ]]
    -- upvalues: l_ReplicatedStorage_0 (copy), v0 (copy)
    require(l_ReplicatedStorage_0:WaitForChild("Events")).ClientListen("ServerShutdown", function(v43) --[[ Line: 187 ]]
        -- upvalues: v0 (ref)
        v0.ShowGui(v43);
    end);
end;
return v0;