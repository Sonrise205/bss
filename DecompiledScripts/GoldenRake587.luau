local _ = {};
return function(v1) --[[ Line: 4 ]] --[[ Name: run ]]
    local l_Character_0 = v1.Player.Character;
    if not l_Character_0 then
        return;
    else
        local l_lookVector_0 = l_Character_0.PrimaryPart.CFrame.lookVector;
        l_lookVector_0 = if math.abs(l_lookVector_0.X) > math.abs(l_lookVector_0.Z) then Vector3.new(math.sign(l_lookVector_0.X), 0, 0) else Vector3.new(0, 0, (math.sign(l_lookVector_0.Z)));
        local l_CFrame_0 = v1.CFrame;
        local v5 = l_CFrame_0 + l_lookVector_0 * 8 + Vector3.new(0, 8.5, 0, 0);
        local v6 = l_CFrame_0 + l_lookVector_0 * 40;
        local v7 = l_CFrame_0 + l_lookVector_0 * 3;
        local v8 = script.Rake:Clone();
        v8.CFrame = v5;
        v8.Parent = game.Workspace.Camera;
        local l_TweenService_0 = game:GetService("TweenService");
        local l_CFrameValue_0 = Instance.new("CFrameValue");
        l_CFrameValue_0.Value = v5;
        l_CFrameValue_0:GetPropertyChangedSignal("Value"):Connect(function() --[[ Line: 45 ]]
            -- upvalues: v8 (copy), l_CFrameValue_0 (copy)
            v8.CFrame = l_CFrameValue_0.Value;
        end);
        local v11 = l_TweenService_0:Create(l_CFrameValue_0, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
            Value = v6
        });
        v11:Play();
        v11.Completed:Connect(function() --[[ Line: 60 ]]
            -- upvalues: l_TweenService_0 (copy), l_CFrameValue_0 (copy), v7 (copy), v8 (copy)
            wait(0.1);
            local v12 = l_TweenService_0:Create(l_CFrameValue_0, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                Value = v7
            });
            v12:Play();
            v12.Completed:Connect(function() --[[ Line: 75 ]]
                -- upvalues: v8 (ref)
                v8:Destroy();
            end);
        end);
        return;
    end;
end;