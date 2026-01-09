local _ = Vector3.new;
local _ = CFrame.new;
local _ = CFrame.Angles;
local _ = CFrame.fromAxisAngle;
local _ = Color3.new;
local _ = Region3.new;
local _ = Ray.new;
local l_new_5 = Vector2.new;
local l_new_6 = Vector3.new;
local _ = CFrame.new;
local _ = CFrame.Angles;
local l_new_8 = Color3.new;
local l_new_9 = UDim2.new;
local _ = math.ceil;
local _ = math.floor;
local l_random_0 = math.random;
local _ = math.max;
local _ = math.rad;
local _ = math.sin;
local _ = math.cos;
local _ = math.abs;
local v21 = nil;
local v22 = game:getService("Debris");
local l_v22_0 = v22 --[[ copy: 22 -> 43 ]];
v21 = function(v24, v25) --[[ Line: 31 ]]
    -- upvalues: l_v22_0 (copy)
    l_v22_0:AddItem(v24, v25);
end;
v22 = function(v26) --[[ Line: 33 ]] --[[ Name: count ]]
    local v27 = 0;
    for _, _ in pairs(v26) do
        v27 = v27 + 1;
    end;
    return v27;
end;
local function _(v30) --[[ Line: 40 ]] --[[ Name: rof ]]
    -- upvalues: l_random_0 (copy)
    return v30[l_random_0(1, #v30)];
end;
local function _(v32) --[[ Line: 41 ]] --[[ Name: rvec ]]
    -- upvalues: l_random_0 (copy), l_new_6 (copy)
    return (l_new_6(l_random_0(v32), 0, l_random_0(v32)));
end;
local _ = game:getService("ReplicatedStorage");
local v35 = game:getService("CollectionService");
local v36 = game:getService("TweenService");
local _ = game:getService("RunService");
local v38 = {
    l_new_8(1, 1, 1), 
    l_new_8(0, 1, 0), 
    l_new_8(1, 1, 0), 
    l_new_8(0, 1, 1), 
    l_new_8(1, 0, 1)
};
local l_Frame_0 = Instance.new("Frame");
l_Frame_0.BackgroundTransparency = 1;
l_Frame_0.BorderSizePixel = 0;
l_Frame_0.ClipsDescendants = true;
l_Frame_0.AnchorPoint = l_new_5(0.5, 0.5);
local v40 = true;
local function v66(v41) --[[ Line: 74 ]] --[[ Name: glitchTextGui ]]
    -- upvalues: v40 (ref), l_new_9 (copy), v35 (copy), l_new_5 (copy), l_random_0 (copy), l_Frame_0 (copy), v38 (copy), v36 (copy), v21 (ref)
    if v40 then
        v40 = false;
        local _ = {};
        local l_AbsoluteSize_0 = v41.AbsoluteSize;
        local l_AbsolutePosition_0 = v41.AbsolutePosition;
        local l_X_0 = l_AbsoluteSize_0.X;
        local l_Y_0 = l_AbsoluteSize_0.Y;
        local v47 = l_new_9(0, l_X_0, 0, l_Y_0);
        local _ = l_new_9(0, l_AbsolutePosition_0.X, 0, l_AbsolutePosition_0.Y);
        local v49 = v41:clone();
        v35:RemoveTag(v49, "GlitchEffect");
        v49.TextStrokeTransparency = 1;
        v49.Size = v47;
        v49.AnchorPoint = l_new_5();
        local _ = v41.TextTransparency;
        v41.TextTransparency = 1;
        local v51 = 0;
        while v51 < 80 do
            local v52 = l_random_0(7);
            local v53 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
            for _ = 1, v52 do
                local v55 = l_new_9(0, (l_random_0() - 0.5) * l_X_0 * 2, 0, l_random_0() * l_Y_0);
                local v56 = l_new_9(0, l_random_0() * l_X_0 * 0.5, 0, l_random_0() * l_Y_0 * 0.15);
                local v57 = v55 + l_new_9((l_random_0() - 0.5) * 0.15, 0, (l_random_0() - 0.5) * 0.05, 0);
                local l_v55_0 = v55;
                if l_random_0() < 0.5 then
                    local l_l_v55_0_0 = l_v55_0;
                    l_v55_0 = v57;
                    v57 = l_l_v55_0_0;
                end;
                local v60 = (l_random_0() + l_random_0()) * 0.5;
                local v61 = l_Frame_0:clone();
                local l_v38_0 = v38;
                v61.BackgroundColor3 = l_v38_0[l_random_0(1, #l_v38_0)];
                v61.Position = v57;
                v61.Size = v56 + v56;
                v61.Parent = v41;
                v36:Create(v61, v53, {
                    Position = l_v55_0
                }):Play();
                local v63 = v49:clone();
                v63.Position = v56 - v55;
                local l_v38_1 = v38;
                v63.TextColor3 = l_v38_1[l_random_0(1, #l_v38_1)];
                v63.Parent = v61;
                v21(v61, v60);
            end;
            v51 = v51 + v52;
            wait();
        end;
        local v65 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0);
        v36:Create(v41, v65, {
            TextTransparency = 0
        }):Play();
        v40 = true;
    end;
end;
local function v92(v67) --[[ Line: 132 ]] --[[ Name: glitchImageGui ]]
    -- upvalues: v40 (ref), l_new_9 (copy), v35 (copy), l_new_5 (copy), l_random_0 (copy), l_Frame_0 (copy), v38 (copy), v36 (copy), v21 (ref)
    if v40 then
        v40 = false;
        local _ = {};
        local l_AbsoluteSize_1 = v67.AbsoluteSize;
        local l_AbsolutePosition_1 = v67.AbsolutePosition;
        local l_X_1 = l_AbsoluteSize_1.X;
        local l_Y_1 = l_AbsoluteSize_1.Y;
        local v73 = l_new_9(0, l_X_1, 0, l_Y_1);
        local _ = l_new_9(0, l_AbsolutePosition_1.X, 0, l_AbsolutePosition_1.Y);
        local v75 = v67:clone();
        v35:RemoveTag(v75, "GlitchEffect");
        v75.Size = v73;
        v75.AnchorPoint = l_new_5();
        local _ = v67.ImageTransparency;
        v67.ImageTransparency = 1;
        local v77 = 0;
        while v77 < 80 do
            local v78 = l_random_0(14);
            local v79 = TweenInfo.new(l_random_0() * 0.3, Enum.EasingStyle.Elastic, 0, l_random_0(2) + l_random_0(4));
            for _ = 1, v78 do
                local v81 = l_new_9(0, (l_random_0() - 0.5) * l_X_1 * 2, 0, l_random_0() * l_Y_1);
                local v82 = l_new_9(0, l_random_0() * l_X_1 * 0.5, 0, l_random_0() * l_Y_1 * 0.1);
                local v83 = v81 + l_new_9((l_random_0() - 0.5) * 0.15, 0, (l_random_0() - 0.5) * 0.05, 0);
                local l_v81_0 = v81;
                if l_random_0() < 0.5 then
                    local l_l_v81_0_0 = l_v81_0;
                    l_v81_0 = v83;
                    v83 = l_l_v81_0_0;
                end;
                local v86 = (l_random_0() + l_random_0()) * 0.5;
                local v87 = l_Frame_0:clone();
                local l_v38_2 = v38;
                v87.BackgroundColor3 = l_v38_2[l_random_0(1, #l_v38_2)];
                v87.Position = v83;
                v87.Size = v82 + v82;
                v87.Parent = v67;
                v36:Create(v87, v79, {
                    Position = l_v81_0
                }):Play();
                local v89 = v75:clone();
                v89.Position = v82 - v81;
                local l_v38_3 = v38;
                v89.ImageColor3 = l_v38_3[l_random_0(1, #l_v38_3)];
                v89.Parent = v87;
                v21(v87, v86);
            end;
            v77 = v77 + v78;
            wait();
        end;
        local v91 = TweenInfo.new(0.4, Enum.EasingStyle.Elastic, 0);
        v36:Create(v67, v91, {
            ImageTransparency = 0
        }):Play();
        v40 = true;
    end;
end;
local _ = function(_) --[[ Line: 190 ]] --[[ Name: glitchPart ]]

end;
local _ = function(_) --[[ Line: 194 ]] --[[ Name: glitchModel ]]

end;
local function v98(v97) --[[ Line: 204 ]] --[[ Name: glitchEffect ]]
    -- upvalues: v66 (copy), v92 (copy)
    if v97:IsA("Model") then
        return;
    elseif v97:IsA("BasePart") then
        return;
    elseif v97:IsA("TextButton") or v97:IsA("TextLabel") then
        v66(v97);
        return;
    elseif v97:IsA("ImageButton") or v97:IsA("ImageLabel") then
        v92(v97);
        return;
    else
        if v97:IsA("Decal") then

        end;
        return;
    end;
end;
local function v100(v99) --[[ Line: 219 ]] --[[ Name: addGlitchToObject ]]
    -- upvalues: l_random_0 (copy), v98 (copy)
    coroutine.wrap(function() --[[ Line: 220 ]]
        -- upvalues: l_random_0 (ref), v98 (ref), v99 (copy)
        while wait((l_random_0() + l_random_0()) * 2 + 2.5) do
            v98(v99);
        end;
    end)();
end;
for _, v102 in pairs(v35:GetTagged("GlitchEffect")) do
    coroutine.wrap(function() --[[ Line: 220 ]]
        -- upvalues: l_random_0 (copy), v98 (copy), v102 (copy)
        while wait((l_random_0() + l_random_0()) * 2 + 2.5) do
            v98(v102);
        end;
    end)();
end;
v35:GetInstanceAddedSignal("GlitchEffect"):Connect(v100);
return v98;