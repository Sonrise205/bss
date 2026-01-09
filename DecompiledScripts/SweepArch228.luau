return {
    Make = function(v0, v1, v2, v3, v4) --[[ Line: 6 ]] --[[ Name: Make ]]
        local v5 = script.Part:Clone();
        local v6 = v1 - v2;
        v5.Size = Vector3.new(v6, 0.5, 0.5);
        v5.Transparency = 0.9;
        local l_LookVector_0 = v0.LookVector;
        l_LookVector_0 = Vector3.new(l_LookVector_0.X, 0, l_LookVector_0.Z).Unit;
        local _ = l_LookVector_0 * v1;
        local v9 = CFrame.new(v0.Position, v0.Position + l_LookVector_0):ToWorldSpace((CFrame.Angles(0, math.rad(v3 * 0.5), 0)));
        local function v16(v10) --[[ Line: 27 ]] --[[ Name: positionPart ]]
            -- upvalues: v4 (copy), v3 (copy), v9 (ref), v6 (copy), v5 (copy), v2 (copy)
            local v11 = v10 / v4;
            local v12 = CFrame.Angles(0, math.rad(v11 * v3), 0);
            local v13 = v9:ToWorldSpace(v12);
            local v14 = 1 - v11;
            local v15 = v6 * v14;
            v5.Size = Vector3.new(v15 * 1.5, 1 - v11, 1 - v11);
            v5.CFrame = v13 + v13.RightVector * (v2 + v15 * 0.5);
            v5.Attach1.Trail.WidthScale = NumberSequence.new(0.5 + 3 * v14, 0.5 * v14);
        end;
        v16(0);
        v5.Parent = workspace.Particles;
        local v17 = nil;
        local v18 = 0;
        local function v20(v19) --[[ Line: 52 ]] --[[ Name: onRenderStepped ]]
            -- upvalues: v5 (copy), v17 (ref), v18 (ref), v4 (copy), v16 (copy)
            if not v5.Parent then
                if v17 then
                    v17:Disconnect();
                    v17 = nil;
                end;
                return;
            else
                v18 = v18 + v19;
                if v4 <= v18 then
                    v17:Disconnect();
                    v17 = nil;
                    v5.Size = Vector3.new(0, 0, 0, 0);
                    wait(1);
                    v5:Destroy();
                    return;
                else
                    v16(v18);
                    return;
                end;
            end;
        end;
        v17 = game:GetService("RunService").RenderStepped:Connect(v20);
        return v5, v17;
    end
};