local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
local l_Unit_0 = Vector3.new(0, 3, 1, 0).Unit;
local v4 = Color3.fromRGB(95, 57, 239);
return function(v5) --[[ Line: 15 ]] --[[ Name: run ]]
    -- upvalues: l_Unit_0 (copy), v4 (copy), l_TweenService_0 (copy)
    local l_Pos_0 = v5.Pos;
    if not l_Pos_0 then
        return;
    else
        local v7 = v5.Dur or 0.8;
        local v8 = v5.Radius or 4;
        local v9 = v5.Delay or 2.5;
        local v10 = v5.Rank or 1;
        local v11 = l_Pos_0 + l_Unit_0 * 200;
        local v12 = l_Pos_0 - Vector3.new(0, 1 * v8, 0);
        local _ = true;
        local _ = game:GetService("Players").LocalPlayer;
        if true then
            require(game.ReplicatedStorage.ParticleTools).MakeWarningDisk(l_Pos_0, v8, v9 + v7, v4);
        end;
        wait(v9);
        local v15 = script.Meteor:Clone();
        local _ = v8 + v8;
        v15.Mesh.Scale = Vector3.new(v8 * 0.75, v8 * 0.75, v8 * 0.75);
        local v17 = NumberSequence.new({
            NumberSequenceKeypoint.new(0, v8), 
            NumberSequenceKeypoint.new(0.7, v8 * 0.25), 
            NumberSequenceKeypoint.new(1, 0)
        });
        v15.ParticleEmitter1.Size = v17;
        v15.ParticleEmitter2.Size = v17;
        v15.CFrame = CFrame.new(v11, v12);
        v15.Parent = game.Workspace.Particles;
        local v18 = 0.75 * (0.7142857142857143 + (math.random(4) - 1) * 0.14285714285714285);
        v15.SoundFall.PlaybackSpeed = v18;
        v15.SoundFall:Play();
        local v19 = TweenInfo.new(v7, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        local v20 = l_TweenService_0:Create(v15, v19, {
            Transparency = 0, 
            CFrame = CFrame.new(v12, v12 - l_Unit_0)
        });
        v20:Play();
        v20.Completed:Connect(function() --[[ Line: 104 ]]
            -- upvalues: v15 (copy)
            v15.ParticleEmitter1.Enabled = false;
            v15.ParticleEmitter2.Enabled = false;
            v15.Transparency = 1;
            v15.Mesh:Destroy();
            wait(6);
            v15:Destroy();
        end);
        wait(v7 * 0.75);
        if v15 and v15.Parent then
            local v21 = 1 + 0.14285714285714285 * (v10 - 1);
            v15.SoundBoom.PlaybackSpeed = v21 * 0.9;
            v15.SoundBoom:Play();
        end;
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = l_Pos_0, 
            Radius = v8 * 1.25, 
            Dur = 1, 
            Color = Color3.fromRGB(159, 145, 255)
        });
        return;
    end;
end;