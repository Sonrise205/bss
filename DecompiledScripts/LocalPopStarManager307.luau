local v0 = {};
local v1 = require(game.ReplicatedStorage.Orbiter);
local _ = require(game.ReplicatedStorage.ParticleTools);
local l_Value_0 = game.ReplicatedStorage.Config.PopStarDur.Value;
local v4 = nil;
local v5 = 0;
local v6 = Color3.fromRGB(31, 201, 235);
local v7 = Color3.fromRGB(255, 255, 255);
local v8 = Vector3.new(Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).X * 6, Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).Y * 6, Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0).Z * 6);
local l_Value_1 = game.ReplicatedStorage.Config.PopStarMaxStacks.Value;
local function _() --[[ Line: 25 ]] --[[ Name: getStarModelFolder ]]
    local l_PopStars_0 = workspace.Particles:FindFirstChild("PopStars");
    if not l_PopStars_0 then
        l_PopStars_0 = Instance.new("Folder");
        l_PopStars_0.Name = "PopStars";
        l_PopStars_0.Parent = workspace.Particles;
    end;
    return l_PopStars_0;
end;
v0.CharToStar = function(v12) --[[ Line: 39 ]] --[[ Name: CharToStar ]]
    -- upvalues: v4 (ref)
    if not v4 then
        return nil;
    elseif not v12 or not v12.Parent then
        return nil;
    else
        return v4[v12];
    end;
end;
local function _(v13) --[[ Line: 50 ]] --[[ Name: charToHead ]]
    if not v13 or v13.Parent == nil then
        return nil;
    else
        local v14 = v13:FindFirstChild("UpperTorso") or v13:FindFirstChild("Torso") or v13:FindFirstChild("HumanoidRootPart");
        if not v14 then
            return nil;
        else
            return v14;
        end;
    end;
end;
v0.HeadToStarCF = function(v16) --[[ Line: 57 ]] --[[ Name: HeadToStarCF ]]
    local l_CFrame_0 = v16.CFrame;
    local l_Position_0 = l_CFrame_0.Position;
    local v19 = Vector3.new(l_Position_0.X, l_Position_0.Y + 5, l_Position_0.Z);
    local l_LookVector_0 = l_CFrame_0.LookVector;
    l_LookVector_0 = Vector3.new(l_LookVector_0.X, 0, l_LookVector_0.Z);
    return (CFrame.new(v19, v19 + l_LookVector_0));
end;
v0.MakeStar = function(v21) --[[ Line: 75 ]] --[[ Name: MakeStar ]]
    -- upvalues: v4 (ref), v0 (copy), v5 (ref), v1 (copy), l_Value_0 (copy), v6 (copy), v7 (copy)
    if not v4 then
        v4 = {};
        if not workspace.Particles:FindFirstChild("PopStars") then
            local l_Folder_0 = Instance.new("Folder");
            l_Folder_0.Name = "PopStars";
            l_Folder_0.Parent = workspace.Particles;
        end;
    end;
    local l_Char_0 = v21.Char;
    if not l_Char_0 then
        return nil;
    elseif v4[l_Char_0] then
        return nil;
    else
        local v24 = if not l_Char_0 or l_Char_0.Parent == nil then nil else l_Char_0:FindFirstChild("UpperTorso") or l_Char_0:FindFirstChild("Torso") or l_Char_0:FindFirstChild("HumanoidRootPart") or nil;
        if not v24 then
            return nil;
        else
            local v25 = v0.HeadToStarCF(v24);
            if not v25 then
                return nil;
            else
                local v26 = {
                    Active = true, 
                    StartTime = tick(), 
                    Head = v24, 
                    Char = l_Char_0, 
                    Age = 0, 
                    Volume = 1, 
                    CollectColor = 0, 
                    LastUpdateAge = 0, 
                    Scale = 1, 
                    LastGoo = 0
                };
                local v27 = script["Pop Star"]:Clone();
                v27.CFrame = v25;
                v27.Size = Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0);
                v27.BodyGyro.CFrame = v25;
                v27.Parent = workspace.Particles.PopStars;
                v27.Song:Play();
                v5 = v5 + 1;
                v26.MusicDampener = require(game.ReplicatedStorage.MusicPlayer).AddSoundDampener(v27, 250, 1.05);
                local v33 = v1.new({
                    Root = v24, 
                    Dur = l_Value_0, 
                    Model = v27, 
                    Scale = 1, 
                    OnUpdate = function(v28) --[[ Line: 147 ]] --[[ Name: OnUpdate ]]
                        -- upvalues: l_Value_0 (ref), v26 (ref), v6 (ref), v7 (ref)
                        local l_FillBar_0 = v28.Model.GuiAttach.Gui.Frame.ProgressBar.FillBar;
                        local v30 = 1 - math.clamp(v28.Age / l_Value_0, 0, 1);
                        l_FillBar_0.Size = UDim2.new(v30, 0, 1, 0);
                        v30 = math.sqrt(v30);
                        v26.Model.Song.Volume = v26.Volume * 0.2 + v26.Volume * (0.8 * v30);
                        v26.MusicDampener.Power = 0.5 + 0.8 * v30;
                        if v26.CollectColor > 0 then
                            v28.Model.Color = v6:Lerp(v7, v26.CollectColor);
                            v26.CollectColor = v26.CollectColor * v26.CollectColor * 0.995;
                            if v26.CollectColor < 0.05 then
                                v26.CollectColor = 0;
                                v28.Model.Color = v6;
                            end;
                        end;
                    end, 
                    OnExpire = function(v31) --[[ Line: 180 ]] --[[ Name: OnExpire ]]
                        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
                            Pos = v31.Model.Position, 
                            Radius = 30, 
                            Color = Color3.fromRGB(49, 210, 255), 
                            Dur = 1
                        });
                        require(game.ReplicatedStorage.SoundTools).Play(script.EndSound:Clone(), v31.Model.Position);
                    end, 
                    OnDestroy = function(_) --[[ Line: 196 ]] --[[ Name: OnDestroy ]]
                        -- upvalues: v4 (ref), l_Char_0 (copy)
                        v4[l_Char_0] = nil;
                    end
                });
                v26.Model = v27;
                v26.Orbiter = v33;
                v4[l_Char_0] = v26;
                return;
            end;
        end;
    end;
end;
v0.GrowStar = function(v34) --[[ Line: 212 ]] --[[ Name: GrowStar ]]
    -- upvalues: v4 (ref), l_Value_1 (copy), v8 (copy)
    if not v4 then
        return nil;
    else
        local l_Char_1 = v34.Char;
        if not l_Char_1 then
            return nil;
        else
            local v36 = v4[l_Char_1];
            if not v36 or not v36.Active then
                return nil;
            else
                local v37 = v34.Bubbles or 0;
                if v37 == v36.LastBubbles then
                    return nil;
                else
                    v36.LastBubbles = v37;
                    local v38 = require(game.ReplicatedStorage.NumberCommas);
                    v36.Model.GuiAttach.Gui.Frame.TextLabel.Text = v38(v37);
                    local v39 = math.pow(math.clamp(v37 / l_Value_1, 0, 1), 2);
                    v36.Model.Song.EmitterSize = v39 * 20 + 30;
                    v36.Volume = v39 * 0.75 + 1;
                    local v40 = v39 * 2 + 1;
                    v36.Orbiter.Scale = v40;
                    v36.Scale = v40;
                    v36.Model.Bubbles.Rate = v39 * 25 + 5;
                    v36.Model.Sparkles.Rate = v39 * 16 + 15;
                    v36.Model.Size = Vector3.new(5.0279998779296875, 4.815000057220459, 1.5570000410079956, 0):lerp(v8, v39);
                    return;
                end;
            end;
        end;
    end;
end;
v0.DestroyStar = function(v41) --[[ Line: 262 ]] --[[ Name: DestroyStar ]]
    -- upvalues: v4 (ref), v5 (ref)
    if not v4 then
        return nil;
    else
        local l_Char_2 = v41.Char;
        if not l_Char_2 then
            return nil;
        else
            local v43 = v4[l_Char_2];
            if not v43 or not v43.Active then
                return nil;
            else
                v43.Active = false;
                v5 = v5 - 1;
                if v43.Orbiter and v43.Orbiter.Active then
                    v43.Orbiter:Destroy();
                end;
                return;
            end;
        end;
    end;
end;
v0.Run = function(v44) --[[ Line: 291 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy)
    local l_Action_0 = v44.Action;
    if not l_Action_0 then
        return;
    elseif l_Action_0 == "Make" then
        return v0.MakeStar(v44);
    elseif l_Action_0 == "Grow" then
        return v0.GrowStar(v44);
    elseif l_Action_0 == "Destroy" then
        return v0.DestroyStar(v44);
    else
        return nil;
    end;
end;
return v0;