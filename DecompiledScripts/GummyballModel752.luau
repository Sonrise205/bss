local v0 = {};
v0.__index = v0;
local v1 = Color3.fromRGB(242, 129, 255);
local v2 = Color3.fromRGB(33, 255, 171);
local v3 = {};
v0.new = function(v4) --[[ Line: 32 ]] --[[ Name: new ]]
    -- upvalues: v1 (copy), v2 (copy), v0 (copy), v3 (copy)
    local l_Pos_0 = v4.Pos;
    local l_Dir_0 = v4.Dir;
    local l_Rect_0 = v4.Rect;
    local v8 = math.clamp(v4.Stacks / 1000, 0, 1);
    local v9 = Vector3.new(4, 4, 4, 0):Lerp(Vector3.new(12, 12, 12, 0), v8);
    local v10 = v9.X * 0.5;
    local v11 = l_Pos_0.Y + v10;
    local v12 = {};
    local v13 = script.Ball:Clone();
    v13.Size = v9;
    v13.Position = Vector3.new(l_Pos_0.X, v11, l_Pos_0.Z);
    v13.Parent = workspace.Camera;
    local v14 = v13.Size * 0.2;
    local v15 = {};
    for v16 = 1, 3 do
        local v17 = v13:Clone();
        v17.GuiAttach:Destroy();
        local v18 = v16 * 0.3333333333333333;
        v17.Color = v1:Lerp(v2, v18);
        v17.Size = v13.Size:Lerp(v14, (math.pow(v18, 0.85)));
        v17.Parent = workspace.Camera;
        v17.Transparency = v18 * 0.5;
        v12[v17] = v17.Transparency;
        table.insert(v15, v17);
    end;
    local v19 = math.pow(v8, 1.5);
    local v20 = v19 * 70 + 50;
    local v21 = v19 * 9 + 1;
    local v22 = {
        ID = v4.ID, 
        Active = true, 
        Part = v13, 
        Size = v9, 
        Radius = v10, 
        WallHits = 0, 
        Y = v11, 
        Trail = v15, 
        PowerPercent = v8, 
        Dur = v21, 
        Vel = v20, 
        PartTrans = v12
    };
    setmetatable(v22, v0);
    v3[v22.ID] = v22;
    local v23 = require(game.ReplicatedStorage.Utils.Geom2D);
    local v24 = l_Rect_0[1];
    local v25 = l_Rect_0[2];
    local v26 = l_Rect_0[3];
    local v27 = l_Rect_0[4];
    local function v34(v28) --[[ Line: 110 ]] --[[ Name: posToNormal ]]
        -- upvalues: v24 (copy), v26 (copy), v25 (copy), v27 (copy)
        local l_X_0 = v28.X;
        local l_Y_0 = v28.Y;
        local v31 = 0;
        local v32 = 0;
        if math.abs(l_X_0 - v24) <= 0.001 then
            v31 = 1;
        elseif math.abs(l_X_0 - v26) <= 0.001 then
            v31 = -1;
        end;
        if math.abs(l_Y_0 - v25) <= 0.001 then
            v32 = 1;
        elseif math.abs(l_Y_0 - v27) <= 0.001 then
            v32 = -1;
        end;
        local _ = nil;
        if v31 ~= 0 and v32 ~= 0 then
            return (Vector2.new(v31 * 0.707106769, v32 * 0.707106769));
        else
            return (Vector2.new(v31, v32));
        end;
    end;
    local v35 = 1 / v20;
    local v36 = 0;
    local v37 = Vector2.new(l_Pos_0.X, l_Pos_0.Z);
    local l_l_Dir_0_0 = l_Dir_0;
    local v39 = {
        {
            0, 
            v37, 
            l_Dir_0
        }
    };
    local v40 = true;
    local function v51() --[[ Line: 154 ]] --[[ Name: findNextKeypoint ]]
        -- upvalues: v37 (ref), l_l_Dir_0_0 (ref), v23 (copy), v24 (copy), v25 (copy), v26 (copy), v27 (copy), v40 (ref), v35 (copy), v36 (ref), v21 (copy), v20 (copy), v10 (copy), v34 (copy), v39 (copy)
        local l_v37_0 = v37;
        local v42 = v37 + l_l_Dir_0_0 * 999999999;
        local v43, _, v45 = v23.LineSecRectIntersection(l_v37_0, v42, v24, v25, v26, v27);
        if not v43 then
            v40 = false;
            return true;
        else
            v43 = Vector2.new(math.clamp(v43.X, v24, v26), (math.clamp(v43.Y, v25, v27)));
            local v46 = math.sqrt(v45) * v35;
            local v47 = v36 + v46;
            local v48 = nil;
            if v21 <= v47 then
                local v49 = v21 - v36;
                v42 = l_v37_0 + l_l_Dir_0_0 * v20 * v49;
                v48 = true;
                v36 = v21;
            else
                v48 = false;
                v36 = v47;
                v42 = v43 - l_l_Dir_0_0 * v10;
                local v50 = v34(v43);
                l_l_Dir_0_0 = l_l_Dir_0_0 - 2 * l_l_Dir_0_0:Dot(v50) * v50;
            end;
            v37 = v42;
            table.insert(v39, {
                v36, 
                v42, 
                l_l_Dir_0_0
            });
            return v48;
        end;
    end;
    while not v51() do

    end;
    v22.Keypoints = v39;
    if not v40 then
        v22.Part:Destroy();
        return nil;
    else
        for v52 = 2, #v39 do
            local v53 = v39[v52 - 1];
            local v54 = v39[v52];
            table.insert(v54, 1 / (v54[1] - v53[1]));
            table.insert(v54, v54[2] - v53[2]);
        end;
        return v22;
    end;
end;
v0.Animate = function(v55) --[[ Line: 266 ]] --[[ Name: Animate ]]
    -- upvalues: v3 (copy)
    local v56 = require(game.ReplicatedStorage.NumberTween);
    local l_Keypoints_0 = v55.Keypoints;
    local v58 = 1;
    local v59 = 1;
    local l_Part_0 = v55.Part;
    local l_PowerPercent_0 = v55.PowerPercent;
    local l_SoundLaunch_0 = l_Part_0.SoundLaunch;
    l_SoundLaunch_0.Volume = 0.5 + 1.5 * l_PowerPercent_0;
    l_SoundLaunch_0.PlaybackSpeed = 0.95 * (1.1 - 0.2 * l_PowerPercent_0) + math.random() * 0.1;
    l_SoundLaunch_0:Play();
    local v63 = v55.Dur - 1;
    local l_TextLabel_0 = l_Part_0.GuiAttach.Gui.TextLabel;
    local v65 = require(game.ReplicatedStorage.SoundTools);
    local v66 = os.clock();
    v56.new({
        Start = 0, 
        Goal = v55.Dur, 
        Dur = v55.Dur, 
        OnUpdate = function(v67) --[[ Line: 297 ]] --[[ Name: OnUpdate ]]
            -- upvalues: v63 (copy), l_Part_0 (copy), l_TextLabel_0 (copy), v55 (copy), l_Keypoints_0 (copy), v59 (ref), v58 (ref), v65 (copy), v66 (ref)
            if v63 < v67 then
                local v68 = math.clamp((v67 - v63) * 1, 0, 1);
                v68 = v68 * v68;
                l_Part_0.Transparency = v68;
                l_TextLabel_0.TextTransparency = v68;
                l_TextLabel_0.TextStrokeTransparency = v68;
                for _, v70 in ipairs(v55.Trail) do
                    v70.Transparency = v55.PartTrans[v70] + (1 - v55.PartTrans[v70] * v68);
                end;
            end;
            local v71 = l_Keypoints_0[v59];
            local v72 = l_Keypoints_0[math.min(v59 + 1, #l_Keypoints_0)];
            while v72[1] < v67 do
                v59 = v59 + 1;
                local l_v55_0 = v55;
                l_v55_0.WallHits = l_v55_0.WallHits + 1;
                v71 = v72;
                v72 = l_Keypoints_0[math.min(v59 + 1, #l_Keypoints_0)];
                if v71 == v72 then
                    break;
                end;
            end;
            if v59 ~= v58 then
                v58 = v59;
                local v74 = script.BounceSound:Clone();
                v74.PlaybackSpeed = (v59 - 1) * 0.09090909090909091 + 1;
                v65.Play(v74, l_Part_0.Position);
            end;
            if v71 == v72 then
                local v75 = v72[2];
                l_Part_0.CFrame = CFrame.new((Vector3.new(v75.X, v55.Y, v75.Y)));
                return;
            else
                local v76 = v67 - v71[1];
                local _ = v72[1] - v71[1];
                local v78 = v76 * v72[4];
                local v79 = v71[2] + v72[5] * v78;
                l_Part_0.CFrame = CFrame.new((Vector3.new(v79.X, v55.Y, v79.Y)));
                if v55.Trail then
                    local v80 = os.clock();
                    local v81 = v80 - v66;
                    local v82 = nil;
                    v82 = v81 > 0.08 and 1 or math.min(1, v81 * 12.5);
                    v66 = v80;
                    local l_l_Part_0_0 = l_Part_0;
                    for _, v85 in ipairs(v55.Trail) do
                        local v86 = v85.Position:Lerp(l_l_Part_0_0.Position, v82);
                        v85.CFrame = CFrame.new(v86);
                        l_l_Part_0_0 = v85;
                    end;
                end;
                return;
            end;
        end, 
        OnComplete = function() --[[ Line: 376 ]] --[[ Name: OnComplete ]]
            -- upvalues: v55 (copy), l_Part_0 (copy), v3 (ref)
            v55.Active = nil;
            l_Part_0:Destroy();
            if v55.Trail then
                for _, v88 in ipairs(v55.Trail) do
                    v88:Destroy();
                end;
            end;
            v3[v55.ID] = nil;
        end
    }):Play();
end;
v0.GetPos = function(v89) --[[ Line: 392 ]] --[[ Name: GetPos ]]
    return v89.Part.Position;
end;
v0.IsActive = function(v90) --[[ Line: 396 ]] --[[ Name: IsActive ]]
    return v90.Active;
end;
local l_Size_0 = script.Ball.GuiAttach.Gui.TextLabel.Size;
v0.UpdateCombo = function(v92, v93) --[[ Line: 403 ]] --[[ Name: UpdateCombo ]]
    -- upvalues: v3 (copy), l_Size_0 (copy)
    local v94 = v3[v92];
    if not v94 or not v94.Active then
        return;
    else
        local l_GuiAttach_0 = v94.Part:FindFirstChild("GuiAttach");
        if not l_GuiAttach_0 then
            return;
        else
            local l_ComboSound_0 = v94.Part.ComboSound;
            local v97 = v93 - 1;
            l_ComboSound_0.PlaybackSpeed = math.min(3, 0.6 + v97 * 0.5);
            l_ComboSound_0.Volume = math.min(0.5, 0.2 * v97) + 0.5;
            l_ComboSound_0:Play();
            local v98 = require(game.ReplicatedStorage.Utils.DecimalShorten)(v93);
            local l_TextLabel_1 = l_GuiAttach_0.Gui.TextLabel;
            l_TextLabel_1.Text = "x" .. v98;
            l_TextLabel_1.Size = UDim2.new(0.2, 0, 0.2, 0);
            l_TextLabel_1:TweenSize(l_Size_0, Enum.EasingDirection.Out, Enum.EasingStyle.Elastic, 0.5, true);
            return;
        end;
    end;
end;
return v0;