local l_Parent_0 = script.Parent;
local l_Humanoid_0 = l_Parent_0:WaitForChild("Humanoid");
local v2 = "Standing";
local l_status_0, l_result_0 = pcall(function() --[[ Line: 5 ]]
    return UserSettings():IsUserFeatureEnabled("UserNoUpdateOnLoop");
end);
local v5 = l_status_0 and l_result_0;
local v6 = "";
local v7 = nil;
local v8 = nil;
local v9 = nil;
local v10 = 1;
local v11 = nil;
local v12 = nil;
local v13 = {};
local v14 = {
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
local v15 = {
    wave = false, 
    point = false, 
    dance = true, 
    dance2 = true, 
    dance3 = true, 
    laugh = false, 
    cheer = false
};
local v16 = false;
local l_status_1, _ = pcall(function() --[[ Line: 90 ]]
    -- upvalues: v16 (ref)
    v16 = UserSettings():IsUserFeatureEnabled("UserPreloadAnimations");
end);
if not l_status_1 then
    v16 = false;
end;
math.randomseed(tick());
configureAnimationSet = function(v19, v20) --[[ Line: 99 ]] --[[ Name: configureAnimationSet ]]
    -- upvalues: v13 (copy), v16 (ref), l_Humanoid_0 (copy)
    if v13[v19] ~= nil then
        for _, v22 in pairs(v13[v19].connections) do
            v22:disconnect();
        end;
    end;
    v13[v19] = {};
    v13[v19].count = 0;
    v13[v19].totalWeight = 0;
    v13[v19].connections = {};
    local v23 = true;
    local v24 = false;
    local _, _ = pcall(function() --[[ Line: 113 ]]
        -- upvalues: v24 (ref)
        v24 = UserSettings():IsUserFeatureEnabled("UserAllowDisableCustomAnims2");
    end);
    if v24 then
        local l_status_3, _ = pcall(function() --[[ Line: 118 ]]
            -- upvalues: v23 (ref)
            v23 = game:GetService("StarterPlayer").AllowCustomAnimations;
        end);
        if not l_status_3 then
            v23 = true;
        end;
    end;
    local l_script_FirstChild_0 = script:FindFirstChild(v19);
    if v23 and l_script_FirstChild_0 ~= nil then
        table.insert(v13[v19].connections, l_script_FirstChild_0.ChildAdded:connect(function(_) --[[ Line: 127 ]]
            -- upvalues: v19 (copy), v20 (copy)
            configureAnimationSet(v19, v20);
        end));
        table.insert(v13[v19].connections, l_script_FirstChild_0.ChildRemoved:connect(function(_) --[[ Line: 128 ]]
            -- upvalues: v19 (copy), v20 (copy)
            configureAnimationSet(v19, v20);
        end));
        local v32 = 1;
        for _, v34 in pairs(l_script_FirstChild_0:GetChildren()) do
            if v34:IsA("Animation") then
                table.insert(v13[v19].connections, v34.Changed:connect(function(_) --[[ Line: 132 ]]
                    -- upvalues: v19 (copy), v20 (copy)
                    configureAnimationSet(v19, v20);
                end));
                v13[v19][v32] = {};
                v13[v19][v32].anim = v34;
                local l_Weight_0 = v34:FindFirstChild("Weight");
                if l_Weight_0 == nil then
                    v13[v19][v32].weight = 1;
                else
                    v13[v19][v32].weight = l_Weight_0.Value;
                end;
                v13[v19].count = v13[v19].count + 1;
                v13[v19].totalWeight = v13[v19].totalWeight + v13[v19][v32].weight;
                v32 = v32 + 1;
            end;
        end;
    end;
    if v13[v19].count <= 0 then
        for v37, v38 in pairs(v20) do
            v13[v19][v37] = {};
            v13[v19][v37].anim = Instance.new("Animation");
            v13[v19][v37].anim.Name = v19;
            v13[v19][v37].anim.AnimationId = v38.id;
            v13[v19][v37].weight = v38.weight;
            v13[v19].count = v13[v19].count + 1;
            v13[v19].totalWeight = v13[v19].totalWeight + v38.weight;
        end;
    end;
    if v16 then
        for _, v40 in pairs(v13) do
            for v41 = 1, v40.count do
                l_Humanoid_0:LoadAnimation(v40[v41].anim);
            end;
        end;
    end;
end;
scriptChildModified = function(v42) --[[ Line: 173 ]] --[[ Name: scriptChildModified ]]
    -- upvalues: v14 (copy)
    local v43 = v14[v42.Name];
    if v43 ~= nil then
        configureAnimationSet(v42.Name, v43);
    end;
end;
script.ChildAdded:connect(scriptChildModified);
script.ChildRemoved:connect(scriptChildModified);
for v44, v45 in pairs(v14) do
    configureAnimationSet(v44, v45);
end;
local v46 = "None";
local v47 = 0;
local v48 = 0;
stopAllAnimations = function() --[[ Line: 202 ]] --[[ Name: stopAllAnimations ]]
    -- upvalues: v6 (ref), v15 (copy), v7 (ref), v9 (ref), v8 (ref), v12 (ref), v11 (ref)
    local l_v6_0 = v6;
    if v15[l_v6_0] ~= nil and v15[l_v6_0] == false then
        l_v6_0 = "idle";
    end;
    v6 = "";
    v7 = nil;
    if v9 ~= nil then
        v9:disconnect();
    end;
    if v8 ~= nil then
        v8:Stop();
        v8:Destroy();
        v8 = nil;
    end;
    if v12 ~= nil then
        v12:disconnect();
    end;
    if v11 ~= nil then
        v11:Stop();
        v11:Destroy();
        v11 = nil;
    end;
    return l_v6_0;
end;
getHeightScale = function() --[[ Line: 236 ]] --[[ Name: getHeightScale ]]
    -- upvalues: l_Humanoid_0 (copy)
    if l_Humanoid_0 then
        local l_BodyHeightScale_0 = l_Humanoid_0:FindFirstChild("BodyHeightScale");
        if l_BodyHeightScale_0 and l_BodyHeightScale_0:IsA("NumberValue") then
            return l_BodyHeightScale_0.Value;
        end;
    end;
    return 1;
end;
setRunSpeed = function(v51) --[[ Line: 248 ]] --[[ Name: setRunSpeed ]]
    -- upvalues: v8 (ref), v11 (ref)
    if v51 < 0.33 then
        v8:AdjustWeight(1);
        v11:AdjustWeight(1.0E-4);
    elseif v51 < 0.66 then
        local v52 = (v51 - 0.33) / 0.33;
        v8:AdjustWeight(1 - v52 + 1.0E-4);
        v11:AdjustWeight(v52 + 1.0E-4);
    else
        v8:AdjustWeight(1.0E-4);
        v11:AdjustWeight(1);
    end;
    local v53 = v51 * 1.25;
    local v54 = getHeightScale();
    v11:AdjustSpeed(v53 / v54);
    v8:AdjustSpeed(v53 / v54);
end;
setAnimationSpeed = function(v55) --[[ Line: 270 ]] --[[ Name: setAnimationSpeed ]]
    -- upvalues: v10 (ref), v6 (ref), v8 (ref)
    if v55 ~= v10 then
        v10 = v55;
        if v6 == "walk" then
            setRunSpeed(v55);
            return;
        else
            v8:AdjustSpeed(v10);
        end;
    end;
end;
keyFrameReachedFunc = function(v56) --[[ Line: 281 ]] --[[ Name: keyFrameReachedFunc ]]
    -- upvalues: v6 (ref), v5 (copy), v11 (ref), v8 (ref), v15 (copy), v10 (ref), l_Humanoid_0 (copy)
    if v56 == "End" then
        if v6 == "walk" then
            if v5 == true then
                if v11.Looped ~= true then
                    v11.TimePosition = 0;
                end;
                if v8.Looped ~= true then
                    v8.TimePosition = 0;
                    return;
                end;
            else
                v11.TimePosition = 0;
                v8.TimePosition = 0;
                return;
            end;
        else
            local l_v6_1 = v6;
            if v15[l_v6_1] ~= nil and v15[l_v6_1] == false then
                l_v6_1 = "idle";
            end;
            local l_v10_0 = v10;
            playAnimation(l_v6_1, 0.15, l_Humanoid_0);
            setAnimationSpeed(l_v10_0);
        end;
    end;
end;
rollAnimation = function(v59) --[[ Line: 309 ]] --[[ Name: rollAnimation ]]
    -- upvalues: v13 (copy)
    local v60 = math.random(1, v13[v59].totalWeight);
    local _ = v60;
    local v62 = 1;
    while v13[v59][v62].weight < v60 do
        v60 = v60 - v13[v59][v62].weight;
        v62 = v62 + 1;
    end;
    return v62;
end;
playAnimation = function(v63, v64, v65) --[[ Line: 320 ]] --[[ Name: playAnimation ]]
    -- upvalues: v13 (copy), v7 (ref), v8 (ref), v11 (ref), v5 (copy), v10 (ref), v6 (ref), v9 (ref), v12 (ref)
    local v66 = rollAnimation(v63);
    local l_anim_0 = v13[v63][v66].anim;
    if l_anim_0 ~= v7 then
        if v8 ~= nil then
            v8:Stop(v64);
            v8:Destroy();
        end;
        if v11 ~= nil then
            v11:Stop(v64);
            v11:Destroy();
            if v5 == true then
                v11 = nil;
            end;
        end;
        v10 = 1;
        v8 = v65:LoadAnimation(l_anim_0);
        v8.Priority = Enum.AnimationPriority.Core;
        v8:Play(v64);
        v6 = v63;
        v7 = l_anim_0;
        if v9 ~= nil then
            v9:disconnect();
        end;
        v9 = v8.KeyframeReached:connect(keyFrameReachedFunc);
        if v63 == "walk" then
            local v68 = rollAnimation("run");
            v11 = v65:LoadAnimation(v13.run[v68].anim);
            v11.Priority = Enum.AnimationPriority.Core;
            v11:Play(v64);
            if v12 ~= nil then
                v12:disconnect();
            end;
            v12 = v11.KeyframeReached:connect(keyFrameReachedFunc);
        end;
    end;
end;
local v69 = "";
local v70 = nil;
local v71 = nil;
local v72 = nil;
toolKeyFrameReachedFunc = function(v73) --[[ Line: 383 ]] --[[ Name: toolKeyFrameReachedFunc ]]
    -- upvalues: v69 (ref), l_Humanoid_0 (copy)
    if v73 == "End" then
        playToolAnimation(v69, 0, l_Humanoid_0);
    end;
end;
playToolAnimation = function(v74, v75, v76, v77) --[[ Line: 390 ]] --[[ Name: playToolAnimation ]]
    -- upvalues: v13 (copy), v71 (ref), v70 (ref), v69 (ref), v72 (ref)
    local v78 = rollAnimation(v74);
    local l_anim_1 = v13[v74][v78].anim;
    if v71 ~= l_anim_1 then
        if v70 ~= nil then
            v70:Stop();
            v70:Destroy();
            v75 = 0;
        end;
        v70 = v76:LoadAnimation(l_anim_1);
        if v77 then
            v70.Priority = v77;
        end;
        v70:Play(v75);
        v69 = v74;
        v71 = l_anim_1;
        v72 = v70.KeyframeReached:connect(toolKeyFrameReachedFunc);
    end;
end;
stopToolAnimations = function() --[[ Line: 417 ]] --[[ Name: stopToolAnimations ]]
    -- upvalues: v69 (ref), v72 (ref), v71 (ref), v70 (ref)
    local l_v69_0 = v69;
    if v72 ~= nil then
        v72:disconnect();
    end;
    v69 = "";
    v71 = nil;
    if v70 ~= nil then
        v70:Stop();
        v70:Destroy();
        v70 = nil;
    end;
    return l_v69_0;
end;
onRunning = function(v81) --[[ Line: 439 ]] --[[ Name: onRunning ]]
    -- upvalues: l_Humanoid_0 (copy), v2 (ref), v15 (copy), v6 (ref)
    if v81 > 0.5 then
        playAnimation("walk", 0.2, l_Humanoid_0);
        setAnimationSpeed(v81 / 16);
        v2 = "Running";
        return;
    else
        if v15[v6] == nil then
            playAnimation("idle", 0.2, l_Humanoid_0);
            v2 = "Standing";
        end;
        return;
    end;
end;
onDied = function() --[[ Line: 453 ]] --[[ Name: onDied ]]
    -- upvalues: v2 (ref)
    v2 = "Dead";
end;
onJumping = function() --[[ Line: 457 ]] --[[ Name: onJumping ]]
    -- upvalues: l_Humanoid_0 (copy), v48 (ref), v2 (ref)
    playAnimation("jump", 0.1, l_Humanoid_0);
    v48 = 0.31;
    v2 = "Jumping";
end;
onClimbing = function(v82) --[[ Line: 463 ]] --[[ Name: onClimbing ]]
    -- upvalues: l_Humanoid_0 (copy), v2 (ref)
    playAnimation("climb", 0.1, l_Humanoid_0);
    setAnimationSpeed(v82 / 5);
    v2 = "Climbing";
end;
onGettingUp = function() --[[ Line: 470 ]] --[[ Name: onGettingUp ]]
    -- upvalues: v2 (ref)
    v2 = "GettingUp";
end;
onFreeFall = function() --[[ Line: 474 ]] --[[ Name: onFreeFall ]]
    -- upvalues: v48 (ref), l_Humanoid_0 (copy), v2 (ref)
    if v48 <= 0 then
        playAnimation("fall", 0.2, l_Humanoid_0);
    end;
    v2 = "FreeFall";
end;
onFallingDown = function() --[[ Line: 481 ]] --[[ Name: onFallingDown ]]
    -- upvalues: v2 (ref)
    v2 = "FallingDown";
end;
onSeated = function() --[[ Line: 485 ]] --[[ Name: onSeated ]]
    -- upvalues: v2 (ref)
    v2 = "Seated";
end;
onPlatformStanding = function() --[[ Line: 489 ]] --[[ Name: onPlatformStanding ]]
    -- upvalues: v2 (ref)
    v2 = "PlatformStanding";
end;
onSwimming = function(v83) --[[ Line: 496 ]] --[[ Name: onSwimming ]]
    -- upvalues: l_Humanoid_0 (copy), v2 (ref)
    if v83 > 1 then
        playAnimation("swim", 0.4, l_Humanoid_0);
        setAnimationSpeed(v83 / 10);
        v2 = "Swimming";
        return;
    else
        playAnimation("swimidle", 0.4, l_Humanoid_0);
        v2 = "Standing";
        return;
    end;
end;
animateTool = function() --[[ Line: 508 ]] --[[ Name: animateTool ]]
    -- upvalues: v46 (ref), l_Humanoid_0 (copy)
    if v46 == "None" then
        playToolAnimation("toolnone", 0.1, l_Humanoid_0, Enum.AnimationPriority.Idle);
        return;
    elseif v46 == "Slash" then
        playToolAnimation("toolslash", 0, l_Humanoid_0, Enum.AnimationPriority.Action);
        return;
    elseif v46 == "Lunge" then
        playToolAnimation("toollunge", 0, l_Humanoid_0, Enum.AnimationPriority.Action);
        return;
    else
        return;
    end;
end;
getToolAnim = function(v84) --[[ Line: 525 ]] --[[ Name: getToolAnim ]]
    for _, v86 in ipairs(v84:GetChildren()) do
        if v86.Name == "toolanim" and v86.className == "StringValue" then
            return v86;
        end;
    end;
    return nil;
end;
local v87 = 0;
stepAnimate = function(v88) --[[ Line: 536 ]] --[[ Name: stepAnimate ]]
    -- upvalues: v87 (ref), v48 (ref), v2 (ref), l_Humanoid_0 (copy), l_Parent_0 (copy), v46 (ref), v47 (ref), v71 (ref)
    local v89 = 1;
    local v90 = 1;
    local v91 = v88 - v87;
    v87 = v88;
    local v92 = false;
    if v48 > 0 then
        v48 = v48 - v91;
    end;
    if v2 == "FreeFall" and v48 <= 0 then
        playAnimation("fall", 0.2, l_Humanoid_0);
    elseif v2 == "Seated" then
        playAnimation("sit", 0.5, l_Humanoid_0);
        return;
    elseif v2 == "Running" then
        playAnimation("walk", 0.2, l_Humanoid_0);
    elseif v2 == "Dead" or v2 == "GettingUp" or v2 == "FallingDown" or v2 == "Seated" or v2 == "PlatformStanding" then
        stopAllAnimations();
        v89 = 0.1;
        v90 = 1;
        v92 = true;
    end;
    local l_Tool_0 = l_Parent_0:FindFirstChildOfClass("Tool");
    if l_Tool_0 and l_Tool_0:FindFirstChild("Handle") then
        local v94 = getToolAnim(l_Tool_0);
        if v94 then
            v46 = v94.Value;
            v94.Parent = nil;
            v47 = v88 + 0.3;
        end;
        if v47 < v88 then
            v47 = 0;
            v46 = "None";
        end;
        animateTool();
        return;
    else
        stopToolAnimations();
        v46 = "None";
        v71 = nil;
        v47 = 0;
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
game:GetService("Players").LocalPlayer.Chatted:connect(function(v95) --[[ Line: 602 ]]
    -- upvalues: v2 (ref), v15 (copy), l_Humanoid_0 (copy)
    local v96 = "";
    if string.sub(v95, 1, 3) == "/e " then
        v96 = string.sub(v95, 4);
    elseif string.sub(v95, 1, 7) == "/emote " then
        v96 = string.sub(v95, 8);
    end;
    if v2 == "Standing" and v15[v96] ~= nil then
        playAnimation(v96, 0.1, l_Humanoid_0);
    end;
end);
playAnimation("idle", 0.1, l_Humanoid_0);
v2 = "Standing";
while l_Parent_0.Parent ~= nil do
    local _, v98 = wait(0.1);
    stepAnimate(v98);
end;