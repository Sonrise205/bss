return {
    Init = function() --[[ Line: 3 ]] --[[ Name: Init ]]
        workspace:WaitForChild("Happenings"):WaitForChild("BrickBlooms").ChildAdded:Connect(function(v0) --[[ Line: 7 ]]
            local v1 = require(game.ReplicatedStorage.NumberTween);
            task.wait();
            if v0.Parent == nil then
                return;
            else
                local l_CorePart_0 = v0:WaitForChild("CorePart");
                local l_CFrame_0 = l_CorePart_0.CFrame;
                local v4 = {};
                local v5 = {};
                for _, v7 in pairs(v0:GetDescendants()) do
                    if v7:IsA("BasePart") then
                        v4[v7] = v7.Size;
                        v5[v7] = v7.Position;
                    end;
                end;
                local v8 = l_CorePart_0.Size.Y * 0.5;
                local _ = NumberSequence.new(0);
                local v10 = script.SpawnSound:Clone();
                v10.PlaybackSpeed = v10.PlaybackSpeed * 0.95 + v10.PlaybackSpeed * 0.1 * math.random();
                v10.Parent = l_CorePart_0;
                v10:Play();
                v1.new({
                    Dur = 2, 
                    Start = 0.1, 
                    Goal = 1, 
                    EasingStyle = Enum.EasingStyle.Elastic, 
                    EasingDir = Enum.EasingDirection.Out, 
                    OnUpdate = function(v11) --[[ Line: 45 ]] --[[ Name: OnUpdate ]]
                        -- upvalues: v0 (copy), v8 (copy), v4 (copy), l_CorePart_0 (copy), l_CFrame_0 (copy), v5 (copy)
                        if v0.Parent == nil then
                            return;
                        else
                            local v12 = -v8 + v8 * v11;
                            for _, v14 in pairs(v0:GetDescendants()) do
                                if v4[v14] and v14:IsA("BasePart") then
                                    v14.Size = v4[v14] * v11;
                                    if v14 ~= l_CorePart_0 then
                                        v14.CFrame = l_CFrame_0 + l_CFrame_0:inverse() * (v5[v14] + Vector3.new(0, v12, 0)) * v11;
                                    end;
                                end;
                            end;
                            return;
                        end;
                    end
                }):Play();
                return;
            end;
        end);
    end
};