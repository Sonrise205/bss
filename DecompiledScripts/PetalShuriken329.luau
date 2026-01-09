local _ = {};
return function(v1) --[[ Line: 4 ]] --[[ Name: run ]]
    local v2 = script.PetalShuriken:Clone();
    v2.Parent = game.Workspace.Particles;
    if v1.SoundSpeed then
        v2.Gem.Sound.PlaybackSpeed = v1.SoundSpeed;
    end;
    v2.Gem.Sound.PlaybackSpeed = 0.9 + 0.2 * math.random();
    v2.Gem.Sound:Play();
    local l_PosStart_0 = v1.PosStart;
    local l_PosEnd_0 = v1.PosEnd;
    l_PosEnd_0 = Vector3.new(l_PosEnd_0.X, l_PosStart_0.Y, l_PosEnd_0.Z);
    local l_Magnitude_0 = (l_PosStart_0 - l_PosEnd_0).Magnitude;
    local v6 = l_Magnitude_0 / (v1.Speed or 90);
    local v7 = 12 * l_Magnitude_0;
    local function v8(v9, v10) --[[ Line: 38 ]] --[[ Name: setModelTrans ]]
        -- upvalues: v8 (copy)
        if v9:IsA("BasePart") then
            v9.Transparency = v10;
        end;
        for _, v12 in ipairs(v9:GetChildren()) do
            v8(v12, v10);
        end;
    end;
    local function v18(v13) --[[ Line: 53 ]] --[[ Name: updatePS ]]
        -- upvalues: l_PosStart_0 (copy), l_PosEnd_0 (ref), v7 (copy), v2 (copy), v8 (copy)
        local v14 = l_PosStart_0:Lerp(l_PosEnd_0, v13);
        local v15 = v7 * v13;
        local v16 = CFrame.new(v14):ToWorldSpace((CFrame.Angles(0, math.rad(v15), 0)));
        v2:SetPrimaryPartCFrame(v16);
        local v17 = v13 * v13 * 0.8;
        v8(v2, v17);
    end;
    local v19 = 0;
    local v20 = 1 / v6;
    local function v23(v21) --[[ Line: 77 ]] --[[ Name: onRenderStepped ]]
        -- upvalues: v19 (ref), v20 (copy), v18 (copy)
        v19 = v19 + v21;
        local v22 = v19 * v20;
        v18(v22);
    end;
    local v24 = game:GetService("RunService").RenderStepped:Connect(v23);
    wait(v6);
    v24:Disconnect();
    v2.Gem.ParticleEmitter.Enabled = false;
    v8(v2, 1);
    wait(1);
    v2:Destroy();
end;