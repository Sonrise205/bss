return ({
    Run = function(v0) --[[ Line: 6 ]] --[[ Name: Run ]]
        local l_Char_0 = v0.Char;
        local v2 = require(game.ReplicatedStorage.LocalPopStarManager).CharToStar(l_Char_0);
        if not v2 then
            return;
        else
            v2.CollectColor = 1;
            local l_Model_0 = v2.Model;
            local v4 = require(game.ReplicatedStorage.NumberTween);
            local v5 = script.Orb:Clone();
            local l_Pos_0 = v0.Pos;
            v5.Position = l_Pos_0;
            v5.Parent = workspace.Particles;
            game:GetService("Debris"):AddItem(v5, 2);
            local l_Position_0 = l_Model_0.Position;
            local _ = nil;
            v4.new({
                Dur = 0.35, 
                EasingDir = Enum.EasingDirection.In, 
                EasingStyle = Enum.EasingStyle.Quad, 
                OnUpdate = function(v9) --[[ Line: 46 ]] --[[ Name: OnUpdate ]]
                    -- upvalues: l_Model_0 (copy), l_Position_0 (ref), l_Pos_0 (copy), v5 (copy)
                    if l_Model_0 and l_Model_0.Parent then
                        l_Position_0 = l_Model_0.Position;
                    end;
                    v5.Position = l_Pos_0:Lerp(l_Position_0, v9);
                    v5.Transparency = v9 * v9;
                end, 
                OnComplete = function() --[[ Line: 61 ]] --[[ Name: OnComplete ]]
                    -- upvalues: v2 (copy), v5 (copy)
                    v2.CollectColor = 1;
                    if v5:FindFirstChild("ParticleEmitter") then
                        v5.ParticleEmitter.Enabled = false;
                    end;
                end
            }):Play();
            return;
        end;
    end
}).Run;