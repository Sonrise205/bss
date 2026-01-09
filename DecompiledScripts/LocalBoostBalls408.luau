local v0 = {};
local v1 = nil;
local v2 = nil;
v0.Init = function() --[[ Line: 7 ]] --[[ Name: Init ]]
    -- upvalues: v1 (ref), v0 (copy)
    if v1 then
        return;
    else
        v1 = Instance.new("Folder");
        v1.Name = "BallArrowFolder";
        v1.Parent = workspace;
        local l_BoostBalls_0 = workspace:FindFirstChild("BoostBalls");
        l_BoostBalls_0.ChildAdded:Connect(function(v4) --[[ Line: 22 ]]
            -- upvalues: v0 (ref)
            v0.InitBall(v4);
        end);
        for _, v6 in ipairs(l_BoostBalls_0:GetChildren()) do
            v0.InitBall(v6);
        end;
        return;
    end;
end;
v0.InitBall = function(v7) --[[ Line: 35 ]] --[[ Name: InitBall ]]
    -- upvalues: v2 (ref), v0 (copy)
    if v7.Name ~= "BallPart" then
        return;
    else
        if not v2 then
            v2 = {};
            game:GetService("RunService").PreRender:Connect(v0.UpdateArrowPositions);
        end;
        v0.InitBallArrow(v7);
        v7:WaitForChild("DirInfo").Changed:Connect(function(_) --[[ Line: 53 ]]
            -- upvalues: v2 (ref), v7 (copy)
            local v9 = v2[v7];
            if not v9 then
                return;
            else
                v9.LastPosition = Vector3.new(1e999, 0, 0, 0);
                return;
            end;
        end);
        return;
    end;
end;
v0.UpdateArrowPositions = function(v10) --[[ Line: 64 ]] --[[ Name: UpdateArrowPositions ]]
    -- upvalues: v2 (ref), v0 (copy)
    for v11, v12 in pairs(v2) do
        if not v11.Parent then
            v2[v11] = nil;
        else
            local _ = v12.LastPosition;
            local _ = v11.Position;
            v0.UpdateBallArrow(v11, v10);
        end;
    end;
end;
v0.InitBallArrow = function(v15) --[[ Line: 89 ]] --[[ Name: InitBallArrow ]]
    -- upvalues: v1 (ref), v2 (ref), v0 (copy)
    local _ = v15:WaitForChild("DirInfo");
    local v17 = script.ArrowMin:Clone();
    v17.Name = "BallArrow";
    v17.Transparency = 0;
    v17.Parent = v1;
    v2[v15] = {
        Part = v17, 
        LastPower = -1, 
        LastPosition = Vector3.new(1e999, 0, 0, 0), 
        Visible = false, 
        VisibleTween = nil
    };
    v0.UpdateBallArrow(v15, 0);
end;
local function _(v18, v19, v20, v21, v22) --[[ Line: 125 ]] --[[ Name: alignMeshPart ]]
    local l_Unit_0 = (v22 - v21).Unit;
    local l_Magnitude_0 = (v22 - v21).Magnitude;
    local l_WorldPosition_0 = v19.WorldPosition;
    local l_WorldPosition_1 = v20.WorldPosition;
    local l_Unit_1 = (l_WorldPosition_1 - l_WorldPosition_0).Unit;
    local l_Magnitude_1 = (l_WorldPosition_1 - l_WorldPosition_0).Magnitude;
    local l_Unit_2 = l_Unit_1:Cross(l_Unit_0).Unit;
    local v30 = math.acos((l_Unit_1:Dot(l_Unit_0)));
    local v31 = CFrame.fromAxisAngle(l_Unit_2, v30);
    v18.CFrame = v31 * v18.CFrame;
    l_WorldPosition_0 = v19.WorldPosition;
    l_WorldPosition_1 = v20.WorldPosition;
    local v32 = v21 - l_WorldPosition_0;
    v18.CFrame = CFrame.new(v32) * v18.CFrame;
    v18.CFrame = CFrame.new(v21) * CFrame.new((v22 - v21).Unit * (l_Magnitude_1 - l_Magnitude_0)) * v31;
end;
v0.UpdateBallArrow = function(v34, v35) --[[ Line: 164 ]] --[[ Name: UpdateBallArrow ]]
    -- upvalues: v2 (ref)
    local v36 = v2[v34];
    if not v36 then
        return;
    else
        v36.LastPosition = v34.Position;
        local _ = v36.Part;
        local _ = v36.LastPower;
        local l_Value_0 = v34:FindFirstChild("DirInfo").Value;
        local l_Y_0 = l_Value_0.Y;
        local v41 = l_Y_0 > 0;
        local l_Part_1 = v36.Part;
        if v41 ~= v36.Visible then
            v36.Visible = v41;
            if v36.VisibleTween then
                v36.VisibleTween:Pause();
                v36.VisibleTween:Destroy();
                v36.VisibleTween = nil;
            end;
            local v43 = v41 and 0 or 1;
            v36.VisibleTween = game:GetService("TweenService"):Create(l_Part_1, TweenInfo.new(0.25, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Transparency = v43
            });
            v36.VisibleTween:Play();
        end;
        if l_Part_1.Transparency >= 1 then
            return;
        else
            local v44 = nil;
            if not v36.DirInfoLast then
                v36.DirInfoLast = l_Value_0;
                v44 = l_Value_0;
            else
                local v45 = math.clamp(v35 / 0.1, 0, 1);
                v44 = v36.DirInfoLast:Lerp(l_Value_0, v45);
                v36.DirInfoLast = v44;
            end;
            l_Y_0 = l_Y_0 * l_Y_0;
            local l_X_0 = script.ArrowMin.Size.X;
            local v47 = l_X_0 + (script.ArrowMax.Size.X - l_X_0) * l_Y_0;
            l_Part_1.Size = script.ArrowMin.Size:Lerp(script.ArrowMax.Size, l_Y_0);
            l_Part_1.Color = script.ArrowMin.Color:Lerp(script.ArrowMax.Color, l_Y_0);
            local l_X_1 = v44.X;
            local l_Z_0 = v44.Z;
            local v50 = v34.Size.X + 1;
            local l_Position_1 = v34.Position;
            local v52 = l_X_1 * v50 + l_Position_1.X;
            local v53 = l_Z_0 * v50 + l_Position_1.Z;
            local v54 = v52 + l_X_1 * v47;
            local v55 = v53 + l_Z_0 * v47;
            local v56 = Vector3.new(v52, v34.Position.Y, v53);
            local v57 = Vector3.new(v54, v34.Position.Y, v55);
            l_Part_1.Position = v56:Lerp(v57, 0.5);
            local v58 = v56:Lerp(v57, 0.5);
            l_Part_1.CFrame = CFrame.new(v58, v58 + Vector3.new(l_X_1, 0, l_Z_0)) * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
            return;
        end;
    end;
end;
return v0;