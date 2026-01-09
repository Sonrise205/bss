return {
    Animate = function(v0) --[[ Line: 4 ]] --[[ Name: Animate ]]
        local l_PrimaryPart_0 = v0.PrimaryPart;
        if not l_PrimaryPart_0 then
            warn("Model has no PrimaryPart set! Please set one in the model's properties.");
            return;
        else
            local l_Position_0 = l_PrimaryPart_0.Position;
            local v3 = tick();
            game:GetService("RunService").RenderStepped:Connect(function() --[[ Line: 24 ]]
                -- upvalues: v3 (copy), l_Position_0 (copy), v0 (copy)
                local v4 = tick() - v3;
                local v5 = math.rad(30 * v4);
                local v6 = math.sin(v4 * 2) * 1.5;
                local v7 = CFrame.new(l_Position_0.X, l_Position_0.Y + v6, l_Position_0.Z) * CFrame.Angles(0, v5, 0);
                v0:SetPrimaryPartCFrame(v7);
            end);
            return;
        end;
    end
};