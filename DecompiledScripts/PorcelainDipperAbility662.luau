return function(v0) --[[ Line: 3 ]] --[[ Name: effect ]]
    if not v0.Player.Character then
        return;
    else
        local v1 = script.Dipper:Clone();
        local l_CFrame_0 = v0.CFrame;
        local v3 = l_CFrame_0 - Vector3.new(0, 8, 0, 0);
        local v4 = (l_CFrame_0 + Vector3.new(0, 4, 0, 0)) * CFrame.fromEulerAnglesXYZ(0, 6.265732014659643, 0);
        v1:SetPrimaryPartCFrame(v3);
        v1.Parent = game.Workspace.Particles;
        local v5 = require(game.ReplicatedStorage.SoundTools);
        local v6 = script.Sound:Clone();
        v6.Name = "PDipperSound";
        v5.Play(v6, v4.Position);
        local l_TweenService_0 = game:GetService("TweenService");
        local l_NumberValue_0 = Instance.new("NumberValue");
        l_NumberValue_0.Value = 0;
        l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 36 ]]
            -- upvalues: v3 (copy), v4 (ref), l_NumberValue_0 (copy), v1 (copy)
            local v9 = v3:Lerp(v4, l_NumberValue_0.Value) * CFrame.fromEulerAnglesXYZ(0, math.rad(720 * l_NumberValue_0.Value), 0);
            v1:SetPrimaryPartCFrame(v9);
        end);
        local v10 = l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Value = 1
        });
        v10:Play();
        v10.Completed:Connect(function() --[[ Line: 56 ]]
            -- upvalues: l_NumberValue_0 (copy), v1 (copy), l_CFrame_0 (copy), l_TweenService_0 (copy)
            l_NumberValue_0:Destroy();
            v1.Honey.Material = Enum.Material.Neon;
            wait(0.1);
            local v11 = script.Spotlight:Clone();
            local l_Y_0 = v11.Size.Y;
            v11.Position = Vector3.new(l_CFrame_0.Position.X, l_CFrame_0.Position.Y + l_Y_0 * 2, l_CFrame_0.Position.Z);
            v11.Parent = game.Workspace.Particles;
            l_TweenService_0:Create(v11, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                Position = l_CFrame_0.Position - Vector3.new(0, l_Y_0 * 1.5, 0), 
                Transparency = 1
            }):Play();
            wait(0.2);
            v1:Destroy();
            wait(0.4);
            v11:Destroy();
        end);
        return;
    end;
end;