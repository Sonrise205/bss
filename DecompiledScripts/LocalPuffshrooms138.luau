local v0 = {};
local v1 = {
    PuffballMushroomModelCommon = script.SpawnSound1, 
    PuffballMushroomModelRare = script.SpawnSound2, 
    PuffballMushroomModelEpic = script.SpawnSound3, 
    PuffballMushroomModelLegendary = script.SpawnSound4, 
    PuffballMushroomModelMythic = script.SpawnSound4
};
v0.Init = function() --[[ Line: 17 ]] --[[ Name: Init ]]
    -- upvalues: v1 (copy)
    workspace:WaitForChild("Happenings"):WaitForChild("Puffshrooms").ChildAdded:Connect(function(v2) --[[ Line: 21 ]]
        -- upvalues: v1 (ref)
        local v3 = require(game.ReplicatedStorage.NumberTween);
        task.wait();
        if v2.Parent == nil then
            return;
        else
            local v4 = v2:WaitForChild("Puffball Stem");
            local l_CFrame_0 = v4.CFrame;
            local v6 = {};
            local v7 = {};
            for _, v9 in pairs(v2:GetDescendants()) do
                if v9:IsA("BasePart") then
                    v6[v9] = v9.Size;
                    v7[v9] = v9.Position;
                end;
            end;
            local v10 = v4.Size.Y * 0.5;
            local _ = NumberSequence.new(0);
            local v12 = (v1[v2.Name] or script.SpawnSound1):Clone();
            v12.PlaybackSpeed = v12.PlaybackSpeed * 0.95 + v12.PlaybackSpeed * 0.1 * math.random();
            v12.Parent = v4;
            v12:Play();
            v3.new({
                Dur = 1, 
                Start = 0.1, 
                Goal = 1, 
                EasingStyle = Enum.EasingStyle.Elastic, 
                EasingDir = Enum.EasingDirection.Out, 
                OnUpdate = function(v13) --[[ Line: 59 ]] --[[ Name: OnUpdate ]]
                    -- upvalues: v2 (copy), v10 (copy), v6 (copy), v4 (copy), l_CFrame_0 (copy), v7 (copy)
                    if v2.Parent == nil then
                        return;
                    else
                        local v14 = -v10 + v10 * v13;
                        for _, v16 in pairs(v2:GetDescendants()) do
                            if v6[v16] and v16:IsA("BasePart") then
                                v16.Transparency = 0;
                                v16.Size = v6[v16] * v13;
                                if v16 ~= v4 then
                                    v16.CFrame = l_CFrame_0 + l_CFrame_0:inverse() * (v7[v16] + Vector3.new(0, v14, 0)) * v13;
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
end;
return v0;