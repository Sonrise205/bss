local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
local l_Unit_0 = Vector3.new(1, 2, 1, 0).Unit;
local v4 = Color3.fromRGB(50, 255, 50);
local v5 = {
    Color3.fromRGB(27, 147, 255), 
    Color3.fromRGB(28, 170, 40), 
    Color3.fromRGB(248, 0, 9), 
    Color3.fromRGB(165, 155, 62)
};
return function(v6) --[[ Line: 23 ]] --[[ Name: run ]]
    -- upvalues: l_Unit_0 (copy), v4 (copy), v5 (copy), l_TweenService_0 (copy)
    local l_Pos_0 = v6.Pos;
    if not l_Pos_0 then
        return;
    else
        local v8 = v6.Dur or 0.4;
        local v9 = v6.Radius or 4;
        local v10 = v6.Delay or 1.6;
        local v11 = l_Pos_0 + l_Unit_0 * 40;
        local v12 = l_Pos_0 - Vector3.new(0, 1 * v9, 0);
        local v13 = v6.ColorID or math.random(1, 4);
        local v14 = true;
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        if v6.Target then
            v14 = l_LocalPlayer_0 == v6.Target;
        elseif v6.Friendly then
            v14 = true;
        end;
        if v14 then
            require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(l_Pos_0, v9, v10 + v8, v4);
        end;
        wait(v10);
        local v16 = script.Star:Clone();
        local _ = v9 + v9;
        v16.CFrame = CFrame.new(v11, v12);
        v16.CFrame = v16.CFrame * CFrame.Angles(0, 0, 3.141592653589793);
        v16.Parent = game.Workspace.Particles;
        v16.Color = v5[v13];
        v16.Sound.PlaybackSpeed = 0.8571428571428572 + (math.random(3) - 1) * 0.14285714285714285;
        v16.Sound:Play();
        local v18 = TweenInfo.new(v8, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        local v19 = l_TweenService_0:Create(v16, v18, {
            Transparency = 0, 
            CFrame = CFrame.new(v12, v12 - l_Unit_0)
        });
        v19:Play();
        v19.Completed:Connect(function() --[[ Line: 90 ]]
            -- upvalues: v16 (copy)
            v16.Sparkles.Enabled = false;
            v16.Transparency = 1;
            wait(1.5);
            v16:Destroy();
        end);
        wait(v8 * 0.8);
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = l_Pos_0, 
            Radius = 4, 
            Dur = 1, 
            Color = Color3.fromRGB(252, 254, 135)
        });
        return;
    end;
end;