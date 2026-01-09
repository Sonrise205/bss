local _ = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
return function(v3) --[[ Line: 9 ]] --[[ Name: run ]]
    local l_Player_0 = v3.Player;
    if not l_Player_0 or not l_Player_0.Character or not l_Player_0.Character.PrimaryPart then
        return;
    else
        local function _() --[[ Line: 20 ]] --[[ Name: getPos ]]
            -- upvalues: l_Player_0 (copy)
            if not l_Player_0 or not l_Player_0.Character then
                return nil;
            elseif not l_Player_0.Character.PrimaryPart then
                return nil;
            else
                return l_Player_0.Character.PrimaryPart.Position + Vector3.new(0, 8, 0, 0);
            end;
        end;
        local v6 = script.SnowEmitter:Clone();
        local v7 = 4 * (1 - UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value / 21);
        local l_SnowParticles_0 = v6.SnowParticles;
        l_SnowParticles_0.Rate = l_SnowParticles_0.Rate * v7;
        l_SnowParticles_0 = v6.FogParticles;
        l_SnowParticles_0.Rate = l_SnowParticles_0.Rate * v7;
        v6.Parent = workspace.Particles;
        v6.CFrame = CFrame.new(if l_Player_0 and l_Player_0.Character then if l_Player_0.Character.PrimaryPart then l_Player_0.Character.PrimaryPart.Position + Vector3.new(0, 8, 0, 0) else nil else nil);
        l_SnowParticles_0 = game:GetService("RunService");
        local v9 = nil;
        v9 = l_SnowParticles_0.RenderStepped:Connect(function(_) --[[ Line: 54 ]]
            -- upvalues: v6 (copy), v9 (ref), l_Player_0 (copy)
            if not v6.Parent then
                v9:Disconnect();
                return;
            else
                local v11 = if l_Player_0 and l_Player_0.Character then if l_Player_0.Character.PrimaryPart then l_Player_0.Character.PrimaryPart.Position + Vector3.new(0, 8, 0, 0) else nil else nil;
                if not v11 then
                    v6:Destroy();
                    v9:Disconnect();
                    return;
                else
                    v6.CFrame = CFrame.new(v11);
                    return;
                end;
            end;
        end);
        spawn(function() --[[ Line: 74 ]]
            -- upvalues: v6 (copy)
            wait(1.5);
            if v6.Parent then
                v6.FogParticles.Enabled = false;
                v6.SnowParticles.Enabled = false;
            end;
            wait(2);
            v6:Destroy();
        end);
        local v12 = script.SoundSnowbells:Clone();
        v12.Parent = l_Player_0.Character.PrimaryPart;
        v12:Play();
        game:GetService("Debris"):AddItem(v12, v12.TimeLength + 0.01);
        return;
    end;
end;