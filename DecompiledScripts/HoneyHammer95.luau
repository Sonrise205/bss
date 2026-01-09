local _ = {};
return function(v1) --[[ Line: 4 ]] --[[ Name: run ]]
    local l_Character_0 = v1.Player.Character;
    if not l_Character_0 then
        return;
    else
        local l_CFrame_0 = v1.CFrame;
        local v4 = l_CFrame_0:ToWorldSpace(CFrame.Angles(0, -1.5707963267948966, 0));
        local v5 = v4:ToWorldSpace(CFrame.Angles(0, 0, 1.5707963267948966));
        local l_l_Character_0_FirstChild_0 = l_Character_0:FindFirstChild("Honey Hammer");
        if l_l_Character_0_FirstChild_0 then
            l_l_Character_0_FirstChild_0.Head.SurfaceGui.ImageLabel.Image = script.FaceShocked.Texture;
        end;
        v4 = v4 + Vector3.new(0, 8, 0, 0);
        v5 = v5 + l_CFrame_0.lookVector * 25;
        local v7 = require(game.ReplicatedStorage.SoundTools);
        local v8 = script.Sound:Clone();
        v8.Name = "HHSound";
        v8.PlaybackSpeed = 0.95;
        v7.Play(v8, v5.Position);
        local v9 = script.Hammer:Clone();
        v9:SetPrimaryPartCFrame(v4);
        v9.Parent = game.Workspace.Camera;
        local v10 = {};
        local function v11(v12) --[[ Line: 51 ]] --[[ Name: storeTransparencies ]]
            -- upvalues: v10 (copy), v11 (copy)
            if v12:IsA("BasePart") then
                v10[v12] = v12.Transparency;
            end;
            for _, v14 in ipairs(v12:GetChildren()) do
                v11(v14);
            end;
        end;
        v11(v9);
        local function v15(v16, v17) --[[ Line: 67 ]] --[[ Name: propegateTransparency ]]
            -- upvalues: v10 (copy), v15 (copy)
            if v16:IsA("BasePart") then
                local v18 = v10[v16];
                v16.Transparency = v18 + (1 - v18) * v17;
            end;
            for _, v20 in ipairs(v16:GetChildren()) do
                v15(v20, v17);
            end;
        end;
        local l_TweenService_0 = game:GetService("TweenService");
        local l_CFrameValue_0 = Instance.new("CFrameValue");
        l_CFrameValue_0.Value = v4;
        l_CFrameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 92 ]]
            -- upvalues: v9 (copy), l_CFrameValue_0 (copy)
            v9:SetPrimaryPartCFrame(l_CFrameValue_0.Value);
        end);
        local v23 = l_TweenService_0:Create(l_CFrameValue_0, TweenInfo.new(0.7, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Value = v5
        });
        v23:Play();
        v23.Completed:Connect(function() --[[ Line: 107 ]]
            -- upvalues: v5 (ref), l_CFrame_0 (copy), v9 (copy), v1 (copy)
            require(game.ReplicatedStorage.ParticleTools):MakeShockwave(v5.Position + l_CFrame_0.lookVector * 15, 40, 20, 0.5);
            v9:Destroy();
            local l_Player_0 = v1.Player;
            if not l_Player_0.Parent or not l_Player_0.Character or not l_Player_0.Character.PrimaryPart then
                return;
            else
                return;
            end;
        end);
        wait(1);
        if l_l_Character_0_FirstChild_0 then
            l_l_Character_0_FirstChild_0.Head.SurfaceGui.ImageLabel.Image = script.FaceDefault.Texture;
        end;
        return;
    end;
end;