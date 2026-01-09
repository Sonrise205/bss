return function() --[[ Line: 4 ]] --[[ Name: run ]]
    local v0 = {};
    local v1 = require(game.ReplicatedStorage.LocalFX);
    local l_Platform_0 = script.Parent.Platform;
    for v3 = 1, 3 do
        local l_l_Platform_0_FirstChild_0 = l_Platform_0:FindFirstChild("RewardSpawn" .. v3);
        local l_l_Platform_0_FirstChild_1 = l_Platform_0:FindFirstChild("RewardPos" .. v3);
        local l_WorldPosition_0 = l_l_Platform_0_FirstChild_0.WorldPosition;
        local l_WorldPosition_1 = l_l_Platform_0_FirstChild_1.WorldPosition;
        local l_SoundPop_0 = l_l_Platform_0_FirstChild_0:FindFirstChild("SoundPop");
        if not l_SoundPop_0 then
            l_SoundPop_0 = script.SoundPop:Clone();
            l_SoundPop_0.Parent = l_l_Platform_0_FirstChild_0;
            l_SoundPop_0.PlaybackSpeed = 1 + 0.14285714285714285 * (v3 - 1);
            l_SoundPop_0.Volume = 1;
        end;
        v0[v3] = {
            Start = l_WorldPosition_0, 
            End = l_WorldPosition_1
        };
        local v9 = (v3 - 1) * 0.3;
        do
            local l_l_SoundPop_0_0 = l_SoundPop_0;
            spawn(function() --[[ Line: 38 ]]
                -- upvalues: v9 (copy), l_l_SoundPop_0_0 (ref), v1 (copy), l_WorldPosition_0 (copy)
                wait(v9);
                l_l_SoundPop_0_0:Play();
                v1.ClientRun("OrbExplode", {
                    Pos = l_WorldPosition_0, 
                    Radius = 8, 
                    Color = Color3.fromRGB(239, 241, 150), 
                    Dur = 0.9
                });
            end);
        end;
    end;
end;