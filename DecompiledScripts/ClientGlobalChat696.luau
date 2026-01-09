local l_ReplicatedStorage_0 = game:GetService("ReplicatedStorage");
local l_TweenService_0 = game:GetService("TweenService");
local l_Players_0 = game:GetService("Players");
local l_TextChatService_0 = game:GetService("TextChatService");
local v4 = {};
local l_Highway_0 = Enum.Font.Highway;
local v6 = Color3.fromRGB(50, 131, 255);
local v7 = Color3.fromRGB(20, 50, 120);
local v8 = Color3.fromRGB(247, 255, 249);
local v9 = Color3.fromRGB(245, 205, 48);
local v10 = nil;
local v11 = nil;
v4.Init = function() --[[ Line: 26 ]] --[[ Name: Init ]]
    -- upvalues: l_Players_0 (copy), v10 (ref), v11 (ref), l_ReplicatedStorage_0 (copy), v4 (copy)
    local l_PlayerGui_0 = l_Players_0.LocalPlayer:WaitForChild("PlayerGui");
    local l_CurrentCamera_0 = workspace.CurrentCamera;
    v10 = Instance.new("ScreenGui");
    v10.Name = "GlobalChatGui";
    v10.ResetOnSpawn = false;
    v10.DisplayOrder = 10;
    v10.Parent = l_PlayerGui_0;
    local l_UIScale_0 = Instance.new("UIScale");
    l_UIScale_0.Parent = v10;
    local function v15() --[[ Line: 44 ]] --[[ Name: updateScale ]]
        -- upvalues: l_UIScale_0 (copy), l_CurrentCamera_0 (copy)
        l_UIScale_0.Scale = l_CurrentCamera_0.ViewportSize.Y / 1080;
    end;
    l_UIScale_0.Scale = l_CurrentCamera_0.ViewportSize.Y / 1080;
    l_CurrentCamera_0:GetPropertyChangedSignal("ViewportSize"):Connect(v15);
    v11 = Instance.new("Frame");
    v11.Name = "MessageContainer";
    v11.Position = UDim2.new(0.5, 0, 0.2, 0);
    v11.Size = UDim2.new(1, 0, 0.5, 0);
    v11.AnchorPoint = Vector2.new(0.5, 1);
    v11.BackgroundTransparency = 1;
    v11.Parent = v10;
    local l_UIListLayout_0 = Instance.new("UIListLayout");
    l_UIListLayout_0.Parent = v11;
    l_UIListLayout_0.SortOrder = Enum.SortOrder.LayoutOrder;
    l_UIListLayout_0.VerticalAlignment = Enum.VerticalAlignment.Bottom;
    l_UIListLayout_0.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    l_UIListLayout_0.Padding = UDim.new(0, 8);
    l_ReplicatedStorage_0:WaitForChild("GlobalChatEvent").OnClientEvent:Connect(function(v17) --[[ Line: 69 ]]
        -- upvalues: v4 (ref)
        v4.DisplayMessage(v17);
    end);
end;
v4.DisplayMessage = function(v18) --[[ Line: 74 ]] --[[ Name: DisplayMessage ]]
    -- upvalues: l_TextChatService_0 (copy), v9 (copy), v11 (ref), v6 (copy), v8 (copy), l_Highway_0 (copy), v7 (copy), l_TweenService_0 (copy)
    local v19 = v18.Sender or "System";
    local v20 = v18.Message or "...";
    local v21 = l_TextChatService_0:FindFirstChild("TextChannels") and l_TextChatService_0.TextChannels:FindFirstChild("RBXGeneral");
    if v21 then
        local v22 = v9:ToHex();
        v21:DisplaySystemMessage((string.format("<font color='#%s'><b>[ %s \240\159\147\162 ]:</b></font> <font><b>%s</b></font>", v22, v19, v20)));
    end;
    if not v11 then
        return;
    else
        local l_Frame_0 = Instance.new("Frame");
        l_Frame_0.Name = "MsgPill";
        l_Frame_0.BackgroundColor3 = v6;
        l_Frame_0.BackgroundTransparency = 0.3;
        l_Frame_0.BorderSizePixel = 0;
        l_Frame_0.AutomaticSize = Enum.AutomaticSize.X;
        l_Frame_0.Size = UDim2.new(0, 0, 0, 64);
        local l_UICorner_0 = Instance.new("UICorner");
        l_UICorner_0.CornerRadius = UDim.new(0, 12);
        l_UICorner_0.Parent = l_Frame_0;
        local l_UIListLayout_1 = Instance.new("UIListLayout");
        l_UIListLayout_1.FillDirection = Enum.FillDirection.Horizontal;
        l_UIListLayout_1.VerticalAlignment = Enum.VerticalAlignment.Center;
        l_UIListLayout_1.Padding = UDim.new(0, 10);
        l_UIListLayout_1.Parent = l_Frame_0;
        local l_UIPadding_0 = Instance.new("UIPadding");
        l_UIPadding_0.PaddingTop = UDim.new(0, 10);
        l_UIPadding_0.PaddingBottom = UDim.new(0, 10);
        l_UIPadding_0.PaddingLeft = UDim.new(0, 20);
        l_UIPadding_0.PaddingRight = UDim.new(0, 20);
        l_UIPadding_0.Parent = l_Frame_0;
        local v27 = nil;
        if v18.UsePicture and v18.SenderUserId then
            v27 = Instance.new("ImageLabel");
            v27.Name = "SenderIcon";
            v27.Size = UDim2.new(0, 52, 0, 52);
            v27.BackgroundTransparency = 1;
            v27.LayoutOrder = 1;
            if v18.Image then
                v27.Image = v18.Image;
            elseif v18.SenderUserId then
                v27.Image = "rbxthumb://type=AvatarHeadShot&id=" .. v18.SenderUserId .. "&w=150&h=150";
            end;
            local l_UICorner_1 = Instance.new("UICorner");
            l_UICorner_1.CornerRadius = UDim.new(1, 0);
            l_UICorner_1.Parent = v27;
            v27.Parent = l_Frame_0;
        end;
        local l_TextLabel_0 = Instance.new("TextLabel");
        l_TextLabel_0.Name = "TextContent";
        l_TextLabel_0.LayoutOrder = 2;
        l_TextLabel_0.Text = v19 .. ": " .. v20;
        l_TextLabel_0.TextColor3 = v8;
        l_TextLabel_0.Font = l_Highway_0;
        l_TextLabel_0.TextSize = 40;
        l_TextLabel_0.BackgroundTransparency = 1;
        l_TextLabel_0.TextStrokeTransparency = 0;
        l_TextLabel_0.TextStrokeColor3 = v7;
        l_TextLabel_0.AutomaticSize = Enum.AutomaticSize.X;
        l_TextLabel_0.Size = UDim2.new(0, 0, 1, 0);
        l_TextLabel_0.Parent = l_Frame_0;
        l_Frame_0.Parent = v11;
        l_Frame_0.Size = UDim2.new(0, 0, 0, 0);
        l_Frame_0.BackgroundTransparency = 1;
        l_TextLabel_0.TextTransparency = 1;
        l_TextLabel_0.TextStrokeTransparency = 1;
        if v27 then
            v27.ImageTransparency = 1;
        end;
        local v30 = TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        local v31 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        local v32 = l_TweenService_0:Create(l_Frame_0, v30, {
            Size = UDim2.new(0, 0, 0, 64)
        });
        local v33 = l_TweenService_0:Create(l_Frame_0, v31, {
            BackgroundTransparency = 0.3
        });
        local v34 = l_TweenService_0:Create(l_TextLabel_0, v31, {
            TextTransparency = 0, 
            TextStrokeTransparency = 0
        });
        v32:Play();
        v33:Play();
        v34:Play();
        if v27 then
            l_TweenService_0:Create(v27, v31, {
                ImageTransparency = 0
            }):Play();
        end;
        task.delay(v18.Duration or 10, function() --[[ Line: 192 ]]
            -- upvalues: l_Frame_0 (copy), l_TweenService_0 (ref), v31 (copy), l_TextLabel_0 (copy), v27 (ref)
            if l_Frame_0 and l_Frame_0.Parent then
                local v35 = l_TweenService_0:Create(l_Frame_0, v31, {
                    BackgroundTransparency = 1
                });
                local v36 = l_TweenService_0:Create(l_TextLabel_0, v31, {
                    TextTransparency = 1, 
                    TextStrokeTransparency = 1
                });
                v35:Play();
                v36:Play();
                if v27 then
                    l_TweenService_0:Create(v27, v31, {
                        ImageTransparency = 1
                    }):Play();
                end;
                v35.Completed:Wait();
                if l_Frame_0 then
                    l_Frame_0:Destroy();
                end;
            end;
        end);
        return;
    end;
end;
return v4;