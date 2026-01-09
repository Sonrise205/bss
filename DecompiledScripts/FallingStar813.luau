local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
local l_Unit_0 = Vector3.new(1, 2, 1, 0).Unit;
local v4 = Color3.fromRGB(50, 255, 50);
return function(v5) --[[ Line: 15 ]] --[[ Name: run ]]
    -- upvalues: l_Unit_0 (copy), v4 (copy), l_TweenService_0 (copy)
    local l_Pos_0 = v5.Pos;
    if not l_Pos_0 then
        return;
    else
        local v7 = v5.Dur or 0.4;
        local v8 = v5.Radius or 4;
        local v9 = v5.Delay or 1.6;
        local v10 = l_Pos_0 + l_Unit_0 * 40;
        local v11 = l_Pos_0 - Vector3.new(0, 1 * v8, 0);
        local v12 = true;
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        if v5.Target then
            v12 = l_LocalPlayer_0 == v5.Target;
        elseif v5.Friendly then
            v12 = true;
        end;
        if v12 then
            require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(l_Pos_0, v8, v9 + v7, v4);
        end;
        wait(v9);
        local v14 = script.Star:Clone();
        local _ = v8 + v8;
        v14.CFrame = CFrame.new(v10, v11);
        v14.Parent = game.Workspace.Particles;
        v14.Sound.PlaybackSpeed = 0.8571428571428572 + (math.random(3) - 1) * 0.14285714285714285;
        v14.Sound:Play();
        local v16 = TweenInfo.new(v7, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        local v17 = l_TweenService_0:Create(v14, v16, {
            Transparency = 0, 
            CFrame = CFrame.new(v11, v11 - l_Unit_0)
        });
        v17:Play();
        v17.Completed:Connect(function() --[[ Line: 75 ]]
            -- upvalues: v14 (copy)
            v14.Sparkles.Enabled = false;
            v14.Transparency = 1;
            wait(1.5);
            v14:Destroy();
        end);
        wait(v7 * 0.8);
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = l_Pos_0, 
            Radius = 4, 
            Dur = 1, 
            Color = Color3.fromRGB(252, 254, 135)
        });
        return;
    end;
end;