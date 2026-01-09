local _ = {};
local function v22(v1) --[[ Line: 4 ]] --[[ Name: animateDiamond ]]
    local v2 = script.Diamond:Clone();
    local v3 = CFrame.new(v1 + Vector3.new(0, 0, 0, 0));
    local v4 = CFrame.new(v1 + Vector3.new(0, 12, 0, 0));
    v2.CFrame = v3;
    v2.Parent = game.Workspace.Particles;
    local l_CFrameValue_0 = Instance.new("CFrameValue");
    l_CFrameValue_0.Parent = v2;
    l_CFrameValue_0.Value = v3;
    local l_NumberValue_0 = Instance.new("NumberValue");
    l_NumberValue_0.Parent = v2;
    l_NumberValue_0.Value = 0;
    local function _() --[[ Line: 24 ]] --[[ Name: updateCF ]]
        -- upvalues: l_NumberValue_0 (copy), l_CFrameValue_0 (copy), v2 (copy)
        local v7 = CFrame.fromEulerAnglesXYZ(0, math.rad(l_NumberValue_0.Value), 0);
        v2.CFrame = l_CFrameValue_0.Value * v7;
    end;
    local _ = {};
    l_CFrameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 33 ]]
        -- upvalues: v2 (copy), l_NumberValue_0 (copy), l_CFrameValue_0 (copy)
        if not v2 or not v2.Parent then
            return;
        else
            local v10 = CFrame.fromEulerAnglesXYZ(0, math.rad(l_NumberValue_0.Value), 0);
            v2.CFrame = l_CFrameValue_0.Value * v10;
            return;
        end;
    end);
    game:GetService("TweenService"):Create(l_CFrameValue_0, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
        Value = v4
    }):Play();
    local v11 = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, false);
    local _ = CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0);
    local _ = {
        Rotation = Vector3.new(0, 360, 0, 0)
    };
    local l_TweenService_0 = game:GetService("TweenService");
    l_NumberValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 54 ]]
        -- upvalues: v2 (copy), l_NumberValue_0 (copy), l_CFrameValue_0 (copy)
        if not v2 or not v2.Parent then
            return;
        else
            local v15 = CFrame.fromEulerAnglesXYZ(0, math.rad(l_NumberValue_0.Value), 0);
            v2.CFrame = l_CFrameValue_0.Value * v15;
            return;
        end;
    end);
    local v16 = l_TweenService_0:Create(l_NumberValue_0, v11, {
        Value = 180
    });
    v16:Play();
    local v17 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
    local v18 = script.DiamondLarge.Size * 0.8;
    l_TweenService_0:Create(v2, v17, {
        Size = v18
    }):Play();
    spawn(function() --[[ Line: 73 ]]
        -- upvalues: v2 (copy), v16 (copy), v1 (copy), l_TweenService_0 (copy), v18 (copy)
        if not v2 or not v2.parent then
            return;
        else
            wait(2);
            v16:Pause();
            wait(0.5);
            if not v2 or not v2.parent then
                return;
            else
                v2.Material = Enum.Material.Neon;
                wait(0.5);
                if not v2 or not v2.parent then
                    return;
                else
                    local v19 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    local _ = {
                        Size = script.DiamondLarge.Size
                    };
                    local v21 = v1 + Vector3.new(0, -12, 0, 0);
                    l_TweenService_0:Create(v2, v19, {
                        Size = v18 * 0.25, 
                        Position = v21
                    }):Play();
                    wait(3);
                    v2:Destroy();
                    return;
                end;
            end;
        end;
    end);
end;
return function(v23) --[[ Line: 97 ]] --[[ Name: run ]]
    -- upvalues: v22 (copy)
    local _ = script.Diamond:Clone();
    v22(v23.Pos);
end;