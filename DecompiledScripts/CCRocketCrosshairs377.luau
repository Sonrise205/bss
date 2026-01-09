local _ = {};
local _ = require(game.ReplicatedStorage.CCRocketUtil);
return function(v2) --[[ Line: 7 ]] --[[ Name: run ]]
    local l_Target_0 = v2.Target;
    if not l_Target_0 then
        return;
    else
        local v4 = script.Crosshairs:Clone();
        local v5 = require(game.ReplicatedStorage.Utils.ResolvePosition);
        local v6 = v5(l_Target_0);
        if not v6 then
            return;
        else
            local v7 = 0;
            local v8 = v2.Duration + 1;
            local l_StartPos_0 = v2.StartPos;
            local function _(v10) --[[ Line: 42 ]] --[[ Name: calcPos ]]
                -- upvalues: v7 (ref), l_StartPos_0 (copy)
                local v11 = math.min(1, v7 / 2);
                v11 = v11 * v11;
                return Vector3.new(l_StartPos_0.X, v10.Y, l_StartPos_0.Z):Lerp(v10, v11);
            end;
            local v13 = math.min(1, v7 / 2);
            v13 = v13 * v13;
            v4.Position = Vector3.new(l_StartPos_0.X, v6.Y, l_StartPos_0.Z):Lerp(v6, v13);
            v4.Parent = game.Workspace.Particles;
            v4.Size = Vector3.new(0, 1, 0, 0);
            local v14 = nil;
            local _ = tick() + v2.Duration;
            local l_TweenService_0 = game:GetService("TweenService");
            l_TweenService_0:Create(v4, TweenInfo.new(0.25, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                Size = Vector3.new(20, 1, 20, 0)
            }):Play();
            local function _() --[[ Line: 66 ]] --[[ Name: abort ]]
                -- upvalues: v14 (ref), v4 (ref), l_TweenService_0 (copy)
                v14:Disconnect();
                local l_v4_0 = v4;
                spawn(function() --[[ Line: 73 ]]
                    -- upvalues: l_TweenService_0 (ref), l_v4_0 (copy)
                    local v18 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                    l_TweenService_0:Create(l_v4_0, v18, {
                        Size = Vector3.new(0, 1, 0, 0)
                    }):Play();
                    wait(1.2);
                    l_v4_0:Destroy();
                end);
                v4 = nil;
            end;
            local function v28(v20) --[[ Line: 95 ]] --[[ Name: onRenderStepped ]]
                -- upvalues: v7 (ref), v8 (copy), v14 (ref), v4 (ref), l_TweenService_0 (copy), v5 (copy), l_Target_0 (copy), l_StartPos_0 (copy)
                v7 = v7 + v20;
                if v8 < v7 then
                    v14:Disconnect();
                    local l_v4_1 = v4;
                    spawn(function() --[[ Line: 73 ]]
                        -- upvalues: l_TweenService_0 (ref), l_v4_1 (copy)
                        local v22 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                        l_TweenService_0:Create(l_v4_1, v22, {
                            Size = Vector3.new(0, 1, 0, 0)
                        }):Play();
                        wait(1.2);
                        l_v4_1:Destroy();
                    end);
                    v4 = nil;
                    return;
                else
                    local v23 = v5(l_Target_0);
                    if not v23 then
                        v14:Disconnect();
                        local l_v4_2 = v4;
                        spawn(function() --[[ Line: 73 ]]
                            -- upvalues: l_TweenService_0 (ref), l_v4_2 (copy)
                            local v25 = TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                            l_TweenService_0:Create(l_v4_2, v25, {
                                Size = Vector3.new(0, 1, 0, 0)
                            }):Play();
                            wait(1.2);
                            l_v4_2:Destroy();
                        end);
                        v4 = nil;
                        return;
                    else
                        local l_v4_3 = v4;
                        local v27 = math.min(1, v7 / 2);
                        v27 = v27 * v27;
                        l_v4_3.Position = Vector3.new(l_StartPos_0.X, v23.Y, l_StartPos_0.Z):Lerp(v23, v27);
                        return;
                    end;
                end;
            end;
            v14 = game:GetService("RunService").RenderStepped:Connect(v28);
            return;
        end;
    end;
end;