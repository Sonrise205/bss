local v0 = {};
local v1 = require(game.ReplicatedStorage.Orbiter);
local _ = require(game.ReplicatedStorage.ParticleTools);
local l_Value_0 = game.ReplicatedStorage.Config.GummyStarDur.Value;
local v4 = nil;
local v5 = 0;
local v6 = Color3.fromRGB(242, 129, 255);
local v7 = Color3.fromRGB(33, 255, 201);
local v8 = Vector3.new(Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).X * 8, Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).Y * 8, Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).Z * 8);
local function _() --[[ Line: 26 ]] --[[ Name: getStarModelFolder ]]
    local l_GummyStars_0 = workspace.Particles:FindFirstChild("GummyStars");
    if not l_GummyStars_0 then
        l_GummyStars_0 = Instance.new("Folder");
        l_GummyStars_0.Name = "GummyStars";
        l_GummyStars_0.Parent = workspace.Particles;
    end;
    return l_GummyStars_0;
end;
local function _(v11) --[[ Line: 41 ]] --[[ Name: charToHead ]]
    if not v11 or v11.Parent == nil then
        return nil;
    else
        local v12 = v11:FindFirstChild("UpperTorso") or v11:FindFirstChild("Torso");
        if not v12 then
            return nil;
        else
            return v12;
        end;
    end;
end;
v0.HeadToStarCF = function(v14) --[[ Line: 50 ]] --[[ Name: HeadToStarCF ]]
    local l_CFrame_0 = v14.CFrame;
    local l_Position_0 = l_CFrame_0.Position;
    local v17 = Vector3.new(l_Position_0.X, l_Position_0.Y + 5, l_Position_0.Z);
    local l_LookVector_0 = l_CFrame_0.LookVector;
    l_LookVector_0 = Vector3.new(l_LookVector_0.X, 0, l_LookVector_0.Z);
    return (CFrame.new(v17, v17 + l_LookVector_0));
end;
v0.MakeStar = function(v19) --[[ Line: 68 ]] --[[ Name: MakeStar ]]
    -- upvalues: v4 (ref), v0 (copy), v5 (ref), v1 (copy), l_Value_0 (copy), v6 (copy), v7 (copy)
    if not v4 then
        v4 = {};
        if not workspace.Particles:FindFirstChild("GummyStars") then
            local l_Folder_0 = Instance.new("Folder");
            l_Folder_0.Name = "GummyStars";
            l_Folder_0.Parent = workspace.Particles;
        end;
    end;
    local l_Char_0 = v19.Char;
    if not l_Char_0 then
        return nil;
    elseif v4[l_Char_0] then
        return nil;
    else
        local v22 = if not l_Char_0 or l_Char_0.Parent == nil then nil else l_Char_0:FindFirstChild("UpperTorso") or l_Char_0:FindFirstChild("Torso") or nil;
        if not v22 then
            return nil;
        else
            local v23 = v0.HeadToStarCF(v22);
            if not v23 then
                return nil;
            else
                local v24 = {
                    Active = true, 
                    StartTime = tick(), 
                    Head = v22, 
                    Char = l_Char_0, 
                    Volume = 1, 
                    Age = 0, 
                    LastUpdateAge = 0, 
                    Scale = 1, 
                    LastGoo = 0
                };
                local v25 = script["Gummy Star"]:Clone();
                v25.CFrame = v23;
                v25.Size = Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0);
                v25.BodyGyro.CFrame = v23;
                v25.Parent = workspace.Particles.GummyStars;
                v5 = v5 + 1;
                v25.Song:Play();
                v24.MusicDampener = require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v25, 250, 1.05);
                local v32 = v1.new({
                    Root = v22, 
                    Dur = l_Value_0, 
                    Model = v25, 
                    Scale = 1, 
                    OnUpdate = function(v26) --[[ Line: 139 ]] --[[ Name: OnUpdate ]]
                        -- upvalues: v6 (ref), v7 (ref), l_Value_0 (ref), v24 (ref)
                        local v27 = math.cos(v26.Age * 3.141592653589793 * 1.5);
                        v27 = (math.pow(math.abs(v27), 0.4) * math.sign(v27) + 1) / 2;
                        v26.Model.Color = v6:lerp(v7, v27);
                        local l_FillBar_0 = v26.Model.GuiAttach.Gui.Frame.ProgressBar.FillBar;
                        local v29 = 1 - math.clamp(v26.Age / l_Value_0, 0, 1);
                        l_FillBar_0.Size = UDim2.new(v29, 0, 1, 0);
                        v29 = math.sqrt(v29);
                        v24.Model.Song.Volume = v24.Volume * 0.2 + v24.Volume * (0.8 * v29);
                        v24.MusicDampener.Power = 0.5 + 0.8 * v29;
                    end, 
                    OnExpire = function(v30) --[[ Line: 165 ]] --[[ Name: OnExpire ]]
                        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                            Pos = v30.Model.Position, 
                            Radius = 30, 
                            Color = Color3.fromRGB(242, 129, 255), 
                            Dur = 1
                        });
                        require(game.ReplicatedStorage.SoundTools).Play(script.EndSound:Clone(), v30.Model.Position);
                    end, 
                    OnDestroy = function(_) --[[ Line: 180 ]] --[[ Name: OnDestroy ]]
                        -- upvalues: v4 (ref), l_Char_0 (copy)
                        v4[l_Char_0] = nil;
                    end
                });
                v24.Model = v25;
                v24.Orbiter = v32;
                v4[l_Char_0] = v24;
                return;
            end;
        end;
    end;
end;
v0.GrowStar = function(v33) --[[ Line: 196 ]] --[[ Name: GrowStar ]]
    -- upvalues: v4 (ref), v8 (copy)
    if not v4 then
        return nil;
    else
        local l_Char_1 = v33.Char;
        if not l_Char_1 then
            return nil;
        else
            local v35 = v4[l_Char_1];
            if not v35 or not v35.Active then
                return nil;
            else
                local v36 = v33.Goo or 0;
                if v36 == v35.LastGoo then
                    return nil;
                else
                    v35.LastGoo = v36;
                    local v37 = require(game.ReplicatedStorage.NumberCommas);
                    v35.Model.GuiAttach.Gui.Frame.TextLabel.Text = v37(v36);
                    local v38 = math.pow(math.clamp(v36 / 250000000000, 0, 1), 0.25);
                    v35.Model.Song.EmitterSize = v38 * 20 + 30;
                    v35.Volume = v38 * 0.9 + 0.5;
                    local v39 = v38 * 2 + 1;
                    v35.Orbiter.Scale = v39;
                    v35.Scale = v39;
                    v35.Model.Honey.Rate = v38 * 50 + 5;
                    v35.Model.Sparkles.Rate = v38 * 16 + 15;
                    v35.Model.Size = Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0):lerp(v8, v38);
                    return;
                end;
            end;
        end;
    end;
end;
v0.DestroyStar = function(v40) --[[ Line: 249 ]] --[[ Name: DestroyStar ]]
    -- upvalues: v4 (ref), v5 (ref)
    if not v4 then
        return nil;
    else
        local l_Char_2 = v40.Char;
        if not l_Char_2 then
            return nil;
        else
            local v42 = v4[l_Char_2];
            if not v42 or not v42.Active then
                return nil;
            else
                v5 = v5 - 1;
                v42.Active = false;
                if v42.Orbiter and v42.Orbiter.Active then
                    v42.Orbiter:Destroy();
                end;
                return;
            end;
        end;
    end;
end;
v0.Run = function(v43) --[[ Line: 278 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy)
    local l_Action_0 = v43.Action;
    if not l_Action_0 then
        return;
    elseif l_Action_0 == "Make" then
        return v0.MakeStar(v43);
    elseif l_Action_0 == "Grow" then
        return v0.GrowStar(v43);
    elseif l_Action_0 == "Destroy" then
        return v0.DestroyStar(v43);
    else
        return nil;
    end;
end;
return v0.Run;