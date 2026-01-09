local _ = game:GetService("TweenService");
local _ = game:GetService("Debris");
local _ = require(game.ReplicatedStorage.SoundTools);
return function(v3) --[[ Line: 7 ]] --[[ Name: run ]]
    local l_Start_0 = v3.Start;
    local l_End_0 = v3.End;
    local v6 = v3.Scale or 1;
    local l_Magnitude_0 = (l_End_0 - l_Start_0).Magnitude;
    local v8 = math.pow(l_Magnitude_0, 0.7) / 10 + 0.2;
    local v9 = script.Snowball:Clone();
    v9.Position = l_Start_0;
    v9.Parent = game.Workspace.Particles;
    local l_Size_0 = v9.Size;
    v6 = 1 + (v6 - 1) * 0.2;
    v9.Size = Vector3.new(l_Size_0.X * v6, l_Size_0.Y * v6, l_Size_0.Z * v6);
    local v11 = 0;
    local v12 = 1 / v8;
    local v13 = l_Magnitude_0 * 0.5;
    local v14 = CFrame.Angles(math.rad(math.random() * 360), 0, 0);
    local v15 = nil;
    local v16 = nil;
    local function v22(v17) --[[ Line: 43 ]] --[[ Name: onRenderStepped ]]
        -- upvalues: v11 (ref), v12 (copy), l_End_0 (copy), v6 (ref), v15 (ref), v9 (copy), l_Start_0 (copy), v16 (ref), v13 (copy), v14 (copy)
        v11 = v11 + v17;
        local v18 = v11 * v12;
        if v18 >= 0.95 then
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
            local v19 = l_Start_0:Lerp(l_End_0, v18);
            local v20 = nil;
            v20 = math.pow(if v18 < 0.5 then v18 * 2 else 1 - (v18 - 0.5) * 2, 0.125);
            if not v16 then
                v16 = v20;
                v16 = -v20;
                v20 = 0;
            else
                v20 = v20 + v16;
            end;
            local v21 = math.clamp(v20 * 2, 0, 1) * v13;
            v19 = Vector3.new(v19.X, v19.Y + v21, v19.Z);
            v9.CFrame = (CFrame.new(v19) * v14):ToWorldSpace(CFrame.Angles(0, math.rad(v11 * 360), (math.rad(v11 * 360 * 2))));
            return;
        end;
    end;
    v15 = game:GetService("RunService").RenderStepped:Connect(v22);
end;