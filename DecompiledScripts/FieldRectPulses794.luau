return {
    Run = function(v0) --[[ Line: 6 ]] --[[ Name: Run ]]
        local l_BoundsMin_0 = v0.BoundsMin;
        local l_BoundsMax_0 = v0.BoundsMax;
        local l_StartY_0 = v0.StartY;
        local l_EndY_0 = v0.EndY;
        local v5 = Color3.fromRGB(248, 248, 248);
        local v6 = require(game.ReplicatedStorage.LocalFX);
        spawn(function() --[[ Line: 20 ]]
            -- upvalues: v6 (copy), l_BoundsMin_0 (copy), l_BoundsMax_0 (copy), l_StartY_0 (copy), l_EndY_0 (copy), v5 (copy)
            for v7 = 1, 10 do
                v6.ClientRun("RectPulse", {
                    BoundsMin = l_BoundsMin_0, 
                    BoundsMax = l_BoundsMax_0, 
                    StartY = l_StartY_0, 
                    EndY = l_EndY_0, 
                    Color = v5, 
                    TransEnd = 0.75, 
                    Dur = 2.5
                });
                local v8 = 1 + -0.9 * math.pow(v7 / 10, 1.5);
                wait(v8);
            end;
            for _ = 10, 65 do
                v6.ClientRun("RectPulse", {
                    BoundsMin = l_BoundsMin_0, 
                    BoundsMax = l_BoundsMax_0, 
                    StartY = l_StartY_0, 
                    EndY = l_EndY_0, 
                    Color = v5, 
                    TransEnd = 0.92, 
                    Dur = 3.5
                });
                wait(1);
            end;
        end);
    end
};