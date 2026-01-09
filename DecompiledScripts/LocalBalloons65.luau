local v0 = {};
local l_Balloons_0 = workspace:WaitForChild("Balloons");
local l_FieldBalloons_0 = l_Balloons_0:WaitForChild("FieldBalloons");
local _ = l_Balloons_0:WaitForChild("HiveBalloons");
local v4 = Color3.fromRGB(91, 91, 91);
v0.InitFieldBalloons = function() --[[ Line: 17 ]] --[[ Name: InitFieldBalloons ]]
    -- upvalues: l_FieldBalloons_0 (copy), v4 (copy), v0 (copy)
    l_FieldBalloons_0.ChildAdded:Connect(function(v5) --[[ Line: 21 ]]
        -- upvalues: v4 (ref)
        local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
        local l_PlayerName_0 = v5:WaitForChild("PlayerName");
        local l_BalloonBody_0 = v5:WaitForChild("BalloonBody");
        if l_PlayerName_0.Value ~= l_LocalPlayer_0.Name then
            l_BalloonBody_0:WaitForChild("GuiAttach"):Destroy();
            l_BalloonBody_0.Transparency = 0.6;
            l_BalloonBody_0.Color = l_BalloonBody_0.Color:Lerp(v4, 0.5);
        end;
    end);
    require(game.ReplicatedStorage.Events).ClientListen("BalloonInflate", function(v9) --[[ Line: 67 ]]
        -- upvalues: v0 (ref)
        v0.AnimateInflation(v9);
    end);
end;
v0.Init = function() --[[ Line: 78 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    v0.InitFieldBalloons();
end;
local v10 = Color3.fromRGB(255, 255, 255);
v0.AnimateInflation = function(v11) --[[ Line: 88 ]] --[[ Name: AnimateInflation ]]
    -- upvalues: l_FieldBalloons_0 (copy), v10 (copy)
    local l_l_FieldBalloons_0_FirstChild_0 = l_FieldBalloons_0:FindFirstChild("Balloon" .. v11);
    if not l_l_FieldBalloons_0_FirstChild_0 then
        return;
    else
        local l_BalloonBody_1 = l_l_FieldBalloons_0_FirstChild_0:FindFirstChild("BalloonBody");
        if not l_BalloonBody_1 then
            return;
        else
            local v14 = l_BalloonBody_1:Clone();
            if not v14:FindFirstChild("GuiAttach") then
                return;
            elseif not v14:FindFirstChild("CenterAttach") then
                return;
            elseif not v14:FindFirstChild("AlignOrientation") then
                return;
            else
                v14.GuiAttach:Destroy();
                v14.CenterAttach:Destroy();
                v14.AlignOrientation:Destroy();
                v14.RopeAttach:Destroy();
                v14.Anchored = true;
                v14.CanCollide = false;
                v14.Parent = game.Workspace.Particles;
                local l_Mesh_0 = v14.Mesh;
                local v16 = l_Mesh_0.Scale * 1.05;
                local v17 = l_Mesh_0.Scale * 3;
                local _ = 1 - v14.Transparency;
                require(game.ReplicatedStorage.NumberTween).new({
                    Dur = 0.3, 
                    EasingStyle = Enum.EasingStyle.Linear, 
                    EasingDir = Enum.EasingDirection.Out, 
                    OnUpdate = function(v19) --[[ Line: 130 ]] --[[ Name: OnUpdate ]]
                        -- upvalues: l_BalloonBody_1 (copy), l_Mesh_0 (copy), v17 (copy), v16 (copy), v14 (copy), v10 (ref)
                        if not l_BalloonBody_1.Parent then
                            return;
                        else
                            local v20 = math.pow(v19, 0.25);
                            l_Mesh_0.Scale = v17:Lerp(v16, v20);
                            local v21 = nil;
                            v21 = 0.3 + 0.7 * if v19 < 0.75 then 1 - math.pow(v19 / 0.75, 0.5) else math.pow((v19 - 0.75) / 0.25, 0.5);
                            v14.CFrame = l_BalloonBody_1.CFrame;
                            v14.Color = l_BalloonBody_1.Color:Lerp(v10, 0.6 * (1 - v19));
                            return;
                        end;
                    end, 
                    OnComplete = function() --[[ Line: 157 ]] --[[ Name: OnComplete ]]
                        -- upvalues: v14 (copy)
                        v14:Destroy();
                    end
                }):Play();
                return;
            end;
        end;
    end;
end;
return v0;