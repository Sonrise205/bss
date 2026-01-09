return {
    Init = function(v0) --[[ Line: 3 ]] --[[ Name: Init ]]
        local l_Humanoid_0 = v0:WaitForChild("Humanoid");
        local v2 = "Standing";
        local v3 = "";
        local v4 = nil;
        local v5 = nil;
        local v6 = nil;
        local v7 = 1;
        local v8 = nil;
        local v9 = nil;
        local v10 = {};
        local v11 = {
            idle = {
                {
                    id = "http://www.roblox.com/asset/?id=507766666", 
                    weight = 1
                }, 
                {
                    id = "http://www.roblox.com/asset/?id=507766951", 
                    weight = 1
                }, 
                {
                    id = "http://www.roblox.com/asset/?id=507766388", 
                    weight = 9
                }
            }, 
            walk = {
                {
                    id = "http://www.roblox.com/asset/?id=507777826", 
                    weight = 10
                }
            }, 
            run = {
                {
                    id = "http://www.roblox.com/asset/?id=507767714", 
                    weight = 10
                }
            }, 
            swim = {
                {
                    id = "http://www.roblox.com/asset/?id=507784897", 
                    weight = 10
                }
            }, 
            swimidle = {
                {
                    id = "http://www.roblox.com/asset/?id=507785072", 
                    weight = 10
                }
            }, 
            jump = {
                {
                    id = "http://www.roblox.com/asset/?id=507765000", 
                    weight = 10
                }
            }, 
            fall = {
                {
                    id = "http://www.roblox.com/asset/?id=507767968", 
                    weight = 10
                }
            }, 
            climb = {
                {
                    id = "http://www.roblox.com/asset/?id=507765644", 
                    weight = 10
                }
            }, 
            sit = {
                {
                    id = "http://www.roblox.com/asset/?id=507768133", 
                    weight = 10
                }
            }, 
            toolnone = {
                {
                    id = "http://www.roblox.com/asset/?id=507768375", 
                    weight = 10
                }
            }, 
            toolslash = {
                {
                    id = "http://www.roblox.com/asset/?id=522635514", 
                    weight = 10
                }
            }, 
            toollunge = {
                {
                    id = "http://www.roblox.com/asset/?id=522638767", 
                    weight = 10
                }
            }, 
            wave = {
                {
                    id = "http://www.roblox.com/asset/?id=507770239", 
                    weight = 10
                }
            }, 
            point = {
                {
                    id = "http://www.roblox.com/asset/?id=507770453", 
                    weight = 10
                }
            }, 
            dance = {
                {
                    id = "http://www.roblox.com/asset/?id=507771019", 
                    weight = 10
                }, 
                {
                    id = "http://www.roblox.com/asset/?id=507771955", 
                    weight = 10
                }, 
                {
                    id = "http://www.roblox.com/asset/?id=507772104", 
                    weight = 10
                }
            }, 
            dance2 = {
                {
                    id = "http://www.roblox.com/asset/?id=507776043", 
                    weight = 10
                }, 
                {
                    id = "http://www.roblox.com/asset/?id=507776720", 
                    weight = 10
                }, 
                {
                    id = "http://www.roblox.com/asset/?id=507776879", 
                    weight = 10
                }
            }, 
            dance3 = {
                {
                    id = "http://www.roblox.com/asset/?id=507777268", 
                    weight = 10
                }, 
                {
                    id = "http://www.roblox.com/asset/?id=507777451", 
                    weight = 10
                }, 
                {
                    id = "http://www.roblox.com/asset/?id=507777623", 
                    weight = 10
                }
            }, 
            laugh = {
                {
                    id = "http://www.roblox.com/asset/?id=507770818", 
                    weight = 10
                }
            }, 
            cheer = {
                {
                    id = "http://www.roblox.com/asset/?id=507770677", 
                    weight = 10
                }
            }
        };
        local v12 = {
            wave = false, 
            point = false, 
            dance = true, 
            dance2 = true, 
            dance3 = true, 
            laugh = false, 
            cheer = false
        };
        math.randomseed(tick());
        local function v13(v14, v15) --[[ Line: 92 ]] --[[ Name: configureAnimationSet ]]
            -- upvalues: v10 (copy), v13 (copy)
            if v10[v14] ~= nil then
                for _, v17 in pairs(v10[v14].connections) do
                    v17:disconnect();
                end;
            end;
            v10[v14] = {};
            v10[v14].count = 0;
            v10[v14].totalWeight = 0;
            v10[v14].connections = {};
            local v18 = true;
            local v19 = true;
            local _, _ = pcall(function() --[[ Line: 106 ]]
                -- upvalues: v19 (ref)
                v19 = UserSettings():IsUserFeatureEnabled("UserAllowDisableCustomAnims");
            end);
            if v19 then
                local l_PlayerSettings_0 = game:GetService("StarterPlayer"):FindFirstChild("PlayerSettings");
                if l_PlayerSettings_0 ~= nil then
                    v18 = not require(l_PlayerSettings_0).UseDefaultAnimations;
                end;
            end;
            local l_script_FirstChild_0 = script:FindFirstChild(v14);
            if v18 and l_script_FirstChild_0 ~= nil then
                table.insert(v10[v14].connections, l_script_FirstChild_0.ChildAdded:connect(function(_) --[[ Line: 120 ]]
                    -- upvalues: v13 (ref), v14 (copy), v15 (copy)
                    v13(v14, v15);
                end));
                table.insert(v10[v14].connections, l_script_FirstChild_0.ChildRemoved:connect(function(_) --[[ Line: 121 ]]
                    -- upvalues: v13 (ref), v14 (copy), v15 (copy)
                    v13(v14, v15);
                end));
                local v26 = 1;
                for _, v28 in pairs(l_script_FirstChild_0:GetChildren()) do
                    if v28:IsA("Animation") then
                        table.insert(v10[v14].connections, v28.Changed:connect(function(_) --[[ Line: 125 ]]
                            -- upvalues: v13 (ref), v14 (copy), v15 (copy)
                            v13(v14, v15);
                        end));
                        v10[v14][v26] = {};
                        v10[v14][v26].anim = v28;
                        local l_Weight_0 = v28:FindFirstChild("Weight");
                        if l_Weight_0 == nil then
                            v10[v14][v26].weight = 1;
                        else
                            v10[v14][v26].weight = l_Weight_0.Value;
                        end;
                        v10[v14].count = v10[v14].count + 1;
                        v10[v14].totalWeight = v10[v14].totalWeight + v10[v14][v26].weight;
                        v26 = v26 + 1;
                    end;
                end;
            end;
            if v10[v14].count <= 0 then
                for v31, v32 in pairs(v15) do
                    v10[v14][v31] = {};
                    v10[v14][v31].anim = Instance.new("Animation");
                    v10[v14][v31].anim.Name = v14;
                    v10[v14][v31].anim.AnimationId = v32.id;
                    v10[v14][v31].weight = v32.weight;
                    v10[v14].count = v10[v14].count + 1;
                    v10[v14].totalWeight = v10[v14].totalWeight + v32.weight;
                end;
            end;
        end;
        scriptChildModified = function(v33) --[[ Line: 157 ]] --[[ Name: scriptChildModified ]]
            -- upvalues: v11 (copy), v13 (copy)
            local v34 = v11[v33.Name];
            if v34 ~= nil then
                v13(v33.Name, v34);
            end;
        end;
        script.ChildAdded:connect(scriptChildModified);
        script.ChildRemoved:connect(scriptChildModified);
        for v35, v36 in pairs(v11) do
            v13(v35, v36);
        end;
        local v37 = "None";
        local v38 = 0;
        local v39 = 0;
        stopAllAnimations = function() --[[ Line: 186 ]] --[[ Name: stopAllAnimations ]]
            -- upvalues: v3 (ref), v12 (copy), v4 (ref), v6 (ref), v5 (ref), v9 (ref), v8 (ref)
            local l_v3_0 = v3;
            if v12[l_v3_0] ~= nil and v12[l_v3_0] == false then
                l_v3_0 = "idle";
            end;
            v3 = "";
            v4 = nil;
            if v6 ~= nil then
                v6:disconnect();
            end;
            if v5 ~= nil then
                v5:Stop();
                v5:Destroy();
                v5 = nil;
            end;
            if v9 ~= nil then
                v9:disconnect();
            end;
            if v8 ~= nil then
                v8:Stop();
                v8:Destroy();
                v8 = nil;
            end;
            return l_v3_0;
        end;
        setRunSpeed = function(v41) --[[ Line: 221 ]] --[[ Name: setRunSpeed ]]
            -- upvalues: v5 (ref), v8 (ref)
            if v41 < 0.33 then
                v5:AdjustWeight(1);
                v8:AdjustWeight(1.0E-4);
            elseif v41 < 0.66 then
                local v42 = (v41 - 0.33) / 0.33;
                v5:AdjustWeight(1 - v42 + 1.0E-4);
                v8:AdjustWeight(v42 + 1.0E-4);
            else
                v5:AdjustWeight(1.0E-4);
                v8:AdjustWeight(1);
            end;
            local v43 = v41 * 1.25;
            v8:AdjustSpeed(v43);
            v5:AdjustSpeed(v43);
        end;
        setAnimationSpeed = function(v44) --[[ Line: 240 ]] --[[ Name: setAnimationSpeed ]]
            -- upvalues: v7 (ref), v3 (ref), v5 (ref)
            if v44 ~= v7 then
                v7 = v44;
                if v3 == "walk" then
                    setRunSpeed(v44);
                    return;
                else
                    v5:AdjustSpeed(v7);
                end;
            end;
        end;
        keyFrameReachedFunc = function(v45) --[[ Line: 251 ]] --[[ Name: keyFrameReachedFunc ]]
            -- upvalues: v3 (ref), v8 (ref), v5 (ref), v12 (copy), v7 (ref), l_Humanoid_0 (copy)
            if v45 == "End" then
                if v3 == "walk" then
                    v8.TimePosition = 0;
                    v5.TimePosition = 0;
                    return;
                else
                    local l_v3_1 = v3;
                    if v12[l_v3_1] ~= nil and v12[l_v3_1] == false then
                        l_v3_1 = "idle";
                    end;
                    local l_v7_0 = v7;
                    playAnimation(l_v3_1, 0.15, l_Humanoid_0);
                    setAnimationSpeed(l_v7_0);
                end;
            end;
        end;
        rollAnimation = function(v48) --[[ Line: 270 ]] --[[ Name: rollAnimation ]]
            -- upvalues: v10 (copy)
            local v49 = math.random(1, v10[v48].totalWeight);
            local _ = v49;
            local v51 = 1;
            while v10[v48][v51].weight < v49 do
                v49 = v49 - v10[v48][v51].weight;
                v51 = v51 + 1;
            end;
            return v51;
        end;
        playAnimation = function(v52, v53, v54) --[[ Line: 281 ]] --[[ Name: playAnimation ]]
            -- upvalues: v10 (copy), v4 (ref), v5 (ref), v8 (ref), v7 (ref), v3 (ref), v6 (ref), v9 (ref)
            local v55 = rollAnimation(v52);
            local l_anim_0 = v10[v52][v55].anim;
            if l_anim_0 ~= v4 then
                if v5 ~= nil then
                    v5:Stop(v53);
                    v5:Destroy();
                end;
                if v8 ~= nil then
                    v8:Stop(v53);
                    v8:Destroy();
                end;
                v7 = 1;
                v5 = v54:LoadAnimation(l_anim_0);
                v5.Priority = Enum.AnimationPriority.Core;
                v5:Play(v53);
                v3 = v52;
                v4 = l_anim_0;
                if v6 ~= nil then
                    v6:disconnect();
                end;
                v6 = v5.KeyframeReached:connect(keyFrameReachedFunc);
                if v52 == "walk" then
                    local v57 = rollAnimation("run");
                    v8 = v54:LoadAnimation(v10.run[v57].anim);
                    v8.Priority = Enum.AnimationPriority.Core;
                    v8:Play(v53);
                    if v9 ~= nil then
                        v9:disconnect();
                    end;
                    v9 = v8.KeyframeReached:connect(keyFrameReachedFunc);
                end;
            end;
        end;
        local v58 = "";
        local v59 = nil;
        local v60 = nil;
        local v61 = nil;
        toolKeyFrameReachedFunc = function(v62) --[[ Line: 341 ]] --[[ Name: toolKeyFrameReachedFunc ]]
            -- upvalues: v58 (ref), l_Humanoid_0 (copy)
            if v62 == "End" then
                playToolAnimation(v58, 0, l_Humanoid_0);
            end;
        end;
        playToolAnimation = function(v63, v64, v65, v66) --[[ Line: 348 ]] --[[ Name: playToolAnimation ]]
            -- upvalues: v10 (copy), v60 (ref), v59 (ref), v58 (ref), v61 (ref)
            local v67 = rollAnimation(v63);
            local l_anim_1 = v10[v63][v67].anim;
            if v60 ~= l_anim_1 then
                if v59 ~= nil then
                    v59:Stop();
                    v59:Destroy();
                    v64 = 0;
                end;
                v59 = v65:LoadAnimation(l_anim_1);
                if v66 then
                    v59.Priority = v66;
                end;
                v59:Play(v64);
                v58 = v63;
                v60 = l_anim_1;
                v61 = v59.KeyframeReached:connect(toolKeyFrameReachedFunc);
            end;
        end;
        stopToolAnimations = function() --[[ Line: 375 ]] --[[ Name: stopToolAnimations ]]
            -- upvalues: v58 (ref), v61 (ref), v60 (ref), v59 (ref)
            local l_v58_0 = v58;
            if v61 ~= nil then
                v61:disconnect();
            end;
            v58 = "";
            v60 = nil;
            if v59 ~= nil then
                v59:Stop();
                v59:Destroy();
                v59 = nil;
            end;
            return l_v58_0;
        end;
        onRunning = function(v70) --[[ Line: 397 ]] --[[ Name: onRunning ]]
            -- upvalues: l_Humanoid_0 (copy), v2 (ref), v12 (copy), v3 (ref)
            if v70 > 0.5 then
                playAnimation("walk", 0.2, l_Humanoid_0);
                setAnimationSpeed(v70 / 16);
                v2 = "Running";
                return;
            else
                if v12[v3] == nil then
                    playAnimation("idle", 0.2, l_Humanoid_0);
                    v2 = "Standing";
                end;
                return;
            end;
        end;
        onDied = function() --[[ Line: 411 ]] --[[ Name: onDied ]]
            -- upvalues: v2 (ref)
            v2 = "Dead";
        end;
        onJumping = function() --[[ Line: 415 ]] --[[ Name: onJumping ]]
            -- upvalues: l_Humanoid_0 (copy), v39 (ref), v2 (ref)
            playAnimation("jump", 0.1, l_Humanoid_0);
            v39 = 0.31;
            v2 = "Jumping";
        end;
        onClimbing = function(v71) --[[ Line: 421 ]] --[[ Name: onClimbing ]]
            -- upvalues: l_Humanoid_0 (copy), v2 (ref)
            playAnimation("climb", 0.1, l_Humanoid_0);
            setAnimationSpeed(v71 / 5);
            v2 = "Climbing";
        end;
        onGettingUp = function() --[[ Line: 428 ]] --[[ Name: onGettingUp ]]
            -- upvalues: v2 (ref)
            v2 = "GettingUp";
        end;
        onFreeFall = function() --[[ Line: 432 ]] --[[ Name: onFreeFall ]]
            -- upvalues: v39 (ref), l_Humanoid_0 (copy), v2 (ref)
            if v39 <= 0 then
                playAnimation("fall", 0.2, l_Humanoid_0);
            end;
            v2 = "FreeFall";
        end;
        onFallingDown = function() --[[ Line: 439 ]] --[[ Name: onFallingDown ]]
            -- upvalues: v2 (ref)
            v2 = "FallingDown";
        end;
        onSeated = function() --[[ Line: 443 ]] --[[ Name: onSeated ]]
            -- upvalues: v2 (ref)
            v2 = "Seated";
        end;
        onPlatformStanding = function() --[[ Line: 447 ]] --[[ Name: onPlatformStanding ]]
            -- upvalues: v2 (ref)
            v2 = "PlatformStanding";
        end;
        onSwimming = function(v72) --[[ Line: 454 ]] --[[ Name: onSwimming ]]
            -- upvalues: l_Humanoid_0 (copy), v2 (ref)
            if v72 > 1 then
                playAnimation("swim", 0.4, l_Humanoid_0);
                setAnimationSpeed(v72 / 10);
                v2 = "Swimming";
                return;
            else
                playAnimation("swimidle", 0.4, l_Humanoid_0);
                v2 = "Standing";
                return;
            end;
        end;
        animateTool = function() --[[ Line: 466 ]] --[[ Name: animateTool ]]
            -- upvalues: v37 (ref), l_Humanoid_0 (copy)
            if v37 == "None" then
                playToolAnimation("toolnone", 0.1, l_Humanoid_0, Enum.AnimationPriority.Idle);
                return;
            elseif v37 == "Slash" then
                playToolAnimation("toolslash", 0, l_Humanoid_0, Enum.AnimationPriority.Action);
                return;
            elseif v37 == "Lunge" then
                playToolAnimation("toollunge", 0, l_Humanoid_0, Enum.AnimationPriority.Action);
                return;
            else
                return;
            end;
        end;
        getToolAnim = function(v73) --[[ Line: 483 ]] --[[ Name: getToolAnim ]]
            for _, v75 in ipairs(v73:GetChildren()) do
                if v75.Name == "toolanim" and v75.className == "StringValue" then
                    return v75;
                end;
            end;
            return nil;
        end;
        local v76 = 0;
        stepAnimate = function(v77) --[[ Line: 494 ]] --[[ Name: stepAnimate ]]
            -- upvalues: v76 (ref), v39 (ref), v2 (ref), l_Humanoid_0 (copy), v0 (copy), v37 (ref), v38 (ref), v60 (ref)
            local v78 = 1;
            local v79 = 1;
            local v80 = v77 - v76;
            v76 = v77;
            local v81 = false;
            if v39 > 0 then
                v39 = v39 - v80;
            end;
            if v2 == "FreeFall" and v39 <= 0 then
                playAnimation("fall", 0.2, l_Humanoid_0);
            elseif v2 == "Seated" then
                playAnimation("sit", 0.5, l_Humanoid_0);
                return;
            elseif v2 == "Running" then
                playAnimation("walk", 0.2, l_Humanoid_0);
            elseif v2 == "Dead" or v2 == "GettingUp" or v2 == "FallingDown" or v2 == "Seated" or v2 == "PlatformStanding" then
                stopAllAnimations();
                v78 = 0.1;
                v79 = 1;
                v81 = true;
            end;
            local l_Tool_0 = v0:FindFirstChildOfClass("Tool");
            if l_Tool_0 and (l_Tool_0.RequiresHandle or l_Tool_0:FindFirstChild("Handle")) then
                local v83 = getToolAnim(l_Tool_0);
                if v83 then
                    v37 = v83.Value;
                    v83.Parent = nil;
                    v38 = v77 + 0.3;
                end;
                if v38 < v77 then
                    v38 = 0;
                    v37 = "None";
                end;
                animateTool();
                return;
            else
                stopToolAnimations();
                v37 = "None";
                v60 = nil;
                v38 = 0;
                return;
            end;
        end;
        l_Humanoid_0.Died:connect(onDied);
        l_Humanoid_0.Running:connect(onRunning);
        l_Humanoid_0.Jumping:connect(onJumping);
        l_Humanoid_0.Climbing:connect(onClimbing);
        l_Humanoid_0.GettingUp:connect(onGettingUp);
        l_Humanoid_0.FreeFalling:connect(onFreeFall);
        l_Humanoid_0.FallingDown:connect(onFallingDown);
        l_Humanoid_0.Seated:connect(onSeated);
        l_Humanoid_0.PlatformStanding:connect(onPlatformStanding);
        l_Humanoid_0.Swimming:connect(onSwimming);
        playAnimation("idle", 0.1, l_Humanoid_0);
        v2 = "Standing";
        while v0.Parent ~= nil do
            local _, v85 = wait(0.1);
            stepAnimate(v85);
        end;
    end
};