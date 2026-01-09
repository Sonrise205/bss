local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local v2 = require(game.ReplicatedStorage.SoundTools);
return function(v3) --[[ Line: 12 ]] --[[ Name: run ]]
    -- upvalues: l_TweenService_0 (copy), v2 (copy)
    local l_Pos_0 = v3.Pos;
    if not l_Pos_0 then
        return;
    else
        local v5 = v3.Dur or 0.6;
        local v6 = v3.Radius or 10;
        local v7 = v3.Delay or 1.5;
        local v8 = l_Pos_0 + Vector3.new(0, 6 * v6, 0);
        local v9 = l_Pos_0 - Vector3.new(0, 1 * v6, 0);
        local v10 = true;
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        if v3.Target then
            v10 = l_LocalPlayer_0 == v3.Target;
        elseif v3.Friendly then
            v10 = true;
        end;
        if v10 then
            local v12 = nil;
            if v3.Friendly then
                v12 = Color3.fromRGB(50, 255, 50);
            end;
            require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(l_Pos_0 + Vector3.new(0, 3, 0, 0), v6, v7 + v5 * 0.66, v12);
        end;
        wait(v7);
        local v13 = script.Coal:Clone();
        local v14 = v6 + v6;
        v13.Size = Vector3.new(v14, v14, v14);
        v13.CFrame = CFrame.new(v8);
        v13.Parent = game.Workspace.Particles;
        local v15 = TweenInfo.new(v5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        local v16 = l_TweenService_0:Create(v13, v15, {
            Transparency = 0, 
            CFrame = CFrame.new(v9)
        });
        v16:Play();
        v16.Completed:Connect(function() --[[ Line: 74 ]]
            -- upvalues: v13 (copy)
            v13:Destroy();
        end);
        wait(v5 * 0.8);
        local l_Sound_0 = Instance.new("Sound");
        l_Sound_0.SoundId = "rbxassetid://5127159216";
        l_Sound_0.PlaybackSpeed = 0.7 + math.random() * 0.5;
        l_Sound_0.Volume = 2;
        v2.Play(l_Sound_0, l_Pos_0);
        require(game.ReplicatedStorage.ParticleTools):MakeShockwave(l_Pos_0, v6 * 4, 16, 0.4, nil);
        return;
    end;
end;