local v0 = {};
local v1 = 0;
local v2 = {
    Idle = "http://www.roblox.com/asset/?id=507768375", 
    Scoop = "http://www.roblox.com/asset/?id=522635514"
};
local l_Animation_0 = Instance.new("Animation");
l_Animation_0.AnimationId = v2.Scoop;
local v4 = nil;
local v5 = nil;
v0.AddCallback = function(v6) --[[ Line: 25 ]] --[[ Name: AddCallback ]]
    -- upvalues: v5 (ref)
    if not v5 then
        v5 = {};
    end;
    table.insert(v5, v6);
end;
v0.RemoveCallback = function(v7) --[[ Line: 30 ]] --[[ Name: RemoveCallback ]]
    -- upvalues: v5 (ref)
    if not v5 then
        return;
    else
        local v8 = {};
        for _, v10 in ipairs(v5) do
            if v10 ~= v7 then
                table.insert(v8, v10);
            end;
        end;
        if #v8 <= 0 then
            v5 = nil;
            return;
        else
            v5 = v8;
            return;
        end;
    end;
end;
v0.HasCapacity = function() --[[ Line: 50 ]] --[[ Name: HasCapacity ]]
    local l_LocalPlayer_0 = game:GetService("Players").LocalPlayer;
    if not l_LocalPlayer_0 then
        return false;
    else
        local v12 = l_LocalPlayer_0:WaitForChild("CoreStats", 1);
        if not v12 then
            return false;
        else
            local l_Pollen_0 = v12:FindFirstChild("Pollen");
            if not l_Pollen_0 then
                return false;
            else
                local l_Capacity_0 = v12:FindFirstChild("Capacity");
                if not l_Capacity_0 then
                    return false;
                else
                    return l_Capacity_0.Value > l_Pollen_0.Value;
                end;
            end;
        end;
    end;
end;
v0.GetCollectorType = function() --[[ Line: 71 ]] --[[ Name: GetCollectorType ]]
    local v15 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v15 then
        return "None";
    else
        return v15.EquippedCollector or "None";
    end;
end;
v0.GetSwingSpeedMultiplier = function() --[[ Line: 83 ]] --[[ Name: GetSwingSpeedMultiplier ]]
    return require(game.ReplicatedStorage.ClientStatCache):Get().Transient.CollectorSpeed or 1;
end;
v0.GetCollectorCooldown = function() --[[ Line: 90 ]] --[[ Name: GetCollectorCooldown ]]
    -- upvalues: v0 (copy)
    local v16 = require(game.ReplicatedStorage.ClientStatCache):Get();
    if not v16 then
        return nil;
    else
        local l_EquippedCollector_0 = v16.EquippedCollector;
        local v18 = require(game.ReplicatedStorage.Collectors).GetStat(l_EquippedCollector_0, "Cooldown");
        local v19 = v0.GetSwingSpeedMultiplier();
        if v19 ~= 1 then
            v18 = v18 / v19;
        end;
        return v18;
    end;
end;
v0.GetCooldownNow = function() --[[ Line: 111 ]] --[[ Name: GetCooldownNow ]]
    -- upvalues: v0 (copy), v1 (ref)
    local v20 = v0.GetCollectorCooldown() or 0;
    local v21 = time() - v1;
    if v20 <= v21 then
        return 0;
    else
        return v20 - v21;
    end;
end;
v0.Run = function() --[[ Line: 126 ]] --[[ Name: Run ]]
    -- upvalues: v0 (copy), v1 (ref), l_Animation_0 (copy), v4 (ref), v5 (ref)
    if v0.GetCollectorType() == "None" then
        return;
    else
        local v22 = v0.GetCollectorCooldown() or 0;
        if not v22 then
            return;
        else
            local v23 = time();
            if v23 - v1 < v22 then
                return;
            else
                v1 = v23;
                local l_Character_0 = game:GetService("Players").LocalPlayer.Character;
                if l_Character_0 then
                    local l_Humanoid_0 = l_Character_0:FindFirstChild("Humanoid");
                    if l_Humanoid_0 then
                        local v26 = l_Humanoid_0:LoadAnimation(l_Animation_0);
                        v26:Play();
                        v4 = v26;
                    end;
                end;
                require(game.ReplicatedStorage.Events).ClientCall("ToolCollect");
                if not v5 then
                    return true;
                elseif not v0.HasCapacity() then
                    return;
                else
                    for _, v28 in ipairs(v5) do
                        v28();
                    end;
                    return;
                end;
            end;
        end;
    end;
end;
local v29 = 0;
v0.StartCollection = function() --[[ Line: 188 ]] --[[ Name: StartCollection ]]
    -- upvalues: v29 (ref), v0 (copy)
    if collecting then
        return;
    else
        collecting = true;
        local v30 = v29 + 1;
        v29 = v30;
        v0.Run();
        task.spawn(function() --[[ Line: 198 ]]
            -- upvalues: v0 (ref), v29 (ref), v30 (copy)
            while true do
                if wait(v0.GetCooldownNow()) then
                    if not collecting or v29 ~= v30 then
                        return;
                    else
                        v0.Run();
                    end;
                else
                    return;
                end;
            end;
        end);
        return;
    end;
end;
v0.StopCollection = function() --[[ Line: 207 ]] --[[ Name: StopCollection ]]
    if not collecting then
        return;
    else
        collecting = false;
        return;
    end;
end;
v0.PlayIdleAnim = function() --[[ Line: 215 ]] --[[ Name: PlayIdleAnim ]]
    -- upvalues: v2 (copy), v4 (ref)
    local l_Character_1 = game:GetService("Players").LocalPlayer.Character;
    if not l_Character_1 then
        return;
    else
        local l_Animation_1 = Instance.new("Animation");
        l_Animation_1.Name = "IdleToolAnimation";
        l_Animation_1.AnimationId = v2.Idle;
        local v33 = l_Character_1:WaitForChild("Humanoid"):LoadAnimation(l_Animation_1);
        v33:Play();
        v4 = v33;
        return;
    end;
end;
v0.StopAnim = function() --[[ Line: 237 ]] --[[ Name: StopAnim ]]
    -- upvalues: v4 (ref)
    if not v4 then
        return;
    else
        v4:Stop();
        v4:Destroy();
        return;
    end;
end;
v0.Init = function() --[[ Line: 245 ]] --[[ Name: Init ]]
    -- upvalues: v0 (copy)
    game:GetService("Players").LocalPlayer.CharacterAdded:connect(function(_) --[[ Line: 254 ]]
        -- upvalues: v0 (ref)
        if v0.GetCollectorType() ~= "None" then
            v0.PlayIdleAnim();
        end;
    end);
    if v0.GetCollectorType() ~= "None" then
        v0.PlayIdleAnim();
    end;
    require(game.ReplicatedStorage.ClickManager).AddAction({
        Tag = "ToolCollect", 
        Priority = 1, 
        OnStart = function(v35) --[[ Line: 271 ]] --[[ Name: OnStart ]]
            -- upvalues: v0 (ref)
            v0.StartCollection();
            v35:OnEnd(v0.StopCollection);
        end
    });
end;
return v0;