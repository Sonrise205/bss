local _ = {};
local v1 = require(game.ReplicatedStorage.CCRocketUtil);
return function(v2) --[[ Line: 10 ]] --[[ Name: run ]]
    -- upvalues: v1 (copy)
    local l_Position_0 = v2.Start.Position;
    local l_Target_0 = v2.Target;
    local l_Magnitude_0 = (l_Target_0 - l_Position_0).Magnitude;
    local v6 = v1.GetLaunchTime(l_Magnitude_0);
    require(game.ReplicatedStorage.ParticleTools):MakeExplosion(l_Position_0);
    local v7 = script.SoundBoom:Clone();
    local v8 = require(game.ReplicatedStorage.SoundTools);
    v8.Play(v7, l_Position_0, 3);
    local v9 = v1.GetDelayTime();
    wait(v9);
    local v10 = script.Rocket:Clone();
    v10.CFrame = v2.Start;
    v10.Parent = game.Workspace.Particles;
    local v11 = CFrame.Angles(-1.5707963267948966, 0, 0);
    local function _(v12) --[[ Line: 43 ]] --[[ Name: convertCFToModel ]]
        -- upvalues: v11 (copy)
        return v12 * v11;
    end;
    local v14 = 0;
    local v15 = 1 / v6;
    local v16 = 5 + l_Magnitude_0 * 0.6;
    local v17 = nil;
    local v18 = nil;
    local l_l_Position_0_0 = l_Position_0;
    local v20 = nil;
    local v21 = l_Position_0:Lerp(l_Target_0, 0.5);
    v21 = Vector3.new(v21.X, l_Target_0.Y - 0.2, v21.Z);
    local function v29(v22) --[[ Line: 67 ]] --[[ Name: onRenderStepped ]]
        -- upvalues: v14 (ref), v15 (copy), v18 (ref), v10 (copy), v8 (copy), l_Target_0 (copy), l_Position_0 (copy), v17 (ref), v16 (copy), l_l_Position_0_0 (ref), v20 (ref), v11 (copy)
        v14 = v14 + v22;
        local v23 = v14 * v15;
        if v23 >= 0.99 then
            v18:Disconnect();
            v10:Destroy();
            local v24 = script.SoundExplosion:Clone();
            v8.Play(v24, l_Target_0, 6);
            require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                Pos = l_Target_0, 
                Dur = 0.8
            });
            return;
        else
            local v25 = l_Position_0:Lerp(l_Target_0, v23);
            local v26 = nil;
            v26 = math.pow(if v23 < 0.5 then v23 * 2 else 1 - (v23 - 0.5) * 2, 0.125);
            if not v17 then
                v17 = v26;
                v17 = -v26;
                v26 = 0;
            else
                v26 = v26 + v17;
            end;
            local v27 = math.clamp(v26 * 2, 0, 1) * v16;
            v25 = Vector3.new(v25.X, v25.Y + v27, v25.Z);
            local l_Unit_0 = (v25 - l_l_Position_0_0).Unit;
            if v20 then
                l_Unit_0 = v20:Lerp(l_Unit_0, 0.2);
            end;
            v20 = l_Unit_0;
            l_l_Position_0_0 = v25;
            v10.CFrame = CFrame.new(v25, v25 + l_Unit_0) * v11;
            return;
        end;
    end;
    v18 = game:GetService("RunService").RenderStepped:Connect(v29);
end;