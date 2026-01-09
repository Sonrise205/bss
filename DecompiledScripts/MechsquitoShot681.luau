local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
local l_Unit_0 = Vector3.new(1, 2, 1, 0).Unit;
local _ = Color3.fromRGB(50, 255, 50);
return function(v5) --[[ Line: 15 ]] --[[ Name: run ]]
    -- upvalues: l_TweenService_0 (copy), l_Unit_0 (copy)
    local l_MechsquitoID_0 = v5.MechsquitoID;
    local l_Pos_0 = v5.Pos;
    local v8 = math.max(0, v5.HitTime - workspace.ServerTime.Value);
    local v9 = require(game.ReplicatedStorage.LocalFlyingEntity).GetEntity(l_MechsquitoID_0);
    if not v9 then
        return;
    elseif not v9.Pos then
        return;
    else
        local l_Pos_1 = v9.Pos;
        local v11 = script.Star:Clone();
        v11.CFrame = CFrame.new(l_Pos_1, l_Pos_0);
        v11.Parent = game.Workspace.Particles;
        v11.Sound.PlaybackSpeed = 1.1 + math.random() * 0.25;
        v11.Sound:Play();
        local v12 = TweenInfo.new(v8, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        local v13 = l_TweenService_0:Create(v11, v12, {
            Transparency = 0, 
            CFrame = CFrame.new(l_Pos_0, l_Pos_0 - l_Unit_0)
        });
        v13:Play();
        v13.Completed:Connect(function() --[[ Line: 53 ]]
            -- upvalues: v11 (copy)
            v11.Sparks.Enabled = false;
            v11.Sparks2.Enabled = false;
            v11.Transparency = 1;
            wait(1.5);
            v11:Destroy();
        end);
        wait(v8);
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = l_Pos_0, 
            Radius = 10, 
            Dur = 0.5, 
            Color = Color3.fromRGB(255, 0, 0)
        });
        return;
    end;
end;