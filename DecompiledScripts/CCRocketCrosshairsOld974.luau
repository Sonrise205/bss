local _ = {};
local _ = require(game.ReplicatedStorage.CCRocketUtil);
local v2 = {};
return function(v3) --[[ Line: 8 ]] --[[ Name: run ]]
    -- upvalues: v2 (copy)
    local l_Target_0 = v3.Target;
    if not l_Target_0 then
        return;
    else
        local v5 = script.Crosshairs:Clone();
        local v6 = require(game.ReplicatedStorage.Utils.ResolvePosition);
        local v7 = v6(l_Target_0);
        if not v7 then
            return;
        else
            local v8 = 0;
            local l_Duration_0 = v3.Duration;
            local v10 = l_Duration_0 + 1;
            local l_StartPos_0 = v3.StartPos;
            local function _(v12) --[[ Line: 48 ]] --[[ Name: calcPos ]]
                return v12;
            end;
            v5.Position = v7;
            v5.Parent = game.Workspace.Particles;
            v5.Size = Vector3.new(0, 1, 0, 0);
            local v14 = nil;
            local _ = tick() + v3.Duration;
            game:GetService("TweenService"):Create(v5, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.In), {
                Size = Vector3.new(20, 1, 20, 0)
            }):Play();
            local function _() --[[ Line: 77 ]] --[[ Name: abort ]]
                -- upvalues: v14 (ref), v5 (ref), v2 (ref), l_Target_0 (copy)
                v14:Disconnect();
                v5:Destroy();
                v5 = nil;
                v2[l_Target_0] = nil;
            end;
            local v17 = false;
            local function v23(v18) --[[ Line: 93 ]] --[[ Name: onRenderStepped ]]
                -- upvalues: v8 (ref), v10 (ref), v14 (ref), v5 (ref), v2 (ref), l_Target_0 (copy), v6 (copy), l_Duration_0 (copy), v17 (ref), l_StartPos_0 (copy)
                v8 = v8 + v18;
                if v10 < v8 then
                    v14:Disconnect();
                    v5:Destroy();
                    v5 = nil;
                    v2[l_Target_0] = nil;
                    return;
                else
                    local v19 = v6(l_Target_0);
                    if not v19 then
                        v14:Disconnect();
                        v5:Destroy();
                        v5 = nil;
                        v2[l_Target_0] = nil;
                        return;
                    elseif v8 < l_Duration_0 then
                        v5.Position = v19;
                        return;
                    else
                        if not v17 then
                            v17 = true;
                            local v20 = require(game.ReplicatedStorage.CCRocketUtil);
                            local l_Magnitude_0 = (l_StartPos_0 - v19).Magnitude;
                            local v22 = v20.GetLaunchTime(l_Magnitude_0) + v20.GetDelayTime();
                            v10 = v10 + v22;
                            while v5 and v5.Parent do
                                v5.Decal.Transparency = 0;
                                wait(0.15);
                                if v5 and v5.Parent then
                                    v5.Decal.Transparency = 0.5;
                                    wait(0.15);
                                else
                                    break;
                                end;
                            end;
                        end;
                        return;
                    end;
                end;
            end;
            v14 = game:GetService("RunService").RenderStepped:Connect(v23);
            return;
        end;
    end;
end;