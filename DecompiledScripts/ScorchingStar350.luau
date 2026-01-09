local v0 = {};
local v1 = require(game.ReplicatedStorage.Orbiter);
local _ = require(game.ReplicatedStorage.ParticleTools);
local l_Value_0 = game.ReplicatedStorage.Config.ScorchingStarDur.Value;
local v4 = nil;
local v5 = Color3.fromRGB(233, 31, 6);
local v6 = Color3.fromRGB(84, 29, 27);
local v7 = Vector3.new(Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).X * 6, Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).Y * 6, Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).Z * 6);
local function _() --[[ Line: 24 ]] --[[ Name: getStarModelFolder ]]
    local l_ScorchingStars_0 = workspace.Particles:FindFirstChild("ScorchingStars");
    if not l_ScorchingStars_0 then
        l_ScorchingStars_0 = Instance.new("Folder");
        l_ScorchingStars_0.Name = "ScorchingStars";
        l_ScorchingStars_0.Parent = workspace.Particles;
    end;
    return l_ScorchingStars_0;
end;
local function _(v10) --[[ Line: 38 ]] --[[ Name: charToHead ]]
    if not v10 or v10.Parent == nil then
        return nil;
    else
        local v11 = v10:FindFirstChild("UpperTorso") or v10:FindFirstChild("Torso");
        if not v11 then
            return nil;
        else
            return v11;
        end;
    end;
end;
v0.HeadToStarCF = function(v13) --[[ Line: 45 ]] --[[ Name: HeadToStarCF ]]
    local l_CFrame_0 = v13.CFrame;
    local l_Position_0 = l_CFrame_0.Position;
    local v16 = Vector3.new(l_Position_0.X, l_Position_0.Y + 5, l_Position_0.Z);
    local l_LookVector_0 = l_CFrame_0.LookVector;
    l_LookVector_0 = Vector3.new(l_LookVector_0.X, 0, l_LookVector_0.Z);
    return (CFrame.new(v16, v16 + l_LookVector_0));
end;
v0.MakeStar = function(v18) --[[ Line: 63 ]] --[[ Name: MakeStar ]]
    -- upvalues: v4 (ref), v0 (copy), v1 (copy), l_Value_0 (copy), v5 (copy), v6 (copy)
    if not v4 then
        v4 = {};
        if not workspace.Particles:FindFirstChild("ScorchingStars") then
            local l_Folder_0 = Instance.new("Folder");
            l_Folder_0.Name = "ScorchingStars";
            l_Folder_0.Parent = workspace.Particles;
        end;
    end;
    local l_Char_0 = v18.Char;
    if not l_Char_0 then
        return nil;
    elseif v4[l_Char_0] then
        return nil;
    else
        local v21 = if not l_Char_0 or l_Char_0.Parent == nil then nil else l_Char_0:FindFirstChild("UpperTorso") or l_Char_0:FindFirstChild("Torso") or nil;
        if not v21 then
            return nil;
        else
            local v22 = v0.HeadToStarCF(v21);
            if not v22 then
                return nil;
            else
                local v23 = {
                    Active = true, 
                    StartTime = tick(), 
                    Head = v21, 
                    Char = l_Char_0, 
                    Age = 0, 
                    Volume = 1, 
                    LastUpdateAge = 0, 
                    Scale = 1, 
                    LastBubbles = 0, 
                    ShineAge = 0
                };
                local v24 = script["Scorching Star"]:Clone();
                v24.CFrame = v22;
                v24.Size = Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0);
                v24.BodyGyro.CFrame = v22;
                v24.Parent = workspace.Particles.ScorchingStars;
                v24.Song:Play();
                v23.MusicDampener = require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v24, 250, 1.05);
                local v32 = v1.new({
                    Root = v21, 
                    Dur = l_Value_0, 
                    Model = v24, 
                    Scale = 1, 
                    OnUpdate = function(v25) --[[ Line: 124 ]] --[[ Name: OnUpdate ]]
                        -- upvalues: l_Value_0 (ref), v23 (ref), v5 (ref), v6 (ref)
                        local l_FillBar_0 = v25.Model.GuiAttach.Gui.Frame.ProgressBar.FillBar;
                        local v27 = 1 - math.clamp(v25.Age / l_Value_0, 0, 1);
                        l_FillBar_0.Size = UDim2.new(v27, 0, 1, 0);
                        v27 = math.pow(v27, 0.3333333333333333);
                        v23.Model.Song.Volume = v27 * v23.Volume;
                        v23.MusicDampener.Power = 0.5 + 0.8 * v27;
                        local v28 = math.min(v23.LastBubbles / 10000, 1);
                        v23.ShineAge = v23.ShineAge + 0.05 + v28 * 0.1;
                        local v29 = (math.cos(v23.ShineAge) + 1) / 2;
                        v25.Model.Color = v5:lerp(v6, v29);
                    end, 
                    OnExpire = function(v30) --[[ Line: 146 ]] --[[ Name: OnExpire ]]
                        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                            Pos = v30.Model.Position, 
                            Radius = 30, 
                            Color = Color3.fromRGB(233, 31, 6), 
                            Dur = 1
                        });
                    end, 
                    OnDestroy = function(_) --[[ Line: 156 ]] --[[ Name: OnDestroy ]]
                        -- upvalues: v4 (ref), l_Char_0 (copy)
                        v4[l_Char_0] = nil;
                    end
                });
                v23.Model = v24;
                v23.Orbiter = v32;
                v4[l_Char_0] = v23;
                return;
            end;
        end;
    end;
end;
v0.GrowStar = function(v33) --[[ Line: 172 ]] --[[ Name: GrowStar ]]
    -- upvalues: v4 (ref), v7 (copy)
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
                local v36 = v33.Bubbles or 0;
                if v36 == v35.LastBubbles then
                    return nil;
                else
                    v35.LastBubbles = v36;
                    local v37 = require(game.ReplicatedStorage.NumberCommas);
                    v35.Model.GuiAttach.Gui.Frame.TextLabel.Text = v37(v36);
                    local v38 = math.pow(math.clamp(v36 / 10000, 0, 1), 2);
                    v35.Model.Song.EmitterSize = v38 * 20 + 30;
                    v35.Volume = v38 * 0.9 + 1.3;
                    local v39 = v38 * 2 + 1;
                    v35.Orbiter.Scale = v39;
                    v35.Scale = v39;
                    v35.Model.FireParticles.Rate = v38 * 25 + 25;
                    v35.Model.Size = Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0):lerp(v7, v38);
                    return;
                end;
            end;
        end;
    end;
end;
v0.DestroyStar = function(v40) --[[ Line: 222 ]] --[[ Name: DestroyStar ]]
    -- upvalues: v4 (ref)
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
                v42.Active = false;
                if v42.Orbiter and v42.Orbiter.Active then
                    v42.Orbiter:Destroy();
                end;
                return;
            end;
        end;
    end;
end;
v0.Run = function(v43) --[[ Line: 242 ]] --[[ Name: Run ]]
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