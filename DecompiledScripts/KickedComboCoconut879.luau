local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
return function(v3) --[[ Line: 13 ]] --[[ Name: run ]]
    -- upvalues: l_TweenService_0 (copy)
    local v4 = v3.Rad or 10;
    local l_Pos1_0 = v3.Pos1;
    local v6 = script.ComboCoconut:Clone();
    local v7 = (v4 + v4) * 0.8;
    v6.Size = Vector3.new(v7, v7, v7);
    v6.CFrame = CFrame.new(l_Pos1_0, l_Pos1_0 + Vector3.new(1 - 2 * math.random(), 1 - 2 * math.random(), 1 - 2 * math.random()));
    v6.Parent = game.Workspace.Particles;
    local v8 = 125 + v3.Points;
    local v9 = v6.CFrame + Vector3.new(0, v8, 0);
    local v10 = TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    local v11 = l_TweenService_0:Create(v6, v10, {
        Transparency = 0, 
        CFrame = v9
    });
    v11:Play();
    v11.Completed:Connect(function() --[[ Line: 36 ]]
        -- upvalues: v6 (copy)
        v6.Transparency = 1;
        for _, v13 in ipairs(v6:GetChildren()) do
            if v13:IsA("ParticleEmitter") then
                v13.Enabled = false;
            end;
        end;
        wait(2);
        v6:Destroy();
    end);
end;