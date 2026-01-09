local l_TweenService_0 = game:GetService("TweenService");
local _ = game:GetService("Debris");
local v2 = require(game.ReplicatedStorage.SoundTools);
return function(v3) --[[ Line: 14 ]] --[[ Name: run ]]
    -- upvalues: l_TweenService_0 (copy), v2 (copy)
    local l_Pos_0 = v3.Pos;
    if not l_Pos_0 then
        return;
    else
        local v5 = v3.Dur or 2.6;
        local v6 = nil;
        local v7 = nil;
        local v8 = v3.Combo and 0.6 or 0.6;
        if v5 < v8 then
            v6 = 0;
            v7 = v5;
        else
            v6 = v5 - v8;
            v7 = v8;
        end;
        local v9 = v3.Radius or 10;
        local v10 = l_Pos_0 + Vector3.new(0, 6 * v9, 0);
        local v11 = l_Pos_0 - Vector3.new(0, 1 * v9, 0);
        local v12 = true;
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        if v3.Target then
            v12 = l_LocalPlayer_0 == v3.Target;
        elseif v3.Friendly then
            v12 = true;
        end;
        local v14 = nil;
        local v15 = nil;
        if v3.Combo then
            v14 = v3.Combo % 4 + 1;
            local _ = script.ComboSounds:FindFirstChild("cococombo" .. tostring(v14));
            v15 = math.clamp(math.floor(v3.Combo / 4) / 12.5, 0, 1) * 1 + 1;
        end;
        local v17 = nil;
        if v12 then
            local v18 = nil;
            local l_v9_0 = v9;
            if v3.Friendly then
                l_v9_0 = l_v9_0 * 0.9;
                v18 = if v3.Combo then Color3.fromRGB(135, 255, 99) else Color3.fromRGB(50, 255, 50);
            else
                l_v9_0 = l_v9_0 * 1.1;
            end;
            local v20 = require(game.ReplicatedStorage.ParticleTools);
            local v21 = v6 + v7 * 0.8;
            v17 = v20.MakeWarningDisk(l_Pos_0, l_v9_0, v21, v18);
            if v3.ComboOwner then
                require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v17, 500, 1.25);
                local v22 = l_Pos_0 + Vector3.new(0, 0.5, 0, 0);
                local v23 = require(game.ReplicatedStorage.SoundTools);
                local v24 = v3.Combo == 0;
                if v24 then
                    v23.Play(script.ComboSounds.cococombo_intro:Clone(), v22, nil, true);
                end;
                local v25 = nil;
                v25 = if v24 and v3.ComboOwner == l_LocalPlayer_0 then Color3.fromRGB(2, 78, 255) else Color3.fromRGB(11, 61, 0);
                v20.MakeWarningDisk(v22, v9 * 0.45, v21, v25);
                local v26 = require(game.ReplicatedStorage.LocalFX);
                v26.ClientRun("SpotlightBeam", {
                    Pos = l_Pos_0, 
                    Height = 14, 
                    Radius = l_v9_0, 
                    Color = Color3.fromRGB(23, 46, 255), 
                    Dur = 0.24
                });
                v26.ClientRun("SpotlightBeam", {
                    Pos = l_Pos_0, 
                    Height = 16, 
                    Radius = l_v9_0 * 0.8, 
                    Color = Color3.fromRGB(255, 58, 61), 
                    Delay = 0.12, 
                    Dur = 0.2
                });
                if v3.Combo > 0 then
                    local l_v22_0 = v22 --[[ copy: 20 -> 25 ]];
                    task.spawn(function() --[[ Line: 145 ]]
                        -- upvalues: v3 (copy), v15 (ref), v23 (copy), l_v22_0 (copy)
                        local v28 = v3.Combo - 1;
                        local v29 = v28 % 4 + 1;
                        local v30 = math.clamp(math.floor(v28 / 4) / 12.5, 0, 1);
                        local v31 = 0.25 / v15;
                        wait(v31);
                        local v32 = "cococombo_bass" .. tostring(v29);
                        local v33 = script.ComboSounds:FindFirstChild(v32):Clone();
                        v33.PlaybackSpeed = v30 * 1 + 1;
                        v23.Play(v33, l_v22_0, nil, true);
                    end);
                end;
            end;
        end;
        if v3.Combo and v17 then
            local v34 = script.ComboPart.GuiAttach:Clone();
            v34.Parent = v17;
            local l_TextLabel_0 = v34.Gui.TextLabel;
            l_TextLabel_0.Text = "\240\159\165\165x" .. tostring(v3.Points);
            local v36 = math.pow(math.clamp(v3.Points / 100, 0, 1), 0.75);
            l_TextLabel_0.TextColor3 = Color3.fromRGB(255, 255, 255):Lerp(Color3.fromRGB(0, 255, 30), v36);
            local v37 = v36 * 5 + 7;
            v34.Gui.Size = UDim2.new(v37, 0, v37 * 0.5, 0);
            l_TextLabel_0:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.75);
        end;
        wait(v6);
        local v38 = nil;
        if v3.Combo then
            v38 = script.ComboCoconut:Clone();
            local v39 = math.pow(1 - UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value / 21, 2) * 40 + 15;
            for _, v41 in ipairs(v38:GetChildren()) do
                if v41:IsA("ParticleEmitter") then
                    v41.Rate = v39;
                end;
            end;
            local l_FirstChild_1 = script.ComboSounds:FindFirstChild("cococombo" .. tostring(v14));
            v38.SongSound.PlaybackSpeed = v15;
            v38.SongSound.SoundId = l_FirstChild_1.SoundId;
            v38.SongSound:Play();
        else
            v38 = script.Coconut:Clone();
        end;
        local v43 = (v9 + v9) * 0.8;
        v38.Size = Vector3.new(v43, v43, v43);
        v38.CFrame = CFrame.new(v10, v10 + Vector3.new(1 - 2 * math.random(), 1 - 2 * math.random(), 1 - 2 * math.random()));
        v38.Parent = game.Workspace.Particles;
        local v44 = TweenInfo.new(v7, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
        local v45 = l_TweenService_0:Create(v38, v44, {
            Transparency = 0, 
            CFrame = CFrame.new(v11)
        });
        v45:Play();
        v45.Completed:Connect(function() --[[ Line: 242 ]]
            -- upvalues: v3 (copy), v38 (ref)
            if v3.Combo then
                v38.Transparency = 1;
                for _, v47 in ipairs(v38:GetChildren()) do
                    if v47:IsA("ParticleEmitter") then
                        v47.Enabled = false;
                    end;
                end;
                wait(2);
            end;
            v38:Destroy();
        end);
        wait(v7 * 0.8);
        local l_Sound_0 = Instance.new("Sound");
        l_Sound_0.SoundId = "rbxassetid://3576239937";
        l_Sound_0.PlaybackSpeed = 0.7 + math.random() * 0.5;
        l_Sound_0.Volume = 0.7;
        v2.Play(l_Sound_0, l_Pos_0);
        require(game.ReplicatedStorage.ParticleTools):MakeShockwave(l_Pos_0, v9 * 4, 16, 0.4, nil);
        return;
    end;
end;