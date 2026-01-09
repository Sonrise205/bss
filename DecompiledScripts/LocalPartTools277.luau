return {
    UpdateNightPlatforms = function(v0) --[[ Line: 3 ]] --[[ Name: UpdateNightPlatforms ]]
        local l_Children_0 = game.Workspace.Platforms.NightPlatforms:GetChildren();
        local v2 = require(game.ReplicatedStorage.ClientStatCache).Get();
        for _, v4 in ipairs(l_Children_0) do
            local l_v0_0 = v0;
            if not v0 and v4:FindFirstChild("OwnToReveal") then
                local l_Value_0 = v4.OwnToReveal.Value;
                local v7 = require(game.ReplicatedStorage.ItemPackages.Accessory);
                local v8 = {
                    Category = "Accessory", 
                    Type = l_Value_0
                };
                if v7.PlayerHas(v8, v2) then
                    l_v0_0 = true;
                    if l_Value_0 == "Diamond Mask" then
                        v4.Color = Color3.fromRGB(47, 100, 136);
                    end;
                end;
            end;
            local v9 = nil;
            v9 = l_v0_0 and 0 or 0.9;
            v4.CanCollide = l_v0_0;
            v4.Transparency = v9;
        end;
    end, 
    AnimateEventToken = function(v10, v11) --[[ Line: 57 ]] --[[ Name: AnimateEventToken ]]
        local l_RunService_0 = game:GetService("RunService");
        local v13 = script:WaitForChild("Token_Elite"):Clone();
        v13.Parent = workspace;
        if not v13.PrimaryPart then
            warn("Token_Elite model has no PrimaryPart set. Please set it before using this tool.");
            return;
        else
            v13:SetPrimaryPartCFrame(CFrame.new(v10));
            local v14 = tick();
            local v15 = false;
            local v16 = nil;
            local v17 = nil;
            v17 = l_RunService_0.RenderStepped:Connect(function() --[[ Line: 94 ]]
                -- upvalues: v14 (copy), v15 (ref), v14 (copy), v10 (copy), v11 (copy), v16 (ref), v13 (copy)
                local v18 = tick();
                local v19 = math.rad(50 * (v18 - v14));
                local v20 = nil;
                if not v15 then
                    local v21 = math.clamp((v18 - v14) / 1.5, 0, 1);
                    v20 = v10:Lerp(v11, v21);
                    if v21 >= 1 then
                        v15 = true;
                        v16 = v18;
                    end;
                else
                    local v22 = math.sin((v18 - v16) * 2) * 1.5;
                    v20 = Vector3.new(v11.X, v11.Y + v22, v11.Z);
                end;
                local v23 = CFrame.new(v20) * CFrame.Angles(0, v19, 0);
                v13:SetPrimaryPartCFrame(v23);
            end);
            return;
        end;
    end, 
    AnimatePresentOpening = function(v24) --[[ Line: 131 ]] --[[ Name: AnimatePresentOpening ]]
        local l_Lid_0 = v24.Lid;
        local l_l_Lid_0_PrimaryPartCFrame_0 = l_Lid_0:GetPrimaryPartCFrame();
        local v27 = (l_l_Lid_0_PrimaryPartCFrame_0 + l_l_Lid_0_PrimaryPartCFrame_0.UpVector * 8 + l_l_Lid_0_PrimaryPartCFrame_0.LookVector * -4):ToWorldSpace((CFrame.Angles(0.7853981633974483, 0, 0)));
        local l_CFrameValue_0 = Instance.new("CFrameValue");
        l_CFrameValue_0.Value = l_l_Lid_0_PrimaryPartCFrame_0;
        l_CFrameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 148 ]]
            -- upvalues: l_Lid_0 (copy), l_CFrameValue_0 (copy)
            if not l_Lid_0 or not l_Lid_0.Parent then
                return;
            else
                l_Lid_0:SetPrimaryPartCFrame(l_CFrameValue_0.Value);
                return;
            end;
        end);
        local l_TweenService_0 = game:GetService("TweenService");
        l_TweenService_0:Create(l_CFrameValue_0, TweenInfo.new(1.8, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Value = v27
        }):Play();
        wait(0.1);
        require(game.ReplicatedStorage.LocalFX).ClientRun("OrbExplode", {
            Pos = l_l_Lid_0_PrimaryPartCFrame_0.Position + l_l_Lid_0_PrimaryPartCFrame_0.UpVector * 4, 
            Radius = 8, 
            Color = Color3.fromRGB(251, 232, 145), 
            Dur = 1.5
        });
        wait(0.9);
        local l_NumberValue_0 = Instance.new("NumberValue");
        l_NumberValue_0.Value = 0;
        l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 195 ]]
            -- upvalues: l_Lid_0 (copy), l_NumberValue_0 (copy)
            if not l_Lid_0 or not l_Lid_0.Parent then
                return;
            else
                l_Lid_0.Lid.Transparency = l_NumberValue_0.Value;
                l_Lid_0.Bow.Transparency = l_NumberValue_0.Value;
                return;
            end;
        end);
        local v31 = l_TweenService_0:Create(l_NumberValue_0, TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Value = 1
        });
        v31:Play();
        v31.Completed:Connect(function() --[[ Line: 205 ]]
            -- upvalues: l_CFrameValue_0 (copy), l_NumberValue_0 (copy)
            l_CFrameValue_0:Destroy();
            l_NumberValue_0:Destroy();
        end);
    end, 
    InitLocalPartsPostLoad = function() --[[ Line: 217 ]] --[[ Name: InitLocalPartsPostLoad ]]
        require(game.ReplicatedStorage.RainbowPartAnimator).Init();
        local v32 = require(game.ReplicatedStorage.ClientStatCache):Get();
        if not v32 then
            return;
        else
            if require(game.ReplicatedStorage.StatTools).HasFlag(v32, "CutVines") and game.Workspace.Toys:FindFirstChild("Vines") then
                game.Workspace.Toys.Vines.Vines:Destroy();
            end;
            return;
        end;
    end, 
    HideSproutsOnLoad = function() --[[ Line: 237 ]] --[[ Name: HideSproutsOnLoad ]]
        if require(game.ReplicatedFirst.PlaceInfo).PlaceType ~= "Main" then
            return;
        else
            local l_Sprouts_0 = workspace.Sprouts;
            local l_WTs_0 = game.Workspace.Particles:WaitForChild("WTs");
            local v35 = {};
            local function _(v36) --[[ Line: 255 ]] --[[ Name: makeInvisible ]]
                v36.Transparency = 1;
                if v36.Name ~= "Sprout" then
                    return;
                else
                    v36.PointLight.Enabled = false;
                    v36.GuiPos.Gui.Enabled = false;
                    v36.Sparkles.Enabled = false;
                    return;
                end;
            end;
            local function _(v38, v39) --[[ Line: 263 ]] --[[ Name: makeVisible ]]
                v38.Transparency = v39;
                if v38.Name ~= "Sprout" then
                    return;
                else
                    v38.PointLight.Enabled = true;
                    v38.GuiPos.Gui.Enabled = true;
                    v38.Sparkles.Enabled = true;
                    return;
                end;
            end;
            for _, v42 in ipairs(l_Sprouts_0:GetChildren()) do
                if not v42:FindFirstChild("RainbowTag") then
                    v35[v42] = v42.Transparency;
                    v42.Transparency = 1;
                    if v42.Name == "Sprout" then
                        v42.PointLight.Enabled = false;
                        v42.GuiPos.Gui.Enabled = false;
                        v42.Sparkles.Enabled = false;
                    end;
                end;
            end;
            for _, v44 in ipairs(l_WTs_0:GetChildren()) do
                v35[v44] = v44.Transparency;
                v44.Transparency = 1;
                if v44.Name == "Sprout" then
                    v44.PointLight.Enabled = false;
                    v44.GuiPos.Gui.Enabled = false;
                    v44.Sparkles.Enabled = false;
                end;
            end;
            local v45 = tick() + 300;
            task.spawn(function() --[[ Line: 286 ]]
                -- upvalues: v45 (copy), v35 (copy)
                while true do
                    task.wait(0.05);
                    if tick() <= v45 then
                        for v46, _ in pairs(v35) do
                            if v46.Parent then
                                v46.Transparency = 1;
                                if v46.Name == "Sprout" then
                                    v46.PointLight.Enabled = false;
                                    v46.GuiPos.Gui.Enabled = false;
                                    v46.Sparkles.Enabled = false;
                                end;
                            end;
                        end;
                    else
                        break;
                    end;
                end;
                for v48, v49 in pairs(v35) do
                    if v48.Parent then
                        v48.Transparency = v49;
                        if v48.Name == "Sprout" then
                            v48.PointLight.Enabled = true;
                            v48.GuiPos.Gui.Enabled = true;
                            v48.Sparkles.Enabled = true;
                        end;
                    end;
                end;
            end);
            return;
        end;
    end
};