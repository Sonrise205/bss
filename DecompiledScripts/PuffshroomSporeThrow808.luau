local _ = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
return function(v3) --[[ Line: 9 ]] --[[ Name: run ]]
    local l_Start_0 = v3.Start;
    local l_End_0 = v3.End;
    local v6 = v3.Scale or 1;
    local l_Magnitude_0 = (l_End_0 - l_Start_0).Magnitude;
    local v8 = math.pow(l_Magnitude_0, 0.7) / 6 + 0.2;
    local v9 = script.SporeCloud:Clone();
    v9.Position = l_Start_0;
    v9.Parent = game.Workspace.Particles;
    v9.Sound.PlaybackSpeed = 0.5 + math.random() * 0.25;
    v9.Sound:Play();
    local l_Size_0 = v9.Size;
    v6 = 1 + (v6 - 1) * 0.2;
    v9.Size = Vector3.new(l_Size_0.X * v6, l_Size_0.Y * v6, l_Size_0.Z * v6);
    local v11 = 0;
    local v12 = 1 / v8;
    local v13 = 5 + l_Magnitude_0 * 0.25;
    local v14 = CFrame.Angles(math.rad(math.random() * 360), 0, 0);
    local v15 = nil;
    local v16 = nil;
    local v17 = 1;
    local function v23(v18) --[[ Line: 52 ]] --[[ Name: onRenderStepped ]]
        -- upvalues: v11 (ref), v17 (ref), v12 (copy), l_End_0 (copy), v6 (ref), v15 (ref), v9 (copy), l_Start_0 (copy), v16 (ref), v13 (copy), v14 (copy)
        v11 = v11 + v18;
        v17 = v17 + v18;
        if v17 >= 0.03333333333333333 then
            v17 = 0;
            local v19 = v11 * v12;
            if v19 >= 0.99 then
                require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                    Pos = l_End_0, 
                    Dur = 1, 
                    Radius = 16 * v6, 
                    Color = Color3.fromRGB(156, 157, 157)
                });
                v15:Disconnect();
                v9:Destroy();
                return;
            else
                local v20 = l_Start_0:Lerp(l_End_0, v19);
                local v21 = nil;
                v21 = math.pow(if v19 < 0.5 then v19 * 2 else 1 - (v19 - 0.5) * 2, 0.125);
                if not v16 then
                    v16 = v21;
                    v16 = -v21;
                    v21 = 0;
                else
                    v21 = v21 + v16;
                end;
                local v22 = math.clamp(v21 * 2, 0, 1) * v13;
                v20 = Vector3.new(v20.X, v20.Y + v22, v20.Z);
                v9.CFrame = (CFrame.new(v20) * v14):ToWorldSpace(CFrame.Angles(0, math.rad(v11 * 360 * 0.5), (math.rad(v11 * 360 * 1))));
            end;
        end;
    end;
    v15 = game:GetService("RunService").RenderStepped:Connect(v23);
end;